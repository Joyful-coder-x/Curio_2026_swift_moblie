# Curio 仓库盘点 · 2026-12-11

本页按 `main` 盘点 **502 个 Git 跟踪文件**，包括本页。主线为 2.17。本机 Finder 和 Xcode 用户状态单独标记。分类依据为 Xcode target、Swift 调用、原型引用和现行产品决策。本次做静态核对。

## 各项目现在的用途

| 工程或原型 | 状态与入口 |
| --- | --- |
| iPhone App | 主线唯一 Xcode 应用 target。打开 `prototype/round1/cuiro round1/cuiro round1.xcodeproj`。内含联网与本地 Demo 两个启动模式。 |
| Supabase | 当前联网后端。迁移定义表、权限和接口，测试用于开发回归。 |
| 照片优先邀请网页 | `prototype/ui/index.html`，当前浏览器设计原型。 |
| 第一轮网页和居中邀请 | 历史交互原型。第一轮网页版在 `prototype/round1/ui/`，另有 `prototype/ui/past/round1/` 归档副本。 |
| 第一轮 Firebase 实验 | 配置、规则、函数和本地种子工具保留为历史记录。Xcode 中仍留有 Firebase package 记录。 |
| 主题预览及素材 | `docs/design/journal-previews/` 和 `resources/` 保留设计研究与素材来源。Xcode 显式打包 Patrick Hand 及其许可。原生贴纸读取 App 自己的 JSON 和 Asset Catalog。 |

## 状态索引

- **本机工具状态**（5）
- **项目文档与参考**（21）
- **开发检查脚本**（2）
- **参考含旧内容**（8）
- **历史归档**（94）
- **设计与素材参考**（142）
- **原生工程在用**（215）
- **旧依赖残留**（1）
- **当前网页原型**（1）
- **后端维护在用**（13）

README 现行检查点写的是 Supabase、邮箱登录和一小时。更早的段落仍描述 Firebase、12 小时以及设备内存数据。旧测试和设计文档按当时的范围阅读。原生 Asset Catalog 的标记表示资源随当前 target 管理，部分素材用于回退或旧数据渲染，逐项屏幕可达性需要运行验证。历史状态用于理解用途和时效，文件均保留。

## 分支、fork 和版本

| 项目 | 用途和状态 |
| --- | --- |
| [main](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/tree/main) | 当前开发线，2.17；登录连接 Supabase，公开邀请、照片加入和共享画布有历史集成证据。 |
| [week12-peer-testing](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/tree/week12-peer-testing) | `36db22e`，第 12 周同学试用快照，Round 2.9；该快照的联网模式使用匿名会话。 |
| [legacy-inbox-round-2.13](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/tree/legacy-inbox-round-2.13) | `87cbbde`，切换到单一首页前的 Inbox 对照版。 |
| [experiment/bounded-startup-feed](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/tree/experiment/bounded-startup-feed) | `2965e7c`，模拟器和独立本地后端实验。首页先取摘要，Discover 和 Saved 各取最多十条，按需读详情。 |
| [feature/followers](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/tree/feature/followers) | `6c9b976`，2.18 Preview，Build 21801。基于 21704，默认本地演示，新增粉丝、回关、互关、邀请范围和可选天气，待用户测试。 |
| GitHub | 12 月 11 日核对到 5 条分支、0 个标签。12 月 9 日的 fork 查询为空，未重新查询。 |
| Xcode 版本 | Marketing Version 1.0，Build 1。项目检查点见下表。 |

| 检查点 | 用途 |
| --- | --- |
| 1.0 | `f2459eb` 第一轮邀请原型检查点，该提交记录工程配置和对话。 |
| 1.1 | `6f652a0` 加入方形裁图，更新照片提交和界面流程。 |
| 1.2 | `efff578` 仅记录 Finder 和 Xcode 窗口状态。 |
| 1.3 | `88d0738` 仅记录 Xcode 窗口状态。 |
| 2.0 | 原生协作手账。 |
| 2.1 | 手账对象编辑。 |
| 2.2 | 整页绘画与贴纸。 |
| 2.3 | 手写标题与 Patrick Hand 排版。 |
| 2.4 | 记录托管 Supabase 测试迁移。 |
| 2.5 | 扩充贴纸包与图形。 |
| 2.6 | 确定一小时互动窗口和 Supabase 后端。 |
| 2.7 | iPhone 接入 Supabase，覆盖公开邀请、照片加入和画布同步。 |
| 2.8 | 原生照片优先邀请版式、创建者修改标题颜色。 |
| 2.9 | Following 搜索、关注与取消关注。 |
| 2.10 | 邮箱密码登录、编辑昵称与头像。 |
| 2.11 | 界面层级、发布与加入流程细化；随后验证托管资料保存。 |
| 2.12 | 四角缩放保持对角固定。 |
| 2.13 | 照片改回固定中心缩放，装饰保持对角固定；新增创建进度，后续修正贴纸旋转中心和拖放保存。 |
| 2.14 | 用首页和 Ongoing 横排替代 Inbox，Mine 收纳已保存手账。 |
| 2.15 | 打开和返回时检查成员内页和照片完整性，归档封面以创建者为中心。 |
| 2.16 | 取照片主色填充已保存手账封面中的空格。 |
| 2.17 | 九段滚动条，后续加入 Active 首页、逐层移动、测试账号切换、手账日期与倒计时颜色。 |
| 2.18 预览 | 仅见上方 feature/followers 分支。 |

[版本历史](../../VERSION_HISTORY.md)区分产品决定、实现与验证。主线有 21708 安装启动记录，双 iPhone 完整协作验收仍待完成。Xcode 文件中的默认值与安装时指定的构建号分开记录。

## 目录地图

| 目录 | 用途 |
| --- | --- |
| `docs/` | 提案、产品设计、后端计划、读我文档、测试证据、调研和对话。 |
| `prototype/round1/cuiro round1/` | 仍在使用的 Xcode 工程。再下一层同名目录存放 Swift 源码和 app 内置资源。 |
| `prototype/round1/ui/` | 第一轮网页原型和四屏静态图。 |
| `prototype/round1/functions/` 及同级 Firebase 文件 | 第一轮 Firebase 模拟器与接口实验。 |
| `prototype/ui/` | 当前照片优先邀请网页原型；`past/` 保存居中邀请版和第一轮网页副本。 |
| `resources/journal-themes/` | 三套源素材，分别是 Botanical Scrapbook、Daily Notebook、Playful Doodle。 |
| `resources/journal-shared/` | 共用字体、下载记录和第三方许可。 |
| `scripts/journal-themes/` | 主题资源校验与预览生成。 |
| `supabase/` | 当前后端配置、4 个迁移和 5 个测试文件。 |
| `.git/` | 提交、分支和 worktree 等本机 Git 元数据；逐文件清单采用 Git 跟踪范围。 |

## 逐文件索引

按目录列出每个文件的状态与用途。

### `仓库根目录`

- [.DS_Store](../../.DS_Store) · **本机工具状态** · macOS Finder 的目录显示状态。
- [Curio_Final_13.pptx](../../Curio_Final_13.pptx) · **项目文档与参考** · 13 页期末展示稿，含 2.18 预览截图。
- [AGENTS.md](../../AGENTS.md) · **项目文档与参考** · 仓库工作规则和 AI 留档要求。
- [ChatGPT Image Nov 13, 2026, 09_20_49 AM.png](../../ChatGPT%20Image%20Nov%2013%2C%202026%2C%2009_20_49%20AM.png) · **历史归档** · 项目负责人确认的第一版原型图。
- [README.md](../../README.md) · **参考含旧内容** · 项目现状、工作入口与历史背景。
- [SOURCES.md](../../SOURCES.md) · **项目文档与参考** · 素材、参考和每次变更的证据记录。
- [VERSION_HISTORY.md](../../VERSION_HISTORY.md) · **项目文档与参考** · 项目检查点、变更、验证和未完成事项。

### `docs/Chinese`

- [Match_Me_Concept_Proposal_ZH.docx](../../docs/Chinese/Match_Me_Concept_Proposal_ZH.docx) · **历史归档** · 中文原始 Match Me 概念提案。

### `docs/English`

- [Match_Me_Concept_Proposal_EN.docx](../../docs/English/Match_Me_Concept_Proposal_EN.docx) · **历史归档** · 英文原始 Match Me 概念提案。

### `docs/ai-dialogue`

- [Curio_AI_Dialogue.md](../../docs/ai-dialogue/Curio_AI_Dialogue.md) · **项目文档与参考** · 现行用户原话及执行结果总记录。

### `docs/backend`

- [Curio_Supabase_Migration_2026-12-03.md](../../docs/backend/Curio_Supabase_Migration_2026-12-03.md) · **参考含旧内容** · 文档：Curio 迁移到 Supabase。
- [Curio_Supabase_Schema_2026-12-03.md](../../docs/backend/Curio_Supabase_Schema_2026-12-03.md) · **参考含旧内容** · 文档：Curio Supabase v1 — 表结构、查询与权限。
- [Firebase_Backend_Test_Brief.md](../../docs/backend/Firebase_Backend_Test_Brief.md) · **历史归档** · 文档：Curio — Firebase backend feasibility assignment。
- [Publish_and_Follow_Test_Request.md](../../docs/backend/Publish_and_Follow_Test_Request.md) · **历史归档** · 文档：Developer request · Publish and follow a Curio photo invitation。

### `docs/design`

- [Curio_Canvas_Storage_Plain_Language.md](../../docs/design/Curio_Canvas_Storage_Plain_Language.md) · **项目文档与参考** · 文档：Curio canvas storage concepts in plain language。
- [Curio_Collaborative_Journal_Decisions_2026-12-03.md](../../docs/design/Curio_Collaborative_Journal_Decisions_2026-12-03.md) · **参考含旧内容** · 文档：Curio collaborative journal — owner decisions, 2026-12-03。
- [Curio_Design_One_Pagers.md](../../docs/design/Curio_Design_One_Pagers.md) · **历史归档** · 文档：Curio · Thread and journal design。
- [Curio_Journal_Appearance_Configuration_2026-12-03.md](../../docs/design/Curio_Journal_Appearance_Configuration_2026-12-03.md) · **项目文档与参考** · 文档：CURIO 手帐外观配置：主题、排版与背景。
- [Curio_Loose_Leaf_Study.md](../../docs/design/Curio_Loose_Leaf_Study.md) · **历史归档** · 文档：CURIO 活页纸 · 日常线稿视觉试稿。
- [Curio_Ochre_Pencil_Icons.md](../../docs/design/Curio_Ochre_Pencil_Icons.md) · **项目文档与参考** · 文档：Approved ochre pencil icons。
- [Curio_Palette.png](../../docs/design/Curio_Palette.png) · **项目文档与参考** · 项目视觉色板图。
- [Curio_Three_Scrapbook_Style_Candidates_2026-12-03.md](../../docs/design/Curio_Three_Scrapbook_Style_Candidates_2026-12-03.md) · **历史归档** · 文档：CURIO 第一版：三个手帐主题样板。
- [Curio_Typography.md](../../docs/design/Curio_Typography.md) · **项目文档与参考** · 文档：CURIO typography。
- [Curio_Visual_Guide.md](../../docs/design/Curio_Visual_Guide.md) · **项目文档与参考** · 文档：Curio · Color and dimensions。
- [Curio_Visual_Style_Workflow_and_Template.md](../../docs/design/Curio_Visual_Style_Workflow_and_Template.md) · **项目文档与参考** · 文档：CURIO 视觉风格工作流程与模板。
- [JOURNAL_THEME_IMPLEMENTATION.md](../../docs/design/JOURNAL_THEME_IMPLEMENTATION.md) · **参考含旧内容** · 文档：CURIO 手帐主题资源与背景渲染实施规范。

### `docs/design/journal-previews`

