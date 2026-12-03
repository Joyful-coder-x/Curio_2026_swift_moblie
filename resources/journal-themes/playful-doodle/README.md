# Playful Doodle / 明亮随性涂鸦

状态：首批真实资源已入库；视觉默认值为待评审草案。资源入库不代表 iOS 已接入。

## 视觉方向
- 目标感受：松弛、俏皮、朋友随手画、活泼。
- 关键词：playful doodle, bold outline, naive illustration, expressive, color-pop。
- 核心图案：抱咖啡杯的人、读书人物、自拍、跳舞、爱心、宠物。
- 选材原则：同主题保持笔触/材质统一，照片与文字为主，装饰为辅。
- 具体限制：原库素材主要为黑线与珊瑚色；黄蓝是项目配色建议，不假称原库自带。人物贴纸宜局部使用，不盖住全部贡献照片。

## 配色 / Color tokens
以下为 CURIO 配色建议，不是原素材库官方主题。

| Token | sRGB HEX |
|---|---|
| paper | `#FFF8EA` |
| ink | `#242424` |
| accent1 | `#F29B91` |
| accent2 | `#87B8D5` |
| accent3 | `#F2CB61` |

底色可由用户更改；主题切换不得覆盖显式自定义值。ink 只表示默认推荐，任意底色下仍需检查正文对比度。

## 字体 / Typography
- 英文标题：Caveat；Caveat 已共享收录于 `../../journal-shared/fonts/`，附 OFL。Georgia 在 iOS 通过系统字体 API 使用，不复制系统字体文件。
- 中文标题与便签：推荐 [霞鹜文楷](https://github.com/lxgw/LxgwWenKai)，本次未打包中文字库；当前回退系统字体。正式接入前选择字重/体积并附其 OFL，不能声明已嵌入。
- 按钮、状态、长正文：iOS 系统字体，支持 Dynamic Type。英文字体不保证中文字形覆盖。

## 背景 / Background
- 推荐底色：`#FFF8EA`；纹样：`none`；纹样色默认 ink，建议 opacity=0.075。
- 本包 `watercolor-wash.png` 是256×256透明、周期性生成的低对比纹理；平铺时采用256pt逻辑尺寸，不随页高拉伸。
- 质感来自可复现的数学函数；不是原库纸张扫描，也不是生成式 AI 图像。水彩主题仅模拟淡彩起伏。
- 纹样由绘制程序生成，不能烘焙进底色图片；点阵/格/线/无和纹样颜色独立。

## 已收录第三方资源
主来源：[Open Doodles / Pablo Stanley](https://www.opendoodles.com/)。逐文件许可和校验值见 `asset-manifest.json`。

| File | Author | Rights | Source |
|---|---|---|---|
| `stickers/petting.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/sitting-reading.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/selfie.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/loving.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/coffee.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/dancing.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/rolling.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/jumping.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/ice-cream.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/levitate.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/clumsy.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/running.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/sitting.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/moshing.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/dog-jump.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/roller-skating.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/groovy.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/ballet.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/laying.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/meditating.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/sprinting.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/float.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/plant.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/chilling.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/strolling.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/Doggie.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/sleek.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/reading.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/swinging.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/unboxing.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |
| `stickers/reading-side.svg` | Pablo Stanley | CC0-1.0 | [source](https://www.opendoodles.com/) |

另含项目绘制的相框、便签轮廓和周期纹理。SVG 是设计源格式，不保证 SwiftUI Image 可直接显示；iOS 导入时转换为支持的 PDF/PNG，并保留原 SVG。植物 WebP 保留原纸底；iOS 最终可无损解码并转为 PNG 资源。

## 使用与验收
阅读 [实施规范](../../../docs/design/JOURNAL_THEME_IMPLEMENTATION.md)。三主题共享五种排版；示例默认布局 `organic` 仅为演示，不把主题与布局绑定。加载资源须在运行时离线可用，不依赖原网站。
