// 图 19.20 应激激活的 ATM 激酶磷酸化 p53、Mdm2 与 Chk2
#import "_kit.typ": *

// 激酶不规则形状（“腰果”形）
#let kinase(P, cx, cy, s, col) = {
  let pts = (
    (cx - 28 * s, cy - 30 * s), (cx - 6 * s, cy - 42 * s), (cx + 22 * s, cy - 32 * s), (cx + 34 * s, cy - 20 * s),
    (cx + 20 * s, cy - 6 * s), (cx - 4 * s, cy - 4 * s), (cx + 4 * s, cy + 12 * s), (cx + 20 * s, cy + 28 * s),
    (cx + 8 * s, cy + 42 * s), (cx - 16 * s, cy + 44 * s), (cx - 34 * s, cy + 28 * s), (cx - 22 * s, cy + 10 * s),
    (cx - 36 * s, cy - 6 * s), (cx - 40 * s, cy - 18 * s),
  )
  poly(pts.map(t => P(t.at(0), t.at(1))), close: true, fill: white, color: col, lw: 4pt)
  // 内部细节线
  poly(((cx - 14 * s, cy - 22 * s), (cx + 6 * s, cy - 12 * s), (cx - 6 * s, cy + 4 * s)), lw: 3pt, color: col)
  poly(((cx + 4 * s, cy + 14 * s), (cx + 12 * s, cy + 28 * s)), lw: 3pt, color: col)
}

// 折线不规则 p53/Chk2 形状
#let squiggle(P, cx, cy, s, col) = {
  let pts = (
    (cx - 30 * s, cy - 25 * s), (cx - 5 * s, cy - 38 * s), (cx + 25 * s, cy - 30 * s), (cx + 38 * s, cy - 5 * s),
    (cx + 15 * s, cy + 5 * s), (cx + 28 * s, cy + 30 * s), (cx - 2 * s, cy + 40 * s), (cx - 25 * s, cy + 32 * s),
    (cx - 12 * s, cy + 12 * s), (cx - 32 * s, cy + 4 * s),
  )
  poly(pts.map(t => P(t.at(0), t.at(1))), close: true, fill: white, color: col, lw: 4pt)
  // 斜线
  seg(P(cx - 15 * s, cy - 20 * s), P(cx + 15 * s, cy + 22 * s), lw: 4pt, color: col)
}

#fig(1327, 712, (u, P) => {
  let fs(n) = fpt(n, u) * 0.5025
  let brown = rgb(130, 110, 20)
  let blue = rgb(20, 40, 220)
  let red = rgb(220, 20, 20)
  let grn = rgb(30, 130, 40)
  txtl(P(663, 18), (
    "应激激活的 ATM 激酶使……磷酸化",
    "p53、Mdm2 和 Chk2",
  ), size: fs(52), lh: 1.05, weight: "bold")
  // 标题中的 ATM Kinase 棕色单独绘制不现实，统一黑色即可
  // 上排
  txtl(P(330, 210), ("不活泼的", "ATM", "激酶"), size: fs(40), lh: 1.02, weight: "bold", anchor: "right")
  kinase(P, 470, 250, 1.1, black)
  arrow(P(535, 240), P(900, 240), lw: 4pt, color: black, head: 16)
  txtl(P(720, 175), ("压力（例如缺氧，", "DNA损伤"), size: fs(40), lh: 1.05, weight: "bold")
  txt(P(720, 275), "1", size: fs(40), weight: "bold", fill: blue)
  kinase(P, 960, 240, 1.1, brown)
  txt(P(1120, 242), "活性 ATM 激酶", size: fs(40), weight: "bold", fill: brown)
  // 点线弯曲箭头到 active ATM kinase 下方
  for k in range(0, 40, step: 2) {
    let t = k / 40
    let x = 960 - 400 * t
    let y = 285 + 95 * calc.sin(t * 1.57)
    seg(P(x, y), P(x - 8, y + 7), lw: 4pt, color: black)
  }
  arrow(P(570, 375), P(560, 405), lw: 4pt, color: black, head: 14)
  // 中间 active ATM kinase（棕色）
  txt(P(580, 415), "活性 ATM 激酶", size: fs(40), weight: "bold", fill: brown)
  kinase(P, 580, 470, 1.0, brown)
  // 左下 inactive p53-Mdm2
  txtl(P(140, 400), ("不活跃", "p53-Mdm2", "复合物"), size: fs(40), lh: 1.02, weight: "bold")
  // p53（黑色团） + Mdm2（蓝色 X 形）
  circ(P(250, 455), 30, fill: white, stroke: (paint: black, thickness: 4pt))
  circ(P(250, 455), 16, fill: white, stroke: (paint: black, thickness: 4pt))
  poly(((300, 430), (360, 470), (330, 475), (350, 505), (310, 480), (285, 490), (300, 460)), close: true, fill: white, color: blue, lw: 4pt)
  // 交叉箭头：inactive complex → phospho-p53 (上右) 与 inactive Chk2 → phospho-Chk2
  seg(P(380, 475), P(560, 540), lw: 4pt, color: black)
  arrow(P(700, 565), P(850, 505), lw: 4pt, color: black, head: 16)
  txt(P(585, 565), "2", size: fs(40), weight: "bold", fill: blue)
  // phospho-p53
  txt(P(880, 440), "phospho-p53", size: fs(40), weight: "bold")
  txt(P(880, 440), "磷酸-", size: fs(40), weight: "bold", fill: red, anchor: "left")
  circ(P(900, 490), 32, fill: white, stroke: (paint: grn, thickness: 4pt))
  circ(P(900, 490), 17, fill: white, stroke: (paint: grn, thickness: 4pt))
  txt(P(875, 490), "P-", size: fs(40), weight: "bold", fill: red, anchor: "left")
  txt(P(905, 545), "活性", size: fs(40), weight: "bold", fill: grn)
  // 加号
  txt(P(1010, 480), "+", size: fs(50), weight: "bold")
  // phospho-Mdm2
  txt(P(1120, 430), "phospho-Mdm2", size: fs(38), weight: "bold")
  txt(P(1120, 430), "磷酸-", size: fs(38), weight: "bold", fill: red, anchor: "left")
  txt(P(1085, 470), "P-", size: fs(38), weight: "bold", fill: red, anchor: "left")
  poly(((1110, 460), (1190, 500), (1140, 510), (1170, 545), (1110, 515), (1085, 525), (1105, 490)), close: true, fill: white, color: black, lw: 4pt)
  txtl(P(1140, 560), ("不活动-", "无法绑定p53"), size: fs(38), lh: 1.05, weight: "bold")
  // 左下 inactive Chk2 → phospho-Chk2
  txtl(P(170, 610), ("不活跃", "Chk2"), size: fs(40), lh: 1.02, weight: "bold")
  squiggle(P, 275, 665, 0.9, black)
  seg(P(330, 630), P(760, 690), lw: 4pt, color: black)
  arrow(P(760, 690), P(790, 695), lw: 4pt, color: black, head: 16)
  txt(P(800, 700), "P-", size: fs(42), weight: "bold", fill: red, anchor: "left")
  squiggle(P, 870, 690, 0.9, red)
  txtl(P(910, 660), ("phospho-Chk2", "活性"), size: fs(40), lh: 1.02, weight: "bold", fill: red, anchor: "left")
})
