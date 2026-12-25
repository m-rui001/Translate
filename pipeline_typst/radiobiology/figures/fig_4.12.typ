// =====================================================================
// 图 4.12 —— 辐射造成细胞损伤的各物理化学过程及其特征时间
// 上方标注 10⁻¹⁸ s 至 1 s–1 h 对应的物理/化学/生物学事件；
// 中间为蓝色渐变长箭头；下方划分物理、物理化学、化学、生化、
// 生物学五个阶段。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1245
#set page(width: W * 1cm, height: 686 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-txt = rgb(90, 55, 140)
#let c-line = rgb(80, 80, 80)

// 大括号（下凹）
#let brace(x0, x1, y) = {
  let mid = (x0 + x1) / 2
  draw.line(P(x0, y), P(x0 + 4, y + 10), P(mid - 30, y + 10), P(mid - 8, y + 22), P(mid, y + 26),
    P(mid + 8, y + 22), P(mid + 30, y + 10), P(x1 - 4, y + 10), P(x1, y), stroke: 1.6pt + c-line)
}
// 时间刻度竖线 + 多行事件标签
#let tick(x, t, lines, first: false) = {
  draw.line(P(x, 140), P(x, 228), stroke: 2pt + black)
  if first {
    draw.content(P(x + 10, 185), text(size: 10.5pt)[#t], anchor: "mid-west")
  } else {
    draw.content(P(x - 6, 185), text(size: 10.5pt)[#t], anchor: "mid-east")
  }
  for (i, l) in lines.enumerate() {
    draw.content(P(x + 6, 36 + i * 17), text(size: 10pt, weight: "bold")[#l], anchor: "mid-west")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1245, 686), fill: white, stroke: none)

  // ================= 渐变长箭头 =================
  let n = 30
  for i in range(n) {
    let x0 = 8 + (1030 - 8) * i / n
    let x1 = 8 + (1030 - 8) * (i + 1) / n
    let t = i / (n - 1)
    let col = rgb(int(calc.round(12 + 70 * t)), int(calc.round(28 + 105 * t)), int(calc.round(110 + 110 * t)))
    draw.rect(P(x0, 228), P(x1 + 0.5, 415), fill: col, stroke: none)
  }
  // 箭头尖端
  draw.line(P(1030, 228), P(1238, 335), P(1030, 415), fill: rgb(85, 145, 215), stroke: none, close: true)

  // ================= 时间刻度与事件标签 =================
  tick(10, [10⁻¹⁸s], ([与靶分子发生], [物理相互作用]), first: true)
  tick(285, [10⁻¹⁵s], ([自由基生成],))
  tick(450, [10⁻¹²s], ([自由基扩散],))
  tick(600, [10⁻¹⁰s], ([化学反应],))
  tick(800, [10⁻⁶s], ([修复过程、], [酶促过程]))
  tick(1130, [1s-1h], ([生物学效应：], [DSB、畸变、突变…]))
  draw.content(P(690, 195), text(size: 15pt)[........], anchor: "center")

  // ================= 下方阶段括号与名称 =================
  brace(10, 250, 430)
  draw.content(P(110, 535), text(size: 13pt, fill: c-txt, weight: "bold")[物理阶段], anchor: "center")

  brace(250, 440, 430)
  draw.content(P(325, 535), text(size: 13pt, fill: c-txt, weight: "bold")[物理化学阶段], anchor: "center")

  brace(440, 665, 430)
  draw.content(P(552, 535), text(size: 13pt, fill: c-txt, weight: "bold")[化学阶段], anchor: "center")

  brace(665, 910, 430)
  draw.content(P(770, 535), text(size: 13pt, fill: c-txt, weight: "bold")[生化阶段], anchor: "center")

  brace(910, 1215, 430)
  draw.content(P(1060, 535), text(size: 13pt, fill: c-txt, weight: "bold")[生物学阶段], anchor: "center")
})