- [PREVIEW_PHOTO_SOURCES.md](../../docs/design/journal-previews/PREVIEW_PHOTO_SOURCES.md) · **设计与素材参考** · 预览照片的出处。
- [README.md](../../docs/design/journal-previews/README.md) · **设计与素材参考** · 文档：CURIO journal appearance studies。
- [botanical-scrapbook-assets.png](../../docs/design/journal-previews/botanical-scrapbook-assets.png) · **设计与素材参考** · `botanical-scrapbook-assets` 的主题设计预览图。
- [botanical-scrapbook.png](../../docs/design/journal-previews/botanical-scrapbook.png) · **设计与素材参考** · `botanical-scrapbook` 的主题设计预览图。
- [botanical-sticker-review.png](../../docs/design/journal-previews/botanical-sticker-review.png) · **设计与素材参考** · `botanical-sticker-review` 的主题设计预览图。
- [daily-notebook-assets.png](../../docs/design/journal-previews/daily-notebook-assets.png) · **设计与素材参考** · `daily-notebook-assets` 的主题设计预览图。
- [daily-notebook.png](../../docs/design/journal-previews/daily-notebook.png) · **设计与素材参考** · `daily-notebook` 的主题设计预览图。
- [five-layouts.png](../../docs/design/journal-previews/five-layouts.png) · **设计与素材参考** · `five-layouts` 的主题设计预览图。
- [index.html](../../docs/design/journal-previews/index.html) · **设计与素材参考** · 多种手账主题的网页预览入口。
- [loose-leaf-motion.html](../../docs/design/journal-previews/loose-leaf-motion.html) · **设计与素材参考** · `loose-leaf-motion` 的浏览器设计研究。
- [loose-leaf-motion.png](../../docs/design/journal-previews/loose-leaf-motion.png) · **设计与素材参考** · `loose-leaf-motion` 的主题设计预览图。
- [loose-leaf-study.html](../../docs/design/journal-previews/loose-leaf-study.html) · **设计与素材参考** · `loose-leaf-study` 的浏览器设计研究。
- [loose-leaf-study.png](../../docs/design/journal-previews/loose-leaf-study.png) · **设计与素材参考** · `loose-leaf-study` 的主题设计预览图。
- [playful-doodle-assets.png](../../docs/design/journal-previews/playful-doodle-assets.png) · **设计与素材参考** · `playful-doodle-assets` 的主题设计预览图。
- [playful-doodle.png](../../docs/design/journal-previews/playful-doodle.png) · **设计与素材参考** · `playful-doodle` 的主题设计预览图。
- [three-theme-comparison.png](../../docs/design/journal-previews/three-theme-comparison.png) · **设计与素材参考** · `three-theme-comparison` 的主题设计预览图。
- [validation-results.json](../../docs/design/journal-previews/validation-results.json) · **设计与素材参考** · 视觉主题素材脚本的检查结果。

### `docs/design/journal-previews/fun-isometric`

- [README.md](../../docs/design/journal-previews/fun-isometric/README.md) · **设计与素材参考** · 文档：Fun-isometric smoke test。
- [pen.png](../../docs/design/journal-previews/fun-isometric/pen.png) · **设计与素材参考** · 等距铅笔的静态图片。
- [pen.webm](../../docs/design/journal-previews/fun-isometric/pen.webm) · **设计与素材参考** · 等距铅笔的动画视频。

### `docs/design/journal-previews/photos`

- [coffee.webp](../../docs/design/journal-previews/photos/coffee.webp) · **设计与素材参考** · coffee 场景的主题预览示例照片。
- [park.webp](../../docs/design/journal-previews/photos/park.webp) · **设计与素材参考** · park 场景的主题预览示例照片。

### `docs/plans`

- [Codex_Swift_Journal_iPhone.md](../../docs/plans/Codex_Swift_Journal_iPhone.md) · **历史归档** · 文档：Xcode Codex 工单 · 把 CURIO 多人照片手帐接入 Swift 并部署到 iPhone。
- [Curio_Next_Decisions_Questionnaire.md](../../docs/plans/Curio_Next_Decisions_Questionnaire.md) · **历史归档** · 文档：Curio — style and Firebase decision worksheet。
- [Four_Week_Plan.md](../../docs/plans/Four_Week_Plan.md) · **历史归档** · 文档：Curio — Four-week project plan。

### `docs/process`

- [AI_Project_Workflow.md](../../docs/process/AI_Project_Workflow.md) · **项目文档与参考** · 文档：AI 协作项目工作手册。

### `docs/progress`

- [Curio_Current_Checkpoint_2026-12-02.md](../../docs/progress/Curio_Current_Checkpoint_2026-12-02.md) · **历史归档** · 文档：Curio current checkpoint — 2026-12-02。
- [Curio_Product_Checkpoint_2026-12-03.md](../../docs/progress/Curio_Product_Checkpoint_2026-12-03.md) · **历史归档** · 文档：Curio product and implementation checkpoint — 2026-12-03。
- [Curio_Round_2_Implementation_2026-12-03.md](../../docs/progress/Curio_Round_2_Implementation_2026-12-03.md) · **历史归档** · 文档：Curio Round 2 implementation checkpoint — 2026-12-03。
- [Things_I_Learned_for_Next_Time.md](../../docs/progress/Things_I_Learned_for_Next_Time.md) · **项目文档与参考** · 文档：Things I learned in this project to do next time。
- [Week12_CURIO.md](../../docs/progress/Week12_CURIO.md) · **历史归档** · 文档：Week 12 Progress — CURIO。
- [Curio_Repository_Inventory_2026-12-09.md](./Curio_Repository_Inventory_2026-12-09.md) · **项目文档与参考** · 当前主线逐文件盘点。

### `docs/progress/images`

- [active-deadline-21708.png](../../docs/progress/images/active-deadline-21708.png) · **项目文档与参考** · Active 卡片随时间变色的模拟器对照图。
- [journal-header-21707.png](../../docs/progress/images/journal-header-21707.png) · **项目文档与参考** · 手账问题、日期和剩余时间的界面证据。

### `docs/research`

- [Curio_Coediting_Research_2026-12-03.md](../../docs/research/Curio_Coediting_Research_2026-12-03.md) · **项目文档与参考** · 文档：Curio co-editing research — 2026-12-03。
- [Curio_Firebase_vs_Supabase_2026-12-03.md](../../docs/research/Curio_Firebase_vs_Supabase_2026-12-03.md) · **项目文档与参考** · 文档：CURIO：Firebase 与 Supabase 选型。
- [Curio_Journal_Spread_References.md](../../docs/research/Curio_Journal_Spread_References.md) · **项目文档与参考** · 文档：CURIO · 真实手帐内页参考。
- [Curio_Scrapbook_Asset_Libraries_2026-12-03.md](../../docs/research/Curio_Scrapbook_Asset_Libraries_2026-12-03.md) · **项目文档与参考** · 文档：CURIO 手帐素材库调研。

### `docs/testing`

- [Curio_AI_NonDatabase_Test_List.md](../../docs/testing/Curio_AI_NonDatabase_Test_List.md) · **参考含旧内容** · 文档：Curio — AI and simulator acceptance / stress tests。
- [Curio_Round_2_Journal_Acceptance_2026-12-03.md](../../docs/testing/Curio_Round_2_Journal_Acceptance_2026-12-03.md) · **历史归档** · 文档：Curio Round 2 — collaborative journal acceptance record。
- [Curio_User_iPhone_Test_List.md](../../docs/testing/Curio_User_iPhone_Test_List.md) · **参考含旧内容** · 文档：Curio — owner/user physical iPhone checklist。

### `docs/testing/results/2026-12-02`

- [Curio_AI_Test_Results.md](../../docs/testing/results/2026-12-02/Curio_AI_Test_Results.md) · **历史归档** · 文档：Curio AI test results — 2026-12-02。

### `prototype`

- [.DS_Store](../../prototype/.DS_Store) · **本机工具状态** · macOS Finder 的目录显示状态。

### `prototype/round1`

- [.firebaserc](../../prototype/round1/.firebaserc) · **历史归档** · 历史 Firebase 项目别名。
- [FIREBASE_SETUP.md](../../prototype/round1/FIREBASE_SETUP.md) · **历史归档** · 第一轮 Firebase 配置和测试说明。
- [README.md](../../prototype/round1/README.md) · **历史归档** · 第一轮原型流程、Firebase 合约和历史验收标准。
- [START_HERE.md](../../prototype/round1/START_HERE.md) · **历史归档** · 第一轮四屏原型的起步与验收入口。
- [SWIFTUI_REDESIGN.md](../../prototype/round1/SWIFTUI_REDESIGN.md) · **历史归档** · 第一轮 SwiftUI 改版方案。
- [UI_INVENTORY.md](../../prototype/round1/UI_INVENTORY.md) · **历史归档** · 第一轮页面、状态及设计问题清单。
- [check_model.py](../../prototype/round1/check_model.py) · **历史归档** · 验证第一轮 SQL 模型。
- [firebase.json](../../prototype/round1/firebase.json) · **历史归档** · 历史 Firebase 服务与模拟器配置。
- [firestore.indexes.json](../../prototype/round1/firestore.indexes.json) · **历史归档** · 历史 Firestore 索引定义。
- [firestore.rules](../../prototype/round1/firestore.rules) · **历史归档** · 历史 Firestore 数据访问规则。
- [model.sql](../../prototype/round1/model.sql) · **历史归档** · 历史第一轮领域模型的 SQL 参考。
- [seed_auth.py](../../prototype/round1/seed_auth.py) · **历史归档** · 生成第一轮 Firebase 测试账户。
- [storage.rules](../../prototype/round1/storage.rules) · **历史归档** · 历史 Firebase Storage 访问规则。

### `prototype/round1/cuiro round1`

- [.DS_Store](../../prototype/round1/cuiro%20round1/.DS_Store) · **本机工具状态** · macOS Finder 的目录显示状态。
- [Curio-Info.plist](../../prototype/round1/cuiro%20round1/Curio-Info.plist) · **原生工程在用** · 应用属性配置和权限说明。

### `prototype/round1/cuiro round1/cuiro round1.xcodeproj`

- [project.pbxproj](../../prototype/round1/cuiro%20round1/cuiro%20round1.xcodeproj/project.pbxproj) · **原生工程在用** · Xcode target、构建配置和版本号。

### `prototype/round1/cuiro round1/cuiro round1.xcodeproj/project.xcworkspace`

- [contents.xcworkspacedata](../../prototype/round1/cuiro%20round1/cuiro%20round1.xcodeproj/project.xcworkspace/contents.xcworkspacedata) · **原生工程在用** · Xcode 工作区结构。

### `prototype/round1/cuiro round1/cuiro round1.xcodeproj/project.xcworkspace/xcshareddata/swiftpm`

- [Package.resolved](../../prototype/round1/cuiro%20round1/cuiro%20round1.xcodeproj/project.xcworkspace/xcshareddata/swiftpm/Package.resolved) · **旧依赖残留** · 记录旧 Firebase Swift Package 版本。Xcode 工程还声明该 package，当前应用 target 未声明 package product，Swift 源码通过 CurioCloud 连接 Supabase。

### `prototype/round1/cuiro round1/cuiro round1.xcodeproj/project.xcworkspace/xcuserdata/joyceli.xcuserdatad`

- [UserInterfaceState.xcuserstate](../../prototype/round1/cuiro%20round1/cuiro%20round1.xcodeproj/project.xcworkspace/xcuserdata/joyceli.xcuserdatad/UserInterfaceState.xcuserstate) · **本机工具状态** · Xcode 本机窗口和编辑界面状态。

### `prototype/round1/cuiro round1/cuiro round1.xcodeproj/xcuserdata/joyceli.xcuserdatad/xcschemes`

