// 图 15.7 构建重组质粒（粘性末端退火 + DNA 连接酶）
#import "_kit.typ": *

#fig(1133, 811, (u, P) => {
  let fs(n) = fpt(n, u) * 0.6927
  let grn = rgb(0, 150, 30)
  let red = rgb(220, 20, 20)
  txt(P(566, 42), "制备重组质粒", size: fs(50), weight: "bold")
  // 左上：带粘性末端的线性质粒（双线开口圆）
  arc(P(240, 240), 100, 95, 110, 350, lw: 4pt, color: black)
  arc(P(240, 240), 75, 70, 110, 350, lw: 4pt, color: black)
  arc(P(170, 310), 95, 90, 40, 300, lw: 4pt, color: black)
  arc(P(170, 310), 70, 65, 40, 300, lw: 4pt, color: black)
  // 末端短线
  for i in range(3) {
    seg(P(180 + i * 12, 145), P(180 + i * 12, 165), lw: 2.5pt, color: black)
    seg(P(290 - i * 12, 260), P(290 - i * 12, 280), lw: 2.5pt, color: black)
    seg(P(120 + i * 10, 380), P(120 + i * 10, 400), lw: 2.5pt, color: black)
    seg(P(235 - i * 10, 392), P(235 - i * 10, 412), lw: 2.5pt, color: black)
  }
  txtl(P(200, 455), ("线性质粒", "具有粘性末端"), size: fs(34), lh: 1.1, weight: "bold")
  // 混合曲线（两条粗黑曲线汇合向下）
  bez((P(350, 235), P(430, 225), P(510, 280), P(530, 360)), lw: 4pt, color: black)
  bez((P(700, 200), P(620, 240), P(560, 300), P(535, 380)), lw: 4pt, color: black)
  seg(P(530, 360), P(530, 520), lw: 4pt, color: black)
  poly((P(530, 550), P(512, 515), P(548, 515)), close: true, fill: black, color: black, lw: 0.5pt)
  txt(P(500, 230), "混合", size: fs(38), weight: "bold", style: "italic")
  txt(P(600, 455), "DNA 连接酶", size: fs(38), weight: "bold", style: "italic")
  // 右上：带粘性末端的 ds-cDNA（绿色双链 + 红色末端）
  let cdna(x, y, ang) = {
    let a = ang * 1deg
    let dx = 120 * calc.cos(a); let dy = 120 * calc.sin(a)
    let nx = -8 * calc.sin(a); let ny = 8 * calc.cos(a)
    seg(P(x, y), P(x + dx, y + dy), lw: 3pt, color: grn)
    seg(P(x + nx, y + ny), P(x + dx + nx, y + dy + ny), lw: 3pt, color: grn)
    // 红色末端（右端）
    seg(P(x + dx - 22, y + dy), P(x + dx, y + dy), lw: 3pt, color: red)
    seg(P(x + dx - 22 + nx, y + dy + ny), P(x + dx + nx, y + dy + ny), lw: 3pt, color: red)
    // 黑色短线（粘性末端）
    for k in range(2) {
      seg(P(x + dx - 5 - k * 8, y + dy + 8), P(x + dx - 5 - k * 8, y + dy + 20), lw: 2pt, color: black)
    }
  }
  cdna(640, 120, 8)
  cdna(770, 195, 10)
  cdna(730, 130, -4)
  // 小弧形 cDNA
  arc(P(585, 175), 42, 30, 195, 345, lw: 3pt, color: grn)
  arc(P(585, 168), 42, 30, 195, 345, lw: 3pt, color: grn)
  arc_col(P(585, 172), 42, 30, 195, 235, red, lw: 3pt)
  arc_col(P(585, 172), 42, 30, 305, 345, red, lw: 3pt)
  txtl(P(830, 300), ("ds-cDNA，具有", "黏性末端"), size: fs(36), lh: 1.08, weight: "bold")
  // 底部：重组质粒群（黑色环 + 绿色插入 + 红色接头）
  let ring(x, y, r, g0, g1) = {
    arc(P(x, y), r, r, g1 + 15, g0 + 345, lw: 4pt, color: black)
    // 绿色插入弧
    arc_col(P(x, y), r, r, g0, g1, grn, lw: 5pt)
    arc_col(P(x, y), r, r, g0 - 12, g0, red, lw: 5pt)
    arc_col(P(x, y), r, r, g1, g1 + 12, red, lw: 5pt)
  }
  ring(450, 575, 40, 250, 300)
  ring(615, 600, 40, 230, 280)
  ring(555, 650, 40, 245, 300)
  ring(490, 685, 38, 210, 265)
  ring(385, 690, 38, 200, 255)
  ring(595, 705, 38, 225, 280)
  ring(505, 760, 38, 240, 295)
  // 右侧文字
  txtl(P(810, 655), ("重组质粒，", "每个都有不同的", "“插入片段”"), size: fs(36), lh: 1.1, weight: "bold")
})
