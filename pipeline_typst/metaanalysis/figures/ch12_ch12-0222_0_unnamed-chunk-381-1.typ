// ============================================================
// 图 12.12 比较校正漏斗图（Comparison-adjusted Funnel Plot）
// 原图：ch12_ch12-0222_0_unnamed-chunk-381-1.png（1728×1344）
// 横轴为以比较特异性效应为中心的标准均数差，16 种比较用不同形状/颜色区分。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1728
#let H = 1344
#let k = kit(W, H, wcm: 13.5)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 13.5cm, height: 13.5cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let rnd(i, s) = calc.abs(calc.fract(calc.sin(i * 12.9898 + s * 78.233) * 43758.5453))
#let gauss4(i, s) = rnd(i, s) + rnd(i + 17, s + 3) + rnd(i + 41, s + 7) + rnd(i + 73, s + 11) - 2

// 绘图映射：x -1→405, 0→720, 1→1035；se 0→153，0.5→648
#let px(x) = 720 + x * 315
#let py(se) = 153 + se * 990

// 形状绘制
#let marker(shape, x, y, col, filled: false) = {
  let r = 7
  let sw = 1.1pt
  if shape == "circle" {
    if filled { draw.circle(P(x, y), radius: r, fill: col, stroke: st(col, sw)) }
    else { draw.circle(P(x, y), radius: r, fill: white, stroke: st(col, sw)) }
  } else if shape == "square" {
    if filled { draw.rect(P(x - r, y - r), P(x + r, y + r), fill: col, stroke: st(col, sw)) }
    else { draw.rect(P(x - r, y - r), P(x + r, y + r), fill: white, stroke: st(col, sw)) }
  } else if shape == "tri-up" {
    let pts = ((x, y - r * 1.15), (x - r, y + r * 0.85), (x + r, y + r * 0.85))
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), close: true,
      fill: if filled { col } else { white }, stroke: st(col, sw))
  } else if shape == "tri-down" {
    let pts = ((x, y + r * 1.15), (x - r, y - r * 0.85), (x + r, y - r * 0.85))
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), close: true,
      fill: if filled { col } else { white }, stroke: st(col, sw))
  } else if shape == "diamond" {
    let pts = ((x, y - r), (x + r, y), (x, y + r), (x - r, y))
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), close: true,
      fill: if filled { col } else { white }, stroke: st(col, sw))
  } else if shape == "plus" {
    ln((x - r, y), (x + r, y), stroke: st(col, sw))
    ln((x, y - r), (x, y + r), stroke: st(col, sw))
  } else if shape == "cross" {
    ln((x - r, y - r), (x + r, y + r), stroke: st(col, sw))
    ln((x - r, y + r), (x + r, y - r), stroke: st(col, sw))
  } else if shape == "star" {
    ln((x - r, y), (x + r, y), stroke: st(col, sw))
    ln((x, y - r), (x, y + r), stroke: st(col, sw))
    ln((x - r * 0.7, y - r * 0.7), (x + r * 0.7, y + r * 0.7), stroke: st(col, sw))
    ln((x - r * 0.7, y + r * 0.7), (x + r * 0.7, y - r * 0.7), stroke: st(col, sw))
  }
}