- [xcschememanagement.plist](../../prototype/round1/cuiro%20round1/cuiro%20round1.xcodeproj/xcuserdata/joyceli.xcuserdatad/xcschemes/xcschememanagement.plist) · **本机工具状态** · Xcode 用户方案管理设置。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/AccentColor.colorset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/AccentColor.colorset/Contents.json) · **原生工程在用** · Xcode 资源目录 `AccentColor.colorset` 的描述和属性。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/AppIcon.appiconset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/AppIcon.appiconset/Contents.json) · **原生工程在用** · Xcode 资源目录 `AppIcon.appiconset` 的描述和属性。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/Contents.json) · **原生工程在用** · Xcode 资源目录 `Assets.xcassets` 的描述和属性。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/Contents.json) · **原生工程在用** · Xcode 资源目录 `JournalStickerPacks` 的描述和属性。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-1286-rainbow-1.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-1286-rainbow-1.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-1286-rainbow-1` 的 Xcode 图片集声明。
- [coco-1286-rainbow-1.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-1286-rainbow-1.imageset/coco-1286-rainbow-1.svg) · **原生工程在用** · `daily-notebook-coco-1286-rainbow-1` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-1371-umbrella-1.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-1371-umbrella-1.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-1371-umbrella-1` 的 Xcode 图片集声明。
- [coco-1371-umbrella-1.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-1371-umbrella-1.imageset/coco-1371-umbrella-1.svg) · **原生工程在用** · `daily-notebook-coco-1371-umbrella-1` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-1485-movie-camera.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-1485-movie-camera.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-1485-movie-camera` 的 Xcode 图片集声明。
- [coco-1485-movie-camera.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-1485-movie-camera.imageset/coco-1485-movie-camera.svg) · **原生工程在用** · `daily-notebook-coco-1485-movie-camera` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-160-sun.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-160-sun.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-160-sun` 的 Xcode 图片集声明。
- [coco-160-sun.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-160-sun.imageset/coco-160-sun.svg) · **原生工程在用** · `daily-notebook-coco-160-sun` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-1873-temperature.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-1873-temperature.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-1873-temperature` 的 Xcode 图片集声明。
- [coco-1873-temperature.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-1873-temperature.imageset/coco-1873-temperature.svg) · **原生工程在用** · `daily-notebook-coco-1873-temperature` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2203-coffee-maker.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2203-coffee-maker.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-2203-coffee-maker` 的 Xcode 图片集声明。
- [coco-2203-coffee-maker.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2203-coffee-maker.imageset/coco-2203-coffee-maker.svg) · **原生工程在用** · `daily-notebook-coco-2203-coffee-maker` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2205-cup-2.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2205-cup-2.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-2205-cup-2` 的 Xcode 图片集声明。
- [coco-2205-cup-2.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2205-cup-2.imageset/coco-2205-cup-2.svg) · **原生工程在用** · `daily-notebook-coco-2205-cup-2` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2532-photo-camera-1.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2532-photo-camera-1.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-2532-photo-camera-1` 的 Xcode 图片集声明。
- [coco-2532-photo-camera-1.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2532-photo-camera-1.imageset/coco-2532-photo-camera-1.svg) · **原生工程在用** · `daily-notebook-coco-2532-photo-camera-1` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2535-polaroid-1.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2535-polaroid-1.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-2535-polaroid-1` 的 Xcode 图片集声明。
- [coco-2535-polaroid-1.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2535-polaroid-1.imageset/coco-2535-polaroid-1.svg) · **原生工程在用** · `daily-notebook-coco-2535-polaroid-1` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2537-picture-1.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2537-picture-1.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-2537-picture-1` 的 Xcode 图片集声明。
- [coco-2537-picture-1.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2537-picture-1.imageset/coco-2537-picture-1.svg) · **原生工程在用** · `daily-notebook-coco-2537-picture-1` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2653-bookmark.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2653-bookmark.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-2653-bookmark` 的 Xcode 图片集声明。
- [coco-2653-bookmark.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2653-bookmark.imageset/coco-2653-bookmark.svg) · **原生工程在用** · `daily-notebook-coco-2653-bookmark` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2654-book-with-bookmark.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2654-book-with-bookmark.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-2654-book-with-bookmark` 的 Xcode 图片集声明。
- [coco-2654-book-with-bookmark.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2654-book-with-bookmark.imageset/coco-2654-book-with-bookmark.svg) · **原生工程在用** · `daily-notebook-coco-2654-book-with-bookmark` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2937-classic-guitar.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2937-classic-guitar.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-2937-classic-guitar` 的 Xcode 图片集声明。
- [coco-2937-classic-guitar.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2937-classic-guitar.imageset/coco-2937-classic-guitar.svg) · **原生工程在用** · `daily-notebook-coco-2937-classic-guitar` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2938-violin.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2938-violin.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-2938-violin` 的 Xcode 图片集声明。
- [coco-2938-violin.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2938-violin.imageset/coco-2938-violin.svg) · **原生工程在用** · `daily-notebook-coco-2938-violin` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2940-maracas.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2940-maracas.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-2940-maracas` 的 Xcode 图片集声明。
- [coco-2940-maracas.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2940-maracas.imageset/coco-2940-maracas.svg) · **原生工程在用** · `daily-notebook-coco-2940-maracas` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2941-harmonica.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2941-harmonica.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-2941-harmonica` 的 Xcode 图片集声明。
- [coco-2941-harmonica.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2941-harmonica.imageset/coco-2941-harmonica.svg) · **原生工程在用** · `daily-notebook-coco-2941-harmonica` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2943-flute-1.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2943-flute-1.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-2943-flute-1` 的 Xcode 图片集声明。
- [coco-2943-flute-1.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2943-flute-1.imageset/coco-2943-flute-1.svg) · **原生工程在用** · `daily-notebook-coco-2943-flute-1` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2945-harp.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2945-harp.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-2945-harp` 的 Xcode 图片集声明。
- [coco-2945-harp.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2945-harp.imageset/coco-2945-harp.svg) · **原生工程在用** · `daily-notebook-coco-2945-harp` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2985-cello.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2985-cello.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-2985-cello` 的 Xcode 图片集声明。
- [coco-2985-cello.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2985-cello.imageset/coco-2985-cello.svg) · **原生工程在用** · `daily-notebook-coco-2985-cello` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2986-double-bass.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2986-double-bass.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-2986-double-bass` 的 Xcode 图片集声明。
- [coco-2986-double-bass.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2986-double-bass.imageset/coco-2986-double-bass.svg) · **原生工程在用** · `daily-notebook-coco-2986-double-bass` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2987-accordion.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2987-accordion.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-2987-accordion` 的 Xcode 图片集声明。
- [coco-2987-accordion.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2987-accordion.imageset/coco-2987-accordion.svg) · **原生工程在用** · `daily-notebook-coco-2987-accordion` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2992-rain-puddle.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2992-rain-puddle.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-2992-rain-puddle` 的 Xcode 图片集声明。
- [coco-2992-rain-puddle.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2992-rain-puddle.imageset/coco-2992-rain-puddle.svg) · **原生工程在用** · `daily-notebook-coco-2992-rain-puddle` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2996-snowflake.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2996-snowflake.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-2996-snowflake` 的 Xcode 图片集声明。
- [coco-2996-snowflake.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-2996-snowflake.imageset/coco-2996-snowflake.svg) · **原生工程在用** · `daily-notebook-coco-2996-snowflake` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3184-cassette.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3184-cassette.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-3184-cassette` 的 Xcode 图片集声明。
- [coco-3184-cassette.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3184-cassette.imageset/coco-3184-cassette.svg) · **原生工程在用** · `daily-notebook-coco-3184-cassette` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3249-water-lily-2.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3249-water-lily-2.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-3249-water-lily-2` 的 Xcode 图片集声明。
- [coco-3249-water-lily-2.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3249-water-lily-2.imageset/coco-3249-water-lily-2.svg) · **原生工程在用** · `daily-notebook-coco-3249-water-lily-2` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3250-water-lily-3.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3250-water-lily-3.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-3250-water-lily-3` 的 Xcode 图片集声明。
- [coco-3250-water-lily-3.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3250-water-lily-3.imageset/coco-3250-water-lily-3.svg) · **原生工程在用** · `daily-notebook-coco-3250-water-lily-3` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3284-vinyl-record-1.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3284-vinyl-record-1.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-3284-vinyl-record-1` 的 Xcode 图片集声明。
- [coco-3284-vinyl-record-1.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3284-vinyl-record-1.imageset/coco-3284-vinyl-record-1.svg) · **原生工程在用** · `daily-notebook-coco-3284-vinyl-record-1` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3285-vinyl-record-2.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3285-vinyl-record-2.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-3285-vinyl-record-2` 的 Xcode 图片集声明。
- [coco-3285-vinyl-record-2.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3285-vinyl-record-2.imageset/coco-3285-vinyl-record-2.svg) · **原生工程在用** · `daily-notebook-coco-3285-vinyl-record-2` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3303-corn-cakes.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3303-corn-cakes.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-3303-corn-cakes` 的 Xcode 图片集声明。
- [coco-3303-corn-cakes.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3303-corn-cakes.imageset/coco-3303-corn-cakes.svg) · **原生工程在用** · `daily-notebook-coco-3303-corn-cakes` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3306-hazelnuts.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3306-hazelnuts.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-3306-hazelnuts` 的 Xcode 图片集声明。
- [coco-3306-hazelnuts.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3306-hazelnuts.imageset/coco-3306-hazelnuts.svg) · **原生工程在用** · `daily-notebook-coco-3306-hazelnuts` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3307-peanut-1.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3307-peanut-1.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-3307-peanut-1` 的 Xcode 图片集声明。
- [coco-3307-peanut-1.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3307-peanut-1.imageset/coco-3307-peanut-1.svg) · **原生工程在用** · `daily-notebook-coco-3307-peanut-1` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3311-oat-grains.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3311-oat-grains.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-3311-oat-grains` 的 Xcode 图片集声明。
- [coco-3311-oat-grains.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3311-oat-grains.imageset/coco-3311-oat-grains.svg) · **原生工程在用** · `daily-notebook-coco-3311-oat-grains` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3336-fruits-7.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3336-fruits-7.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-3336-fruits-7` 的 Xcode 图片集声明。
- [coco-3336-fruits-7.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3336-fruits-7.imageset/coco-3336-fruits-7.svg) · **原生工程在用** · `daily-notebook-coco-3336-fruits-7` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3378-grains-of-rice-1.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3378-grains-of-rice-1.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-3378-grains-of-rice-1` 的 Xcode 图片集声明。
- [coco-3378-grains-of-rice-1.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3378-grains-of-rice-1.imageset/coco-3378-grains-of-rice-1.svg) · **原生工程在用** · `daily-notebook-coco-3378-grains-of-rice-1` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3437-juice-extractor-1.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3437-juice-extractor-1.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-3437-juice-extractor-1` 的 Xcode 图片集声明。
- [coco-3437-juice-extractor-1.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3437-juice-extractor-1.imageset/coco-3437-juice-extractor-1.svg) · **原生工程在用** · `daily-notebook-coco-3437-juice-extractor-1` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3440-lemon-juice.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3440-lemon-juice.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-3440-lemon-juice` 的 Xcode 图片集声明。
- [coco-3440-lemon-juice.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-3440-lemon-juice.imageset/coco-3440-lemon-juice.svg) · **原生工程在用** · `daily-notebook-coco-3440-lemon-juice` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-573-wind.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-573-wind.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-573-wind` 的 Xcode 图片集声明。
- [coco-573-wind.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-573-wind.imageset/coco-573-wind.svg) · **原生工程在用** · `daily-notebook-coco-573-wind` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-731-rain-2.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-731-rain-2.imageset/Contents.json) · **原生工程在用** · `daily-notebook-coco-731-rain-2` 的 Xcode 图片集声明。
- [coco-731-rain-2.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/daily-notebook-coco-731-rain-2.imageset/coco-731-rain-2.svg) · **原生工程在用** · `daily-notebook-coco-731-rain-2` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-ballet.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-ballet.imageset/Contents.json) · **原生工程在用** · `playful-doodle-ballet` 的 Xcode 图片集声明。
- [ballet.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-ballet.imageset/ballet.svg) · **原生工程在用** · `playful-doodle-ballet` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-chilling.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-chilling.imageset/Contents.json) · **原生工程在用** · `playful-doodle-chilling` 的 Xcode 图片集声明。
- [chilling.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-chilling.imageset/chilling.svg) · **原生工程在用** · `playful-doodle-chilling` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-clumsy.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-clumsy.imageset/Contents.json) · **原生工程在用** · `playful-doodle-clumsy` 的 Xcode 图片集声明。
- [clumsy.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-clumsy.imageset/clumsy.svg) · **原生工程在用** · `playful-doodle-clumsy` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-coffee.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-coffee.imageset/Contents.json) · **原生工程在用** · `playful-doodle-coffee` 的 Xcode 图片集声明。
- [coffee.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-coffee.imageset/coffee.svg) · **原生工程在用** · `playful-doodle-coffee` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-dancing.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-dancing.imageset/Contents.json) · **原生工程在用** · `playful-doodle-dancing` 的 Xcode 图片集声明。
- [dancing.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-dancing.imageset/dancing.svg) · **原生工程在用** · `playful-doodle-dancing` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-dog-jump.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-dog-jump.imageset/Contents.json) · **原生工程在用** · `playful-doodle-dog-jump` 的 Xcode 图片集声明。
- [dog-jump.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-dog-jump.imageset/dog-jump.svg) · **原生工程在用** · `playful-doodle-dog-jump` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-doggie.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-doggie.imageset/Contents.json) · **原生工程在用** · `playful-doodle-doggie` 的 Xcode 图片集声明。
- [Doggie.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-doggie.imageset/Doggie.svg) · **原生工程在用** · `playful-doodle-doggie` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-float.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-float.imageset/Contents.json) · **原生工程在用** · `playful-doodle-float` 的 Xcode 图片集声明。
- [float.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-float.imageset/float.svg) · **原生工程在用** · `playful-doodle-float` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-groovy.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-groovy.imageset/Contents.json) · **原生工程在用** · `playful-doodle-groovy` 的 Xcode 图片集声明。
- [groovy.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-groovy.imageset/groovy.svg) · **原生工程在用** · `playful-doodle-groovy` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-ice-cream.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-ice-cream.imageset/Contents.json) · **原生工程在用** · `playful-doodle-ice-cream` 的 Xcode 图片集声明。
- [ice-cream.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-ice-cream.imageset/ice-cream.svg) · **原生工程在用** · `playful-doodle-ice-cream` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-jumping.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-jumping.imageset/Contents.json) · **原生工程在用** · `playful-doodle-jumping` 的 Xcode 图片集声明。
- [jumping.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-jumping.imageset/jumping.svg) · **原生工程在用** · `playful-doodle-jumping` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-laying.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-laying.imageset/Contents.json) · **原生工程在用** · `playful-doodle-laying` 的 Xcode 图片集声明。
- [laying.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-laying.imageset/laying.svg) · **原生工程在用** · `playful-doodle-laying` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-levitate.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-levitate.imageset/Contents.json) · **原生工程在用** · `playful-doodle-levitate` 的 Xcode 图片集声明。
- [levitate.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-levitate.imageset/levitate.svg) · **原生工程在用** · `playful-doodle-levitate` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-loving.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-loving.imageset/Contents.json) · **原生工程在用** · `playful-doodle-loving` 的 Xcode 图片集声明。
- [loving.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-loving.imageset/loving.svg) · **原生工程在用** · `playful-doodle-loving` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-meditating.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-meditating.imageset/Contents.json) · **原生工程在用** · `playful-doodle-meditating` 的 Xcode 图片集声明。
- [meditating.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-meditating.imageset/meditating.svg) · **原生工程在用** · `playful-doodle-meditating` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-moshing.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-moshing.imageset/Contents.json) · **原生工程在用** · `playful-doodle-moshing` 的 Xcode 图片集声明。
- [moshing.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-moshing.imageset/moshing.svg) · **原生工程在用** · `playful-doodle-moshing` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-petting.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-petting.imageset/Contents.json) · **原生工程在用** · `playful-doodle-petting` 的 Xcode 图片集声明。
- [petting.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-petting.imageset/petting.svg) · **原生工程在用** · `playful-doodle-petting` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-plant.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-plant.imageset/Contents.json) · **原生工程在用** · `playful-doodle-plant` 的 Xcode 图片集声明。
- [plant.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-plant.imageset/plant.svg) · **原生工程在用** · `playful-doodle-plant` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-reading-side.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-reading-side.imageset/Contents.json) · **原生工程在用** · `playful-doodle-reading-side` 的 Xcode 图片集声明。
- [reading-side.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-reading-side.imageset/reading-side.svg) · **原生工程在用** · `playful-doodle-reading-side` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-reading.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-reading.imageset/Contents.json) · **原生工程在用** · `playful-doodle-reading` 的 Xcode 图片集声明。
- [reading.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-reading.imageset/reading.svg) · **原生工程在用** · `playful-doodle-reading` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-roller-skating.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-roller-skating.imageset/Contents.json) · **原生工程在用** · `playful-doodle-roller-skating` 的 Xcode 图片集声明。
- [roller-skating.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-roller-skating.imageset/roller-skating.svg) · **原生工程在用** · `playful-doodle-roller-skating` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-rolling.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-rolling.imageset/Contents.json) · **原生工程在用** · `playful-doodle-rolling` 的 Xcode 图片集声明。
- [rolling.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-rolling.imageset/rolling.svg) · **原生工程在用** · `playful-doodle-rolling` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-running.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-running.imageset/Contents.json) · **原生工程在用** · `playful-doodle-running` 的 Xcode 图片集声明。
- [running.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-running.imageset/running.svg) · **原生工程在用** · `playful-doodle-running` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-selfie.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-selfie.imageset/Contents.json) · **原生工程在用** · `playful-doodle-selfie` 的 Xcode 图片集声明。
- [selfie.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-selfie.imageset/selfie.svg) · **原生工程在用** · `playful-doodle-selfie` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-sitting-reading.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-sitting-reading.imageset/Contents.json) · **原生工程在用** · `playful-doodle-sitting-reading` 的 Xcode 图片集声明。
- [sitting-reading.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-sitting-reading.imageset/sitting-reading.svg) · **原生工程在用** · `playful-doodle-sitting-reading` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-sitting.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-sitting.imageset/Contents.json) · **原生工程在用** · `playful-doodle-sitting` 的 Xcode 图片集声明。
- [sitting.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-sitting.imageset/sitting.svg) · **原生工程在用** · `playful-doodle-sitting` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-sleek.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-sleek.imageset/Contents.json) · **原生工程在用** · `playful-doodle-sleek` 的 Xcode 图片集声明。
- [sleek.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-sleek.imageset/sleek.svg) · **原生工程在用** · `playful-doodle-sleek` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-sprinting.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-sprinting.imageset/Contents.json) · **原生工程在用** · `playful-doodle-sprinting` 的 Xcode 图片集声明。
- [sprinting.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-sprinting.imageset/sprinting.svg) · **原生工程在用** · `playful-doodle-sprinting` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-strolling.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-strolling.imageset/Contents.json) · **原生工程在用** · `playful-doodle-strolling` 的 Xcode 图片集声明。
- [strolling.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-strolling.imageset/strolling.svg) · **原生工程在用** · `playful-doodle-strolling` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-swinging.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-swinging.imageset/Contents.json) · **原生工程在用** · `playful-doodle-swinging` 的 Xcode 图片集声明。
- [swinging.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-swinging.imageset/swinging.svg) · **原生工程在用** · `playful-doodle-swinging` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/JournalStickerPacks/playful-doodle-unboxing.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-unboxing.imageset/Contents.json) · **原生工程在用** · `playful-doodle-unboxing` 的 Xcode 图片集声明。
- [unboxing.svg](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/JournalStickerPacks/playful-doodle-unboxing.imageset/unboxing.svg) · **原生工程在用** · `playful-doodle-unboxing` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/OchrePencil`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/OchrePencil/Contents.json) · **原生工程在用** · Xcode 资源目录 `OchrePencil` 的描述和属性。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/OchrePencil/CurioPencilCreateNew.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/OchrePencil/CurioPencilCreateNew.imageset/Contents.json) · **原生工程在用** · `CurioPencilCreateNew` 的 Xcode 图片集声明。
- [CreateNew.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/OchrePencil/CurioPencilCreateNew.imageset/CreateNew.png) · **原生工程在用** · `CurioPencilCreateNew` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/OchrePencil/CurioPencilDraw.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/OchrePencil/CurioPencilDraw.imageset/Contents.json) · **原生工程在用** · `CurioPencilDraw` 的 Xcode 图片集声明。
- [Draw.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/OchrePencil/CurioPencilDraw.imageset/Draw.png) · **原生工程在用** · `CurioPencilDraw` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/OchrePencil/CurioPencilHome.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/OchrePencil/CurioPencilHome.imageset/Contents.json) · **原生工程在用** · `CurioPencilHome` 的 Xcode 图片集声明。
- [Home.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/OchrePencil/CurioPencilHome.imageset/Home.png) · **原生工程在用** · `CurioPencilHome` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/OchrePencil/CurioPencilInbox.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/OchrePencil/CurioPencilInbox.imageset/Contents.json) · **原生工程在用** · `CurioPencilInbox` 的 Xcode 图片集声明。
- [Inbox.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/OchrePencil/CurioPencilInbox.imageset/Inbox.png) · **原生工程在用** · `CurioPencilInbox` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/OchrePencil/CurioPencilInsert.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/OchrePencil/CurioPencilInsert.imageset/Contents.json) · **原生工程在用** · `CurioPencilInsert` 的 Xcode 图片集声明。
- [Insert.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/OchrePencil/CurioPencilInsert.imageset/Insert.png) · **原生工程在用** · `CurioPencilInsert` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/OchrePencil/CurioPencilMine.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/OchrePencil/CurioPencilMine.imageset/Contents.json) · **原生工程在用** · `CurioPencilMine` 的 Xcode 图片集声明。
- [Mine.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/OchrePencil/CurioPencilMine.imageset/Mine.png) · **原生工程在用** · `CurioPencilMine` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/OchrePencil/CurioPencilSelect.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/OchrePencil/CurioPencilSelect.imageset/Contents.json) · **原生工程在用** · `CurioPencilSelect` 的 Xcode 图片集声明。
- [Select.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/OchrePencil/CurioPencilSelect.imageset/Select.png) · **原生工程在用** · `CurioPencilSelect` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/OchrePencil/CurioPencilSettings.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/OchrePencil/CurioPencilSettings.imageset/Contents.json) · **原生工程在用** · `CurioPencilSettings` 的 Xcode 图片集声明。
- [Settings.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/OchrePencil/CurioPencilSettings.imageset/Settings.png) · **原生工程在用** · `CurioPencilSettings` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/PencilTitles`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/PencilTitles/Contents.json) · **原生工程在用** · Xcode 资源目录 `PencilTitles` 的描述和属性。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/PencilTitles/CurioTitleDiscover.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/PencilTitles/CurioTitleDiscover.imageset/Contents.json) · **原生工程在用** · `CurioTitleDiscover` 的 Xcode 图片集声明。
- [Discover.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/PencilTitles/CurioTitleDiscover.imageset/Discover.png) · **原生工程在用** · `CurioTitleDiscover` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/PencilTitles/CurioTitleHome.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/PencilTitles/CurioTitleHome.imageset/Contents.json) · **原生工程在用** · `CurioTitleHome` 的 Xcode 图片集声明。
- [Home.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/PencilTitles/CurioTitleHome.imageset/Home.png) · **原生工程在用** · `CurioTitleHome` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/PencilTitles/CurioTitleInbox.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/PencilTitles/CurioTitleInbox.imageset/Contents.json) · **原生工程在用** · `CurioTitleInbox` 的 Xcode 图片集声明。
- [Inbox.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/PencilTitles/CurioTitleInbox.imageset/Inbox.png) · **原生工程在用** · `CurioTitleInbox` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/PencilTitles/CurioTitleMine.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/PencilTitles/CurioTitleMine.imageset/Contents.json) · **原生工程在用** · `CurioTitleMine` 的 Xcode 图片集声明。
- [Mine.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/PencilTitles/CurioTitleMine.imageset/Mine.png) · **原生工程在用** · `CurioTitleMine` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/plant-commons-125350637.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-commons-125350637.imageset/Contents.json) · **原生工程在用** · `plant-commons-125350637` 的 Xcode 图片集声明。
- [sticker.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-commons-125350637.imageset/sticker.png) · **原生工程在用** · `plant-commons-125350637` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/plant-commons-125357782.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-commons-125357782.imageset/Contents.json) · **原生工程在用** · `plant-commons-125357782` 的 Xcode 图片集声明。
- [sticker.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-commons-125357782.imageset/sticker.png) · **原生工程在用** · `plant-commons-125357782` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/plant-commons-125619694.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-commons-125619694.imageset/Contents.json) · **原生工程在用** · `plant-commons-125619694` 的 Xcode 图片集声明。
- [sticker.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-commons-125619694.imageset/sticker.png) · **原生工程在用** · `plant-commons-125619694` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/plant-commons-125966425.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-commons-125966425.imageset/Contents.json) · **原生工程在用** · `plant-commons-125966425` 的 Xcode 图片集声明。
- [sticker.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-commons-125966425.imageset/sticker.png) · **原生工程在用** · `plant-commons-125966425` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/plant-commons-125982129.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-commons-125982129.imageset/Contents.json) · **原生工程在用** · `plant-commons-125982129` 的 Xcode 图片集声明。
- [sticker.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-commons-125982129.imageset/sticker.png) · **原生工程在用** · `plant-commons-125982129` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/plant-commons-126246930.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-commons-126246930.imageset/Contents.json) · **原生工程在用** · `plant-commons-126246930` 的 Xcode 图片集声明。
- [sticker.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-commons-126246930.imageset/sticker.png) · **原生工程在用** · `plant-commons-126246930` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/plant-commons-126479770.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-commons-126479770.imageset/Contents.json) · **原生工程在用** · `plant-commons-126479770` 的 Xcode 图片集声明。
- [sticker.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-commons-126479770.imageset/sticker.png) · **原生工程在用** · `plant-commons-126479770` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/plant-commons-126503261.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-commons-126503261.imageset/Contents.json) · **原生工程在用** · `plant-commons-126503261` 的 Xcode 图片集声明。
- [sticker.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-commons-126503261.imageset/sticker.png) · **原生工程在用** · `plant-commons-126503261` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/plant-commons-131287479.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-commons-131287479.imageset/Contents.json) · **原生工程在用** · `plant-commons-131287479` 的 Xcode 图片集声明。
- [sticker.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-commons-131287479.imageset/sticker.png) · **原生工程在用** · `plant-commons-131287479` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/plant-commons-131882094.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-commons-131882094.imageset/Contents.json) · **原生工程在用** · `plant-commons-131882094` 的 Xcode 图片集声明。
- [sticker.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-commons-131882094.imageset/sticker.png) · **原生工程在用** · `plant-commons-131882094` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/plant-didelta.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-didelta.imageset/Contents.json) · **原生工程在用** · `plant-didelta` 的 Xcode 图片集声明。
- [sticker.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-didelta.imageset/sticker.png) · **原生工程在用** · `plant-didelta` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1/Assets.xcassets/plant-spanish-jasmine.imageset`

