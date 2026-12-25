// ============================================================
//  图：化学突触的基本组成（FoN_OER_8-2_Chemical-Synapse，1281x~450）
//  左：突触前膜与含神经递质的囊泡；右：带受体的突触后膜；
//  上方图例：神经递质（蓝点）与受体（橙色）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 450 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 450), fill: white, stroke: none)

  let oc = 2.4pt + black
  // ---------- 图例 ----------
  draw.circle(P(360, 50), radius: 0.05, fill: rgb("#2a7ad0"), stroke: 1.2pt + black)
  T(P(390, 60), [神经递质], size: 15pt, anchor: "start")
  draw.rect(P(360, 80), P(376, 110), radius: 0.03, fill: rgb("#e88a3a"), stroke: 1.4pt + black)
  T(P(390, 100), [受体], size: 15pt, anchor: "start")

  // ---------- 突触前膜（左侧弧） ----------
  draw.bezier(P(360, 140), P(360, 200), P(340, 165), P(345, 185), stroke: oc)
  draw.bezier(P(360, 200), P(360, 380), P(350, 260), P(355, 330), stroke: oc)
  draw.bezier(P(360, 380), P(420, 420), P(380, 400), P(400, 415), stroke: oc)
  draw.bezier(P(420, 420), P(560, 430), P(480, 430), P(520, 432), stroke: oc)
  // 囊泡（两个圆，内含蓝点）
  for (x, y) in ((470, 250), (490, 350)) {
    draw.circle(P(x, y), radius: 0.14, fill: white, stroke: 2pt + black)
    for k in range(6) {
      let a = k * 60deg
      draw.circle(P(x + calc.cos(a) * 13, y + calc.sin(a) * 13), radius: 0.03, fill: rgb("#2a7ad0"), stroke: 0.8pt + black)
    }
  }
  T(P(540, 390), [突触前], size: 15pt, anchor: "start")
  T(P(540, 418), [膜], size: 15pt, anchor: "start")

  // ---------- 突触后膜（右侧竖直） ----------
  draw.bezier(P(960, 140), P(990, 180), P(970, 155), P(985, 165), stroke: oc)
  draw.bezier(P(990, 180), P(960, 400), P(975, 280), P(968, 340), stroke: oc)
  draw.bezier(P(960, 400), P(930, 430), P(950, 415), P(940, 425), stroke: oc)
  // 受体（橙色小柱，沿膜排列）
  for i in range(7) {
    let t = i / 6
    let x = 968 - t * 22
    let y = 170 + t * 230
    draw.rect(P(x - 8, y - 10), P(x + 8, y + 10), radius: 0.03, fill: rgb("#e88a3a"), stroke: 1.4pt + black)
  }
  T(P(760, 370), [突触后], size: 15pt, anchor: "start")
  T(P(760, 398), [膜], size: 15pt, anchor: "start")
  T(P(760, 426), [带受体], size: 15pt, anchor: "start")
})