// 16 种比较：(标签, 形状, 颜色, 是否实心)
#let comps = (
  ("wlc vs ind", "circle", rgb("#0000d0"), false),
  ("wlc vs grp", "tri-up", rgb("#e01010"), false),
  ("wlc vs tel", "plus", rgb("#a020c0"), false),
  ("wlc vs ush", "cross", rgb("#207020"), false),
  ("wlc vs gsh", "diamond", rgb("#8a8a8a"), false),
  ("cau vs ind", "tri-down", rgb("#20c020"), false),
  ("cau vs grp", "star", rgb("#111111"), false),
  ("cau vs tel", "square", rgb("#8b0000"), true),
  ("cau vs ush", "circle", rgb("#d08010"), true),
  ("cau vs gsh", "tri-up", rgb("#e07090"), true),
  ("ind vs grp", "diamond", rgb("#b0b040"), true),
  ("ind vs tel", "circle", rgb("#a040a0"), true),
  ("ind vs gsh", "circle", rgb("#60e0a0"), false),
  ("grp vs ush", "square", rgb("#e08020"), false),
  ("grp vs gsh", "diamond", rgb("#c05020"), false),
  ("ush vs gsh", "tri-up", rgb("#8a6a10"), false),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 绘图框 ----
  draw.rect(P(142, 127), P(1496, 1012), fill: none, stroke: st(ink, 1.1pt))

  // ---- 漏斗虚线与中心线 ----
  draw.line(P(px(0), 180), P(px(-1.0), 1005), stroke: st(ink, 1.2pt), dash: (6pt, 6pt))
  draw.line(P(px(0), 180), P(px(1.05), 1005), stroke: st(ink, 1.2pt), dash: (6pt, 6pt))
  ln((px(0), 170), (px(0), 1010), stroke: st(ink, 1.2pt))

  // ---- 散点：按比较分组生成确定性点集 ----
  for ci in range(comps.len()) {
    let (lab, shape, col, filled) = comps.at(ci)
    let n = if ci < 6 { 22 } else { 12 }
    for j in range(n) {
      let se = 0.05 + 0.55 * calc.pow(rnd(ci * 100 + j + 1, 1), 0.9)
      // 中心略微偏移，并加入少量离群点
      let x = (0.02 + 0.18 * se) * gauss4(ci * 100 + j + 1, 2) + (if j == 0 and ci == 1 { -1.2 } else { 0.0 })
      if x > -2.9 and x < 2.55 {
        marker(shape, px(x), py(se), col, filled: filled)
      }
    }
  }
  // 少量手工离群点（与原图一致）
  for (x, se, idx) in ((-1.9, 0.13, 1), (-1.55, 0.23, 1), (-1.35, 0.38, 1), (-1.1, 0.45, 1), (-0.85, 0.36, 1), (0.9, 0.06, 1), (1.9, 0.43, 1), (1.75, 0.36, 1), (-1.35, 0.50, 1), (-0.55, 0.50, 1), (-0.6, 0.55, 0), (2.3, 0.40, 4), (2.25, 0.52, 4)) {
    let (lab, shape, col, filled) = comps.at(idx)
    marker(shape, px(x), py(se), col, filled: filled)
  }

  // ---- 左上角 Egger p 值框 ----
  draw.rect(P(144, 129), P(452, 197), fill: white, stroke: st(ink, 1.0pt))
  txt(300, 163, [$p = 0.4011 "(Egger)"$], size: 14pt)

  // ---- 图例 ----
  draw.rect(P(1274, 150), P(1487, 470), fill: white, stroke: st(ink, 1.0pt))
  for ci in range(comps.len()) {
    let (lab, shape, col, filled) = comps.at(ci)
    let y = 172 + ci * 19
    marker(shape, 1290, y, col, filled: filled)
    txt(1308, y, lab, size: 12pt, anchor: "west")
  }

  // ---- 坐标刻度 ----
  for (x, lab) in ((-1, "-1"), (0, "0"), (1, "1"), (2, "2")) {
    ln((px(x), 1012), (px(x), 1022), stroke: st(ink, 1.0pt))
    txt(px(x), 1054, lab, size: 12pt)
  }
  for (se, lab) in ((0.0, "0.0"), (0.1, "0.1"), (0.2, "0.2"), (0.3, "0.3"), (0.4, "0.4"), (0.5, "0.5")) {
    ln((128, py(se)), (142, py(se)), stroke: st(ink, 1.0pt))
    txt(120, py(se), lab, size: 12pt, angle: -90deg)
  }
  txt(40, 570, [Standard Error], size: 14pt, angle: -90deg)
  txt(820, 1108, [Standardised Mean Difference centered at], size: 14pt)
  txt(820, 1142, [comparison-specific effect], size: 14pt)
})
