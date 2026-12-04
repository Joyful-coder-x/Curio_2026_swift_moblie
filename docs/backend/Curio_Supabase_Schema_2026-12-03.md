# Curio Supabase v1 — 表结构、查询与权限

2026-12-03 · 本轮实施基线。产品依据见[最新决定](../design/Curio_Collaborative_Journal_Decisions_2026-12-03.md)。这是设计规格，SQL migrations、云端接入和运行验收属于下一阶段。

## 表与文件

时间使用 `timestamptz`，业务 ID 使用 UUID。主外键与下列唯一约束进入第一份 migration。账号身份与日记作者身份分开，注销时保留贡献和作品引用。

| 表 | 字段与约束 |
| --- | --- |
| `profiles` | `id` PK，`auth_user_id` 可空且唯一，对应 Auth 用户，删除 Auth 用户时置空；`display_name`。归档署名用接受时保存的显示名。 |
| `follows` | `follower_id, followed_id` 组合 PK，均引用 profiles，禁止关注自己。 |
| `journals` | `id` PK，`creator_id`，`prompt`，`visibility`，`appearance_version` 和 `appearance jsonb`，`published_at`，`closes_at`，`member_count` 范围 1–9，`activity_at`。服务端以同一时刻派生发布时间和一小时截止。 |
| `contributions` | `id` PK，`journal_id, author_id, author_label, accepted_at, position, image_path`。唯一 `(journal_id, author_id)` 和 `(journal_id, position)`，另设 `(journal_id, id)` 唯一键供画布锚点引用，位置 1–9。创建者占第 1 席；该表同时是成员表。接受后的图片路径、顺序和原图保持固定。 |
| `canvas_elements` | `id` PK，`journal_id, author_id` 组合外键指向 contribution 成员键；`kind, anchor_contribution_id, layer_order, revision, payload_version, payload jsonb, deleted_at`。锚点和日记用组合外键校验同本。payload 存位置、缩放、旋转、文本、贴纸素材 ID 或有界笔迹数据。照片表现元素按锚点唯一，且只允许同一照片作者编辑。 |
| `journal_covers` | `journal_id` PK，`invitation_path, member_collage_path, member_collage_version`。读取时分别投影访客封面与成员拼图。 |
| `journal_archives` | `journal_id` PK，`state, format, object_path, rendered_at, checksum`。格式在 PDF/图片验收后决定，归档数据可在成品渲染期间继续供成员只读查看。 |
| `operation_receipts` | `(actor_id, operation_id)` PK，`operation_kind, request_digest, result, created_at`。写操作重试按同一操作 ID 返回原结果；请求内容不同则拒绝。 |
| `render_jobs` | `(journal_id, kind, version)` PK，`run_after, state, attempts`，支持封面重试与到期归档；同一任务多次执行只发布一个有效版本。 |

Storage 使用私有 bucket。已接受原图、封面版本与归档成品采用不可覆盖路径。上传先放到用户隔离的临时区；服务端核对归属、类型、大小并转存为不可覆盖对象，数据库仅引用验证完成的对象。后台回收未接受且已过保留期的对象，删除前检查是否仍被引用。访客封面是发起人照片与问题，成员拼图只有成员能取；归档同样受成员限制。App 使用公开客户端密钥，服务端凭证仅在后端使用。

## 查询合同与首批索引

| 查询或操作 | 条件与顺序 | 首批索引 |
| --- | --- | --- |
| Discover | 当前可见、仍可加入，按 `published_at DESC, id DESC`。返回问题、主题摘要与访客封面；Following 另外检查关注关系。 | `journals (published_at DESC, id DESC)`；关注用组合 PK。 |
| 邀请详情 | 给定 journal ID，先验证封面权限，再返回封面及剩余席位。 | journal 和 cover 主键。 |
| Mine | `contributions.author_id = 当前 profile`，连接 journals；按创建/加入及截止状态过滤，`activity_at DESC, id DESC`。 | `contributions (author_id, journal_id)`。 |
| 打开日记 | 先检查 `(journal_id, author_id)` 成员资格。照片按 `position`；有效元素按 `layer_order, id`。 | contribution 两个唯一索引；`canvas_elements (journal_id, layer_order, id) WHERE deleted_at IS NULL`。 |
| 读取归档 | 基于成员权限按 journal ID 取状态和文件引用。 | archive 主键。 |
| 渲染任务 | 取 `queued` 且到 `run_after` 的任务，按调度时间领取并短事务提交；渲染异步执行。 | `render_jobs (run_after, journal_id, kind, version) WHERE state = 'queued'`。 |

读 API 只开放明确字段并验证身份。底表放在非暴露 schema，启用 RLS 配合最小授权；不把完整 journal/成员行作为访客响应。确需受控特权写入时用后端或隔离的数据库函数，撤销默认公开执行权限并重新检查身份、成员和资源范围。获取文件时再做同一份授权，签名 URL 短时有效。私密关注/邀请链接规则仍待定，测试环境先以明确授权的邀请跑主流程，未授权的私密资源默认拒绝。发现列表分页和画布分段留作后续 TODO；索引先跟随本表列出的查询，其他索引用真实负载的 EXPLAIN 决定。

## 写入、冻结和一致性

1. **发布。** 验证临时照片后，一笔短事务创建 journal、创建者 contribution、初始封面任务及到期归档任务。每次操作返回稳定的 journal ID。旧设备原型数据留本机；测试环境创建明确标记的 tester1 和 tester2，再准备一位独立访客用于权限验收。
2. **加入。** 先查已接受的重试回执；新操作锁定 journal 行后用数据库时钟采样，要求 `accepted_at < closes_at`、有权限且少于九人。事务内增加人数、分配 position、记回执及插入新版本拼图任务。旧任务晚完成时只允许提高已发布版本。外部文件处理在事务之外。
3. **画布写入。** 先处理相同操作的回执，再锁定同一 journal 并采样服务端时钟，校验仍开放、成员和元素作者。修改与删除要求 `expected_revision`；删除以墓碑避免旧操作复活。每人每笔独立提交；客户端按版本接受同步更新，重连后重读。离线禁用编辑。
4. **冻结。** 到点即由写入检查拒绝修改。归档任务在确认到期并取得相同 journal 锁后读取一致的已接受状态，释放锁后渲染。渲染重试只更新归档文件状态。若采用单一扁平成品，先验收恢复和导出，源元素清理另行决定。

## 验收

用 tester1（关注其余测试账号）和 tester2（无关注）校验 Following；用第三账号验证可看获授权的邀请封面、无法读内页/成员拼图/归档。在最后一席并发发请求，验证一人成功、另一人收到已满、重复提交保持一条记录。测试恰好截止、锁等待跨截止、两人改不同元素、两端改同一元素、旧请求重复、封面任务乱序及注销后已接受内容仍存在。用代表性数据检查查询计划和 RLS。未执行远端或 SQL 验收。
