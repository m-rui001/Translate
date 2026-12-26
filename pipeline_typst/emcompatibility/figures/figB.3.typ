// 图 B.3 四种基本元件的复阻抗相量：(a) 电阻 R；(b) 电感 jX_L；(c) 电容 -jX_C；(d) R+jωL
#import "./_kit.typ": *
#fig(333, 411, 10.5, u => {
  let bc = rgb("#1f4e9c")
  let dk = rgb("#222222")
  let axes(ox, oy) = {
    arr(u, (ox - 46, oy), (ox + 40, oy), t: 1.0pt)
    arr(u, (ox, oy + 62), (ox, oy - 66), t: 1.0pt)
    txt(u, ox + 44, oy - 8, "重新", size: 8pt)
    txt(u, ox + 8, oy - 72, "我", size: 8pt)
  }
  // ---------- (a) R ----------
  axes(110, 90)
  arr(u, (110, 90), (162, 90), col: bc, t: 1.6pt, scale: 0.5)
  txt(u, 136, 104, "$Z = R$", size: 7pt)
  // R 符号
  rect(u, 126, 34, 140, 62, fill: white, stroke: 0.8pt + dk)
  txt(u, 146, 46, "$R$", size: 7pt)
  txt(u, 140, 176, "(a)", size: 8pt)
  // ---------- (b) jXL ----------
  axes(280, 90)
  arr(u, (280, 90), (280, 28), col: bc, t: 1.6pt, scale: 0.5)
  txt(u, 288, 42, "$overline(Z) = j X_L = j 2 pi f L$", size: 7pt, anchor: "left")
  // 电感符号
  rect(u, 290, 162, 304, 180, fill: dk, stroke: 0.5pt + dk)
  txt(u, 312, 172, "$L$", size: 7pt)
  txt(u, 280, 200, "(b)", size: 8pt)
  // ---------- (c) -jXC ----------
  axes(110, 268)
  arr(u, (110, 268), (110, 332), col: bc, t: 1.6pt, scale: 0.5)
  txt(u, 118, 318, "$overline(Z) = -j X_C = -j frac(1, 2 pi f C)$", size: 7pt, anchor: "left")
  // 电容符号
  ln(u, (160, 218), (160, 228), stroke: 0.8pt + dk)
  ln(u, (150, 228), (170, 228), stroke: 1.2pt + dk)
  ln(u, (150, 233), (170, 233), stroke: 1.2pt + dk)
  ln(u, (160, 233), (160, 244), stroke: 0.8pt + dk)
  txt(u, 175, 226, "$C$", size: 7pt)
  txt(u, 110, 358, "(c)", size: 8pt)
  // ---------- (d) R + jωL ----------
  axes(280, 268)
  arr(u, (280, 268), (320, 228), col: bc, t: 1.6pt, scale: 0.5)
  ln(u, (320, 268), (320, 228), stroke: 0.7pt + gray, dash: (4pt, 3pt))
  ln(u, (280, 228), (320, 228), stroke: 0.7pt + gray, dash: (4pt, 3pt))
  txt(u, 288, 250, "$overline(Z) = R + j 2 pi f L$", size: 7pt)
  txt(u, 308, 216, "$Z = R + j 2 pi f L$", size: 7pt, anchor: "left")
  // L 与 R
  rect(u, 248, 322, 262, 338, fill: dk, stroke: 0.5pt + dk)
  rect(u, 268, 326, 300, 334, fill: white, stroke: 0.8pt + dk)
  txt(u, 248, 348, "$L$", size: 7pt)
  txt(u, 290, 348, "$R$", size: 7pt)
  txt(u, 280, 375, "(d)", size: 8pt)
})