- [Contents.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-spanish-jasmine.imageset/Contents.json) · **原生工程在用** · `plant-spanish-jasmine` 的 Xcode 图片集声明。
- [sticker.png](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/plant-spanish-jasmine.imageset/sticker.png) · **原生工程在用** · `plant-spanish-jasmine` 的原生 App 图像资源。

### `prototype/round1/cuiro round1/cuiro round1`

- [ContentView.swift](../../prototype/round1/cuiro%20round1/cuiro%20round1/ContentView.swift) · **原生工程在用** · Stay Curious 首页、Active、Discover、Following、Mine 和 Debug 测试账号入口。
- [CurioAccountViews.swift](../../prototype/round1/cuiro%20round1/cuiro%20round1/CurioAccountViews.swift) · **原生工程在用** · 登录、注册、账号资料相关界面。
- [CurioCloud.swift](../../prototype/round1/cuiro%20round1/cuiro%20round1/CurioCloud.swift) · **原生工程在用** · Supabase 会话、网络请求和共享数据接口。
- [CurioStore.swift](../../prototype/round1/cuiro%20round1/cuiro%20round1/CurioStore.swift) · **原生工程在用** · 状态与数据模型、本地存储、云端操作和更新协调。
- [CurioTypography.swift](../../prototype/round1/cuiro%20round1/cuiro%20round1/CurioTypography.swift) · **原生工程在用** · 字体配置、手写标题和排版组件。
- [JournalAppearanceViews.swift](../../prototype/round1/cuiro%20round1/cuiro%20round1/JournalAppearanceViews.swift) · **原生工程在用** · 纸张、图案和日记视觉设置界面。
- [JournalArt.swift](../../prototype/round1/cuiro%20round1/cuiro%20round1/JournalArt.swift) · **原生工程在用** · 邀请与手账画布、九段滚动条、元素手势及逐层移动。
- [JournalStickerPacks.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/JournalStickerPacks.json) · **原生工程在用** · 主题贴纸包索引。
- [JournalTheme.swift](../../prototype/round1/cuiro%20round1/cuiro%20round1/JournalTheme.swift) · **原生工程在用** · 主题数据模型、配置解析及外观规则。
- [JournalThemes.json](../../prototype/round1/cuiro%20round1/cuiro%20round1/JournalThemes.json) · **原生工程在用** · 原生手账主题配置。
- [JournalView.swift](../../prototype/round1/cuiro%20round1/cuiro%20round1/JournalView.swift) · **原生工程在用** · 手账页面、已保存封面和贡献者列表。
- [PhotoCapture.swift](../../prototype/round1/cuiro%20round1/cuiro%20round1/PhotoCapture.swift) · **原生工程在用** · 原生相机拍照桥接。
- [PolaroidComponents.swift](../../prototype/round1/cuiro%20round1/cuiro%20round1/PolaroidComponents.swift) · **原生工程在用** · 拍立得框、缩略图和照片拼贴组件。
- [SquareCropView.swift](../../prototype/round1/cuiro%20round1/cuiro%20round1/SquareCropView.swift) · **原生工程在用** · 方形照片裁切和确认。
- [ThreadViews.swift](../../prototype/round1/cuiro%20round1/cuiro%20round1/ThreadViews.swift) · **原生工程在用** · 发布与加入表单、打开等待状态及早期对话组件。
- [cuiro_round1App.swift](../../prototype/round1/cuiro%20round1/cuiro%20round1/cuiro_round1App.swift) · **原生工程在用** · SwiftUI 应用入口与启动配置。

