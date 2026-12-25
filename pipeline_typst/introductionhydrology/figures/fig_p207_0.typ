// =====================================================================
// 图 p207_0 —— 水彩漫画：冰面上的两个人在冰隙边，附芬兰语文字说明
// 原图：figures/fig_p207_0.png（591 × 422 px）
// 说明：原图为水彩/墨线漫画；用简化矢量线描与淡蓝灰填色重绘场景，
//       并完整保留底部两行芬兰语文字（人物与冰雪为示意近似）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let H = 422 / 591 * W
#let u = W / 591
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(591, 422), fill: white, stroke: none)

  // 画面框
  draw.rect(P(6, 6), P(586, 382), stroke: 1.2pt)

  // 天空（淡蓝灰）
  draw.rect(P(8, 8), P(584, 120), fill: rgb("#e8eef2"), stroke: none)
  // 远山
  draw.line(P(8, 122), P(70, 104), P(130, 116), P(200, 98), P(280, 118), P(360, 108), P(440, 120), P(520, 106), P(584, 120),
    P(584, 132), P(8, 132), close: true, fill: rgb("#d8e0e4"), stroke: 0.5pt + luma(130))
  // 远岸林带（右侧）
  for i in range(26) {
    let x = 330 + calc.rem(i * 19, 240)
    draw.line(P(x, 126), P(x - 6, 108), P(x + 6, 108), close: true, fill: rgb("#7d8b7a"), stroke: none)
  }
  // 雪原
  draw.rect(P(8, 130), P(584, 380), fill: rgb("#f4f6f7"), stroke: none)
  // 冰面淡蓝阴影
  draw.line(P(8, 190), P(120, 168), P(250, 176), P(380, 150), P(584, 140), P(584, 240), P(8, 240), close: true,
    fill: rgb("#e4ecf0"), stroke: none)

  // 左侧栅栏柱
  for i in range(5) {
    let x = 24 + i * 28
    draw.line(P(x, 116), P(x, 190), stroke: 1.0pt + luma(50))
    draw.line(P(x - 16, 140 + i * 4), P(x + 18, 136 + i * 4), stroke: 0.6pt + luma(50))
  }

  // 冰面裂隙/冰脊（弯曲斜带，左侧）
  let ridge = ()
  for i in range(41) {
    let t = i / 40
    let x = 12 + 180 * t
    let y = 296 - 34 * calc.sin(t * 3.6) - 22 * t
    ridge.push((x, y))
  }
  for k in range(16) {
    let (x, y) = ridge.at(k * 2)
    draw.line(P(x, y + 16), P(x + 12, y - 14), stroke: 0.7pt + luma(120))
  }
  draw.line(..ridge.map(((x, y)) => P(x, y)), stroke: 0.7pt + luma(120))

  // 前景水面/暗色冰缝（下方深色斜带）
  draw.line(P(310, 382), P(360, 330), P(460, 300), P(584, 280), P(584, 382), close: true,
    fill: rgb("#4a4a4a"), stroke: none)
  // 深色水边纹理
  for i in range(22) {
    let x = 370 + calc.rem(i * 31, 200)
    let y = 310 + calc.rem(i * 13, 62)
    draw.line(P(x, y), P(x + 36, y - 8), stroke: 1.6pt + luma(30))
  }

  // 冰上躺卧者（左侧）
  draw.line(P(50, 300), P(80, 268), P(126, 262), P(150, 280), P(130, 308), P(84, 314), close: true,
    fill: rgb("#2e2e2e"), stroke: 0.8pt)
  draw.circle(P(146, 262), radius: 10 * u, fill: rgb("#3a3a3a"), stroke: 0.6pt)
  // 站立者（右侧，深色大衣，面向左）
  draw.line(P(352, 296), P(340, 232), P(360, 204), P(402, 208), P(416, 252), P(430, 330), P(392, 340), P(376, 288),
    close: true, fill: rgb("#2b2b2b"), stroke: 0.8pt)
  draw.circle(P(372, 194), radius: 12 * u, fill: rgb("#2b2b2b"), stroke: 0.8pt)
  draw.line(P(356, 204), P(348, 244), P(368, 250), stroke: 1.6pt + rgb("#2b2b2b"))
  // 手杖
  draw.line(P(346, 252), P(344, 320), stroke: 1.4pt)

  // 右侧草丛/坡地
  draw.line(P(460, 300), P(500, 286), P(584, 280), stroke: 0.8pt)
  for i in range(30) {
    let x = 470 + calc.rem(i * 13, 110)
    let y = 292 - (calc.rem(i, 5)) * 4
    draw.line(P(x, y), P(x + 3, y - 10), stroke: 0.5pt + luma(80))
  }

  // 底部芬兰语文字（两行）
  draw.content(P(8, 398), text(size: 7.0pt, style: "italic")[科科·伊卡尼·翁·梅廷·基拉斯·埃莱尼、恩卡·蒂亚姆·奥·姆乌拉·凯尼。瓦恩·乔卡·凯尔塔·克里里科拉], anchor: "west")
  draw.content(P(8, 414), text(size: 7.0pt, style: "italic")[TUUMAA, MITEN SE MAHTAA MUU MAAILMA SEN AIKAA ELä... MEINAAN ... KUN TIE MEITILLE ON POIKKI ..​​.], anchor: "west")
})
