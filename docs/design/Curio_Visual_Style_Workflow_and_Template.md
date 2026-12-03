# CURIO 视觉风格工作流程与模板
日期：2026-12-03。此页是参考常见设计交付形式的项目模板，不是行业强制标准，也不代表风格已经选定。

## 对应术语
- Visual direction / Art direction：视觉方向/美术指导，决定整体感觉、视觉语言和选材标准。
- Mood board：情绪板/灵感板，用参考图说明感觉；参考不等于可以导入 App 的素材。
- Style tile：风格样板，将颜色、字体、材质、图形和少量实际元素放在一页比较；最适合 CURIO 当前缩小风格范围。
- Asset curation / Visual asset library：素材策展、筛选整理/视觉素材库。
- Theme asset kit / Theme pack：本项目每个手帐风格的交付包名称，包含贴纸、框、纸纹、配色、字体与许可；这是描述性交付名称，不是统一行业标准。
- UI style guide：界面视觉规范；规定按钮、文字、颜色、间距与状态。
- UI kit：可复用界面组件集合，不等同于手帐贴纸包。
- Design system：更完整的规范、组件、行为、代码与维护机制，当前不必先做全套。

CURIO 应区分 App 操作界面与可选手帐内容主题：导航/保存/邀请等保持一致；纸张/相框/装饰/便签可随主题变化。个人照片内容不可因主题变化而重新滤镜或裁切。

## 可参考的现有模板
1. [Style Tiles 原站与 PSD 模板入口](https://styletil.es/)：颜色、字体与视觉元素的一页样板，原本用于网页，结构可改成移动手帐风格样板。本次确认页面有下载入口，未下载或验证 PSD。
2. [Figma Mood Board](https://www.figma.com/templates/mood-board-template/)：用来整理灵感图与风格关键词，不是可直接使用的授权素材包。
3. [Figma Design Templates](https://www.figma.com/templates/design/)：包含 mood board、brand guidelines 等入口；进入模板后再检查具体访问条件。
4. [Adobe Brand Style Guide 指南](https://www.adobe.com/creativecloud/business/teams/resources/how-to/brand-guide.html)：参考如何把选定颜色、字体与使用规则写成规范；不是本项目必须使用的模板格式。

## 推荐顺序
每个候选做 Mood board → Style tile → 同一手帐内容的页面样例；用户选择后再下载整理 Theme asset kit，最后把实际交互样式写入 UI style guide。不要还没确定方向就大量下载打包。

## 每风格一页：CURIO Style Tile
| 区块 | 需要填写 |
|---|---|
| 名称与版本 | 中文名 / English name / themeID / v0.1 / draft或approved |
| 目标感觉 | 3–5个关键词，例如 everyday、tactile、handmade、warm |
| 避免的感觉 | 2–3个反向词，例如 glossy、corporate、overdecorated |
| 灵感参考 | 4–6张图片，标原作者/链接；仅参考与可使用素材明确区分 |
| 配色 | paper、ink、accent1、accent2，逐项 HEX 与用途；区分装饰色与可读正文色 |
| 字体 | 中英文标题/便签/正文，大小字重样本，字形覆盖，来源与嵌入许可 |
| 材质 | 纸纹、胶带、撕边的实际样本；纹理强度与透明度 |
| 装饰语言 | 同组贴纸、框、线条与色块；线宽、边缘、阴影是否统一 |
| 照片框 | 同一张占位照片套框后的样子；不修改原照片像素 |
| 文字贴纸 | 同一段中英文文字的便签样例；最终内容/样式不可改的规则保持 |
| 页面验证 | 同一问题、同样三张照片和同样几张文字贴纸；手机宽度下一屏与长页检查 |
| 实施边界 | 哪些是主题内容，哪些是固定 App 控件；不改动既定贡献/排序/权限逻辑 |
| 选材与授权 | 素材来源、许可、可修改/可嵌入/可随作品导出是否已核查 |
| 决策 | 喜欢/不喜欢/需要调整/待定；不要把候选写成最终批准 |

## 选择后再制作的素材包清单
文件：preview、README、palette、fonts、stickers、frames、textures、licenses、asset-manifest。
清单字段：assetID、themeID、名称、作者、源URL、许可URL、下载日期、文件路径、格式、尺寸、修改说明。
命名与字段是 CURIO 的交付约定，不是外部行业标准。当前未制作素材 ZIP，也未生成图片。