### `prototype/round1/cuiro round1/cuiro round1/zh-Hans.lproj`

- [Localizable.strings](../../prototype/round1/cuiro%20round1/cuiro%20round1/zh-Hans.lproj/Localizable.strings) · **原生工程在用** · 简体中文本地化字符串。

### `prototype/round1/cuiro round1/cuiro round1/zh-Hant.lproj`

- [Localizable.strings](../../prototype/round1/cuiro%20round1/cuiro%20round1/zh-Hant.lproj/Localizable.strings) · **原生工程在用** · 繁体中文本地化字符串。

### `prototype/round1/cuiro round1/docs/ai-dialogue`

- [Curio_AI_Dialogue.md](../../prototype/round1/cuiro%20round1/docs/ai-dialogue/Curio_AI_Dialogue.md) · **历史归档** · 文档：Curio AI Dialogue。
- [Curio_Progress_Dialogue.md](../../prototype/round1/cuiro%20round1/docs/ai-dialogue/Curio_Progress_Dialogue.md) · **历史归档** · 文档：Curio Round 1 — Progress Dialogue。

### `prototype/round1/cuiro round1/docs/progress`

- [Curio_UI_Flow_Audit_2026-11-19.md](../../prototype/round1/cuiro%20round1/docs/progress/Curio_UI_Flow_Audit_2026-11-19.md) · **历史归档** · 文档：Curio current UI flow audit — November 19, 2026。

### `prototype/round1/cuiro round1/docs/progress/screenshots`

- [2026-11-19-after-submit-guard.png](../../prototype/round1/cuiro%20round1/docs/progress/screenshots/2026-11-19-after-submit-guard.png) · **历史归档** · 历史交互检查截图，记录 `after-submit-guard` 场景。
- [2026-11-19-before-submit-guard.png](../../prototype/round1/cuiro%20round1/docs/progress/screenshots/2026-11-19-before-submit-guard.png) · **历史归档** · 历史交互检查截图，记录 `before-submit-guard` 场景。
- [2026-11-19-discover-following.png](../../prototype/round1/cuiro%20round1/docs/progress/screenshots/2026-11-19-discover-following.png) · **历史归档** · 历史交互检查截图，记录 `discover-following` 场景。
- [2026-11-19-discover-random.png](../../prototype/round1/cuiro%20round1/docs/progress/screenshots/2026-11-19-discover-random.png) · **历史归档** · 历史交互检查截图，记录 `discover-random` 场景。
- [2026-11-19-inbox-center-divider-bug.png](../../prototype/round1/cuiro%20round1/docs/progress/screenshots/2026-11-19-inbox-center-divider-bug.png) · **历史归档** · 历史交互检查截图，记录 `inbox-center-divider-bug` 场景。
- [2026-11-19-inbox-placeholder-collage.png](../../prototype/round1/cuiro%20round1/docs/progress/screenshots/2026-11-19-inbox-placeholder-collage.png) · **历史归档** · 历史交互检查截图，记录 `inbox-placeholder-collage` 场景。
- [2026-11-19-jun-saved-dark-plum.png](../../prototype/round1/cuiro%20round1/docs/progress/screenshots/2026-11-19-jun-saved-dark-plum.png) · **历史归档** · 历史交互检查截图，记录 `jun-saved-dark-plum` 场景。
- [2026-11-19-jun-saved-only.png](../../prototype/round1/cuiro%20round1/docs/progress/screenshots/2026-11-19-jun-saved-only.png) · **历史归档** · 历史交互检查截图，记录 `jun-saved-only` 场景。
- [2026-11-19-maya-created-only.png](../../prototype/round1/cuiro%20round1/docs/progress/screenshots/2026-11-19-maya-created-only.png) · **历史归档** · 历史交互检查截图，记录 `maya-created-only` 场景。
- [2026-11-19-mine-following-count.png](../../prototype/round1/cuiro%20round1/docs/progress/screenshots/2026-11-19-mine-following-count.png) · **历史归档** · 历史交互检查截图，记录 `mine-following-count` 场景。
- [2026-11-19-mine-following-sheet.png](../../prototype/round1/cuiro%20round1/docs/progress/screenshots/2026-11-19-mine-following-sheet.png) · **历史归档** · 历史交互检查截图，记录 `mine-following-sheet` 场景。
- [2026-11-19-rea-join-test-mine.png](../../prototype/round1/cuiro%20round1/docs/progress/screenshots/2026-11-19-rea-join-test-mine.png) · **历史归档** · 历史交互检查截图，记录 `rea-join-test-mine` 场景。
- [2026-11-19-rea-joined-only.png](../../prototype/round1/cuiro%20round1/docs/progress/screenshots/2026-11-19-rea-joined-only.png) · **历史归档** · 历史交互检查截图，记录 `rea-joined-only` 场景。
- [2026-11-19-rea-retained-history-pass.png](../../prototype/round1/cuiro%20round1/docs/progress/screenshots/2026-11-19-rea-retained-history-pass.png) · **历史归档** · 历史交互检查截图，记录 `rea-retained-history-pass` 场景。
- [2026-11-19-retained-history-failed-stale-build.png](../../prototype/round1/cuiro%20round1/docs/progress/screenshots/2026-11-19-retained-history-failed-stale-build.png) · **历史归档** · 历史交互检查截图，记录 `retained-history-failed-stale-build` 场景。
- [2026-11-19-settings-test-roles.png](../../prototype/round1/cuiro%20round1/docs/progress/screenshots/2026-11-19-settings-test-roles.png) · **历史归档** · 历史交互检查截图，记录 `settings-test-roles` 场景。
- [2026-12-01-after-square-crop-save.png](../../prototype/round1/cuiro%20round1/docs/progress/screenshots/2026-12-01-after-square-crop-save.png) · **历史归档** · 历史交互检查截图，记录 `after-square-crop-save` 场景。
- [2026-12-01-before-square-crop-save.png](../../prototype/round1/cuiro%20round1/docs/progress/screenshots/2026-12-01-before-square-crop-save.png) · **历史归档** · 历史交互检查截图，记录 `before-square-crop-save` 场景。

