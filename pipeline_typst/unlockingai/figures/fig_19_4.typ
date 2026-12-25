// =====================================================================
// 图 19.4  代码清单（左）与控制流图 CFG（右）
// 原图：fig_19_4.png（712×549 px）。左侧为带行号的 Python 函数，
// 右侧为对应基本块（矩形）与分支/循环有向边。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let u = W / 712
#let H = 549
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Consolas", "Courier New"), size: 8pt, lang: "zh")

#let code = (
  "def record_energy_cost(dT, E, P):",
  "    cost = 0",
  "    if E < E_min:",
  "        cost = (E_min - E) * rate",
  "    elif E > E_max:",
  "        cost = (E - E_max) * rate",
  "    else:",
  "        cost = (P - P_0) * dT * rate",
  "    if cost < 0:",
  "        cost = 0",
  "    return cost",
)

#canvas({
  draw.rect(P(0, 0), P(712, 549), fill: white, stroke: none)
  // 左侧代码
  for (i, ln) in code.enumerate() {
    let yy = 36 + i * 22
    draw.content(P(16, yy), text(size: 7pt, fill: luma(110))[#(i + 1)], anchor: "east")
    draw.content(P(26, yy), text(size: 8pt, raw(ln)), anchor: "west")
  }
  // 右侧 CFG 节点
  let node(x1, y1, x2, y2, t) = {
    draw.rect(P(x1, y1), P(x2, y2), fill: rgb("#eef2f8"), stroke: 1.1pt + black, radius: 3pt)
    draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: 7.6pt, t), anchor: "center")
  }
  let arr(x1, y1, x2, y2, label: none) = {
    draw.line(P(x1, y1), P(x2, y2), stroke: 0.9pt + luma(40), mark: (end: ">", fill: luma(40), scale: 0.45))
    if label != none {
      draw.content(P((x1 + x2) / 2 + 12, (y1 + y2) / 2), text(size: 7pt, label), anchor: "west")
    }
  }
  node(388, 20, 508, 52, [entry])
  node(372, 82, 528, 118, [cost = 0])
  node(360, 148, 540, 190, [E < E_min ?])
  node(330, 226, 470, 260, "cost = (E_min-E)*rate")
  node(530, 226, 700, 276, [E > E_max ?])
  node(510, 308, 700, 344, "cost = (E-E_max)*rate")
  node(530, 376, 700, 420, "else: (P-P_0)*dT*rate")
  node(360, 448, 540, 490, "cost < 0 ?")
  node(372, 514, 528, 548, [return cost])
  // 边
  arr(448, 52, 448, 78)
  arr(448, 118, 448, 144)
  arr(430, 190, 400, 222, label: [是])
  arr(490, 176, 600, 222, label: [否])
  arr(400, 260, 440, 444)
  arr(600, 276, 590, 304, label: [是])
  arr(660, 276, 660, 372, label: [否])
  arr(600, 344, 470, 448)
  arr(600, 420, 480, 448)
  arr(430, 490, 430, 510, label: [是])
  arr(490, 476, 640, 476, label: [否])
})
