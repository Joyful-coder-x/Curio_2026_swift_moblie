# Everyday Notebook / 日常线稿

状态：首批真实资源已入库；视觉默认值为待评审草案。资源入库不代表 iOS 已接入。

## 视觉方向
- 目标感受：日常、温暖、留白、轻手工感。
- 关键词：everyday journal, hand-drawn, analog notebook, cozy, minimal scrapbook。
- 核心图案：咖啡杯、咖啡壶、书本、简单花叶、唱片。
- 选材原则：同主题保持笔触/材质统一，照片与文字为主，装饰为辅。
- 具体限制：保留原始 SVG；筛选笔触。不要把纸纹做成明显污渍或强烈折痕。

## 配色 / Color tokens
以下为 CURIO 配色建议，不是原素材库官方主题。

| Token | sRGB HEX |
|---|---|
| paper | `#F6F1E7` |
| ink | `#302D29` |
| accent1 | `#9BA98A` |
| accent2 | `#D6A184` |

底色可由用户更改；主题切换不得覆盖显式自定义值。ink 只表示默认推荐，任意底色下仍需检查正文对比度。

## 字体 / Typography
- 英文标题：Caveat；Caveat 已共享收录于 `../../journal-shared/fonts/`，附 OFL。Georgia 在 iOS 通过系统字体 API 使用，不复制系统字体文件。
- 中文标题与便签：推荐 [霞鹜文楷](https://github.com/lxgw/LxgwWenKai)，本次未打包中文字库；当前回退系统字体。正式接入前选择字重/体积并附其 OFL，不能声明已嵌入。
- 按钮、状态、长正文：iOS 系统字体，支持 Dynamic Type。英文字体不保证中文字形覆盖。

## 背景 / Background
- 推荐底色：`#F6F1E7`；纹样：`horizontal-lines`；纹样色默认 ink，建议 opacity=0.075。
- 本包 `paper-grain.png` 是256×256透明、周期性生成的低对比纹理；平铺时采用256pt逻辑尺寸，不随页高拉伸。
- 质感来自可复现的数学函数；不是原库纸张扫描，也不是生成式 AI 图像。水彩主题仅模拟淡彩起伏。
- 纹样由绘制程序生成，不能烘焙进底色图片；点阵/格/线/无和纹样颜色独立。

## 已收录第三方资源
主来源：[CocoMaterial](https://cocomaterial.com/)。逐文件许可和校验值见 `asset-manifest.json`。

| File | Author | Rights | Source |
|---|---|---|---|
| `stickers/coco-3250-water-lily-3.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/3250/) |
| `stickers/coco-3249-water-lily-2.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/3249/) |
| `stickers/coco-2203-coffee-maker.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/2203/) |
| `stickers/coco-2205-cup-2.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/2205/) |
| `stickers/coco-3284-vinyl-record-1.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/3284/) |
| `stickers/coco-3285-vinyl-record-2.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/3285/) |
| `stickers/coco-2654-book-with-bookmark.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/2654/) |
| `stickers/coco-2653-bookmark.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/2653/) |
| `stickers/coco-160-sun.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/160/) |
| `stickers/coco-731-rain-2.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/731/) |
| `stickers/coco-1286-rainbow-1.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/1286/) |
| `stickers/coco-573-wind.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/573/) |
| `stickers/coco-1371-umbrella-1.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/1371/) |
| `stickers/coco-1485-movie-camera.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/1485/) |
| `stickers/coco-2537-picture-1.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/2537/) |
| `stickers/coco-1873-temperature.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/1873/) |
| `stickers/coco-2532-photo-camera-1.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/2532/) |
| `stickers/coco-2937-classic-guitar.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/2937/) |
| `stickers/coco-2938-violin.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/2938/) |
| `stickers/coco-2535-polaroid-1.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/2535/) |
| `stickers/coco-2945-harp.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/2945/) |
| `stickers/coco-2943-flute-1.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/2943/) |
| `stickers/coco-2941-harmonica.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/2941/) |
| `stickers/coco-2986-double-bass.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/2986/) |
| `stickers/coco-2940-maracas.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/2940/) |
| `stickers/coco-2985-cello.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/2985/) |
| `stickers/coco-2996-snowflake.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/2996/) |
| `stickers/coco-3184-cassette.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/3184/) |
| `stickers/coco-3303-corn-cakes.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/3303/) |
| `stickers/coco-2992-rain-puddle.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/2992/) |
| `stickers/coco-2987-accordion.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/2987/) |
| `stickers/coco-3311-oat-grains.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/3311/) |
| `stickers/coco-3306-hazelnuts.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/3306/) |
| `stickers/coco-3378-grains-of-rice-1.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/3378/) |
| `stickers/coco-3437-juice-extractor-1.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/3437/) |
| `stickers/coco-3336-fruits-7.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/3336/) |
| `stickers/coco-3307-peanut-1.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/3307/) |
| `stickers/coco-3440-lemon-juice.svg` | CocoMaterial contributors | CC0-1.0 | [source](https://cocomaterial.com/api/vectors/3440/) |

另含项目绘制的相框、便签轮廓和周期纹理。SVG 是设计源格式，不保证 SwiftUI Image 可直接显示；iOS 导入时转换为支持的 PDF/PNG，并保留原 SVG。植物 WebP 保留原纸底；iOS 最终可无损解码并转为 PNG 资源。

## 使用与验收
阅读 [实施规范](../../../docs/design/JOURNAL_THEME_IMPLEMENTATION.md)。三主题共享五种排版；示例默认布局 `alternating` 仅为演示，不把主题与布局绑定。加载资源须在运行时离线可用，不依赖原网站。
