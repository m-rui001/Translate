// 图 19.8 G0 期：终末分化细胞停止分裂
#import "_kit.typ": *

#fig(1117, 903, (u, P) => {
  let fs(n) = fpt(n, u) * 0.4239
  let blue = rgb(20, 30, 220)
  txtl(P(558, 25), ("G₀：当细胞终末分化时", "停止分裂"), size: fs(58), lh: 1.08, weight: "bold")
  // 圆
  let cx = 500; let cy = 530; let r = 330
  circ(P(cx, cy), r, fill: white, stroke: (paint: black, thickness: 4pt))
  // 顶部 M C 刻度
  let tick(a) = {
    let ca = calc.cos(a * 1deg); let sa = calc.sin(a * 1deg)
    seg(P(cx + (r - 24) * ca, cy + (r - 24) * sa), P(cx + (r + 35) * ca, cy + (r + 35) * sa), lw: 5pt, color: black)
  }
  tick(-95); tick(-72); tick(-52)
  txt(P(495, 190), "M", size: fs(64), weight: "bold")
  txt(P(585, 190), "C", size: fs(64), weight: "bold")
  // 花括号
  poly((P(440, 250), P(465, 285), P(525, 300), P(590, 285), P(615, 250)), lw: 3pt, color: black)
  txt(P(520, 395), "1-1.5小时", size: fs(48), weight: "bold", fill: blue)
  // 其他刻度
  tick(165); tick(15)
  // 标签
  txt(P(330, 425), "G₂", size: fs(62), weight: "bold", fill: blue)
  txt(P(305, 505), "3-4小时", size: fs(54), weight: "bold")
  txt(P(760, 565), "G₁", size: fs(62), weight: "bold", fill: blue)
  txt(P(735, 640), "4-5小时", size: fs(54), weight: "bold")
  txt(P(500, 835), "S", size: fs(62), weight: "bold", fill: blue)
  txt(P(500, 900), "8-9小时", size: fs(54), weight: "bold")
  // G0 侧袋（右侧白色管状）
  let tube = ((cx + r - 5, 445), (cx + r + 55, 455), (cx + r + 130, 490), (cx + r + 170, 540), (cx + r + 170, 590), (cx + r + 130, 640), (cx + r + 55, 675), (cx + r - 5, 685))
  poly(tube.map(t => P(t.at(0), t.at(1))), lw: 5pt, color: black)
  txt(P(1065, 565), "G₀", size: fs(76), weight: "bold", fill: blue)
})