### `prototype/round1/functions`

- [index.js](../../prototype/round1/functions/index.js) · **历史归档** · 第一轮 Firebase callable functions 的实现入口。
- [package.json](../../prototype/round1/functions/package.json) · **历史归档** · 第一轮 Firebase functions 的 Node 配置和依赖。

### `prototype/round1/ui`

- [Discover.jpg](../../prototype/round1/ui/Discover.jpg) · **历史归档** · `Discover` 页面或组合视图的静态设计稿。
- [Four_Screens.jpg](../../prototype/round1/ui/Four_Screens.jpg) · **历史归档** · `Four_Screens` 页面或组合视图的静态设计稿。
- [Home_and_Mine.html](../../prototype/round1/ui/Home_and_Mine.html) · **历史归档** · Home 和 Mine 的网页设计板。
- [Home_and_Mine.jpg](../../prototype/round1/ui/Home_and_Mine.jpg) · **历史归档** · `Home_and_Mine` 页面或组合视图的静态设计稿。
- [Inbox.jpg](../../prototype/round1/ui/Inbox.jpg) · **历史归档** · `Inbox` 页面或组合视图的静态设计稿。
- [Thread_Surfaces.html](../../prototype/round1/ui/Thread_Surfaces.html) · **历史归档** · 邀请及日记相关界面的网页设计板。
- [Thread_Surfaces.jpg](../../prototype/round1/ui/Thread_Surfaces.jpg) · **历史归档** · `Thread_Surfaces` 页面或组合视图的静态设计稿。
- [Unified_UI.jpg](../../prototype/round1/ui/Unified_UI.jpg) · **历史归档** · `Unified_UI` 页面或组合视图的静态设计稿。
- [app.js](../../prototype/round1/ui/app.js) · **历史归档** · 第一轮网页原型交互逻辑。
- [index.html](../../prototype/round1/ui/index.html) · **历史归档** · 第一轮四屏网页原型入口。
- [style.css](../../prototype/round1/ui/style.css) · **历史归档** · 第一轮网页原型样式。

### `prototype/round1/ui/assets`

- [1.jpg](../../prototype/round1/ui/assets/1.jpg) · **历史归档** · 网页原型的第 1 张示例照片。
- [2.jpg](../../prototype/round1/ui/assets/2.jpg) · **历史归档** · 网页原型的第 2 张示例照片。
- [3.jpg](../../prototype/round1/ui/assets/3.jpg) · **历史归档** · 网页原型的第 3 张示例照片。
- [4.jpg](../../prototype/round1/ui/assets/4.jpg) · **历史归档** · 网页原型的第 4 张示例照片。
- [5.jpg](../../prototype/round1/ui/assets/5.jpg) · **历史归档** · 网页原型的第 5 张示例照片。
- [6.jpg](../../prototype/round1/ui/assets/6.jpg) · **历史归档** · 网页原型的第 6 张示例照片。
- [7.jpg](../../prototype/round1/ui/assets/7.jpg) · **历史归档** · 网页原型的第 7 张示例照片。
- [8.jpg](../../prototype/round1/ui/assets/8.jpg) · **历史归档** · 网页原型的第 8 张示例照片。
- [9.jpg](../../prototype/round1/ui/assets/9.jpg) · **历史归档** · 网页原型的第 9 张示例照片。

### `prototype/ui`

- [index.html](../../prototype/ui/index.html) · **当前网页原型** · 当前照片优先邀请，含选图和加入交互。

### `prototype/ui/past/centered-invitation`

- [index.html](../../prototype/ui/past/centered-invitation/index.html) · **历史归档** · 历史居中邀请版式及加入交互。

### `prototype/ui/past/round1`

- [Discover.jpg](../../prototype/ui/past/round1/Discover.jpg) · **历史归档** · `Discover` 页面或组合视图的静态设计稿。
- [Four_Screens.jpg](../../prototype/ui/past/round1/Four_Screens.jpg) · **历史归档** · `Four_Screens` 页面或组合视图的静态设计稿。
- [Home_and_Mine.html](../../prototype/ui/past/round1/Home_and_Mine.html) · **历史归档** · Home 和 Mine 的网页设计板。
- [Home_and_Mine.jpg](../../prototype/ui/past/round1/Home_and_Mine.jpg) · **历史归档** · `Home_and_Mine` 页面或组合视图的静态设计稿。
- [Inbox.jpg](../../prototype/ui/past/round1/Inbox.jpg) · **历史归档** · `Inbox` 页面或组合视图的静态设计稿。
- [Thread_Surfaces.html](../../prototype/ui/past/round1/Thread_Surfaces.html) · **历史归档** · 邀请及日记相关界面的网页设计板。
- [Thread_Surfaces.jpg](../../prototype/ui/past/round1/Thread_Surfaces.jpg) · **历史归档** · `Thread_Surfaces` 页面或组合视图的静态设计稿。
- [Unified_UI.jpg](../../prototype/ui/past/round1/Unified_UI.jpg) · **历史归档** · `Unified_UI` 页面或组合视图的静态设计稿。
- [app.js](../../prototype/ui/past/round1/app.js) · **历史归档** · 第一轮网页原型交互逻辑。
- [index.html](../../prototype/ui/past/round1/index.html) · **历史归档** · 第一轮四屏网页原型归档入口。
- [style.css](../../prototype/ui/past/round1/style.css) · **历史归档** · 第一轮网页原型样式。

### `prototype/ui/past/round1/assets`

- [1.jpg](../../prototype/ui/past/round1/assets/1.jpg) · **历史归档** · 网页原型的第 1 张示例照片。
- [2.jpg](../../prototype/ui/past/round1/assets/2.jpg) · **历史归档** · 网页原型的第 2 张示例照片。
- [3.jpg](../../prototype/ui/past/round1/assets/3.jpg) · **历史归档** · 网页原型的第 3 张示例照片。
- [4.jpg](../../prototype/ui/past/round1/assets/4.jpg) · **历史归档** · 网页原型的第 4 张示例照片。
- [5.jpg](../../prototype/ui/past/round1/assets/5.jpg) · **历史归档** · 网页原型的第 5 张示例照片。
- [6.jpg](../../prototype/ui/past/round1/assets/6.jpg) · **历史归档** · 网页原型的第 6 张示例照片。
- [7.jpg](../../prototype/ui/past/round1/assets/7.jpg) · **历史归档** · 网页原型的第 7 张示例照片。
- [8.jpg](../../prototype/ui/past/round1/assets/8.jpg) · **历史归档** · 网页原型的第 8 张示例照片。
- [9.jpg](../../prototype/ui/past/round1/assets/9.jpg) · **历史归档** · 网页原型的第 9 张示例照片。

### `resources/journal-shared`

- [THIRD_PARTY_NOTICES.md](../../resources/journal-shared/THIRD_PARTY_NOTICES.md) · **设计与素材参考** · 共享素材的第三方授权和署名。
- [source-download-report.json](../../resources/journal-shared/source-download-report.json) · **设计与素材参考** · 共享素材下载记录。

### `resources/journal-shared/fonts`

- [Caveat.ttf](../../resources/journal-shared/fonts/Caveat.ttf) · **设计与素材参考** · Caveat 字体文件。
- [OFL-Caveat.txt](../../resources/journal-shared/fonts/OFL-Caveat.txt) · **设计与素材参考** · Caveat 字体的 SIL Open Font License。
- [OFL-PatrickHand.txt](../../resources/journal-shared/fonts/OFL-PatrickHand.txt) · **原生工程在用** · PatrickHand 字体的 SIL Open Font License。
- [PatrickHand-Regular.ttf](../../resources/journal-shared/fonts/PatrickHand-Regular.ttf) · **原生工程在用** · PatrickHand-Regular 字体文件。
- [README.md](../../resources/journal-shared/fonts/README.md) · **设计与素材参考** · 文档：Shared typography。

### `resources/journal-themes`

- [README.md](../../resources/journal-themes/README.md) · **参考含旧内容** · 文档：CURIO journal themes。

### `resources/journal-themes/botanical-scrapbook`

- [README.md](../../resources/journal-themes/botanical-scrapbook/README.md) · **设计与素材参考** · 文档：Botanical Scrapbook / 复古植物剪贴。
- [asset-manifest.json](../../resources/journal-themes/botanical-scrapbook/asset-manifest.json) · **设计与素材参考** · 本主题素材文件与来源清单。
- [palette.json](../../resources/journal-themes/botanical-scrapbook/palette.json) · **设计与素材参考** · 本主题配色。
- [theme.json](../../resources/journal-themes/botanical-scrapbook/theme.json) · **设计与素材参考** · 本主题视觉配置。

### `resources/journal-themes/botanical-scrapbook/backgrounds`

- [kraft-grain.png](../../resources/journal-themes/botanical-scrapbook/backgrounds/kraft-grain.png) · **设计与素材参考** · `kraft-grain` 主题纸张背景纹理。

### `resources/journal-themes/botanical-scrapbook/frames`

- [photo-frame.svg](../../resources/journal-themes/botanical-scrapbook/frames/photo-frame.svg) · **设计与素材参考** · 本主题相框图形。

### `resources/journal-themes/botanical-scrapbook/illustrations`

