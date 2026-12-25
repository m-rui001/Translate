// ============================================================
//  图：作用于突触后的药物（FoN_OER_14-2_Postsynaptic-Drug-Effects，1281x665）
//  四列：对照（GABA，IPSP）、激动剂（Musimol，拟似 GABA）、
//  拮抗剂（Bicuculine，阻断受体→No IPSP）、变构调节剂（酒精→更强 IPSP）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 665 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 一列：膜 + 4 个受体
#let col(x, title, example) = {
  T(P(x + 40, 35), title, size: 8.5pt)
  T(P(x + 30, 65), example, size: 8.5pt)
  draw.line(P(x + 90, 100), P(x + 86, 460), stroke: 2.4pt + black)
  for y in (150, 235, 320, 405) {
    draw.rect(P(x + 64, y - 18), P(x + 88, y + 18), fill: LORANGE, stroke: 1.1pt + ORANGE, radius: 0.04)
    draw.line(P(x + 64, y), P(x + 88, y), stroke: 0.7pt + BROWN)
  }
  T(P(x + 35, 485), [带受体的突触后膜], size: 8.5pt)
}
// 蓝色神经递质小圆
#let nt(x, y, c: rgb("#2b9fd8"), r: 0.14) = draw.circle(P(x, y), radius: r, fill: c, stroke: 0.8pt + DBLUE)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 665), fill: white, stroke: none)

  // 分隔线
  for x in (340, 640, 940) {
    draw.line(P(x, 20), P(x, 520), stroke: 1pt + black)
  }

  // ① 对照：GABA 结合受体 → IPSP
  col(10, [对照], [例: GABA])
  nt(96, 145)
  T(P(140, 145), [IPSP], size: 8.5pt, anchor: "start")

  // ② 激动剂：Musimol 结合受体 → IPSP
  col(350, [激动剂], [例: 蝇蕈醇])
  nt(310, 60, c: rgb("#3b4fc0"))
  nt(96 + 340, 235, c: rgb("#3b4fc0"))
  T(P(480, 235), [IPSP], size: 8.5pt, anchor: "start")

  // ③ 拮抗剂：Bicuculine 占据受体，GABA 被弹开 → No IPSP
  col(650, [拮抗剂], [例: 荷包牡丹碱])
  draw.circle(P(640, 60), radius: 0.22, fill: ORANGE, stroke: 1pt + BROWN)
  // 结合在受体上的橙色拮抗剂
  draw.circle(P(740, 405), radius: 0.22, fill: ORANGE, stroke: 1pt + BROWN)
  nt(680, 360)
  ARR(P(680, 372), P(660, 395), stroke: 1pt + black, scale: 0.4)
  T(P(770, 405), [无 IPSP], size: 8.5pt, anchor: "start")

  // ④ 调节剂：酒精（绿色三角）与 GABA 同结合 → 更强 IPSP
  col(960, [受体调节剂], [例: 酒精])
  let tri = (P(935, 50), P(950, 26), P(965, 50))
  draw.line(..tri, close: true, fill: GREEN, stroke: 1pt + rgb("#256b33"))
  let tri2 = (P(900, 405), P(915, 381), P(930, 405))
  draw.line(..tri2, close: true, fill: GREEN, stroke: 1pt + rgb("#256b33"))
  nt(940, 390)
  T(P(1000, 395), [更强\ IPSP], size: 8.5pt, anchor: "start")
})
