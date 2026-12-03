# CURIO 手帐素材库调研
日期：2026-12-03（America/New_York）。本页为选型建议，未导入素材，也未批准任何未检查的单张素材。调研依据为当日可访问的官方页面。

## 先去哪里找
| 平台 | 用途 | 搜索方法 |
|---|---|---|
| Pinterest | 找感觉、版式和原作者，不能把收藏图当作授权素材 | handmade journal、junk journal、analog collage、travel journal、botanical scrapbook、washi tape |
| GitHub | 找开源字体、素材源文件、LICENSE；仓库代码许可与插画许可可能不同 | hand drawn SVG CC0、scrapbook assets CC0、open source handwriting font |
| 插画作者官网 | 风格统一的现成素材，比聚合站更方便核对授权 | CocoMaterial、Open Doodles、Open Peeps |
| 博物馆开放馆藏 | 复古图案、花卉、历史印刷、旅行剪贴素材 | Smithsonian Open Access、Met Open Access |
| 公版素材站 | 花卉、旧书图像、装饰矢量 | rawpixel Public Domain、Public Domain Vectors |
| 游戏素材站 | 可直接使用的 PNG、纸张、手绘小物 | Kenney、itch.io 的 CC0 筛选；逐包检查 |
| 字体仓库 | 配套可嵌入 App 的字体 | Google Fonts、LXGW；逐字体保留 OFL |

Pinterest 本次检索未得到足够可靠、带源头授权的素材包，所以不将其列为可直接导入来源。GitHub 查到了 CocoMaterial 组织及 LXGW 字体项目；应从作者网站领取插画，避免误把前端代码许可证当成图像授权。

## 十个候选来源
下列风格名称和适配评价是 CURIO 的归类，不是所有网站自带的标签。除特别说明外，不假设素材库附送字体或 HEX 主题。

