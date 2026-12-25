// =====================================================================
// 图 38.5 —— 五状态 MDP 与“当前状态”示意
// 原图：figures/fig-38-5.png（854×423）
// 淡紫色区域标出当前所在（current）的范围；红色为“递增”动作，
// 黑色点线为“递减”动作，下方点线自环为各状态的停留转移。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 854
#let H = 423
#let WCM = 13.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

#let cred = rgb("#e11b1b")
#let clav = rgb("#e6e6fa")

// 曲线箭头（Catmull + 末端箭头）
#let carr(pts, col, w: 2.2pt, size: 12, dash: none, at-start: false) = {
  draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(col, w, dash: dash))
  let b = if at-start { pts.first() } else { pts.last() }
  let a = if at-start { pts.at(1) } else { pts.at(pts.len() - 2) }
  let ang = calc.atan2(b.at(1) - a.at(1), b.at(0) - a.at(0))
  for da in (-26deg, 26deg) {
    draw.line(P(b.at(0), b.at(1)), P(b.at(0) - calc.cos(ang + da) * size, b.at(1) - calc.sin(ang + da) * size), stroke: st(col, w))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 淡紫色“当前状态”区域（带波浪边）
  draw.line(P(160, 12), P(370, 8), P(560, 14), P(660, 38), P(690, 190), P(650, 360), P(570, 410), P(380, 406), P(150, 398), P(128, 300), P(142, 180), P(130, 80), fill: clav, stroke: none, close: true)

  // 五个状态节点
  let nodes = ((65, 190), (252, 190), (420, 190), (602, 190), (790, 190))
  let r = 44
  for (i, c) in nodes.enumerate() {
    draw.circle(P(c.at(0), c.at(1)), radius: r * u, fill: white, stroke: st(ink, 4pt))
    txt(c.at(0), c.at(1) + 1, str(i + 1), size: 19pt)
  }

  // ---- 红色“递增”弧（上）----
  // 状态 1 的自环
  carr(((42, 162), (28, 132), (52, 112), (76, 126), (74, 150)), cred, w: 2.2pt, size: 11)
  txt(38, 94, [$1, 0.05$], size: 13.5pt, fill: cred)
  for i in range(0, 4) {
    let (x0, y0) = nodes.at(i)
    let (x1, y1) = nodes.at(i + 1)
    carr(((x0 + 16, y0 - 44), (x0 + 80, y0 - 78), (x1 - 80, y1 - 78), (x1 - 16, y1 - 44)), cred, w: 2.2pt, size: 12)
    txt((x0 + x1) / 2, y0 - 88, [$1, 0$], size: 14pt, fill: cred)
  }

  // ---- 黑色点线“递减”弧 ----
  for i in range(0, 4) {
    let (x0, y0) = nodes.at(i)
    let (x1, y1) = nodes.at(i + 1)
    // 上点线弧（0.3，自右向左）
    carr(((x1 - 20, y1 - 40), (x1 - 75, y1 - 62), (x0 + 75, y0 - 62), (x0 + 20, y0 - 40)), ink, w: 2.4pt, size: 11, dash: (1.4pt, 4pt))
    txt((x0 + x1) / 2, y0 - 64, [$0.3, 0$], size: 13.5pt)
    // 下点线弧（0.1，自左向右）
    let lab = if i == 3 { $0.1, 1$ } else { $0.1, 0$ }
    carr(((x0 + 22, y0 + 38), (x0 + 78, y0 + 58), (x1 - 78, y1 + 58), (x1 - 22, y1 + 38)), ink, w: 2.4pt, size: 11, dash: (1.4pt, 4pt))
    txt((x0 + x1) / 2, y0 + 58, lab, size: 13.5pt)
  }
  // 自环（点线，位于各节点下方）
  let selflab = ($0.7, 0$, $0.6, 0$, $0.6, 0$, $0.6, 0$, $0.9, 1$)
  for (i, c) in nodes.enumerate() {
    let (x, y) = c
    carr(((x - 16, y + 42), (x - 26, y + 78), (x, y + 90), (x + 16, y + 46)), ink, w: 2.4pt, size: 11, dash: (1.4pt, 4pt))
    txt(x, y + 108, selflab.at(i), size: 13.5pt)
  }

  // ---- “current”指示 ----
  draw.line(P(492, 372), P(400, 372), stroke: st(ink, 2pt))
  draw.line(P(400, 372), P(416, 365), P(416, 379), fill: ink, stroke: none, close: true)
  txt(446, 398, [当前], size: 14pt)
})
