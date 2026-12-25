// 图 6.4  基本几何变换：平移、缩放和镜像
// 原图 1358×562
#import "_kit.typ": *
#fig(1358, 562, wcm: 14, h => {
  let (P, circle, txt, arr, ln) = (h.P, h.circle, h.txt, h.arr, h.ln)
  let fs = 11.5pt
  // ---------- 面板 1：平移 ----------
  let ox = 42
  let oy = 470
  arr((ox, oy), (ox, 30), col: ink, t: 1.2pt, scale: 0.45)
  arr((ox, oy), (410, oy), col: ink, t: 1.2pt, scale: 0.45)
  txt(ox - 30, 30, [$Y$], size: fs)
  txt(420, oy - 18, [$X$], size: fs)
  txt(0, oy + 20, [$(0,0)$], size: fs, anchor: "west")
  circle(128, 380, 5, fill: ink)
  circle(275, 108, 5, fill: ink)
  txt(48, 390, [$P(1, 2)$], size: fs, anchor: "west")
  txt(132, 48, [$P'(3, 6)$], size: fs, anchor: "west")
  ln((128, 380), (275, 380), stroke: st(ink, 1.4pt, dash: "dashed"))
  ln((275, 380), (275, 108), stroke: st(ink, 1.4pt, dash: "dashed"))
  txt(150, 430, [$T_x = 2$], size: fs)
  txt(290, 268, [$T_y = 4$], size: fs)

  // ---------- 面板 2：缩放 ----------
  let ox2 = 512
  arr((ox2, oy), (ox2, 30), col: ink, t: 1.2pt, scale: 0.45)
  arr((ox2, oy), (872, oy), col: ink, t: 1.2pt, scale: 0.45)
  txt(ox2 - 28, 30, [$Y$], size: fs)
  txt(882, oy - 18, [$X$], size: fs)
  txt(482, oy + 20, [$P_0$], size: fs, anchor: "west")
  let p0 = (512, 470)
  let p1 = (598, 358)
  let p2 = (692, 178)
  ln(p0, p2, stroke: st(ink, 1.4pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  circle(p1.at(0), p1.at(1), 5, fill: ink)
  circle(p2.at(0), p2.at(1), 5, fill: ink)
  txt(612, 370, [$P(1, 2)$], size: fs, anchor: "west")
  txt(670, 106, [$P'(2, 4)$], size: fs, anchor: "west")
  ln(p1, p2, stroke: st(ink, 1.4pt, dash: "dashed"))

  // ---------- 面板 3：镜像 ----------
  let ox3 = 1110
  arr((ox3, oy), (ox3, 30), col: ink, t: 1.2pt, scale: 0.45)
  arr((932, oy), (1360, oy), col: ink, t: 1.2pt, scale: 0.45)
  txt(ox3 - 28, 30, [$Y$], size: fs)
  txt(1340, oy - 18, [$X$], size: fs)
  let m0 = (1110, 470)
  let m1 = (1198, 358)
  let m2 = (1036, 358)
  ln(m0, m1, stroke: st(ink, 1.4pt, dash: "dashed"))
  ln(m0, m2, stroke: st(ink, 1.4pt, dash: "dashed"))
  circle(m1.at(0), m1.at(1), 5, fill: ink)
  circle(m2.at(0), m2.at(1), 5, fill: ink)
  txt(1208, 352, [$P(1, 2)$], size: fs, anchor: "west")
  txt(902, 352, [$P'(-1, 2)$], size: fs, anchor: "west")
})
