// 图 19.12 细胞融合实验：S 期因子诱导 G1 期细胞进入 S 期
#import "_kit.typ": *

#let fused_cell(P, cx, cy, r, nuc) = {
  // 灰细胞质 + 蓝膜
  circ(P(cx, cy), r, fill: rgb(220, 220, 220), stroke: (paint: rgb(60, 120, 190), thickness: 4pt))
  // 颗粒纹理
  for k in range(90) {
    let a = (k * 137.5) * 1deg
    let rr = calc.rem(k * 0.041, 0.85)
    circ(P(cx + r * rr * calc.cos(a), cy + r * rr * calc.sin(a)), 1.6, fill: rgb(180, 180, 180))
  }
  if nuc != none {
    circ(P(cx, cy), r * 0.27, fill: nuc, stroke: (paint: rgb(60, 120, 190), thickness: 3pt))
  }
}

#fig(954, 618, (u, P) => {
  let fs(n) = fpt(n, u) * 0.4270
  let yel = rgb(255, 240, 0)
  let cyan = rgb(0, 230, 230)
  let red = rgb(235, 20, 20)
  txtl(P(477, 18), (
    "细胞融合实验揭示了控制",
    "在细胞周期的其他阶段",
  ), size: fs(44), lh: 1.05, weight: "bold")
  // 左侧 G1 与 S 细胞
  fused_cell(P, 175, 265, 66, yel)
  fused_cell(P, 195, 435, 66, cyan)
  txt(P(75, 285), "G₁", size: fs(52), weight: "bold")
  txt(P(80, 455), "S", size: fs(52), weight: "bold")
  // 汇合曲线到融合细胞
  bez((P(245, 285), P(290, 290), P(320, 330), P(335, 355)), lw: 4pt, color: black)
  bez((P(265, 420), P(305, 380), P(320, 350), P(335, 355)), lw: 4pt, color: black)
  arrow(P(330, 355), P(355, 355), lw: 4pt, color: black, head: 14)
  txt(P(305, 315), "融合", size: fs(44), weight: "bold")
  // 融合细胞（两核异核体）
  fused_cell(P, 470, 370, 95, none)
  circ(P(470, 305), 25, fill: yel, stroke: (paint: rgb(60, 120, 190), thickness: 3pt))
  circ(P(470, 430), 25, fill: cyan, stroke: (paint: rgb(60, 120, 190), thickness: 3pt))
  // 箭头到右侧
  arrow(P(565, 370), P(740, 370), lw: 4pt, color: black, head: 16)
  txt(P(640, 340), "³H-T", size: fs(46), weight: "bold", fill: red)
  txt(P(640, 410), "时间", size: fs(46), weight: "bold")
  // 右上文字
  txtl(P(790, 150), ("涂布细胞，制备", "放射自显影"), size: fs(40), lh: 1.05, weight: "bold")
  // 右侧细胞（两核均复制）
  let cx = 830; let cy = 370; let r = 128
  circ(P(cx, cy), r, fill: rgb(215, 215, 215), stroke: (paint: rgb(60, 120, 190), thickness: 4pt))
  for k in range(220) {
    let a = (k * 137.5) * 1deg
    let rr = calc.rem(k * 0.037, 0.9)
    circ(P(cx + r * rr * calc.cos(a), cy + r * rr * calc.sin(a)), 1.8, fill: rgb(175, 175, 175))
  }
  // 上核（黄色 + 黑色银粒）
  circ(P(800, 285), 30, fill: yel, stroke: (paint: rgb(60, 120, 190), thickness: 3pt))
  circ(P(800, 285), 18, fill: rgb(30, 30, 30))
  for k in range(25) {
    let a = (k * 47) * 1deg
    circ(P(800 + 25 * calc.cos(a), 285 + 25 * calc.sin(a)), 2.2, fill: rgb(240, 220, 40))
  }
  // 下核（青色 + 黑色银粒）
  circ(P(865, 430), 30, fill: cyan, stroke: (paint: rgb(60, 120, 190), thickness: 3pt))
  circ(P(865, 430), 18, fill: rgb(20, 30, 30))
  for k in range(25) {
    let a = (k * 47) * 1deg
    circ(P(865 + 25 * calc.cos(a), 430 + 25 * calc.sin(a)), 2.2, fill: rgb(120, 250, 250))
  }
  // 底部文字
  txtl(P(800, 505), ("复制于", "两个核"), size: fs(40), lh: 1.05, weight: "bold")
  txtl(P(477, 548), (
    "结论：S期‘因素’诱导G₁",
    "细胞复制（即开始S期）。",
  ), size: fs(44), lh: 1.05, weight: "bold")
})
