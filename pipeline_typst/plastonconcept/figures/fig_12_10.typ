// =====================================================================
// 图 12.10 —— Mg-Ca-Zn 与 Mg-Ca-Al 原子对相互作用示意
// 原图:figures/fig_12_10.png(954×422)
// 左:Ca-Mg-Zn 三角;右:Ca-Mg-Al 三角。红球 Mg、蓝球 Ca、绿球 Zn/Al,
// 箭头旁标出相互作用能(左 -6、-4 kJ/mol、-22;右 -6、-4 kJ/mol、-32),
// 球下标注原子半径。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 954
#let H = 422
#let wcm = 14.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "en")

// 带高光的球体
#let ball(x, y, r, base, hi) = {
  circ(x, y, r, fill: gradient.radial(center: (32%, 30%), radius: 85%, (hi, 0%), (base, 62%), (base.darken(28%), 100%)), stroke: rgb("#333333") + 1.0pt)
}

// 双向黑箭头（实心小头）
#let biarrow(a, b, head: 11, wing: 5, th: 1.7pt) = {
  let (x0, y0) = (a.at(0), a.at(1))
  let (x1, y1) = (b.at(0), b.at(1))
  let dx = x1 - x0
  let dy = y1 - y0
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d
  let uy = dy / d
  let nx = -uy
  let ny = ux
  draw.line(P(x0 + ux * head * 0.8, y0 + uy * head * 0.8), P(x1 - ux * head * 0.8, y1 - uy * head * 0.8), stroke: black + th)
  ln(((x1, y1), (x1 - ux * head + nx * wing, y1 - uy * head + ny * wing),
      (x1 - ux * head - nx * wing, y1 - uy * head - ny * wing)), close: true, fill: black, stroke: none)
  ln(((x0, y0), (x0 + ux * head + nx * wing, y0 + uy * head + ny * wing),
      (x0 + ux * head - nx * wing, y0 + uy * head - ny * wing)), close: true, fill: black, stroke: none)
}

// 单个三角模型（dx 为水平平移量，zn 为右下球标签）
#let triangle(dx, corner) = {
  let mg = (250 + dx, 78)
  let ca = (88 + dx, 300)
  let zn = (372 + dx, 295)
  // 箭头先画（置于球下）
  biarrow((mg.at(0) - 26, mg.at(1) + 44), (ca.at(0) + 54, ca.at(1) - 68))
  biarrow((mg.at(0) + 40, mg.at(1) + 44), (zn.at(0) - 30, zn.at(1) - 48))
  biarrow((ca.at(0) + 76, ca.at(1) - 6), (zn.at(0) - 64, zn.at(1) - 6))
  // 球体
  ball(mg.at(0), mg.at(1), 48, rgb("#c0453a"), rgb("#e87a6a"))
  ball(ca.at(0), ca.at(1), 62, rgb("#3f56b0"), rgb("#7f95e0"))
  ball(zn.at(0), zn.at(1), 46, rgb("#2f7a2a"), rgb("#6fc46a"))
  // 球内文字
  txt(mg.at(0), mg.at(1), [Mg], size: 24.0pt, fill: white)
  txt(ca.at(0), ca.at(1), [Ca], size: 25.0pt, fill: white)
  txt(zn.at(0), zn.at(1), corner, size: 24.0pt, fill: white)
  // 半径标注
  txt(mg.at(0) + 88, mg.at(1) - 28, [1.60 Å], size: 18.0pt, anchor: "west")
  txt(ca.at(0) - 24, ca.at(1) + 88, [1.97 Å], size: 18.0pt, fill: rgb("#3f56b0"))
  let r-txt = if corner == [Zn] { "1.48 Å" } else { "1.43 Å" }
  txt(zn.at(0) + 16, zn.at(1) + 88, r-txt, size: 18.0pt, fill: rgb("#3f56b0"))
  // 箭头旁能量数值
  txt(mg.at(0) - 134, mg.at(1) + 108, [−6], size: 18.0pt)
  txt(mg.at(0) + 145, mg.at(1) + 108, [−4 kJ/mol], size: 18.0pt)
  let e-val = if corner == [Zn] { "−22" } else { "−32" }
  txt((ca.at(0) + zn.at(0)) / 2 + 12, ca.at(1) + 38, e-val, size: 18.0pt, fill: rgb("#c0392b"))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  triangle(0, [Zn])
  triangle(476, [Al])
})
