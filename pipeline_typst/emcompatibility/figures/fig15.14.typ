// 图 15.14 两线一地（L、N、PE）系统的 X/Y 电容与差模/共模噪声电流
#import "./_kit.typ": *
#fig(263, 118, 10.0, u => {
  let bc = rgb("#1f4e9c")
  let grayc = rgb("#555555")
  // L / N / PE 导线
  ln(u, (20, 26), (252, 26), stroke: 0.9pt + ink)
  ln(u, (20, 58), (252, 58), stroke: 0.9pt + ink)
  ln(u, (20, 88), (252, 88), stroke: 0.9pt + ink)
  txt(u, 10, 26, "$L$", size: 7pt, anchor: "right")
  txt(u, 10, 58, "$N$", size: 7pt, anchor: "right")
  txt(u, 10, 88, "PE", size: 7pt, anchor: "right")
  // Cx（跨接 L-N）
  ln(u, (70, 26), (70, 36), stroke: 0.9pt + ink)
  ln(u, (62, 36), (78, 36), stroke: 1.3pt + ink)
  ln(u, (62, 42), (78, 42), stroke: 1.3pt + ink)
  ln(u, (70, 42), (70, 58), stroke: 0.9pt + ink)
  txt(u, 84, 36, "$C_x$", size: 7pt, anchor: "left")
  // Cy1/Cy2（L/N 对 PE）
  ln(u, (174, 26), (174, 50), stroke: 0.9pt + ink)
  ln(u, (166, 50), (182, 50), stroke: 1.3pt + ink)
  ln(u, (166, 56), (182, 56), stroke: 1.3pt + ink)
  ln(u, (174, 58), (174, 58), stroke: 0.9pt + ink)
  ln(u, (174, 56), (174, 58), stroke: 0.9pt + ink)
  ln(u, (174, 84), (174, 88), stroke: 0.9pt + ink)
  ln(u, (150, 88), (212, 88), stroke: 0.9pt + ink)
  ln(u, (210, 58), (210, 74), stroke: 0.9pt + ink)
  ln(u, (202, 74), (218, 74), stroke: 1.3pt + ink)
  ln(u, (202, 80), (218, 80), stroke: 1.3pt + ink)
  ln(u, (210, 80), (210, 88), stroke: 0.9pt + ink)
  txt(u, 148, 60, "$C_(y1)$", size: 7pt, anchor: "right")
  txt(u, 224, 74, "$C_(y2)$", size: 7pt, anchor: "left")
  // 节点
  for p in ((70, 26), (70, 58), (174, 26), (174, 58), (174, 88), (210, 58), (210, 88)) {
    circ(u, p.at(0), p.at(1), 3.2, fill: ink)
  }
  // PE 接地
  ln(u, (28, 88), (28, 96), stroke: 0.9pt + ink)
  ln(u, (18, 96), (38, 96), stroke: 1.0pt + ink)
  ln(u, (22, 101), (34, 101), stroke: 1.0pt + ink)
  ln(u, (26, 106), (30, 106), stroke: 1.0pt + ink)
  // 噪声电流箭头与文字
  arr(u, (116, 26), (148, 26), col: grayc, t: 1.0pt, scale: 0.4)
  txt(u, 130, 18, "$I_\"nDM\"$", size: 6.5pt, fill: grayc)
  arr(u, (250, 26), (224, 26), col: bc, t: 1.0pt, scale: 0.4)
  txt(u, 238, 18, "$I_\"nCM1\"$", size: 6.5pt, fill: bc)
  arr(u, (250, 58), (224, 58), col: bc, t: 1.0pt, scale: 0.4)
  txt(u, 238, 50, "$I_\"nCM2\"$", size: 6.5pt, fill: bc)
  arr(u, (100, 88), (66, 88), col: bc, t: 1.0pt, scale: 0.4)
  txt(u, 84, 80, "$I_\"nCM\"$", size: 6.5pt, fill: bc)
  arr(u, (90, 58), (118, 58), col: grayc, t: 1.0pt, scale: 0.4)
})