- [commons-125350637.webp](../../resources/journal-themes/botanical-scrapbook/illustrations/commons-125350637.webp) · **设计与素材参考** · `commons-125350637` 植物插画素材。
- [commons-125357782.webp](../../resources/journal-themes/botanical-scrapbook/illustrations/commons-125357782.webp) · **设计与素材参考** · `commons-125357782` 植物插画素材。
- [commons-125619694.webp](../../resources/journal-themes/botanical-scrapbook/illustrations/commons-125619694.webp) · **设计与素材参考** · `commons-125619694` 植物插画素材。
- [commons-125966425.webp](../../resources/journal-themes/botanical-scrapbook/illustrations/commons-125966425.webp) · **设计与素材参考** · `commons-125966425` 植物插画素材。
- [commons-125982129.webp](../../resources/journal-themes/botanical-scrapbook/illustrations/commons-125982129.webp) · **设计与素材参考** · `commons-125982129` 植物插画素材。
- [commons-126246930.webp](../../resources/journal-themes/botanical-scrapbook/illustrations/commons-126246930.webp) · **设计与素材参考** · `commons-126246930` 植物插画素材。
- [commons-126479770.webp](../../resources/journal-themes/botanical-scrapbook/illustrations/commons-126479770.webp) · **设计与素材参考** · `commons-126479770` 植物插画素材。
- [commons-126503261.webp](../../resources/journal-themes/botanical-scrapbook/illustrations/commons-126503261.webp) · **设计与素材参考** · `commons-126503261` 植物插画素材。
- [commons-131287479.webp](../../resources/journal-themes/botanical-scrapbook/illustrations/commons-131287479.webp) · **设计与素材参考** · `commons-131287479` 植物插画素材。
- [commons-131882094.webp](../../resources/journal-themes/botanical-scrapbook/illustrations/commons-131882094.webp) · **设计与素材参考** · `commons-131882094` 植物插画素材。
- [didelta.webp](../../resources/journal-themes/botanical-scrapbook/illustrations/didelta.webp) · **设计与素材参考** · `didelta` 植物插画素材。
- [spanish-jasmine.webp](../../resources/journal-themes/botanical-scrapbook/illustrations/spanish-jasmine.webp) · **设计与素材参考** · `spanish-jasmine` 植物插画素材。

### `resources/journal-themes/botanical-scrapbook/notes`

- [note-shape.svg](../../resources/journal-themes/botanical-scrapbook/notes/note-shape.svg) · **设计与素材参考** · 本主题便笺形状。

### `resources/journal-themes/botanical-scrapbook/stickers`

- [commons-125350637.png](../../resources/journal-themes/botanical-scrapbook/stickers/commons-125350637.png) · **设计与素材参考** · `commons-125350637` 贴纸素材，供主题参考或收录。
- [commons-125357782.png](../../resources/journal-themes/botanical-scrapbook/stickers/commons-125357782.png) · **设计与素材参考** · `commons-125357782` 贴纸素材，供主题参考或收录。
- [commons-125619694.png](../../resources/journal-themes/botanical-scrapbook/stickers/commons-125619694.png) · **设计与素材参考** · `commons-125619694` 贴纸素材，供主题参考或收录。
- [commons-125966425.png](../../resources/journal-themes/botanical-scrapbook/stickers/commons-125966425.png) · **设计与素材参考** · `commons-125966425` 贴纸素材，供主题参考或收录。
- [commons-125982129.png](../../resources/journal-themes/botanical-scrapbook/stickers/commons-125982129.png) · **设计与素材参考** · `commons-125982129` 贴纸素材，供主题参考或收录。
- [commons-126246930.png](../../resources/journal-themes/botanical-scrapbook/stickers/commons-126246930.png) · **设计与素材参考** · `commons-126246930` 贴纸素材，供主题参考或收录。
- [commons-126479770.png](../../resources/journal-themes/botanical-scrapbook/stickers/commons-126479770.png) · **设计与素材参考** · `commons-126479770` 贴纸素材，供主题参考或收录。
- [commons-126503261.png](../../resources/journal-themes/botanical-scrapbook/stickers/commons-126503261.png) · **设计与素材参考** · `commons-126503261` 贴纸素材，供主题参考或收录。
- [commons-131287479.png](../../resources/journal-themes/botanical-scrapbook/stickers/commons-131287479.png) · **设计与素材参考** · `commons-131287479` 贴纸素材，供主题参考或收录。
- [commons-131882094.png](../../resources/journal-themes/botanical-scrapbook/stickers/commons-131882094.png) · **设计与素材参考** · `commons-131882094` 贴纸素材，供主题参考或收录。
- [didelta.png](../../resources/journal-themes/botanical-scrapbook/stickers/didelta.png) · **设计与素材参考** · `didelta` 贴纸素材，供主题参考或收录。
- [spanish-jasmine.png](../../resources/journal-themes/botanical-scrapbook/stickers/spanish-jasmine.png) · **设计与素材参考** · `spanish-jasmine` 贴纸素材，供主题参考或收录。

### `resources/journal-themes/daily-notebook`

- [README.md](../../resources/journal-themes/daily-notebook/README.md) · **设计与素材参考** · 文档：Everyday Notebook / 日常线稿。
- [asset-manifest.json](../../resources/journal-themes/daily-notebook/asset-manifest.json) · **设计与素材参考** · 本主题素材文件与来源清单。
- [palette.json](../../resources/journal-themes/daily-notebook/palette.json) · **设计与素材参考** · 本主题配色。
- [theme.json](../../resources/journal-themes/daily-notebook/theme.json) · **设计与素材参考** · 本主题视觉配置。

### `resources/journal-themes/daily-notebook/backgrounds`

- [paper-grain.png](../../resources/journal-themes/daily-notebook/backgrounds/paper-grain.png) · **设计与素材参考** · `paper-grain` 主题纸张背景纹理。

### `resources/journal-themes/daily-notebook/frames`

- [photo-frame.svg](../../resources/journal-themes/daily-notebook/frames/photo-frame.svg) · **设计与素材参考** · 本主题相框图形。

### `resources/journal-themes/daily-notebook/notes`

- [note-shape.svg](../../resources/journal-themes/daily-notebook/notes/note-shape.svg) · **设计与素材参考** · 本主题便笺形状。

### `resources/journal-themes/daily-notebook/stickers`

- [coco-1286-rainbow-1.svg](../../resources/journal-themes/daily-notebook/stickers/coco-1286-rainbow-1.svg) · **设计与素材参考** · `coco-1286-rainbow-1` 贴纸素材，供主题参考或收录。
- [coco-1371-umbrella-1.svg](../../resources/journal-themes/daily-notebook/stickers/coco-1371-umbrella-1.svg) · **设计与素材参考** · `coco-1371-umbrella-1` 贴纸素材，供主题参考或收录。
- [coco-1485-movie-camera.svg](../../resources/journal-themes/daily-notebook/stickers/coco-1485-movie-camera.svg) · **设计与素材参考** · `coco-1485-movie-camera` 贴纸素材，供主题参考或收录。
- [coco-160-sun.svg](../../resources/journal-themes/daily-notebook/stickers/coco-160-sun.svg) · **设计与素材参考** · `coco-160-sun` 贴纸素材，供主题参考或收录。
- [coco-1873-temperature.svg](../../resources/journal-themes/daily-notebook/stickers/coco-1873-temperature.svg) · **设计与素材参考** · `coco-1873-temperature` 贴纸素材，供主题参考或收录。
- [coco-2203-coffee-maker.svg](../../resources/journal-themes/daily-notebook/stickers/coco-2203-coffee-maker.svg) · **设计与素材参考** · `coco-2203-coffee-maker` 贴纸素材，供主题参考或收录。
- [coco-2205-cup-2.svg](../../resources/journal-themes/daily-notebook/stickers/coco-2205-cup-2.svg) · **设计与素材参考** · `coco-2205-cup-2` 贴纸素材，供主题参考或收录。
- [coco-2532-photo-camera-1.svg](../../resources/journal-themes/daily-notebook/stickers/coco-2532-photo-camera-1.svg) · **设计与素材参考** · `coco-2532-photo-camera-1` 贴纸素材，供主题参考或收录。
- [coco-2535-polaroid-1.svg](../../resources/journal-themes/daily-notebook/stickers/coco-2535-polaroid-1.svg) · **设计与素材参考** · `coco-2535-polaroid-1` 贴纸素材，供主题参考或收录。
- [coco-2537-picture-1.svg](../../resources/journal-themes/daily-notebook/stickers/coco-2537-picture-1.svg) · **设计与素材参考** · `coco-2537-picture-1` 贴纸素材，供主题参考或收录。
- [coco-2653-bookmark.svg](../../resources/journal-themes/daily-notebook/stickers/coco-2653-bookmark.svg) · **设计与素材参考** · `coco-2653-bookmark` 贴纸素材，供主题参考或收录。
- [coco-2654-book-with-bookmark.svg](../../resources/journal-themes/daily-notebook/stickers/coco-2654-book-with-bookmark.svg) · **设计与素材参考** · `coco-2654-book-with-bookmark` 贴纸素材，供主题参考或收录。
- [coco-2937-classic-guitar.svg](../../resources/journal-themes/daily-notebook/stickers/coco-2937-classic-guitar.svg) · **设计与素材参考** · `coco-2937-classic-guitar` 贴纸素材，供主题参考或收录。
- [coco-2938-violin.svg](../../resources/journal-themes/daily-notebook/stickers/coco-2938-violin.svg) · **设计与素材参考** · `coco-2938-violin` 贴纸素材，供主题参考或收录。
- [coco-2940-maracas.svg](../../resources/journal-themes/daily-notebook/stickers/coco-2940-maracas.svg) · **设计与素材参考** · `coco-2940-maracas` 贴纸素材，供主题参考或收录。
- [coco-2941-harmonica.svg](../../resources/journal-themes/daily-notebook/stickers/coco-2941-harmonica.svg) · **设计与素材参考** · `coco-2941-harmonica` 贴纸素材，供主题参考或收录。
- [coco-2943-flute-1.svg](../../resources/journal-themes/daily-notebook/stickers/coco-2943-flute-1.svg) · **设计与素材参考** · `coco-2943-flute-1` 贴纸素材，供主题参考或收录。
- [coco-2945-harp.svg](../../resources/journal-themes/daily-notebook/stickers/coco-2945-harp.svg) · **设计与素材参考** · `coco-2945-harp` 贴纸素材，供主题参考或收录。
- [coco-2985-cello.svg](../../resources/journal-themes/daily-notebook/stickers/coco-2985-cello.svg) · **设计与素材参考** · `coco-2985-cello` 贴纸素材，供主题参考或收录。
- [coco-2986-double-bass.svg](../../resources/journal-themes/daily-notebook/stickers/coco-2986-double-bass.svg) · **设计与素材参考** · `coco-2986-double-bass` 贴纸素材，供主题参考或收录。
- [coco-2987-accordion.svg](../../resources/journal-themes/daily-notebook/stickers/coco-2987-accordion.svg) · **设计与素材参考** · `coco-2987-accordion` 贴纸素材，供主题参考或收录。
- [coco-2992-rain-puddle.svg](../../resources/journal-themes/daily-notebook/stickers/coco-2992-rain-puddle.svg) · **设计与素材参考** · `coco-2992-rain-puddle` 贴纸素材，供主题参考或收录。
- [coco-2996-snowflake.svg](../../resources/journal-themes/daily-notebook/stickers/coco-2996-snowflake.svg) · **设计与素材参考** · `coco-2996-snowflake` 贴纸素材，供主题参考或收录。
- [coco-3184-cassette.svg](../../resources/journal-themes/daily-notebook/stickers/coco-3184-cassette.svg) · **设计与素材参考** · `coco-3184-cassette` 贴纸素材，供主题参考或收录。
- [coco-3249-water-lily-2.svg](../../resources/journal-themes/daily-notebook/stickers/coco-3249-water-lily-2.svg) · **设计与素材参考** · `coco-3249-water-lily-2` 贴纸素材，供主题参考或收录。
- [coco-3250-water-lily-3.svg](../../resources/journal-themes/daily-notebook/stickers/coco-3250-water-lily-3.svg) · **设计与素材参考** · `coco-3250-water-lily-3` 贴纸素材，供主题参考或收录。
- [coco-3284-vinyl-record-1.svg](../../resources/journal-themes/daily-notebook/stickers/coco-3284-vinyl-record-1.svg) · **设计与素材参考** · `coco-3284-vinyl-record-1` 贴纸素材，供主题参考或收录。
- [coco-3285-vinyl-record-2.svg](../../resources/journal-themes/daily-notebook/stickers/coco-3285-vinyl-record-2.svg) · **设计与素材参考** · `coco-3285-vinyl-record-2` 贴纸素材，供主题参考或收录。
- [coco-3303-corn-cakes.svg](../../resources/journal-themes/daily-notebook/stickers/coco-3303-corn-cakes.svg) · **设计与素材参考** · `coco-3303-corn-cakes` 贴纸素材，供主题参考或收录。
- [coco-3306-hazelnuts.svg](../../resources/journal-themes/daily-notebook/stickers/coco-3306-hazelnuts.svg) · **设计与素材参考** · `coco-3306-hazelnuts` 贴纸素材，供主题参考或收录。
- [coco-3307-peanut-1.svg](../../resources/journal-themes/daily-notebook/stickers/coco-3307-peanut-1.svg) · **设计与素材参考** · `coco-3307-peanut-1` 贴纸素材，供主题参考或收录。
- [coco-3311-oat-grains.svg](../../resources/journal-themes/daily-notebook/stickers/coco-3311-oat-grains.svg) · **设计与素材参考** · `coco-3311-oat-grains` 贴纸素材，供主题参考或收录。
- [coco-3336-fruits-7.svg](../../resources/journal-themes/daily-notebook/stickers/coco-3336-fruits-7.svg) · **设计与素材参考** · `coco-3336-fruits-7` 贴纸素材，供主题参考或收录。
- [coco-3378-grains-of-rice-1.svg](../../resources/journal-themes/daily-notebook/stickers/coco-3378-grains-of-rice-1.svg) · **设计与素材参考** · `coco-3378-grains-of-rice-1` 贴纸素材，供主题参考或收录。
- [coco-3437-juice-extractor-1.svg](../../resources/journal-themes/daily-notebook/stickers/coco-3437-juice-extractor-1.svg) · **设计与素材参考** · `coco-3437-juice-extractor-1` 贴纸素材，供主题参考或收录。
- [coco-3440-lemon-juice.svg](../../resources/journal-themes/daily-notebook/stickers/coco-3440-lemon-juice.svg) · **设计与素材参考** · `coco-3440-lemon-juice` 贴纸素材，供主题参考或收录。
- [coco-573-wind.svg](../../resources/journal-themes/daily-notebook/stickers/coco-573-wind.svg) · **设计与素材参考** · `coco-573-wind` 贴纸素材，供主题参考或收录。
- [coco-731-rain-2.svg](../../resources/journal-themes/daily-notebook/stickers/coco-731-rain-2.svg) · **设计与素材参考** · `coco-731-rain-2` 贴纸素材，供主题参考或收录。

