// =====================================================================
// 图（第 17 章 图版）—— 铭文与船形铜灯（Rieger 章）
// 原图：pipeline_typst/livedreligion/figures/ri_p380.jpg（662×882）
// 上：铭文拓片（展开的双耳形铜牌，4 行希腊文）；
// 中：船形铜灯照片（船身、船首卷曲、船尾、支座）；
// 下：框线内 3 行希腊文释文。
// 纯矢量重绘：轮廓 + 灰阶明暗 + 文字照录。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let u = W / 662
#set page(width: W * 1cm, height: 882 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "el")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")

#context canvas({
  draw.rect(P(0, 0), P(662, 882), fill: white, stroke: none)

  // ---- 上：铭文拓片（两耳展开牌） ----
  draw.line(P(140, 18), P(520, 14), P(530, 40), P(580, 70), P(528, 84), P(522, 190), P(540, 226), P(494, 236), P(176, 238), P(134, 226), P(152, 196), P(146, 86), P(100, 72), P(144, 42), close: true, fill: rgb("#d8d8d4"), stroke: 1pt + rgb("#444444"))
  // 拓片墨色斑驳
  for i in range(0, 40) {
    let x = 130 + calc.rem(i * 47, 380)
    let y = 40 + calc.rem(i * 31, 180)
    draw.circle(P(x, y), radius: (1 + calc.rem(i * 3, 4)) * 1pt, fill: rgb("#b0b0aa"), stroke: none)
  }
  let top = (
    "ΑΠΟΛΛΩΝΑCΤ",
    "ΤΛΝωΙ ΔΟΥΠΟC",
    "CΕΡΟΥ ΚΙΛΙC",
    "CΛΕΥC ΟΠΟC",
  )
  for (k, t) in top.enumerate() {
    draw.content(P(336, 62 + k * 42), text(size: 15pt, fill: ink)[#t], anchor: "center")
  }

  // ---- 中：船形铜灯 ----
  draw.rect(P(20, 290), P(642, 690), fill: rgb("#aeaeae"), stroke: none)
  // 船身（深色，上缘平直，下腹圆弧）
  draw.line(P(60, 470), P(560, 452), P(590, 500), P(560, 560), P(480, 590), P(360, 604), P(220, 598), P(120, 568), P(66, 520), close: true, fill: rgb("#4a4a4a"), stroke: 1pt + rgb("#222222"))
  // 船身反光
  draw.line(P(90, 480), P(560, 464), P(566, 486), P(100, 502), close: true, fill: rgb("#8a8a8a"), stroke: none)
  draw.line(P(260, 540), P(520, 524), P(540, 546), P(280, 560), close: true, fill: rgb("#787878"), stroke: none)
  // 船首（左端卷曲）
  draw.line(P(58, 472), P(50, 410), P(66, 350), P(104, 316), P(132, 326), P(128, 352), P(96, 362), P(84, 410), P(88, 470), close: true, fill: rgb("#555555"), stroke: 1pt + rgb("#222222"))
  draw.line(P(64, 352), P(106, 326), P(122, 338), P(90, 360), close: true, fill: rgb("#b8b8b8"), stroke: 0.8pt + rgb("#333333"))
  // 船尾（右侧高翘，尖首，卷涡饰）
  draw.line(P(560, 452), P(590, 396), P(598, 330), P(586, 292), P(604, 304), P(606, 388), P(588, 450), close: true, fill: rgb("#555555"), stroke: 1pt + rgb("#222222"))
  // 卷涡（右侧）
  draw.circle(P(516, 508), radius: 22pt, fill: rgb("#b0b0b0"), stroke: 1.4pt + rgb("#222222"))
  draw.circle(P(516, 508), radius: 6pt, fill: rgb("#333333"), stroke: none)
  draw.line(P(540, 486), P(576, 470), stroke: 2pt + rgb("#333333"))
  // 长槽与横杆
  draw.line(P(140, 470), P(500, 452), P(500, 470), P(142, 488), close: true, fill: rgb("#bcbcbc"), stroke: 1pt + rgb("#222222"))
  draw.line(P(128, 452), P(510, 434), stroke: 3pt + rgb("#333333"))
  // 船底支座
  draw.line(P(348, 610), P(360, 680), P(470, 688), P(486, 612), close: true, fill: rgb("#8c8c8c"), stroke: 1pt + rgb("#333333"))
  for k in range(0, 5) {
    draw.line(P(364 + k * 22, 630), P(370 + k * 22, 680), stroke: 1.2pt + rgb("#555555"))
  }
  // 船身刻字痕迹
  for k in range(0, 8) {
    draw.line(P(150 + k * 18, 496), P(160 + k * 18, 512), stroke: 0.8pt + rgb("#d0d0d0"))
  }
  // 台面线
  draw.line(P(20, 690), P(642, 690), stroke: 2pt + rgb("#333333"))

  // ---- 下：释文框（3 行） ----
  draw.rect(P(44, 736), P(620, 876), fill: white, stroke: 1pt + rgb("#666666"))
  let bot = (
    "ΕΤΟΥCΒΛCΘΕωΤ·ΔΙ·Γ·ΒΛΙΘΜΑΡΗΙ",
    "ΚΕΡΔωΝΙΔΟCωΡΟΥΕΚΤωΝ",
    "ΙΔΙωΝΑΝΕΘΗΚΕΝ",
  )
  for (k, t) in bot.enumerate() {
    draw.content(P(58, 766 + k * 38), text(size: 13pt, fill: ink)[#t], anchor: "west")
  }
})
