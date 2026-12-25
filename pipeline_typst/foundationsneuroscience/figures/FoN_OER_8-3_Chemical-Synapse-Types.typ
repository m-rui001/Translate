// ============================================================
//  图：化学突触的类型（FoN_OER_8-3_Chemical-Synapse-Types，1281x~560）
//  A 轴—树突触（axodendritic）；B 轴—体突触（axosomatic）；
//  C 轴—轴突触（axoaxonic）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 560 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 神经元（简版）：cx,cy；dirs 为树突角度
#let neuron(cx, cy, sc: 0.75) = {
  draw.circle(P(cx, cy), radius: (22 * u * sc, 18 * u * sc), fill: white, stroke: 2pt + black)
  draw.circle(P(cx, cy), radius: (8 * u * sc, 6 * u * sc), fill: white, stroke: 1.4pt + black)
  for k in range(11) {
    let a = (k * 33 + 8) * 1deg
    let dx = calc.cos(a)
    let dy = calc.sin(a)
    let ex = cx + dx * 70 * sc
    let ey = cy + dy * 70 * sc
    draw.bezier(P(cx + dx * 22 * sc, cy + dy * 22 * sc), P(ex, ey), P(cx + dx * 45 * sc + dy * 12, cy + dy * 45 * sc - dx * 12), P(ex, ey), stroke: 1.6pt + black)
    draw.line(P(ex, ey), P(ex + dx * 16 * sc + dy * 10 * sc, ey + dy * 16 * sc - dx * 16 * sc), stroke: 1.4pt + black)
    draw.line(P(ex, ey), P(ex + dx * 16 * sc - dy * 10 * sc, ey + dy * 16 * sc + dx * 16 * sc), stroke: 1.4pt + black)
  }
}
// 轴突：从起点到终点，中间灰色髓鞘节段
#let axon(pts, myelin: ()) = {
  for i in range(pts.len() - 1) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)), stroke: 2.2pt + black)
  }
  for (x, y) in myelin {
    draw.rect(P(x - 24, y - 10), P(x + 24, y + 10), radius: 0.12, fill: rgb("#8a8a8a"), stroke: 1.6pt + black)
  }
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 560), fill: white, stroke: none)

  // ---------- A 轴—树突触 ----------
  T(P(40, 50), [A], size: 17pt)
  T(P(360, 55), [突触前], size: 14pt)
  T(P(360, 80), [细胞], size: 14pt)
  T(P(760, 55), [突触后], size: 14pt)
  T(P(760, 80), [细胞], size: 14pt)
  neuron(260, 230)
  neuron(880, 220)
  // 轴突 A -> 右（有髓鞘）
  axon(((300, 300), (450, 380), (600, 420), (740, 380)), myelin: ((370, 340), (450, 380), (530, 405), (610, 420), (690, 405)))
  // 绿色末梢
  draw.line(..(P(740, 380), P(780, 360), P(800, 390), P(760, 400)), close: true, fill: rgb("#3a9a5a"), stroke: 1.6pt + black)
  draw.line(P(760, 380), P(800, 340), stroke: 2pt + rgb("#3a9a5a"))
  draw.line(P(760, 380), P(810, 360), stroke: 2pt + rgb("#3a9a5a"))
  draw.line(P(760, 380), P(800, 400), stroke: 2pt + rgb("#3a9a5a"))
  T(P(500, 450), [轴-树], size: 16pt)
  draw.line(P(150, 480), P(1150, 480), stroke: 1.6pt + black)

  // ---------- B 轴—体突触 ----------
  T(P(660, 50), [B], size: 17pt)
  T(P(820, 55), [突触前], size: 14pt)
  T(P(820, 80), [细胞], size: 14pt)
  T(P(1120, 55), [突触后], size: 14pt)
  T(P(1120, 80), [细胞], size: 14pt)
  neuron(780, 230, sc: 0.7)
  neuron(1150, 180, sc: 0.7)
  axon(((820, 300), (950, 420), (1080, 420), (1140, 380)), myelin: ((880, 350), (950, 410), (1020, 420), (1080, 415)))
  // 绿色末梢接触胞体
  draw.line(..(P(1130, 370), P(1170, 345), P(1195, 375), P(1155, 390)), close: true, fill: rgb("#3a9a5a"), stroke: 1.6pt + black)
  draw.line(P(1160, 370), P(1200, 330), stroke: 2pt + rgb("#3a9a5a"))
  draw.line(P(1160, 370), P(1210, 350), stroke: 2pt + rgb("#3a9a5a"))
  draw.line(P(1160, 370), P(1195, 395), stroke: 2pt + rgb("#3a9a5a"))
  T(P(980, 460), [轴-体], size: 16pt)

  // ---------- C 轴—轴突触 ----------
  T(P(300, 500), [C], size: 17pt)
  neuron(300, 760)
  neuron(1000, 620)
  // 轴突 C1 -> 向右，C2 轴突也到此处形成轴-轴突触
  axon(((340, 830), (520, 830), (700, 700), (860, 560)), myelin: ((420, 830), (520, 820), (600, 760), (680, 700), (760, 620)))
  // 绿色末梢（轴-轴突触）
  draw.line(..(P(860, 560), P(900, 530), P(920, 560), P(880, 580)), close: true, fill: rgb("#3a9a5a"), stroke: 1.6pt + black)
  draw.line(P(880, 560), P(920, 520), stroke: 2pt + rgb("#3a9a5a"))
  T(P(740, 620), [轴-轴], size: 16pt)
})