| 优先级 / 来源 | 风格与适合 CURIO 的内容 | 格式和准备工作 | 授权核查结果 |
|---|---|---|---|
| 1. [CocoMaterial](https://cocomaterial.com/) | 日常手绘、朴拙、黑白线稿；最适合自由贴纸、便签旁小画 | 手绘插画；选择分类并检查具体下载格式，统一线宽及导出透明贴纸 | [官方许可](https://cocomaterial.com/license)：CC0，允许复制、修改、分发、商业使用 |
| 2. [rawpixel Public Domain](https://www.rawpixel.com/category/53/public-domain) | 复古植物、旧书剪贴、自然观察；适合 botanical / vintage journal | 多为图像；按单张检查分辨率，通常需要抠图、裁切和统一边缘 | [官方 FAQ](https://www.rawpixel.com/services/faq/licensing-usage)：仅明确标注 Public Domain / CC0 的内容；普通 Free 和 Premium 不在本建议范围内，排除 Editorial Only |
| 3. [ambientCG Paper001](https://ambientcg.com/view?id=Paper001) | 真实纸感、日常本子、素纸背景 | PBR 纹理包；2D App 只需选颜色纹理、缩小并降低对比，不必带全套 3D 贴图；不是贴纸库 | [官方许可](https://docs.ambientcg.com/license/)：CC0 |
| 4. [Open Doodles](https://www.opendoodles.com/) | 随性涂鸦、粗线条、轻松日常；适合主题插图和较大装饰 | 官网说明提供 SVG、PNG 和源文件，可检查/调整原始颜色；人物场景较多，不是胶带纸张全集 | [官方 About](https://www.opendoodles.com/about)：CC0 |
| 5. [Open Peeps](https://www.openpeeps.com/) | 黑白人物手绘、朋友合做、漫画感；适合人物贴纸和心情角色 | 官网有现成人物 SVG/PNG，也有组合源文件；先做固定成品贴纸，无需开发人物生成器 | 官网明确 CC0，可修改及分发；Blush 的其他内容/功能不能一并视为 CC0 |
| 6. [Kenney Scribble Platformer](https://kenney.nl/assets/scribble-platformer) | 蜡笔、童趣、随手画；挑选适合日记的小物和自然元素 | 游戏素材包，需要剔除明显的平台游戏组件；以下载包文件为准，不假定附带字体 | 资产页及 [官方支持页](https://kenney.nl/support) 标示 CC0 |
| 7. [Public Domain Vectors](https://publicdomainvectors.org/) | 分类丰富，可找叶子、花卉、装饰、日常物品；适合补足贴纸品类 | SVG/EPS/AI；需精选统一风格，不能把所有结果直接混用 | [官方说明](https://publicdomainvectors.org/en/public-domain) 称站内下载矢量采用 CC0；仍保存每张来源，避开商标/人物肖像问题 |
| 8. [Smithsonian Open Access](https://www.si.edu/openaccess) | 历史印刷、自然标本、旅行与收藏感；适合 vintage ephemera | 官方提供 JPG、部分 TIFF；用 postcard、botanical、label 等词检索；通常需裁切清理 | [官方 FAQ](https://www.si.edu/openaccess/faq)：只选媒体本身标注 CC0 的项目；元数据开放不代表对应照片开放 |
| 9. [The Met Open Access](https://www.metmuseum.org/hubs/open-access) | 艺术剪贴、植物装饰、织物和古典图案；适合艺术手帐 | 馆藏图像及 API 数据，需选图、裁切和做透明边缘；不是现成贴纸全集 | Open Access 公版作品图像采用 CC0；不要把全站作品当公版 |
| 10. [Heritage Library](https://www.heritagetype.com/pages/free-vintage-illustrations)（待确认） | 非常贴合的复古植物、果实、动物、海洋、邮品式装饰；按小主题成套展示 | 页面列出 PNG，有些含矢量；可看 Nature by Merian、Vases & Flower Pots、Under the Sea 等示例 | 官网说可免费用于私人/商业项目，但尚未逐包检查下载内 license 是否允许作为 App 可复用贴纸分发；先用于风格候选，不标记为已获 App 素材库授权。同站字体另有 App Font License，不能当免费附送 |

CC0 是版权层面的开放，不自动解决商标、肖像及隐私权。首批优先选普通花草、纹理和作者原创线稿。下载到 App 的贴纸素材与只用作宣传页插图不同，不能仅凭“commercial use”就假设可以再分发。

## 三个可试做的主题组合
以下 HEX 与字体搭配是本次建议，不是素材网站赠送的整套主题；还未做无障碍对比度验证。每套先做同样的一页：一个问题、三张占位照片、三张文字贴纸、若干装饰。装饰色不能自动用作正文色。

| 主题 | 素材组合 | 建议配色：纸 / 墨 / 两个装饰色 | 字体建议 |
|---|---|---|---|
| A. 日常手绘 Daily Notebook | CocoMaterial + ambientCG 轻纸纹；纸条/胶带用自制简单形状 | #F6F1E7 / #302D29 / #D6A184 / #9BA98A | 英文标题 Caveat；中文/短便签 LXGW WenKai；按钮和长正文用 iOS 系统字体 |
| B. 复古自然 Botanical Scrapbook | rawpixel CC0 植物 + Smithsonian CC0 图像 + 淡纸纹 | #F1E6D2 / #3B332B / #71816A / #B77C62 | 中文 LXGW WenKai；英文标题可试系统衬线；操作控件用系统字体 |
| C. 明亮涂鸦 Playful Doodle | CocoMaterial + 精选 Kenney Scribble；Open Peeps 只作可选人物组 | #FFF8EA / #292725 / #E78363 / #88AFA3 | 英文 Caveat，中文 LXGW WenKai，正文/按钮用系统字体 |

字体来源与许可：
- [Caveat 源项目](https://github.com/googlefonts/caveat) / [OFL](https://github.com/googlefonts/caveat/blob/main/OFL.txt)。
- [LXGW WenKai](https://github.com/lxgw/LxgwWenKai)，按项目 OFL 及保留字体名称条款使用。
- OFL 字体可按许可随软件分发，必须附上适用版权/许可；不要单独售卖字体。作品文字输出不因此需要开放整个作品。系统字体通过 iOS 系统 API 使用，不把系统字体文件上传为 Firebase 可下载素材。
- 英文手写字体不代表包含中文字形；中文先做真机字形覆盖测试。

## 下一步
1. 用户先挑 A/B/C 的感觉；不需要现在选供应商大全。
2. 首批只选约 15–25 个装饰、2 个框、2 个纸条、1 个纸纹，避免九种画风混杂。
3. 建立素材清单：assetID、author、sourceURL、licenseURL、license、downloadDate、styleTags、文件格式；保存许可原文。
4. 许可通过再下载、抠图、压缩；保留源文件，App 用透明 PNG 或适合 Apple 的矢量输出。不要假设 SwiftUI Image 可以直接打开任意 SVG。
5. 用户照片上传后内容不可修改；风格通过外部边框、装饰、文字实现，不自动给用户照片加滤镜。
6. 静态主题可先随 App 附带；以后才决定是否由后端分发，避免把选素材变成先建完整后台。
