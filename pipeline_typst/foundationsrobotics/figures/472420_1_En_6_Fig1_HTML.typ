// 图 6.1  三维空间中的不同坐标系（柱坐标/球坐标投影示意）
// 原图 592×591
#import "_kit.typ": *
#fig(592, 591, wcm: 9, h => {
  let (P, circle, txt, arr, ln, curve, arc, pl) = (h.P, h.circle, h.txt, h.arr, h.ln, h.curve, h.arc, h.pl)
  let org = (108, 360)
  let green = rgb("#1b7a2f")
  let blue = rgb("#1c4f9c")
  let redc = rgb("#e02020")
  // 坐标轴
  arr(org, (104, 66), col: ink, t: 2pt, scale: 0.55)
  arr(org, (8, 536), col: ink, t: 2pt, scale: 0.55)
  arr(org, (392, 360), col: ink, t: 2pt, scale: 0.55)
  txt(122, 22, [$Z$], size: 13pt)
  txt(50, 550, [$X$], size: 13pt)
  txt(402, 398, [$Y$], size: 13pt)
  // 空间点与红色投影
  let pt = (450, 52)
  circle(pt.at(0), pt.at(1), 9, fill: rgb("#222"))
  ln((456, 360), (456, 582), stroke: st(redc, 1.6pt, dash: "dashed"))
  ln((456, 360), (592, 360), stroke: st(redc, 1.6pt, dash: "dashed"))
  ln((456, 582), (592, 360), stroke: st(redc, 1.6pt, dash: "dashed"))
  txt(482, 190, [$z$], size: 15pt, fill: redc, anchor: "west")
  txt(528, 322, [$y$], size: 15pt, fill: redc)
  txt(552, 486, [$x$], size: 15pt, fill: redc)
  // 绿色虚线 rho
  ln(org, pt, stroke: st(green, 1.8pt, dash: "dashed"))
  txt(260, 176, [$rho$], size: 17pt, fill: green)
  // 蓝色虚线 r（到地面投影）
  ln(org, (456, 582), stroke: st(blue, 1.8pt, dash: "dashed"))
  txt(228, 480, [$r$], size: 16pt, fill: blue)
  // 角度弧
  arc(org.at(0), org.at(1), 104, -90, -42, stroke: st(green, 1.6pt))
  txt(176, 166, [$phi$], size: 13pt, fill: green)
  // phi 弧终点绿色箭头
  pl(((176, 314), (190, 296), (198, 314)), fill: green, stroke: none, close: true)
  arc(org.at(0), org.at(1), 104, 50, 129, stroke: st(blue, 1.6pt))
  txt(118, 480, [$theta$], size: 13pt, fill: blue)
  // theta 弧终点蓝色箭头
  pl(((196, 446), (174, 452), (186, 464)), fill: blue, stroke: none, close: true)
})
