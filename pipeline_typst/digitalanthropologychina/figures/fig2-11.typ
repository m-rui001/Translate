// ============================================================
// 图 2.11 Mindy 视频评论区截图（矢量重绘）
// 原图：digitalanthropologychina/figures/fig2-11.jpeg（547×971）
// 说明：重绘上方装修现场画面、粉红色英文字幕叠加与下方抖音评论面板。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 8.0
#let H = W * 971 / 547
#let u = W / 547
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Segoe UI Emoji", "Arial"), lang: "zh")

#let P(x, y) = (x * u, -y * u)

#context canvas({
  import draw: *
  // 满幅白色底板
  draw.rect(P(0, 0), P(547, 971), fill: white, stroke: none)

  // ---------- 上方视频画面：装修前的毛坯房间 ----------
  draw.rect(P(0, 0), P(547, 212), fill: rgb("#c9c3b4"), stroke: none)
  // 左右黑边
  draw.rect(P(0, 0), P(30, 212), fill: rgb("#161616"), stroke: none)
  draw.rect(P(517, 0), P(547, 212), fill: rgb("#161616"), stroke: none)
  // 左侧受光墙面与窗框
  draw.rect(P(30, 0), P(118, 212), fill: rgb("#e2ddd0"), stroke: none)
  draw.line(P(30, 0), P(95, 212), stroke: 0.8pt + rgb("#c4bdae"))
  // 室内：地面、玻璃推拉门、脚手架
  draw.rect(P(118, 0), P(517, 118), fill: rgb("#7d766b"), stroke: none)
  draw.rect(P(150, 14), P(322, 108), fill: rgb("#6a6a64"), stroke: 1.2pt + rgb("#3c3b37"))
  draw.line(P(236, 14), P(236, 108), stroke: 1.0pt + rgb("#3c3b37"))
  draw.rect(P(335, 0), P(500, 122), fill: rgb("#5f5b52"), stroke: none)
  // 金属脚手架管
  draw.line(P(392, 0), P(388, 190), stroke: 2.4pt + rgb("#8d8b85"))
  draw.line(P(345, 44), P(440, 42), stroke: 2.4pt + rgb("#8d8b85"))
  draw.line(P(344, 150), P(500, 146), stroke: 1.8pt + rgb("#9a9892"))
  draw.line(P(470, 0), P(472, 160), stroke: 1.8pt + rgb("#9a9892"))
  // 下方地面与杂物
  draw.rect(P(30, 160), P(547, 212), fill: rgb("#a69f92"), stroke: none)
  draw.rect(P(300, 168), P(430, 205), fill: rgb("#bdb6a8"), stroke: none)
  draw.rect(P(440, 176), P(500, 206), fill: rgb("#c8c1b2"), stroke: none)
  // 叠加字幕：白字蓝边
  draw.content(P(228, 18), anchor: "center", text(size: 10.8pt, weight: "bold", fill: white, stroke: 1.2pt + rgb("#4a63c8"), tracking: 0.04em)[这是装修前整体生])

  // ---------- 评论面板（白色圆角顶） ----------
  draw.rect(P(0, 212), P(547, 971), fill: white, stroke: none, radius: 18 * u)
  draw.rect(P(0, 230), P(547, 971), fill: white, stroke: none)

  // 标签栏：评论 30 / 赞 36，以及全屏与关闭按钮
  draw.content(P(20, 250), anchor: "west", text(size: 11.8pt, weight: "bold", fill: luma(20))[评论 30])
  draw.content(P(142, 250), anchor: "west", text(size: 11.6pt, fill: rgb("#8a8a8a"))[赞 36])
  draw.circle(P(454, 250), radius: 15 * u, fill: rgb("#f4f4f4"), stroke: none)
  draw.line(P(448, 254), P(448, 246), P(456, 246), stroke: 1.2pt + luma(30))
  draw.line(P(451, 249), P(456, 246), stroke: 1.2pt + luma(30))
  draw.circle(P(511, 250), radius: 15 * u, fill: rgb("#f4f4f4"), stroke: none)
  draw.line(P(505, 244), P(517, 256), stroke: 1.3pt + luma(30))
  draw.line(P(505, 256), P(517, 244), stroke: 1.3pt + luma(30))
  draw.line(P(0, 280), P(547, 280), stroke: 0.6pt + rgb("#efefef"))

  // 头像色块与用户名模糊条
  let avatar(x, y, col) = draw.rect(P(x, y), P(x + 32, y + 34), fill: col, stroke: none, radius: 3 * u)
  let blur(x, y, w, col) = draw.rect(P(x, y), P(x + w, y + 10), fill: col, stroke: none, radius: 4 * u)
  // 爱心与心碎图标
  let heart(x, y, broken: false) = {
    let c = rgb("#8a8a8a")
    let p = (
      (x, y + 4), (x - 8, y - 4), (x - 8, y - 9), (x - 4, y - 11), (x, y - 7),
      (x + 4, y - 11), (x + 8, y - 9), (x + 8, y - 4), (x, y + 4),
    )
    draw.line(..p.map(q => P(q.at(0), q.at(1))), stroke: 1.1pt + c, fill: none)
    if broken {
      draw.line(P(x, y - 8), P(x - 2, y - 3), P(x + 2, y), P(x, y + 3), stroke: 1.0pt + c)
    }
  }
  let meta(x, y) = draw.content(P(x, y), anchor: "west", text(size: 7.6pt, fill: rgb("#9a9a9a"))[2023-10-17 · 湖北])
  let reply(x, y) = draw.content(P(x + 166, y), anchor: "west", text(size: 7.8pt, fill: rgb("#8a8a8a"))[回复])

  // 评论 1
  avatar(26, 299, rgb("#2b2b2b"))
  draw.content(P(77, 301), anchor: "west", text(size: 8.8pt, weight: "bold", fill: rgb("#e0407a"))[快完成了])
  draw.content(P(77, 332), anchor: "west", text(size: 9.8pt, fill: luma(25))[快了嘛])
  meta(77, 362); reply(77, 362)
  heart(451, 362); heart(509, 362, broken: true)

  // 回复 1（含英文字幕叠加）
  avatar(92, 400, rgb("#e6c3a5"))
  draw.rect(P(98, 407), P(122, 423), fill: rgb("#d8d3cc"), stroke: none)
  draw.content(P(128, 430), anchor: "west", text(size: 9.8pt, fill: luma(25))[是的嘛，打工人要开始工作了😜])
  meta(128, 468); reply(128, 468)
  draw.content(P(113, 461), anchor: "west", text(size: 11.0pt, fill: rgb("#e0407a"))[是的，工人即将开始工作])
  heart(451, 459); heart(509, 459, broken: true)

  // 评论 2
  avatar(26, 522, rgb("#8d7f76"))
  draw.content(P(77, 552), anchor: "west", text(size: 9.8pt, fill: luma(25))[加油 🫰 🫰])
  meta(77, 583); reply(77, 583)
  heart(451, 583); heart(509, 583, broken: true)

  // 回复 2（表情）
  avatar(92, 615, rgb("#e8c7c9"))
  draw.rect(P(98, 620), P(122, 640), fill: rgb("#d8d5d2"), stroke: none)
  draw.content(P(130, 646), anchor: "west", text(size: 11pt, fill: luma(25))[🤗])
  meta(130, 679); reply(130, 679)
  heart(451, 679); heart(509, 679, broken: true)

  // 评论 3
  avatar(26, 728, rgb("#e58a86"))
  draw.content(P(77, 758), anchor: "west", text(size: 9.8pt, fill: luma(25))[恩施房租贵不😂])
  meta(77, 789); reply(77, 789)
  heart(451, 789); heart(509, 789, broken: true)

  // 回复 3
  avatar(92, 818, rgb("#e2b58e"))
  draw.rect(P(98, 823), P(122, 840), fill: rgb("#cfcbc6"), stroke: none)
  draw.content(P(128, 847), anchor: "west", text(size: 9.8pt, fill: luma(25))[有点贵，])
  meta(128, 879); reply(128, 879)
  heart(451, 879); heart(509, 879, broken: true)

  // 底部露出下一行评论
  draw.circle(P(52, 944), radius: 18 * u, fill: rgb("#8a7f76"), stroke: none)
  draw.content(P(82, 946), anchor: "west", text(size: 9.0pt, fill: rgb("#9a9a9a"))[恩施梵谷瑜伽星星 ⭐])
})
