// ============================================================
//  图：轴突直径与动作电位传导速度（FoN_OER_1-7_Axon-Diameter，1281x734）
//  右上方放大框：从粗到细的轴突横截面（绿色轴突 + 灰色髓鞘环），
//  轴突越粗传导越快（Fastest → Slowest）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 734 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 734), fill: white, stroke: none)

  neuron(u, hl: none, soma-white: true)
  hillock(u)
  T(P(190, 375), [轴丘], size: 10pt)
  ARR(P(215, 365), P(535, 378), stroke: 0.9pt + black, scale: 0.45)
  // 下方括号
  draw.line(P(690, 402), P(1180, 402), stroke: 1.2pt + black)
  draw.line(P(690, 402), P(690, 418), stroke: 1.2pt + black)
  draw.line(P(1180, 402), P(1180, 418), stroke: 1.2pt + black)
  T(P(935, 445), [轴突], size: 10.5pt)

  // ---------- 右上放大框 ----------
  draw.rect(P(985, 35), P(1235, 310), fill: white, stroke: 1.2pt + black)
  T(P(1110, 55), [动作电位传导速度], size: 9.5pt)
  T(P(1010, 100), [最快], size: 9pt, anchor: "start")
  T(P(1220, 100), [最慢], size: 9pt, anchor: "end")
  // 放大引线：自轴突中段指向放大框
  draw.line(P(700, 440), P(985, 300), stroke: 0.8pt + DGRAY)
  draw.line(P(780, 455), P(985, 310), stroke: 0.8pt + DGRAY)

  // 四个横截面：由粗到细（半径 40/28/16/9 像素）
  let xs = (1030, 1095, 1150, 1198)
  let rs = (40, 28, 16, 9)
  for i in range(4) {
    let r = rs.at(i)
    let cx = xs.at(i)
    let cy = 175
    // 髓鞘：灰白同心环
    draw.circle(P(cx, cy), radius: (r + 14) * u, fill: rgb("#f2f2f2"), stroke: 1pt + DGRAY)
    draw.circle(P(cx, cy), radius: (r + 7) * u, fill: white, stroke: 0.8pt + DGRAY)
    // 轴突：绿色实心
    draw.circle(P(cx, cy), radius: r * u, fill: GREEN, stroke: 1pt + rgb("#256b33"))
  }
  T(P(1030, 250), [轴突], size: 9pt)
  ARR(P(1000, 175), P(1012, 190), stroke: 0.8pt + black, scale: 0.4)
  T(P(1130, 250), [髓鞘], size: 9pt)
  ARR(P(1112, 215), P(1098, 200), stroke: 0.8pt + black, scale: 0.4)
})
