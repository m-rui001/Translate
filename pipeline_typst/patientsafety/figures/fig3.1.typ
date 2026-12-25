// =====================================================================
// 图 3.1 —— Vincent 提出的组织事故模型
// 原图：fig3.1.png（1250×614 px）
// 自左向右：Organisation and Culture（Management Decisions and
// Organisational Processes）→ Contributory factors（5 类因素）→
// Care Delivery Problems（Unsafe Acts：Errors / Violations）→
// Defences & Barriers（绿色屏障条）→ Incident（橙色星形）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let PW = 1250
#let PH = 614
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 9.4pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let s-box = (paint: black, thickness: 1.4pt)
#let c-green = rgb("#2f9b70")
#let c-orange = rgb("#e8612c")

#let arr(a, b, thick: 1.4pt) = {
  let ax = a.at(0); let ay = a.at(1)
  let bx = b.at(0); let by = b.at(1)
  let dx = bx - ax; let dy = by - ay
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d; let uy = dy / d
  let nx = -uy; let ny = ux
  draw.line(P(ax, ay), P(bx, by), stroke: (paint: black, thickness: thick))
  let h = 14
  draw.line(P(bx, by), P(bx - ux * h + nx * h * 0.45, by - uy * h + ny * h * 0.45),
    P(bx - ux * h - nx * h * 0.45, by - uy * h - ny * h * 0.45), fill: black, stroke: none, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 顶部栏目标题 ----------
  let hdr(cx, y1, lines) = {
    for (i, ln) in lines.enumerate() {
      draw.content(P(cx, y1 + i * 26), text(size: 9.6pt)[#ln], anchor: "center")
    }
  }
  hdr(115, 18, ("Organisation", "and Culture"))
  hdr(431, 18, ("Contributory factors",))
  hdr(728, 18, ("Care Delivery", "Problems"))
  hdr(950, 18, ("Defences &", "Barriers"))

  // ---------- 1. 管理决策与组织过程 ----------
  draw.rect(P(8, 76), P(230, 448), fill: white, stroke: s-box)
  for (i, ln) in ("Management", "Decisions", "and", "Organisational", "Processes").enumerate() {
    draw.content(P(119, 196 + i * 28), text(size: 10.4pt, weight: "bold")[#ln], anchor: "center")
  }
  // 底部斜体注释
  draw.content(P(110, 498), text(size: 9.8pt, style: "italic")[LATENT], anchor: "center")
  draw.content(P(110, 524), text(size: 9.8pt, style: "italic")[FAILURES], anchor: "center")

  // ---------- 2. 贡献因素（5 行） ----------
  draw.rect(P(308, 76), P(555, 448), fill: white, stroke: s-box)
  let rowb = (76, 150, 225, 299, 373, 448)
  for i in range(1, 5) {
    draw.line(P(308, rowb.at(i)), P(555, rowb.at(i)), stroke: (paint: black, thickness: 1.2pt))
  }
  let rtext(i, lines) = {
    let cy = (rowb.at(i) + rowb.at(i + 1)) / 2
    let y0 = cy - (lines.len() - 1) * 12
    for (j, ln) in lines.enumerate() {
      draw.content(P(431, y0 + j * 24), text(size: 10.2pt, weight: "bold")[#ln], anchor: "center")
    }
  }
  rtext(0, ("Work/ Environment", "Factors"))
  rtext(1, ("Team Factors",))
  rtext(2, ("Individual", "(staff) Factors"))
  rtext(3, ("Task Factors",))
  rtext(4, ("Patient Factors",))
  draw.content(P(431, 478), text(size: 9.6pt, style: "italic")[ERROR &], anchor: "center")
  draw.content(P(431, 502), text(size: 9.6pt, style: "italic")[VIOLATION], anchor: "center")
  draw.content(P(431, 526), text(size: 9.6pt, style: "italic")[PRODUCING], anchor: "center")
  draw.content(P(431, 550), text(size: 9.6pt, style: "italic")[CONDITIONS], anchor: "center")

  // ---------- 3. 照护提供问题：不安全行为 ----------
  draw.rect(P(610, 76), P(845, 448), fill: white, stroke: s-box)
  draw.content(P(728, 108), text(size: 11pt, weight: "bold")[Unsafe Acts], anchor: "center")
  draw.rect(P(630, 146), P(825, 333), fill: white, stroke: s-box)
  draw.content(P(728, 240), text(size: 11pt, weight: "bold")[Errors], anchor: "center")
  draw.rect(P(630, 352), P(825, 412), fill: white, stroke: s-box)
  draw.content(P(728, 382), text(size: 11pt, weight: "bold")[Violations], anchor: "center")
  draw.content(P(725, 490), text(size: 9.8pt, style: "italic")[ACTIVE], anchor: "center")
  draw.content(P(725, 516), text(size: 9.8pt, style: "italic")[FAILURES], anchor: "center")

  // ---------- 4. 防御与屏障（绿色竖条） ----------
  let bars = (
    (880, 72, 908, 220), (940, 86, 954, 158), (1022, 86, 1048, 232),
    (968, 176, 994, 268), (870, 288, 890, 378), (920, 318, 960, 444),
    (976, 332, 992, 402), (850, 398, 868, 436), (996, 384, 1012, 430),
  )
  for (x1, y1, x2, y2) in bars {
    draw.rect(P(x1, y1), P(x2, y2), fill: c-green, stroke: (paint: black, thickness: 1.2pt))
  }
  // 屏障 → Incident 箭头
  draw.line(P(838, 265), P(992, 265), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(1008, 265), P(992, 256), P(992, 274), fill: black, stroke: none, close: true)

  // ---------- 5. Incident 橙色星形 ----------
  let sx = 1118
  let sy = 244
  let pts = ()
  for i in range(0, 22) {
    let a = i * (360deg / 22)
    let r = if calc.rem(i, 2) == 0 { 68 } else { 42 }
    pts.push(P(sx + r * calc.cos(a), sy + r * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: c-orange, stroke: (paint: black, thickness: 1.4pt))
  draw.content(P(sx, sy), text(fill: white, size: 11pt, weight: "bold")[Incident], anchor: "center")

  // ---------- 6. 连接箭头 ----------
  // 管理决策 → 5 个贡献因素行
  for i in range(0, 5) {
    let y = (rowb.at(i) + rowb.at(i + 1)) / 2
    arr((230, y), (305, y), thick: 1.5pt)
  }
  // 贡献因素 → Unsafe Acts
  for i in range(0, 5) {
    let y = (rowb.at(i) + rowb.at(i + 1)) / 2
    arr((555, y), (607, y), thick: 1.5pt)
  }
  // 底部回路线：Management → Incident
  draw.line(P(185, 448), P(185, 594), P(1125, 594), P(1125, 330),
    stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(1125, 314), P(1116, 336), P(1134, 336), fill: black, stroke: none, close: true)
})
