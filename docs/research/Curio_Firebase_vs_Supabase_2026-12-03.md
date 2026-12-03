# CURIO：Firebase 与 Supabase 选型
日期：2026-12-03（America/New_York）。状态：调研建议，尚未确认改用 Supabase，也未更改现有 App 或部署云资源。

## 建议
按“免费可运行样本优先，之后可正式上线”的条件，建议先用 Supabase Free 做两设备验证；如果课程明确要求 Firebase，或已投入的 Firebase 集成显著多于 starter，或离线自动同步是第一优先级，则保留 Firebase 路线。Swift、Codable、Xcode 均不是必须选 Firebase 的理由。此处 Firebase 指 Auth + Firestore Standard + Cloud Storage 常见组合，不是在比较 Firebase 所有数据库产品。

旧 Week09 选项一明确要求 Firebase tutorial；Supabase 不自动满足该选项。正式选型前确认当前 CURIO 提交是否仍受这个硬性要求限制。

## 影响当前选择的事实
- [Firebase Storage 要求](https://firebase.google.com/docs/storage/faqs-storage-changes-announced-sept-2024)：现在使用 Cloud Storage for Firebase 需 Blaze 和关联 Cloud Billing。小用量可在适用免费额度内，但启用计费与保证永远零费用不同。新桶的区域/额度不能套用旧 appspot 桶额度。
- [Firebase 计费方案](https://firebase.google.com/docs/projects/billing/firebase-pricing-plans)：预算提醒不是费用硬上限。
- [Supabase 当前定价](https://supabase.com/pricing)：Free 包含 500 MB 数据库、1 GB 文件、5 GB egress 和单列 5 GB cached egress、50,000 MAU；最多两个活跃项目，闲置一周后暂停。Pro 从 $25/月起，额外计算实例、超量或附加服务另算。不要把“50,000 MAU”理解为免费支撑五万名重度照片用户。
- [Supabase Realtime 限制](https://supabase.com/docs/guides/realtime/limits)：Free 200 并发连接、100 messages/s；[计费文档](https://supabase.com/docs/guides/platform/billing-on-supabase)列出每月 200 万条消息。限制是整个项目共享，不是每本手帐独占。
- [Firestore Standard 免费额度](https://firebase.google.com/docs/firestore/pricing)：1 GiB 数据、每日 50,000 文档读取/20,000 写入/20,000 删除，月 10 GiB 出站；照片文件不应放进 Firestore。

## 对 CURIO 的比较
| 项目 | Firebase 组合 | Supabase 组合 |
|---|---|---|
| Swift / Codable | 官方 Apple SDK，Firestore 有 Codable 映射 | 官方 supabase-swift，支持 Codable/Encodable/Decodable、async/await |
| 数据模型 | collections/documents，每元素一个文档；关系和查询需设计 | PostgreSQL 表、外键、唯一约束和 SQL，适合用户/成员/手帐/元素的关系 |
| 实时 | 文档监听；低延迟手势若单独用 Realtime Database 会增加一套规则/SDK | 数据变化监听 + Broadcast/Presence；私有房间另需授权 |
| 离线 | Firestore Apple 默认本地持久化、联网后同步；同文档冲突 last-write-wins | 不把基础 SDK 当 Firestore 式离线同步；先做本地草稿/缓存，重试队列另开发或评估第三方 |
| 权限 | Firestore Rules + Storage Rules + 可信服务端事务 | 表/Storage RLS + SQL 约束/触发器 + 事务 RPC |
| 图片 | Storage 文件，Firestore 存路径/元数据；要求启用 Blaze | Storage 私有桶，数据库存路径/元数据；Free 有文件额度 |
| 后续复杂化 | 成熟托管扩展，按读写/存储/流量增长；查询常需反规范化 | 托管 PostgreSQL，后续 SQL 查询、关联、报表更直接；扩容仍需索引和负载验证 |
| 转移成本 | 更依赖 Firebase 数据形态/规则 | SQL 数据可导出，迁出数据库相对直接；Auth、Storage、Realtime 仍需适配 |
| 安全 | 能做好，也能因宽松规则泄露 | 能做好，也能因遗漏 RLS/公开桶泄露；付费不替代正确权限 |

官方开发参考：
- [Firebase Codable](https://firebase.google.com/docs/firestore/solutions/swift-codable-data-mapping)
- [Firestore 离线](https://firebase.google.com/docs/firestore/manage-data/enable-offline)
- [Supabase Swift](https://supabase.com/docs/reference/swift/introduction) / [Fetch data](https://supabase.com/docs/reference/swift/select)
- [Supabase RLS](https://supabase.com/docs/guides/database/postgres/row-level-security)
- [Supabase Storage 权限](https://supabase.com/docs/guides/storage/security/access-control)

以上适配优劣是针对 CURIO 的工程判断，不是供应商性能保证。

## 建议的数据结构（Supabase 路线）
- profiles：用户展示资料，不自行存密码。
- journals：prompt、styleID、创建时间、joinDeadline、editDeadline；时间窗口待用户确认，不擅自改成一小时。
- journal_members：journalID/userID 唯一；发起者不增加编辑特权。
- contributions：每 journal/user 唯一；照片 Storage path、接受序号、固定锚点；内容/路径一旦确认不可修改，旋转作为独立可变字段处理。
- canvas_elements：每贴纸/便签/笔画独立 ID，ownerID、类型、位置、角度、素材引用、服务端插入序号、revision。移动不改排序；照片不允许平移。
- style_assets：风格、素材ID、存储路径、版权来源；共享素材只存一份。
- invitation_covers：单独的安全封面数据视图或投影，仅包含允许访客看到的字段；不能用“客户端隐藏内页”代替数据库限制。

“最多九人且每人一张照片”通过可信服务端 join RPC/事务锁落实。仅用客户端人数判断或 count 后 insert 会发生并发超额。接受照片的上传与数据库不是一个原子事务：需临时上传、服务端确认、失败清理，避免占位失败、重复贡献和孤立文件。

RLS 用于谁能读写行；字段不可变、照片不能平移、ownerID 不可转移等还需列权限/触发器/受限 RPC，不能误认为一个 ownerID 检查就覆盖全部规则。

## 实时与保存
1. 每个人拖动自己的贴纸，当前手机即时反馈。
2. 如果样本要求他人看见拖动过程，私有 Broadcast 节流发送预览；不按屏幕 60 帧每秒写数据库。
3. 松手或短暂停顿后提交最终状态；以 revision/幂等操作ID防止旧请求覆盖新状态。
4. 最终结果以数据库接受为准；预览广播不是持久保存，也不是可信授权。
5. 断线重连重新读取权威状态。自由笔画按完成的 stroke 保存，不每一个采样点单独一行。
6. 服务端验证截止时间；离线操作若过期到达应拒绝并向用户说明，不以手机时间放行。结束后 UI 只读，服务端同样拒写。

## 原型容量估算
若压缩后每张照片约 500 KB，一本九张约 4.5 MB，100 本约 450 MB；这还没算缩略图、导出图、纸纹和孤立文件。1 GB Storage 是存放容量，egress 是浏览/下载产生的流量，两者不能混淆。九个人反复浏览、重连、下载 PDF 会增加流量。该算例是容量规划，不是免费额度保证。共享素材用素材ID引用，导出优先本机生成，不默认永久存云端。

## 原型的具体步骤（测试先行）
| 阶段 | 先写验收测试 | 实现 |
|---|---|---|
| 0. 决策与现状盘点 | 确认课程硬要求；列出现有真正运行的后端路径与占位路径 | 决定 provider；保留当前文档记录，不把调研写成已迁移 |
| 1. 身份和最小数据 | A/B两个账号隔离，匿名身份可稳定识别，重启保留会话 | 接入 Swift Package，Auth + 一张最小表；无密码明文存储 |
| 2. 照片流程 | 真机拍照上传、另一设备读取；失败重试无重复；未贡献者无法取内页文件 | 私有 Storage、服务端贡献确认、封面单独授权 |
| 3. 业务规则 | 九人已满拒绝第十人；并发争最后一名只接受一人；每人一张；创建者不可改他人 | 事务/RPC/约束与权限，不仅在 Swift 按钮上判断 |
| 4. 画布实时 | 两设备各改自己的元素均不丢失；越权拒绝；移动不改顺序；旋转照片不平移 | 分元素状态 + 节流预览 + 最终持久化 |
| 5. 中断与截止 | App 杀进程/切后台/断网重连、重复提交、过期上传、手机调时间 | 本地草稿/可见保存状态/幂等/服务端时间；失败不显示已保存 |
| 6. 小范围样本 | 2–9人真机流程、访问控制、素材导出与存储用量 | 基于数据和用户测试决定下一步扩容 |

AI 可执行模型/权限/并发和自动化测试；真机相机、手势舒适度、网络切换、中文字体和导出视觉效果需要用户实际验证。此调研未执行上述测试。

## 免费原型容易遗漏的两件事
1. [Supabase 默认邮件](https://supabase.com/docs/guides/auth/auth-smtp)：仅发送给预授权团队地址，当前默认额度很小，不适合公开注册。真实邮箱验证/重置密码需配置自有 SMTP 服务；其免费额度与后续收费单独评估。内部原型可以用匿名账号及受控测试邮箱，不把关闭验证直接带到正式环境。
2. [匿名登录](https://supabase.com/docs/guides/auth/auth-anonymous)：访客界面不等于数据库完全未认证；用匿名 Auth user 给访客 UID。清除会话/换手机后的作品归属和转正式账号需要定义；匿名登录不自动带来可恢复账户。

## 将来正式上线
不需要先把免费样本迁成另一套数据库；同 provider 升级容量并逐步完善：
- 独立开发/生产项目，版本化 SQL migration/规则与恢复演练。
- 正确的权限、输入校验、限流和匿名滥用保护从样本阶段开始；production 再增加监控、告警及更完整运维。
- 备份数据库与照片对象；[Supabase 数据库备份](https://supabase.com/docs/guides/platform/backups)不等于照片二进制备份；Free 要自行安排导出，付费备份也需验证恢复。
- 文件压缩/缩略图、分页、缓存、失败上传清理、数据保留/删除、容量和出口流量监测。
- 费用随真实流量规划，避免宣称永久免费或无限保存。
- App 内不可越权阻止不了贡献者在允许导出后对外分享；产品现有规则明确允许该行为。

## 需要用户依次决定的事项
1. 当前提交是否必须使用 Firebase？若必须，则课程要求优先。
2. 免费是绝不启用计费，还是允许绑定计费账户但目标零费用？
3. 第一版是否必须在断网后继续编辑？建议样本先在线协作，允许本地草稿，离线写入不承诺成功。
4. 他人必须看见拖动轨迹，还是松手后约一秒同步即可？这决定预览广播工作量和流量。
5. 照片加入期与装饰期时长？仍保留前一轮未决，不擅自确认。
6. 样本预计几人、多少本、保留多久、照片是否接受压缩？用于估算容量。
7. 匿名用户换手机后是否需要找回作品？是否提示绑定邮箱？
