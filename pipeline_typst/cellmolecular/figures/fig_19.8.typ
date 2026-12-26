// 图 19.8 G0 期：细胞终末分化后停止分裂
#import "_kit.typ": *

#fig(1117, 903, (u, P) => {
  let blue = rgb(20, 30, 220)
  let cx = 510
  let cy = 548
  let r = 325

  // 标题（两行）
  txt(P(550, 40), "G₀：当细胞终末分化时", size: 13pt, weight: "bold")
  txt(P(550, 86), "停止分裂", size: 13pt, weight: "bold")

  // 细胞周期圆环
  circ(P(cx, cy), r, fill: white, stroke: (paint: black, thickness: 1.8pt))

  // 刻度短线
  let tick(ang, r0, r1) = {
    let a = ang * 1deg
    seg(P(cx + r0 * calc.cos(a), cy + r0 * calc.sin(a)), P(cx + r1 * calc.cos(a), cy + r1 * calc.sin(a)), lw: 1.6pt, color: black)
  }
  tick(-104.5, 278, 347)
  tick(-84.2, 280, 351)
  tick(-73.3, 284, 347)
  tick(169, 270, 360)
  tick(22.7, 285, 355)

  // M / C 及花括号
  txt(P(482, 184), "M", size: 13pt, weight: "bold")
  txt(P(575, 186), "C", size: 13pt, weight: "bold")
  poly((
    P(452, 278), P(452, 290), P(462, 292), P(519, 292), P(528, 310),
    P(537, 292), P(594, 292), P(604, 290), P(604, 278),
  ), lw: 1.4pt, color: black)
  txt(P(526, 352), "1-1.5 小时", size: 9.8pt, weight: "bold", fill: blue)

  // 各时期标签与时长（均在圆内）
  txt(P(278, 396), "G₂", size: 11.5pt, weight: "bold", fill: blue)
  txt(P(282, 450), "3-4 小时", size: 10pt, weight: "bold")
  txt(P(733, 512), "G₁", size: 11.5pt, weight: "bold", fill: blue)
  txt(P(740, 566), "4-5 小时", size: 10pt, weight: "bold")
  txt(P(508, 782), "S", size: 11.5pt, weight: "bold", fill: blue)
  txt(P(512, 836), "8-9 小时", size: 10pt, weight: "bold")

  // 右侧 G0 分支（自 G1 旁侧向右鼓出的半椭圆囊状结构）
  arc(P(818, 548), 187, 103, -90, 90, lw: 2pt, color: black)
  txt(P(1054, 556), "G₀", size: 11.5pt, weight: "bold", fill: blue)
})
