# CURIO 手帐主题资源与背景渲染实施规范

Version 1.0 · 2026-12-03 · 状态：植物主题已提供透明贴纸与本地 Swift 画布，三套完整主题的原生接入与真机验收待进行。

## 1. 目的与适用范围

让后续 Codex/开发者仅依据本文件及资源目录，就能定位三个主题的真实素材、理解可组合外观模型、实现可延展背景并执行验收。本文负责视觉资源与渲染契约，不选择或部署数据库，也不宣称示例已在 Xcode 运行。

产品配置为 **3 themes × 5 shared photo layouts × independent background settings**。不创建9–15套互相复制的固定页面模板。

现行实现入口：`resources/journal-themes/`。早期研究文档中的配色/示例仅作为历史参考；本目录的 `theme.json` 提供当前草案默认值。用户后续明确反馈优先于任何草案。安全、贡献和协作规则沿用 `Curio_Collaborative_Journal_Decisions_2026-12-03.md`，不得因换皮改写这些规则。

## 2. 资源目录与职责

| 路径（相对 repository root） | 用途 |
|---|---|
| `resources/journal-themes/daily-notebook/` | 日常线稿：CocoMaterial，日常物件/天气/音乐等线稿 |
| `resources/journal-themes/botanical-scrapbook/` | 复古植物：复古植物图版与透明白边贴纸，样式用略微泛黄的旧纸和暖墨色 |
| `resources/journal-themes/playful-doodle/` | 明亮涂鸦：Open Doodles 生活人物/动作 |
| `resources/journal-shared/fonts/` | 共享 Caveat 字体与完整 OFL；系统字体不复制文件 |
| `resources/journal-shared/THIRD_PARTY_NOTICES.md` | 逐来源版权说明；不是全项目重新授权 |
| `resources/journal-shared/source-download-report.json` | 下载来源、原始校验值、导入文件校验值、尺寸转换及失败记录 |
| `docs/design/journal-previews/` | 三个示例页、五布局对照、可交互 HTML 与验证结果 |

每个主题必须有：

- `README.md`：目标感受、关键词、图案、配色、字体、来源、许可、已知缺口。
- `theme.json`：稳定 themeID、schemaVersion、默认配置、资源相对路径。
- `palette.json`：命名 sRGB 色彩 tokens；不能只提供一张取色图。
- `asset-manifest.json`：每个文件的路径、作者、许可、来源、修改说明和 SHA256。
- `stickers/` 或 `illustrations/`：真实下载的内容；不是只有远程链接。
- `backgrounds/`：256×256透明周期纹理 PNG。
- `frames/` 与 `notes/`：项目绘制的相框和便签轮廓 SVG 源文件。

SVG 为设计源格式。SwiftUI 的 `Image` 不保证支持任意 SVG；应离线转换为 PNG/PDF asset catalog 资源，再验证透明度、尺寸和锐度。植物 WebP 是轻量的保留纸底插图；导入 iOS 时可通过构建工具转换成 PNG。不得在运行时依赖原网站提供素材。

## 3. 来源与扩充流程

