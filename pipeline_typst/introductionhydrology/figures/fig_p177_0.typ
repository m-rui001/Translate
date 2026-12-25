// =====================================================================
// 图 p177_0 —— 历史黑白照片：冬季河边、木屋与观测人群
// 原图：figures/fig_p177_0.png（564 × 382 px）
// 说明：原图为老照片，用灰阶剪影/色块简化重绘：天空、远岸林带、积雪、
//       木屋、开敞水面、石块与人群；属示意近似，原图无文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let H = 382 / 564 * W
#let u = W / 564
#let P(x, y) = (x * u, -y * u)

// 简笔人物剪影：站姿 (x, y) 为脚底位置
#let person(x, y, h, col: luma(35)) = {
  draw.circle(P(x, y - h + h * 0.12), radius: h * 0.11 * u, fill: col, stroke: none)
  draw.line(P(x - h * 0.13, y - h * 0.76), P(x + h * 0.13, y - h * 0.76), P(x + h * 0.18, y), P(x - h * 0.18, y),
    close: true, fill: col, stroke: none)
}

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(564, 382), fill: rgb("#d8d8d8"), stroke: none)

  // 天空（上亮下灰）
  draw.rect(P(0, 0), P(564, 120), fill: rgb("#eeeeee"), stroke: none)
  // 远岸林带/地平线
  draw.rect(P(0, 116), P(564, 132), fill: luma(150), stroke: none)
  for i in range(40) {
    let x = i * 14.5
    let h = 6 + calc.rem(i * 7, 9)
    draw.rect(P(x, 132 - h), P(x + 10, 132), fill: luma(130), stroke: none)
  }

  // 雪原（中景）
  draw.rect(P(0, 132), P(564, 260), fill: rgb("#e9e9e9"), stroke: none)
  // 雪面纹理/阴影
  for i in range(36) {
    let y = 140 + i * 3.4
    let x = calc.rem(i * 83, 520)
    draw.line(P(x, y), P(x + 36, y), stroke: 0.4pt + luma(190))
  }

  // 右侧木屋（两栋）
  draw.rect(P(388, 112), P(472, 164), fill: luma(88), stroke: 0.5pt + luma(50))
  draw.line(P(382, 112), P(430, 92), P(478, 112), close: true, fill: luma(70), stroke: 0.4pt)
  draw.rect(P(462, 118), P(536, 164), fill: luma(75), stroke: 0.5pt + luma(40))
  draw.line(P(458, 118), P(498, 100), P(540, 118), close: true, fill: luma(60), stroke: 0.4pt)
  // 屋顶烟囱
  draw.rect(P(444, 86), P(452, 100), fill: luma(60), stroke: none)
  // 木屋窗
  for i in range(3) {
    draw.rect(P(402 + i * 20, 130), P(412 + i * 20, 142), fill: luma(170), stroke: 0.3pt)
  }
  for i in range(3) {
    draw.rect(P(478 + i * 18, 132), P(488 + i * 18, 144), fill: luma(150), stroke: 0.3pt)
  }

  // 中景左岸石块与暗部
  draw.line(P(0, 196), P(110, 200), P(240, 214), P(300, 222), P(300, 236), P(0, 226), close: true,
    fill: luma(120), stroke: none)
  for i in range(10) {
    let x = 16 + i * 26
    draw.circle(P(x, 202 + (calc.rem(i, 3)) * 6), radius: (8 + (calc.rem(i, 4)) * 2) * u, fill: luma(70), stroke: none)
  }

  // 开敞水面（左下与中下）
  draw.line(P(0, 226), P(160, 222), P(260, 236), P(300, 300), P(240, 382), P(0, 382), close: true,
    fill: rgb("#c4c4c4"), stroke: none)
  for i in range(16) {
    let y = 240 + i * 8
    draw.line(P(8, y), P(210 - i * 4, y + 2), stroke: 0.4pt + rgb("#dddddd"))
  }
  // 水中深色倒影/冰块
  for i in range(8) {
    let x = 30 + calc.rem(i * 47, 170)
    let y = 260 + calc.rem(i * 31, 80)
    draw.line(P(x, y), P(x + 34, y + 3), stroke: 1.4pt + luma(110))
  }

  // 右下土岸/草地
  draw.line(P(260, 382), P(300, 322), P(440, 316), P(564, 306), P(564, 382), close: true,
    fill: rgb("#b8b8b8"), stroke: none)
  // 右下草地纹理
  for i in range(60) {
    let x = 300 + calc.rem(i * 37, 250)
    let y = 322 + calc.rem(i * 13, 52)
    draw.line(P(x, y), P(x + 2, y - 8), stroke: 0.5pt + luma(120))
  }

  // 人物群（按原照片位置）
  let people = ((22, 220, 26), (38, 222, 25), (52, 224, 26), (66, 222, 24),
    (18, 206, 20), (30, 204, 20),
    (108, 240, 27), (126, 242, 26), (146, 240, 27),
    (168, 198, 18), (194, 196, 18),
    (232, 262, 26), (262, 268, 27), (282, 266, 26),
    (292, 300, 26), (310, 302, 26),
    (330, 280, 28), (356, 286, 26), (378, 300, 27), (394, 310, 26),
    (374, 260, 18),
    (330, 330, 26), (348, 336, 26), (360, 328, 24),
    (152, 356, 26))
  for (x, y, h) in people {
    person(x, y, h)
  }
  // 前景最下方的几个人（更近更大）
  person(140, 378, 36)
  person(286, 376, 36)
  person(310, 378, 38)
  person(332, 380, 40)
  person(354, 382, 42)
})
