// 图 2.113 —— 人工选择实验：高/低蛋白甜玉米在不同轮回选择下的蛋白质含量变化
// 原图 480×506（IHP 蓝实线 / RHP 红虚线 / ILP 绿实线 / RLP 橙虚线）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 480
#let H = 506
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let blu = rgb("#3a5a9a")
  let red = rgb("#e04a3a")
  let grn = rgb("#3a9a4a")
  let org = rgb("#e06a2a")
  let ox = 86
  let oy = 430
  let pw = 345
  let ph = 385
  rect(ox, oy - ph, ox + pw, oy, stroke: st(o, 1.2pt))
  for (i, lab) in ("0", "20", "40", "60", "80", "100").enumerate() {
    let x = ox + i / 5 * pw
    ln((x, oy), (x, oy + 6), stroke: st(o, 1pt))
    txt(x, oy + 22, lab, size: 11pt)
  }
  for i in range(8) {
    let lab = str(i * 5)
    let y = oy - i / 7 * ph
    ln((ox, y), (ox - 6, y), stroke: st(o, 1pt))
    txt(ox - 12, y, lab, size: 11pt, anchor: "east", angle: 90deg)
  }
  txt(26, oy - ph / 2, "% Protein", size: 12pt, angle: 90deg)
  txt(ox + pw / 2, oy + 46, "Generation", size: 12pt)
  // 图例
  ln((ox + 10, 22), (ox + 43, 22), stroke: st(blu, 1.4pt)); txt(ox + 48, 22, "IHP", size: 10pt, anchor: "west")
  ln((ox + 95, 22), (ox + 120, 22), stroke: st(red, 1.4pt), dash: "dashed"); txt(ox + 125, 22, "RHP", size: 10pt, anchor: "west")
  ln((ox + 175, 22), (ox + 200, 22), stroke: st(grn, 1.4pt)); txt(ox + 205, 22, "ILP", size: 10pt, anchor: "west")
  ln((ox + 250, 22), (ox + 275, 22), stroke: st(org, 1.4pt), dash: "dashed"); txt(ox + 280, 22, "RLP", size: 10pt, anchor: "west")
  let tx(g) = ox + g / 100 * pw
  let ty(v) = oy - v / 35 * ph
  // 四组曲线（按原图走势手工锚点 + 固定噪声）
  let noise(i, seed) = (calc.sin(i * 1.7 + seed) + calc.sin(i * 3.1 + seed * 2) * 0.6) * 0.55
  // IHP：从 11 稳步上升到 ~30
  let ptsIHP = ()
  for i in range(0, 96) {
    let v = 11 + 20 * calc.pow(i / 100, 0.85) + (if i < 5 { 0 } else { noise(i, 1) })
    ptsIHP.push((tx(i), ty(v)))
  }
  curve(ptsIHP, stroke: st(blu, 1.3pt))
  // ILP：从 11 降到 ~4
  let ptsILP = ()
  for i in range(0, 96) {
    let v = 4 + 7 * calc.exp(-i / 18) + noise(i, 3)
    ptsILP.push((tx(i), ty(v)))
  }
  curve(ptsILP, stroke: st(grn, 1.3pt))
  // RHP：前 45 代仍高约 12，之后迅速下降到 ~5
  let ptsRHP = ()
  for i in range(0, 96) {
    let base = if i < 48 { 12.5 - i * 0.02 } else { 5.5 + 4 * calc.exp(-(i - 48) / 12) }
    ptsRHP.push((tx(i), ty(base + noise(i, 5) * 0.6)))
  }
  curve(ptsRHP, stroke: st(red, 1.3pt), dash: "dashed")
  // RLP：前 55 代约 11，之后略升到 ~12
  let ptsRLP = ()
  for i in range(0, 96) {
    let base = if i < 58 { 11.5 - i * 0.03 } else { 11.5 + 1.5 * calc.sin((i - 58) / 18) }
    ptsRLP.push((tx(i), ty(base + noise(i, 7) * 0.5)))
  }
  curve(ptsRLP, stroke: st(org, 1.3pt), dash: "dashed")
})