1. 日常线稿：[CocoMaterial](https://cocomaterial.com/)，公开 API `https://cocomaterial.com/api/vectors/`；许可见 `https://cocomaterial.com/license`。按对象用途筛选，不把游戏角色、名人或笔触不一致的结果直接混入。
2. 涂鸦：[Open Doodles](https://www.opendoodles.com/)，官网下载 SVG；作者 Pablo Stanley，CC0，许可说明 `https://www.opendoodles.com/about`。
3. 植物：保留前轮 rawpixel/BHL 图鉴方向；原站无法稳定下载的文件通过 Wikimedia Commons 的公版版本补充。公开 category API 可检索 Redouté 作品；必须检查**每个媒体文件**的许可字段，不能引用网页底部“结构化数据CC0”作为图片许可。
4. 扩充候选可查 Cleveland Museum of Art 的 Open Access API（图像记录必须 `share_license_status=CC0`），或前轮 Smithsonian/Met Open Access 项目。候选来源不代表本包已导入它的文件。
5. 只引入明确允许目标用途的文件；CC0、Public Domain Mark、公版作品状态分别记录。当前包不采用需履行署名/相同方式共享义务而尚未设计相应导出机制的 CC BY/CC BY-SA 文件。
6. 下载后检查完整性、实际图像内容、格式、重复 SHA256、体积。按相同笔触/内容用途人工筛选；不能只按数量堆积。
7. 若转换格式或缩小分辨率，保留 original SHA256 与来源 URL，并在 manifest 记录转换；不得声称衍生文件是未修改原件。植物纸底仍在，不能称作已经透明抠图。
8. 主题素材清单/接触表记录实际数量；项目相框、纹理、字体及演示照片**不能计入第三方贴纸数量**。

## 4. 外观数据模型

创建时保存一个版本化的外观快照，至少包含以下字段，而不只是 themeID：

| 字段 | 契约 |
|---|---|
| `schemaVersion` / `themeVersion` | 旧手帐不能因更新默认主题而自动变样 |
| `themeID` | 三个稳定 ID 之一 |
| `layoutID` | alternating / left-aligned / right-aligned / two-column / organic |
| `baseColor` | 用户选定的 sRGB 不透明颜色，允许任意颜色 |
| `patternID` | none / dots / grid / horizontal-lines / diagonal-lines |
| `patternColor` | 与底色独立；色板可先给黑、白、灰、粉 |
| `patternOpacity` / `patternSpacing` / `lineWidth` | 开发参数；本轮不额外要求用户调节控件 |
| `textureID` / `textureVersion` | 引用本地、不可悄悄替换的质感资源 |
| `layoutSeed` | organic 使用；所有客户端一致，不随重绘变动 |
| `explicitOverrides` | 区分默认值和用户明确更改的值 |

推荐背景随主题提供。用户尚未修改某参数时可应用主题默认值；已经显式自定义的参数不得在切换主题时悄悄覆盖。提供“恢复主题推荐”应为明确操作。最终用户控件样式不由本次原型强制确定。

## 5. 背景生成与连续坐标

背景由三个绘制阶段组成：**不透明底色 → 低对比周期质感 → 纹样覆盖**。这只是渲染结构，不是向用户新增图层管理功能。

### 5.1 坐标与高度

- 以手帐内容的左上角为固定原点。滚动只移动视口，纹理原点不跟着视口变化。
- 逻辑单位用 points，像素密度由渲染器处理。默认 tile 为256pt；@2x/@3x只影响采样，不改变图案逻辑大小。
- 页面高度由已接受照片、装饰/笔画边界和底部留白决定。新增内容只扩展下边界；已有区域的纹样位置不变。
- 不能使用“将一张背景拉伸至整页高度”。渲染时可只绘制可见区域，但用同一个全局坐标原点。

### 5.2 纹样

| Pattern | 绘制规则（草案参数，可评审后调节） |
|---|---|
| none | 不绘制纹样，保留底色和主题质感 |
| dots | 固定20pt间距的细小点阵 |
| grid | 固定24pt间距，横纵细线 |
| horizontal-lines | 固定26pt行距的横线 |
| diagonal-lines | 45°细斜线，固定垂直线间距，按全局原点对齐 |

建议纹样透明度0.075、线宽约0.6pt。以上不是已批准最终值。点/线必须用 patternColor，与 baseColor 无关。自定义底色不能触发照片滤镜。

### 5.3 质感

- 日常：轻纸粒；复古：更暖、极低对比的纸粒；涂鸦：淡彩起伏。
- 已附 PNG 是周期函数生成的轻质感，不是扫描牛皮纸或真实水彩原画；不能在文案中误标来源。
- 如以后换成扫描纸纹，必须先验证 tile 边界连续性，并版本化 textureID。
- 背景不应影响正文辨识；自定义底色下根据实际对比度选择前景字色。正文参考至少4.5:1；色块便签需按自己的底色检查，不直接继承整页字色。

## 6. 五种共享照片排版

沿用已确认的“发起者问题与照片在顶部”。五种布局默认用于后续贡献；若要让首张并入双列，应先询问用户。

- **Alternating**：后续照片按接受顺序左右交替。
- **Left / right aligned**：统一靠左或靠右，另一侧形成连续装饰空间。
- **Two-column**：一行两张，行内左先右后，逐行向下；末行单张保留空位，不居中重排。
- **Organic**：受约束的横向位置与纵向间距变化。锚点只由稳定 seed、layoutVersion 和贡献接受序号决定；不能依赖当前总人数或重新随机。

应按 canonical content coordinates（示例390pt宽）保存/推导锚点，再映射到设备宽度。追加第N张时，1…N-1的锚点保持不变。换设备不重新抽签。

每张原照片内容不可改；用 aspect-fit 在预留照片区内完整显示，不随主题裁切、滤镜或换像素。照片位置固定，所有者可原地旋转；相框与装饰在外部或上方绘制。九人上限、每人一张、不可改别人、发起者无额外权限、插入顺序固定等现有规则不变。装饰移动不得改变其 accepted insertion order。

## 7. 实施顺序：先验收，再编码

| 阶段 | 开始前写出的检查 | 实施目标 |
|---|---|---|
| A 资源接入 | 3主题JSON可解码；相对路径存在；许可/校验完整；损坏/缺失有可见fallback | ThemeCatalog、资源加载器、版本化模型；素材离线可读 |
| B 背景 | 5纹样×不同底色；长短页同位置像素一致；tile接缝无突变 | SwiftUI Canvas/等价绘制器；底色、质感、纹样独立 |
| C 排版 | 5布局×1…9照片；追加后旧锚点稳定；图像不裁切 | 稳定锚点布局；宽度适配，不依赖总人数重排 |
| D 创建配置 | 拍照→prompt→主题→背景；覆盖值保留；重新打开配置一致 | appearance snapshot 保存/读取；布局步骤顺序仍待用户决定 |
| E 手帐组合 | 便签/贴纸不抢主体；旋转不改变排序；封面不泄露内页 | 接入既有画布模型，不另做聊天或图层面板 |
| F 真机/导出 | 中文字形、Dynamic Type、深色自定义背景、屏幕与导出纹样一致 | iPhone检查、长页导出、滚动内存与可见区域绘制 |

本包的 Python/浏览器检查只验证资源与设计预览，不替代 Swift build、Xcode Simulator、真机或服务端权限测试。测试结果必须分别报告。

## 8. 示例与可复现方式

- 打开 `docs/design/journal-previews/index.html`，可选择主题、布局、底色、纹样/色及示例人数。
- 同目录 PNG 展示相同示例照片与 prompt 的三个主题；`five-layouts.png` 对比五布局。
- 样例照片为明确许可的设计 fixture；姓名、prompt、状态均为演示内容。不是用户实际照片，也不是 App 运行截图。
- 示例以真实下载资源和代码渲染，以避免生成式 mockup 改写素材/排版。示例不将素材“看起来相近”替代其真实源文件。
- 接触表单独列出各主题素材，方便视觉审核。原图许可/来源依 manifest，不由截图决定。
- 可复现渲染与资源校验脚本位于 `scripts/journal-themes/`；运行依赖与结果见预览目录 README。

## 9. 未决项与实施边界

需要用户进一步确认：发布后是否可更换全局外观、由谁更换；照片加入窗口/编辑窗口时长；布局选择在创建流程中的准确位置。

这些问题不影响本次资源整理及预览。当前不得擅自启用发布后的全局重排、给发起者管理员权限、设置具体截止时长，或把未抠图文件当透明贴纸。字体推荐、色值、纹样参数和质感最终观感均待视觉评审。

## 贴纸缩放与素材透明度

所有者可以缩放自己放置的贴纸，包括已定稿的文字贴纸。自动保存该实例的比例，保留原图、文字样式和添加顺序。验收时放大贴纸、退出再打开，确认大小保留且与邻近元素的遮挡顺序一致。

当前日常线稿 38 个 SVG、明亮涂鸦 31 个 SVG 均有透明区域；图案本身可以有不透明填色。复古植物使用 12 张带白色轮廓的透明 PNG；同名 WebP 是生成参考。缩放贴纸时保持长宽比与描边相对宽度。底纸使用 #ECDEBF，贴纸保留白边，主题颜色只用于纸张、装饰和文字。

## 手绘与纯色色块

发起人与其他已贡献用户都可以在开放的手帐里用手指自由绘画。iPhone 本地原型用 PencilKit 系统工具栏；实际工具以设备显示为准。方形和长方形有独立入口，拖动确定区域，填充单一不透明颜色。选中 View 可查看画面，关闭编辑期后只读。原照片始终单独保存。
