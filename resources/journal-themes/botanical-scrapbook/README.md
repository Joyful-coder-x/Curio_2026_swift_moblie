# Botanical Scrapbook / 复古植物剪贴

当前方向：略微泛黄的旧植物图鉴。用麦黄色纸、暖褐油墨和低饱和橄榄绿；用户贡献的照片保留原色。

## 视觉方向
- 目标感受：自然观察、收藏、细腻、复古剪贴感。
- 关键词：botanical journal, vintage ephemera, herbarium, naturalist notebook, antique paper。
- 核心图案：茉莉枝叶、Didelta 花叶、标本标签、纸片边框。
- 选材原则：同主题保持笔触/材质统一，照片与文字为主，装饰为辅。
- 具体限制：选取贴纸时读取 theme.json 中的 resources.stickers。12 张 PNG 是基于相应公版植物图版生成的透明白边衍生插画；illustrations/ 存放带纸底的历史参考原件。不能把其他 CC BY/CC BY-SA 版本混作 CC0。

## 配色 / Color tokens
以下为 CURIO 配色建议，不是原素材库官方主题。

| Token | sRGB HEX |
|---|---|
| paper | `#ECDEBF` |
| ink | `#483A2C` |
| accent1 | `#788065` |
| accent2 | `#AB7967` |

底色可由用户更改；主题切换不得覆盖显式自定义值。ink 只表示默认推荐，任意底色下仍需检查正文对比度。

## 字体 / Typography
- 英文标题：Georgia；Caveat 已共享收录于 `../../journal-shared/fonts/`，附 OFL。Georgia 在 iOS 通过系统字体 API 使用，不复制系统字体文件。
- 中文标题与便签：推荐 [霞鹜文楷](https://github.com/lxgw/LxgwWenKai)，本次未打包中文字库；当前回退系统字体。正式接入前选择字重/体积并附其 OFL，不能声明已嵌入。
- 按钮、状态、长正文：iOS 系统字体，支持 Dynamic Type。英文字体不保证中文字形覆盖。

## 背景 / Background
- 推荐底色：`#ECDEBF`；纹样：`dots`；纹样色默认 ink，建议 opacity=0.075。
- 本包 `kraft-grain.png` 是256×256透明、周期性生成的低对比纹理；平铺时采用256pt逻辑尺寸，不随页高拉伸。
- 质感来自可复现的数学函数；不是原库纸张扫描，也不是生成式 AI 图像。水彩主题仅模拟淡彩起伏。
- 纹样由绘制程序生成，不能烘焙进底色图片；点阵/格/线/无和纹样颜色独立。

## 已收录第三方资源
主来源：[rawpixel / Biodiversity Heritage Library, via Wikimedia Commons public-domain versions](https://www.rawpixel.com/category/53/public-domain)。逐文件许可和校验值见 `asset-manifest.json`。

| File | Author | Rights | Source |
|---|---|---|---|
| `illustrations/didelta.webp` | Pierre-Joseph Redouté; digital enhancement rawpixel; original BHL | Public-Domain-Mark-1.0 | [source](https://commons.wikimedia.org/wiki/File:Didelta_tetragoniaefolia_Redout%C3%A9.jpg) |
| `illustrations/spanish-jasmine.webp` | Pierre-Joseph Redouté; digital version credited to rawpixel / BHL | Public-Domain-Mark-1.0 | [source](https://commons.wikimedia.org/wiki/File:Image-from-rawpixel-id-263765-jpeg.jpg) |
| `illustrations/commons-126246930.webp` | Pierre-Joseph Redouté | Public-Domain-Mark-1.0 | [source](https://commons.wikimedia.org/wiki/File:Craspedia_glauca_Labillardi%C3%A8re.jpg) |
| `illustrations/commons-125619694.webp` | Pierre-Joseph Redouté | Public-Domain-Mark-1.0 | [source](https://commons.wikimedia.org/wiki/File:Anigozanthos_rufus_Labillardi%C3%A8re.jpg) |
| `illustrations/commons-125966425.webp` | Pierre-Joseph Redouté | Public-Domain-Mark-1.0 | [source](https://commons.wikimedia.org/wiki/File:Chorizema_ilicifolium_Labillardi%C3%A8re.jpg) |
| `illustrations/commons-125357782.webp` | Pierre-Joseph Redouté | Public-Domain-Mark-1.0 | [source](https://commons.wikimedia.org/wiki/File:Banksia_nivea_Labillardi%C3%A8re.jpg) |
| `illustrations/commons-131882094.webp` | Pierre-Joseph Redouté | Public-Domain-Mark-1.0 | [source](https://commons.wikimedia.org/wiki/File:Antholoma_montana.jpg) |
| `illustrations/commons-125350637.webp` | Pierre-Joseph Redouté | Public-Domain-Mark-1.0 | [source](https://commons.wikimedia.org/wiki/File:Banksia_repens_Labillardi%C3%A8re.jpg) |
| `illustrations/commons-125982129.webp` | Pierre-Joseph Redouté | Public-Domain-Mark-1.0 | [source](https://commons.wikimedia.org/wiki/File:Eucalyptus_cornuta_Labillardi%C3%A8re.jpg) |
| `illustrations/commons-126503261.webp` | Pierre-Joseph Redouté | Public-Domain-Mark-1.0 | [source](https://commons.wikimedia.org/wiki/File:Eucalyptus_globulus_Labillardi%C3%A8re.jpg) |
| `illustrations/commons-131287479.webp` | Pierre-Joseph Redouté | Public-Domain-Mark-1.0 | [source](https://commons.wikimedia.org/wiki/File:Dracophyllum_verticillatum.jpg) |
| `illustrations/commons-126479770.webp` | Pierre-Joseph Redouté | Public-Domain-Mark-1.0 | [source](https://commons.wikimedia.org/wiki/File:Exocarpos_cupressiformis_Labillardi%C3%A8re.jpg) |

另含项目绘制的相框、便签轮廓和周期纹理。SVG 是设计源格式，不保证 SwiftUI Image 可直接显示；iOS 导入时转换为支持的 PDF/PNG，并保留原 SVG。植物 WebP 用于追溯原图；iOS 素材目录中的 plant-* 使用透明白边 PNG。

## 使用与验收
阅读 [实施规范](../../../docs/design/JOURNAL_THEME_IMPLEMENTATION.md)。三主题共享五种排版；示例默认布局 `left-aligned` 仅为演示，不把主题与布局绑定。加载资源须在运行时离线可用，不依赖原网站。
