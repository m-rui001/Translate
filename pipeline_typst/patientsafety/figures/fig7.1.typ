// =====================================================================
// 图 7.1 —— SEIPS 模型：工作系统、过程与结果的系统框架
// 原图：fig7.1.png（1247×728 px）
// 顶部：WORK SYSTEM → PROCESS → OUTCOMES（配小图标）；
// 左侧大框为工作系统内部五要素（Tools、Organization、Residents、Tasks、
// Environment）及其相互作用；右侧为 Care/Educational processes 与
// Resident outcomes；两条曲线反馈回工作系统。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let PW = 1247
#let PH = 728
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-line = rgb("#444444")
#let border = (paint: c-line, thickness: 1.2pt)
#let arrow-line = (paint: black, thickness: 1.4pt)

// 箭头头部
#let head(from, to, size: 11) = {
  let (ax, ay) = from
  let (bx, by) = to
  let dx = bx - ax; let dy = by - ay
  let d = calc.sqrt(dx * dx + dy * dy)
  if d > 0.01 {
    let ux = dx / d; let uy = dy / d
    let nx = -uy; let ny = ux
    let h = size
    draw.line(P(bx, by), P(bx - ux * h + nx * h * 0.45, by - uy * h + ny * h * 0.45),
      P(bx - ux * h - nx * h * 0.45, by - uy * h - ny * h * 0.45), fill: black, stroke: none, close: true)
  }
}
// 单向直线箭头
#let arr1(a, b) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: arrow-line)
  head(a, b)
}
// 双向直线箭头
#let arr2(a, b) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: arrow-line)
  head(a, b)
  head(b, a)
}
// 三次 Bezier 曲线采样成折线（用于反馈曲线）
#let bezier-pts(p0, p1, p2, p3, n: 36) = {
  let out = ()
  for i in range(0, n + 1) {
    let t = i / n
    let mt = 1 - t
    let x = mt * mt * mt * p0.at(0) + 3 * mt * mt * t * p1.at(0) + 3 * mt * t * t * p2.at(0) + t * t * t * p3.at(0)
    let y = mt * mt * mt * p0.at(1) + 3 * mt * mt * t * p1.at(1) + 3 * mt * t * t * p2.at(1) + t * t * t * p3.at(1)
    out.push(P(x, y))
  }
  out
}
#let curve-arrow(p0, p1, p2, p3) = {
  let pts = bezier-pts(p0, p1, p2, p3)
  draw.line(..pts, stroke: arrow-line)
  // 末端箭头方向
  let q = p3
  let r = (p3.at(0), p3.at(1) + 14)
  draw.line(P(q.at(0), q.at(1)), P(q.at(0) - 6, q.at(1) + 14), P(q.at(0) + 6, q.at(1) + 14),
    fill: black, stroke: none, close: true)
}

