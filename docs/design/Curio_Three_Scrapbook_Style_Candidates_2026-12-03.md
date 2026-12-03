# CURIO 第一版：三个手帐主题样板
日期：2026-12-03。状态：推荐候选，尚未作为最终视觉方案批准。只做三个主题，不扩大第一版主题数量。

## 选择依据
在前轮找到的来源里，优先考虑可复用许可、可用素材广度、彼此区分度及手帐适配度；不是对所有网站素材数量的完整排名。主题名称、配色和模板处理是 CURIO 的建议，原库图仅说明笔触/图案，不是已经完成的 App 模板。
三套分别是物件线稿、写实复古植物、夸张彩色涂鸦。它们共用既定纵向时间顺序布局、九人上限、照片固定锚点和稳定叠放顺序；照片内容不加滤镜、不重新裁切。

## 1. 日常线稿 — Everyday Notebook
主库：[CocoMaterial](https://cocomaterial.com/)；纸纹可选前轮 ambientCG Paper001。
原库示例：
![Cup 2](https://cocomaterial.com/media/food_cup.svg)
![Coffee maker](https://cocomaterial.com/media/food_coffee_maker_SNlEzZT.svg)
以上为官方 API 所列资产：Cup 2（2205）、Coffee maker（2203）。
- 感觉：像在普通笔记本上记录一天，温暖、轻松、朴拙，有空白感。
- 关键词：everyday journal、hand-drawn、monoline、analog notebook、cozy、minimal scrapbook。
- 关键图案：杯子、咖啡壶、日常小物、简单花叶；搭配短线、手绘圈和纸条。后者是待制作的配套设计，不代表两张示例已包含它们。
- 笔触：黑白轮廓，不完全规则的形状；限制装饰色数量，避免人物场景喧宾夺主。
- 配色建议：纸 #F6F1E7；墨 #302D29；鼠尾草绿 #9BA98A；陶土 #D6A184。
- 字体建议：中文 LXGW WenKai，英文标题 Caveat；操作控件/长正文用系统字体。字体不假设包含在图片素材包里。
- 模板处理建议：浅纸底、细线相框、较小物件贴纸，照片周围保留空白。
- 材料充足依据：本次直接请求官方 API 返回 totalVectors=3386；coffee 检索为11项，plant为95项（搜索结果可能含标签近似匹配，不等于全部已经精选可用）。能覆盖多个日常主题，不只是单张插画。
- 缺口：仍需统一相框、便签和纸胶带；素材线条不完全相同，首批要筛选。
- 授权：[官方许可页](https://cocomaterial.com/license)，前轮查得 CC0；具体字体许可另查。本轮只读取示例与元数据，未打包整个库。

## 2. 复古植物剪贴 — Botanical Scrapbook
主库：[rawpixel Public Domain](https://www.rawpixel.com/category/53/public-domain)，优先 Redouté 植物系列。
原库发布者示例：
![Vintage red rose poster — Pierre-Joseph Redouté / rawpixel](https://live.staticflickr.com/7831/40199137103_dfb7e2ae1d_b.jpg)
此示例由 rawpixel 官方 Flickr 账号发布，来源：
https://www.flickr.com/photos/vintage_illustration/40199137103
署名：Pierre-Joseph Redouté；digitally enhanced by rawpixel.com。
该 Flickr 版本明确要求 CC BY 4.0 署名，不将它误记为无署名 CC0。
另一个已核查的 CC0 项目：[Yellow Rose](https://www.rawpixel.com/image/2872051/free-illustration-image-flower-rose-redoute)，原件来自 Biodiversity Heritage Library。后续素材包优先从原站逐项挑选明确 CC0 文件。
- 感觉：旧植物图鉴、自然观察册、压花收藏本，安静、细腻、有年代感。
- 关键词：botanical journal、vintage ephemera、herbarium、naturalist notebook、antique paper、pressed-flower aesthetic。
- 关键图案：玫瑰、叶片、枝条、植物标本式插图、小标签；日期章/票据为可搭配方向，不假定此花卉系列全部自带。
- 笔触：细致写实的植物绘图、自然颜色与暖纸底；不是现代扁平花朵。
- 配色建议：旧纸 #F1E6D2；深褐 #3B332B；苔绿 #71816A；暗玫瑰 #B67870。
- 字体建议：中文 LXGW WenKai，英文少量系统衬线标题；正文保证可读，不把所有文字做成小号古典花体。
- 模板处理建议：纸片式照片框，花叶集中边角，便签像标本标签；不对用户照片做复古滤镜。
- 材料充足依据：原站有系列检索及同作者多件植物作品，可选同源图像避免杂乱；Yellow Rose 页列出 JPEG/TIFF、高分辨率5062×7052。没有逐张下载清点整个系列。
- 缺口：往往需要抠图、清理纸底、制作轻量 PNG；纸纹、胶带和文字标签需补齐。
- 许可必须逐项核对；Public Domain 专区不代表所有 rawpixel 图片均可用。
来源：https://www.rawpixel.com/search/redoute

## 3. 明亮随性涂鸦 — Playful Doodle
主库：[Open Doodles](https://www.opendoodles.com/)，由 Pablo Stanley 创作。
原库示例：
![Coffee — Open Doodles by Pablo Stanley](https://opendoodles.s3-us-west-1.amazonaws.com/coffee.png)
![Sitting reading — Open Doodles by Pablo Stanley](https://opendoodles.s3-us-west-1.amazonaws.com/sitting-reading.png)
- 感觉：朋友在本子上随手画、俏皮、松弛，允许夸张不完美。
- 关键词：playful doodle、bold outline、naive illustration、expressive、color-pop、casual sketchbook。
- 关键图案：抱咖啡杯的人、读书人物、跳舞/自拍/宠物等生活场景；搭配粗线和不规则色块。星星、箭头等辅助贴纸需另外挑选或制作，非这两张图自带全集。
- 笔触：粗黑线、不规则外轮廓、夸张比例；颜色作为醒目的点缀。
- 配色建议：浅纸 #FFF8EA；黑墨 #242424；珊瑚 #F29B91；明黄 #F2CB61；天蓝 #87B8D5。
- 配色说明：原库示例已有黑线与珊瑚色，新增黄/蓝是主题建议，不冒充原库原始色号；首批控制同页色彩数量。
- 字体建议：英文 Caveat，中文 LXGW WenKai；操作控件与长正文使用系统字体。
- 模板处理建议：比主题1更厚的边框、更大的彩色色块和文字贴纸；人物是局部装饰，不占据贡献照片的固定位置。
- 材料充足依据：官网直接列出多个日常情景，提供 SVG/PNG 和源文件；对第一版精选贴纸组足够，但品类广度少于 CocoMaterial，不能称作包含纸胶带/相框/纹理的完整手帐包。
- 缺口：需要小型辅助符号、相框和便签；可从 CocoMaterial 挑形状再依法统一笔触，避免随便混贴。
- 授权：[官方 About](https://www.opendoodles.com/about) 明确 CC0。
- 为什么没选 Kenney 作为主库：Scribble Platformer 是100个文件的CC0游戏素材，但较多平台地块/游戏组件，和生活手帐的主题适配度较弱。

## 比较与后续
| 对比 | 日常线稿 | 复古植物 | 明亮涂鸦 |
|---|---|---|---|
| 核心图像 | 小物件线稿 | 写实花叶 | 夸张生活人物 |
| 视觉密度 | 留白较多 | 边角剪贴、细节丰富 | 大色块和粗线 |
| 色彩 | 暖中性+少量低饱和色 | 暖纸+自然色 | 浅底+鲜明点色 |
| 手工感 | 随手记 | 收藏与拼贴 | 随手画 |
| 主要工作 | 统一线条 | 抠图压缩 | 补小型装饰、避免人物太大 |

所有 HEX、字体、边框与便签处理都是建议，尚未进行对比度和真机测试。三套只改变视觉表达，不更改已经确认的游戏/协作规则。
下一步：用户逐套指出喜欢/不喜欢的部分，再做同样内容的一页 Style Tile；之后才下载整理各自素材 ZIP。本轮未生成图片，也未制作 ZIP。
