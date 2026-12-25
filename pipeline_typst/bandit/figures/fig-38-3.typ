// =====================================================================
// 图 38.3 —— 下界构造（A = 2，S = 8）
// 原图：figures/fig-38-3.png（1105×647）
// 八个状态：s_o（起点）、s_g（好状态）、s_b（坏状态）、s1、s2、s3
// 与两个无标号中间状态；实线与点线分别对应两类动作，左侧 δ,1、
// 右侧 δ,0 为长期平均奖励的差异。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1105
#let H = 647
#let WCM = 15.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 带箭头线
#let aar(a, b, size: 12, both: false, dash: none, w: 1.6pt) = {
  let (x0, y0) = a
  let (x1, y1) = b
  draw.line(P(x0, y0), P(x1, y1), stroke: st(ink, w, dash: dash))
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / l, dy / l)
  let (px, py) = (-uy, ux)
  let bx = x1 - ux * size
  let by = y1 - uy * size
  draw.line(P(x1, y1), P(bx + px * size * 0.4, by + py * size * 0.4), P(bx - px * size * 0.4, by - py * size * 0.4), fill: ink, stroke: none, close: true)
  if both {
    draw.line(P(x0, y0), P(x0 + ux * size - px * size * 0.4, y0 + uy * size - py * size * 0.4), P(x0 + ux * size + px * size * 0.4, y0 + uy * size + py * size * 0.4), fill: ink, stroke: none, close: true)
  }
}

// 弧形箭头（Catmull 曲线 + 末端箭头）
#let carr(pts, size: 12, dash: none, w: 1.6pt) = {
  draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(ink, w, dash: dash))
  let a = pts.at(pts.len() - 2)
  let b = pts.last()
  let ang = calc.atan2(b.at(1) - a.at(1), b.at(0) - a.at(0))
  for da in (-25deg, 25deg) {
    draw.line(P(b.at(0), b.at(1)), P(b.at(0) - calc.cos(ang + da) * size, b.at(1) - calc.sin(ang + da) * size), stroke: st(ink, w))
  }
}

// 节点圆
#let node(x, y, label, r: 33) = {
  draw.circle(P(x, y), radius: r * u, fill: white, stroke: st(ink, 1.8pt))
  if label != "" { txt(x, y + 1, label, size: 15pt) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 外圈大回环：s_g → s_o（左）与 s_b → s_o（右）----
  carr(((330, 548), (160, 470), (110, 300), (210, 160), (420, 92), (516, 78)))
  carr(((760, 548), (960, 480), (1000, 300), (900, 160), (690, 92), (576, 78)))
  txt(90, 326, [$delta, 1$], size: 16pt)
  txt(990, 326, [$delta, 0$], size: 16pt)

  // ---- 主体连线（实线箭头）----
  aar((530, 110), (380, 197))
  aar((560, 110), (710, 197))
  aar((326, 252), (282, 334))
  aar((378, 252), (428, 334))
  aar((737, 259), (737, 333))
  aar((262, 405), (330, 527))
  aar((438, 405), (388, 529))
  aar((737, 405), (737, 525))
  // 中间横向 / 对角实线
  aar((288, 369), (414, 369), both: true)
  aar((480, 392), (700, 500))
  carr(((360, 590), (500, 620), (650, 610), (722, 580)))

  // ---- 点线箭头 ----
  aar((300, 402), (330, 545), dash: (1.4pt, 4pt), w: 2.4pt)
  aar((388, 512), (262, 402), dash: (1.4pt, 4pt), w: 2.4pt)
  aar((470, 396), (710, 548), dash: (1.4pt, 4pt), w: 2.4pt)
  aar((715, 530), (490, 380), dash: (1.4pt, 4pt), w: 2.4pt)
  aar((737, 405), (790, 420), dash: (1.4pt, 4pt), w: 2.4pt)
  carr(((808, 420), (820, 480), (790, 520), (770, 530)), dash: (1.4pt, 4pt), w: 2.4pt)
  // 左侧点线长弧
  carr(((330, 560), (240, 500), (260, 420), (300, 396)), dash: (1.4pt, 4pt), w: 2.4pt)

  // ---- 节点 ----
  node(544, 79, [$s_o$], r: 34)
  node(352, 224, "")
  node(737, 224, "")
  node(255, 369, [$s_1$], r: 33)
  node(448, 369, [$s_2$], r: 33)
  node(737, 369, [$s_3$], r: 33)
  node(352, 561, [$s_g$], r: 33)
  node(737, 561, [$s_b$], r: 33)

  // ---- 好 / 坏状态标注 ----
  txt(95, 612, [好状态], size: 16pt)
  draw.line(P(205, 604), P(316, 572), stroke: st(ink, 1.6pt))
  draw.line(P(316, 572), P(301, 573), P(306, 587), fill: ink, stroke: none, close: true)
  txt(1005, 612, [坏状态], size: 16pt)
  draw.line(P(905, 604), P(772, 572), stroke: st(ink, 1.6pt))
  draw.line(P(772, 572), P(787, 573), P(782, 587), fill: ink, stroke: none, close: true)
})