### `resources/journal-themes/playful-doodle`

- [README.md](../../resources/journal-themes/playful-doodle/README.md) · **设计与素材参考** · 文档：Playful Doodle / 明亮随性涂鸦。
- [asset-manifest.json](../../resources/journal-themes/playful-doodle/asset-manifest.json) · **设计与素材参考** · 本主题素材文件与来源清单。
- [palette.json](../../resources/journal-themes/playful-doodle/palette.json) · **设计与素材参考** · 本主题配色。
- [theme.json](../../resources/journal-themes/playful-doodle/theme.json) · **设计与素材参考** · 本主题视觉配置。

### `resources/journal-themes/playful-doodle/backgrounds`

- [watercolor-wash.png](../../resources/journal-themes/playful-doodle/backgrounds/watercolor-wash.png) · **设计与素材参考** · `watercolor-wash` 主题纸张背景纹理。

### `resources/journal-themes/playful-doodle/frames`

- [photo-frame.svg](../../resources/journal-themes/playful-doodle/frames/photo-frame.svg) · **设计与素材参考** · 本主题相框图形。

### `resources/journal-themes/playful-doodle/notes`

- [note-shape.svg](../../resources/journal-themes/playful-doodle/notes/note-shape.svg) · **设计与素材参考** · 本主题便笺形状。

### `resources/journal-themes/playful-doodle/stickers`

- [Doggie.svg](../../resources/journal-themes/playful-doodle/stickers/Doggie.svg) · **设计与素材参考** · `Doggie` 贴纸素材，供主题参考或收录。
- [ballet.svg](../../resources/journal-themes/playful-doodle/stickers/ballet.svg) · **设计与素材参考** · `ballet` 贴纸素材，供主题参考或收录。
- [chilling.svg](../../resources/journal-themes/playful-doodle/stickers/chilling.svg) · **设计与素材参考** · `chilling` 贴纸素材，供主题参考或收录。
- [clumsy.svg](../../resources/journal-themes/playful-doodle/stickers/clumsy.svg) · **设计与素材参考** · `clumsy` 贴纸素材，供主题参考或收录。
- [coffee.svg](../../resources/journal-themes/playful-doodle/stickers/coffee.svg) · **设计与素材参考** · `coffee` 贴纸素材，供主题参考或收录。
- [dancing.svg](../../resources/journal-themes/playful-doodle/stickers/dancing.svg) · **设计与素材参考** · `dancing` 贴纸素材，供主题参考或收录。
- [dog-jump.svg](../../resources/journal-themes/playful-doodle/stickers/dog-jump.svg) · **设计与素材参考** · `dog-jump` 贴纸素材，供主题参考或收录。
- [float.svg](../../resources/journal-themes/playful-doodle/stickers/float.svg) · **设计与素材参考** · `float` 贴纸素材，供主题参考或收录。
- [groovy.svg](../../resources/journal-themes/playful-doodle/stickers/groovy.svg) · **设计与素材参考** · `groovy` 贴纸素材，供主题参考或收录。
- [ice-cream.svg](../../resources/journal-themes/playful-doodle/stickers/ice-cream.svg) · **设计与素材参考** · `ice-cream` 贴纸素材，供主题参考或收录。
- [jumping.svg](../../resources/journal-themes/playful-doodle/stickers/jumping.svg) · **设计与素材参考** · `jumping` 贴纸素材，供主题参考或收录。
- [laying.svg](../../resources/journal-themes/playful-doodle/stickers/laying.svg) · **设计与素材参考** · `laying` 贴纸素材，供主题参考或收录。
- [levitate.svg](../../resources/journal-themes/playful-doodle/stickers/levitate.svg) · **设计与素材参考** · `levitate` 贴纸素材，供主题参考或收录。
- [loving.svg](../../resources/journal-themes/playful-doodle/stickers/loving.svg) · **设计与素材参考** · `loving` 贴纸素材，供主题参考或收录。
- [meditating.svg](../../resources/journal-themes/playful-doodle/stickers/meditating.svg) · **设计与素材参考** · `meditating` 贴纸素材，供主题参考或收录。
- [moshing.svg](../../resources/journal-themes/playful-doodle/stickers/moshing.svg) · **设计与素材参考** · `moshing` 贴纸素材，供主题参考或收录。
- [petting.svg](../../resources/journal-themes/playful-doodle/stickers/petting.svg) · **设计与素材参考** · `petting` 贴纸素材，供主题参考或收录。
- [plant.svg](../../resources/journal-themes/playful-doodle/stickers/plant.svg) · **设计与素材参考** · `plant` 贴纸素材，供主题参考或收录。
- [reading-side.svg](../../resources/journal-themes/playful-doodle/stickers/reading-side.svg) · **设计与素材参考** · `reading-side` 贴纸素材，供主题参考或收录。
- [reading.svg](../../resources/journal-themes/playful-doodle/stickers/reading.svg) · **设计与素材参考** · `reading` 贴纸素材，供主题参考或收录。
- [roller-skating.svg](../../resources/journal-themes/playful-doodle/stickers/roller-skating.svg) · **设计与素材参考** · `roller-skating` 贴纸素材，供主题参考或收录。
- [rolling.svg](../../resources/journal-themes/playful-doodle/stickers/rolling.svg) · **设计与素材参考** · `rolling` 贴纸素材，供主题参考或收录。
- [running.svg](../../resources/journal-themes/playful-doodle/stickers/running.svg) · **设计与素材参考** · `running` 贴纸素材，供主题参考或收录。
- [selfie.svg](../../resources/journal-themes/playful-doodle/stickers/selfie.svg) · **设计与素材参考** · `selfie` 贴纸素材，供主题参考或收录。
- [sitting-reading.svg](../../resources/journal-themes/playful-doodle/stickers/sitting-reading.svg) · **设计与素材参考** · `sitting-reading` 贴纸素材，供主题参考或收录。
- [sitting.svg](../../resources/journal-themes/playful-doodle/stickers/sitting.svg) · **设计与素材参考** · `sitting` 贴纸素材，供主题参考或收录。
- [sleek.svg](../../resources/journal-themes/playful-doodle/stickers/sleek.svg) · **设计与素材参考** · `sleek` 贴纸素材，供主题参考或收录。
- [sprinting.svg](../../resources/journal-themes/playful-doodle/stickers/sprinting.svg) · **设计与素材参考** · `sprinting` 贴纸素材，供主题参考或收录。
- [strolling.svg](../../resources/journal-themes/playful-doodle/stickers/strolling.svg) · **设计与素材参考** · `strolling` 贴纸素材，供主题参考或收录。
- [swinging.svg](../../resources/journal-themes/playful-doodle/stickers/swinging.svg) · **设计与素材参考** · `swinging` 贴纸素材，供主题参考或收录。
- [unboxing.svg](../../resources/journal-themes/playful-doodle/stickers/unboxing.svg) · **设计与素材参考** · `unboxing` 贴纸素材，供主题参考或收录。

### `scripts`

- [check-journal-layers.sh](../../scripts/check-journal-layers.sh) · **开发检查脚本** · 检查照片和装饰逐层移动逻辑。
- [check-journal-rail.sh](../../scripts/check-journal-rail.sh) · **开发检查脚本** · 检查九段滚动条与可滚动范围。

### `scripts/journal-themes`

- [render_and_check.py](../../scripts/journal-themes/render_and_check.py) · **设计与素材参考** · 校验主题资源并渲染设计预览。

### `supabase`

- [.gitignore](../../supabase/.gitignore) · **后端维护在用** · 排除 Supabase 本地临时文件。
- [README.md](../../supabase/README.md) · **后端维护在用** · 当前后端启动、迁移和测试范围。
- [config.jsonc](../../supabase/config.jsonc) · **后端维护在用** · Supabase 项目配置。
- [supabase.lock](../../supabase/supabase.lock) · **后端维护在用** · Supabase 配置的锁文件。

### `supabase/migrations`

- [20261204050903_curio_initial.sql](../../supabase/migrations/20261204050903_curio_initial.sql) · **后端维护在用** · 创建初始共享日记数据库及访问规则。
- [20261204142627_curio_phone_sync.sql](../../supabase/migrations/20261204142627_curio_phone_sync.sql) · **后端维护在用** · 增加手机同步所需数据库接口。
- [20261206150000_curio_following.sql](../../supabase/migrations/20261206150000_curio_following.sql) · **后端维护在用** · 增加用户查找、关注和取消关注。
- [20261206160000_curio_account_profile.sql](../../supabase/migrations/20261206160000_curio_account_profile.sql) · **后端维护在用** · 增加账号资料与头像更新接口。

### `supabase/tests`

- [account_profile.sql](../../supabase/tests/account_profile.sql) · **后端维护在用** · 回归检查用户资料隔离与头像。
- [following.sql](../../supabase/tests/following.sql) · **后端维护在用** · 回归检查查找、关注、取消关注和权限。
- [initial_backend.py](../../supabase/tests/initial_backend.py) · **后端维护在用** · 通过 HTTP 验证初始后端流程。
- [phone_sync.py](../../supabase/tests/phone_sync.py) · **后端维护在用** · 通过 HTTP 验证多会话同步流程。
- [journal_stress.py](../../supabase/tests/journal_stress.py) · **后端维护在用** · 在独立本地数据库模拟九名成员并发保存、权限冲突、删除和排序。
