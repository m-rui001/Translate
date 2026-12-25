// =====================================================================
// 图 5.6 —— WHO 全球患者安全挑战"无伤害用药"轮形框架图
// 原图：fig5.6.png（914×919 px）
// 四色象限：Patients and the public（紫）、Health care professionals（绿）、
// Medicines（橙）、Systems and practices of medication（红），各含 4 个
// 白色分隔的扇形行动领域；内环白色带标注 KEY ACTION AREAS /
// Polypharmacy / High-risk situations / Transitions of care；
// 中心蓝圆为 MEDICATION WITHOUT HARM / 世界卫生组织徽标与名称。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let PW = 914
#let PH = 919
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let CX = 457
#let CY = 460
#let c-purple = rgb("#5a2d82")
#let c-green = rgb("#1f9d55")
#let c-orange = rgb("#e38a2b")
#let c-red = rgb("#c8212c")
#let c-blue = rgb("#1686c9")
#let c-inkblue = rgb("#1b5f96")

// 环形扇区（标准数学角，度；y 轴向上）
#let sector(r1, r2, a1, a2, col) = {
  let n = 18
  let pts = ()
  for i in range(0, n + 1) {
    let a = (a1 + (a2 - a1) * i / n) * 1deg
    pts.push(P(CX + r2 * calc.cos(a), CY - r2 * calc.sin(a)))
  }
  for i in range(0, n + 1) {
    let a = (a2 + (a1 - a2) * i / n) * 1deg
    pts.push(P(CX + r1 * calc.cos(a), CY - r1 * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: col, stroke: none)
}

// 沿圆弧排布文字（s=+1：数学角递增方向；s=-1：数学角递减方向）
#let arc-text(str, r, mid-deg, size: 7.2pt, col: white, bold: false, s: 1) = {
  let rad = r * u * 28.346
  let widths = ()
  let total = 0
  for ch in str.clusters() {
    let w = measure(text(size: size, weight: if bold { "bold" } else { "regular" })[#ch]).width.pt()
    widths.push(w)
    total += w
  }
  let ang-total = total / rad * 1rad
  let cur = (mid-deg * 1deg - s * ang-total / 2)
  for (i, ch) in str.clusters().enumerate() {
    let w = widths.at(i)
    let da = (w / rad) * 1rad
    let ac = cur + s * da / 2
    let th = ac + 0deg
    let x = CX + r * calc.cos(th)
    let y = CY - r * calc.sin(th)
    // 切线方向：s=+1 时屏幕角 = 270° - θ；s=-1 时 = 90° - θ
    let rot = if s > 0 { 270deg - th } else { 90deg - th }
    if ch != " " {
      draw.content(P(x, y), rotate(rot, reflow: true, text(size: size, fill: col, weight: if bold { "bold" } else { "regular" })[#ch]), anchor: "center")
    }
    cur += s * da
  }
}

// 楔形区标签（居中多行，白色小字）
#let wedge-label(ang-deg, r, lines, size: 6.2pt) = {
  let a = ang-deg * 1deg
  let x = CX + r * calc.cos(a)
  let y = CY - r * calc.sin(a)
  let y0 = y - (lines.len() - 1) * 7.5
  for (i, ln) in lines.enumerate() {
    draw.content(P(x, y0 + i * 15), text(size: size, fill: white)[#ln], anchor: "center")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ================= 外层色环（R 440→352） =================
  sector(352, 440, 90.8, 179.2, c-purple)
  sector(352, 440, 0.8, 89.2, c-green)
  sector(352, 440, 270.8, 359.2, c-orange)
  sector(352, 440, 180.8, 269.2, c-red)

  // ================= 中层扇区（R 352→242） =================
  // 各象限 4 个楔形，留出白色分隔缝
  let quadrants = (
    (90, 180, c-purple), (0, 90, c-green), (270, 360, c-orange), (180, 270, c-red),
  )
  for (a1, a2, col) in quadrants {
    for k in range(0, 4) {
      let b1 = a1 + (a2 - a1) * k / 4 + 0.25
      let b2 = a1 + (a2 - a1) * (k + 1) / 4 - 0.25
      sector(242, 352, b1, b2, col)
    }
  }

  // ================= 楔形文字标签 =================
  wedge-label(101, 298, ("Public awareness", "& medication", "literacy"))
  wedge-label(123, 298, ("Patient", "engagement"))
  wedge-label(145, 298, ("Reporting by", "patients"))
  wedge-label(167, 298, ("Involvement of", "patient", "organizations"))
  wedge-label(79, 298, ("Education", "& training"))
  wedge-label(56, 298, ("Communication", "& teamwork"))
  wedge-label(34, 298, ("Capability at", "point of care"))
  wedge-label(12, 298, ("Incident", "reporting", "& learning"))
  wedge-label(349, 298, ("Product quality", "& safety"))
  wedge-label(326, 298, ("Naming,", "labelling", "& packaging"))
  wedge-label(303, 298, ("Logistics,", "storage", "& disposal"))
  wedge-label(281, 298, ("Right product", "at point of", "care"))
  wedge-label(193, 298, ("Leadership", "& governance"))
  wedge-label(214, 298, ("Prescribing,", "preparation", "& dispensing"))
  wedge-label(236, 298, ("Administration", "& patient", "monitoring"))
  wedge-label(258, 298, ("Monitoring", "& evaluation"))

  // ================= 外环文字 =================
  arc-text("Patients and the public", 396, 135, size: 9.6pt, bold: true, s: -1)
  arc-text("Health care professionals", 396, 48, size: 9.6pt, bold: true, s: -1)
  arc-text("Medicines", 396, 313, size: 10.2pt, bold: true, s: 1)
  arc-text("Systems and practices of medication", 396, 228, size: 9.2pt, bold: true, s: 1)

  // ================= 内环白色带（R 242→172） =================
  draw.circle(P(CX, CY), radius: 242 * u, fill: white, stroke: none)
  // 四条蓝字（沿弧/竖排）
  arc-text("KEY ACTION AREAS", 212, 90, size: 8.4pt, col: c-inkblue, bold: true, s: -1)
  arc-text("High-risk situations", 209, 270, size: 8.2pt, col: c-inkblue, bold: true, s: 1)
  draw.content(P(CX - 208, CY), rotate(-82deg, reflow: true, text(size: 8.2pt, fill: c-inkblue, weight: "bold")[Polypharmacy]), anchor: "center")
  draw.content(P(CX + 208, CY), rotate(82deg, reflow: true, text(size: 8.2pt, fill: c-inkblue, weight: "bold")[Transitions of care]), anchor: "center")

  // ================= 中心圆盘 =================
  draw.circle(P(CX, CY), radius: 176 * u, fill: rgb("#8a8a8a"), stroke: none)
  draw.circle(P(CX, CY), radius: 166 * u, fill: c-blue, stroke: none)

  // —— MEDICATION WITHOUT HARM 标识 ——
  draw.content(P(CX, CY - 78), text(size: 15pt, weight: "bold", fill: white)[MEDICATION], anchor: "center")
  // 药名中的"胶囊"斜线装饰
  draw.line(P(CX + 58, CY - 92), P(CX + 72, CY - 66), stroke: (paint: white, thickness: 2pt))
  draw.content(P(CX, CY - 44), text(size: 11.4pt, weight: "bold", fill: c-orange)[WITHOUT HARM], anchor: "center")
  draw.content(P(CX, CY - 20), text(size: 6.2pt, fill: white)[Global Patient Safety Challenge], anchor: "center")

  // —— WHO 徽标（简化：白圆 + 经纬线 + 橄榄枝弧） ——
  draw.circle(P(CX - 88, CY + 18), radius: 30 * u, fill: white, stroke: (paint: white, thickness: 1pt))
  draw.circle(P(CX - 88, CY + 18), radius: 27 * u, fill: rgb("#1686c9"), stroke: (paint: white, thickness: 1.6pt))
  draw.line(P(CX - 115, CY + 18), P(CX - 61, CY + 18), stroke: (paint: white, thickness: 1.2pt))
  draw.line(P(CX - 88, CY - 9), P(CX - 88, CY + 45), stroke: (paint: white, thickness: 1.2pt))
  for dy in (-10, 0, 10) {
    draw.line(P(CX - 108, CY + 18 - dy), P(CX - 68, CY + 18 - dy), stroke: (paint: white, thickness: 0.9pt))
  }
  // 蛇杖与橄榄枝示意
  draw.line(P(CX - 88, CY + 4), P(CX - 88, CY + 32), stroke: (paint: white, thickness: 2pt))
  draw.line(P(CX - 96, CY + 10), P(CX - 80, CY + 16), P(CX - 96, CY + 22), P(CX - 80, CY + 28),
    stroke: (paint: white, thickness: 1.4pt))
  draw.line(P(CX - 116, CY + 4), P(CX - 108, CY + 34), P(CX - 94, CY + 44), stroke: (paint: white, thickness: 1.2pt))
  draw.line(P(CX - 60, CY + 4), P(CX - 68, CY + 34), P(CX - 82, CY + 44), stroke: (paint: white, thickness: 1.2pt))
  // WHO 名称
  draw.content(P(CX + 14, CY + 16), text(size: 8.2pt, weight: "bold", fill: white)[World Health], anchor: "center")
  draw.content(P(CX + 14, CY + 30), text(size: 8.2pt, weight: "bold", fill: white)[Organization], anchor: "center")
})