// 文本列表项（圆点）
#let bullets(x, y, items, size: 4.3pt, lh: 14.5) = {
  let cy = y
  for it in items {
    draw.content(P(x, cy), text(size: size)[•], anchor: "west")
    let lines = it
    for (j, ln) in lines.enumerate() {
      draw.content(P(x + 14, cy + j * lh), text(size: size)[#ln], anchor: "west")
    }
    cy += lines.len() * lh + 3
  }
}

// 简化人物图标
#let person(cx, cy, body-color, s: 1, outline: none) = {
  let fill = if outline == none { (paint: body-color) } else { (paint: body-color, thickness: outline) }
  draw.circle(P(cx, cy - 12 * s), radius: 5 * s * u, fill: body-color, stroke: fill)
  let pts = (P(cx - 8 * s, cy - 4 * s), P(cx + 8 * s, cy - 4 * s), P(cx + 10 * s, cy + 14 * s),
    P(cx - 10 * s, cy + 14 * s))
  draw.line(..pts, close: true, fill: body-color, stroke: fill)
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ================= 顶部：工作系统 → 过程 → 结果 =================
  // WORK SYSTEM 图标：上方 1 个蓝色人，下方 3 个橙色人
  person(250, 38, rgb("#4455a8"), s: 0.75)
  for dx in (-22, 0, 22) { person(250 + dx, 70, rgb("#d0601e"), s: 0.65) }
  draw.content(P(250, 104), text(size: 9pt, weight: "bold", fill: rgb("#555555"))[WORK SYSTEM], anchor: "center")

  // PROCESS 图标（齿轮 + 人物示意）
  draw.circle(P(848, 50), radius: 18 * u, fill: rgb("#777777"), stroke: (paint: rgb("#333333"), thickness: 1pt))
  for i in range(8) {
    let a = i * 45deg
    draw.line(P(848 + 18 * calc.cos(a), 50 + 18 * calc.sin(a)), P(848 + 27 * calc.cos(a), 50 + 27 * calc.sin(a)),
      stroke: (paint: rgb("#333333"), thickness: 3pt))
  }
  draw.circle(P(848, 50), radius: 7 * u, fill: white, stroke: none)
  person(825, 62, rgb("#e07820"), s: 0.5)
  person(872, 55, rgb("#4a7ab5"), s: 0.5)
  draw.content(P(848, 104), text(size: 10pt, fill: rgb("#333333"))[PROCESS], anchor: "center")

  // OUTCOMES 图标（橙色画框内的图像示意）
  draw.rect(P(1100, 8), P(1182, 78), fill: rgb("#e8612c"), stroke: (paint: rgb("#333333"), thickness: 1.5pt))
  draw.rect(P(1110, 18), P(1172, 68), fill: rgb("#7fb6c9"), stroke: none)
  draw.line(P(1112, 62), P(1130, 38), P(1148, 55), P(1162, 42), P(1172, 58), P(1172, 68), P(1112, 68),
    close: true, fill: rgb("#4d8a5c"), stroke: none)
  draw.circle(P(1152, 30), radius: 6 * u, fill: rgb("#f4d35e"), stroke: none)
  draw.content(P(1140, 104), text(size: 10pt, fill: rgb("#333333"))[OUTCOMES], anchor: "center")

  // 顶部箭头
  arr1((405, 75), (785, 75))
  arr1((930, 75), (1080, 75))

  // ================= 左侧工作系统大框 =================
  draw.rect(P(8, 128), P(715, 578), radius: 10pt, fill: white, stroke: border)

  // ---- Tools and technologies ----
  draw.rect(P(22, 158), P(212, 272), radius: 6pt, fill: white, stroke: border)
  draw.content(P(32, 174), text(size: 6pt, weight: "bold")[Tools and technologies:], anchor: "west")
  bullets(26, 192, (("Health information", "technology"), ("Clinical decision support",), ("Simulation lab",)), size: 4.3pt, lh: 14.5)

  // ---- Organization ----
  draw.rect(P(418, 158), P(678, 334), radius: 6pt, fill: white, stroke: border)
  draw.content(P(430, 174), text(size: 6pt, weight: "bold")[Organization:], anchor: "west")
  bullets(424, 192, (
    ("Schedule: work hours, scheduling", "practice, sleep/rest"),
    ("Organization of education:", "interaction with faculty, degree of", "supervision"),
    ("Resident/patient ratio",),
    ("Work organization: service assigned", "to, team"),
  ), size: 4.3pt, lh: 14.5)

  // ---- Residents ----
  draw.rect(P(243, 316), P(388, 382), radius: 6pt, fill: white, stroke: border)
  draw.content(P(315, 338), text(size: 6pt, weight: "bold")[Residents:], anchor: "center")
  draw.content(P(315, 358), text(size: 5.2pt)[Year or level of training], anchor: "center")

  // ---- Tasks ----
  draw.rect(P(20, 452), P(214, 562), radius: 6pt, fill: white, stroke: border)
  draw.content(P(30, 468), text(size: 6pt, weight: "bold")[Tasks:], anchor: "west")
  bullets(24, 486, (("Patient care",), ("Educational activities:", "time for education")), size: 4.3pt, lh: 14.5)

  // ---- Environment ----
  draw.rect(P(432, 420), P(684, 545), radius: 6pt, fill: white, stroke: border)
  draw.content(P(444, 436), text(size: 6pt, weight: "bold")[Environment:], anchor: "west")
  bullets(438, 450, (
    ("Physical environment (e.g.", "availability of rest space at", "hospital)"),
    ("Larger environment (e.g.", "accreditation, health", "policies)"),
  ), size: 4.3pt, lh: 14.5)

  // ---- 内部交互箭头 ----
  arr2((212, 196), (418, 196))       // Tools ↔ Organization
  arr2((112, 272), (112, 452))       // Tools ↔ Tasks
  arr2((170, 272), (262, 318))       // Tools ↔ Residents
  arr2((388, 342), (428, 300))       // Residents ↔ Organization
  arr2((585, 334), (585, 420))       // Organization ↔ Environment
  arr2((214, 495), (432, 495))       // Tasks ↔ Environment
  arr2((252, 382), (130, 452))       // Residents ↔ Tasks
  arr2((388, 374), (432, 444))       // Residents ↔ Environment

  // ================= 右侧过程与结果 =================
  // 工作系统 → 过程
  arr1((715, 346), (756, 346))
  draw.rect(P(760, 292), P(948, 404), radius: 6pt, fill: white, stroke: border)
  bullets(768, 330, (("Care processes",), ("Educational processes",)), size: 5pt, lh: 15)
  // 过程 → 结果
  arr1((948, 346), (1010, 346))
  draw.rect(P(1012, 278), P(1188, 432), radius: 6pt, fill: white, stroke: border)
  bullets(1020, 312, (
    ("Patient safety",),
    ("Resident outcomes:",),
    ("resident safety, resident",),
    ("well-being, resident",),
    ("learning",),
  ), size: 4.4pt, lh: 14.5)

  // ================= 底部反馈曲线 =================
  curve-arrow((855, 404), (900, 610), (430, 700), (368, 582))
  curve-arrow((1070, 432), (1080, 660), (520, 700), (458, 582))
})
