// 图 19.17 正常细胞分裂与癌细胞分裂对比
#import "_kit.typ": *

#let cell(P, x, y, w, h, nucw: 18, nach: 12, fill: rgb(245, 245, 245)) = {
  rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), fill: fill, color: black, lw: 2.5pt, r: 6)
  oval(P(x, y), nucw, nach, fill: rgb(215, 215, 215), color: rgb(215, 215, 215), lw: 0.5pt)
}

#fig(1101, 626, (u, P) => {
  let fs(n) = fpt(n, u) * 0.5706
  txt(P(255, 42), "正常细胞分裂", size: fs(46), weight: "bold")
  txt(P(830, 42), "癌细胞分裂", size: fs(46), weight: "bold")
  // ===== 左：正常分裂 =====
  // 顶层
  cell(P, 250, 115, 60, 35)
  // 分叉箭头
  arrow(P(240, 135), P(155, 175), lw: 2.5pt, color: black, head: 9)
  arrow(P(260, 135), P(345, 175), lw: 2.5pt, color: black, head: 9)
  cell(P, 150, 195, 60, 35)
  cell(P, 350, 195, 60, 35)
  // 下一层
  for (px, x1, x2) in ((150, 105, 195), (350, 305, 395)) {
    arrow(P(px, 215), P(x1, 255), lw: 2.5pt, color: black, head: 8)
    arrow(P(px, 215), P(x2, 255), lw: 2.5pt, color: black, head: 8)
    cell(P, x1, 275, 60, 35)
    cell(P, x2, 275, 60, 35)
  }
  // 损伤细胞（黄色）
  cell(P, 305, 275, 60, 35, nucw: 16, nach: 8, fill: rgb(250, 240, 160))
  // 黄色波浪线（DNA 损伤）
  let wav = ()
  for k in range(10) {
    let t = k / 9
    wav.push(P(290 + t * 30, 270 + 6 * calc.sin(t * 3 * 3.1416)))
  }
  poly(wav, lw: 2pt, color: rgb(240, 200, 20))
  // 下一层
  for (px, xs) in ((105, (75, 130)), (195, (170, 235)), (395, (330, 430))) {
    for x in xs {
      arrow(P(px, 295), P(x, 340), lw: 2.5pt, color: black, head: 8)
      cell(P, x, 360, 58, 35)
    }
  }
  // 更下一层（不完整分叉）
  for (px, xm) in ((75, 68), (130, 125), (170, 178), (235, 240), (330, 325), (430, 430)) {
    arrow(P(px - 8, 380), P(xm, 400), lw: 2pt, color: black, head: 7)
    arrow(P(px + 8, 380), P(xm + 18, 400), lw: 2pt, color: black, head: 7)
  }
  // 黄色损伤细胞 → 凋亡（虚线弧箭头 + 虚线向下箭头）
  let darc = ()
  for k in range(14) {
    let t = k / 14
    let x = 320 + 40 * calc.sin(t * 1.6)
    let y = 295 + t * 105
    if calc.even(k) {
      seg(P(x, y), P(x - 3, y + 7), lw: 2.5pt, color: black)
    }
  }
  // 实际用虚线弧从损伤细胞到凋亡细胞
  for k in range(0, 22, step: 2) {
    let a = (120 + k * 4) * 1deg
    let x = 300 + 80 * calc.cos(a)
    let y = 420 + 70 * calc.sin(a)
    circ(P(x, y), 3, fill: black)
  }
  arrow(P(250, 400), P(150, 448), lw: 2.5pt, color: black, head: 10)
  // 凋亡细胞（不规则白团 + 黄核）
  let apop = ((75, 425), (95, 415), (115, 425), (135, 420), (145, 440), (130, 458), (110, 462), (95, 472), (80, 462), (65, 445))
  poly(apop.map(t => P(t.at(0), t.at(1))), close: true, fill: white, color: black, lw: 2pt)
  oval(P(100, 440), 22, 9, fill: rgb(250, 230, 80), color: rgb(240, 200, 20), lw: 1pt)
  // 向下虚线箭头
  for k in range(8) {
    let y = 480 + k * 13
    seg(P(96, y), P(96, y + 7), lw: 3pt, color: black)
  }
  arrow(P(96, 590), P(96, 605), lw: 3pt, color: black, head: 10)
  txtl(P(295, 430), ("续", "正常细胞", "的划分", "健康细胞"), size: fs(38), lh: 1.05, weight: "bold")
  txtl(P(220, 540), ("未修复细胞凋亡", "受损细胞"), size: fs(38), lh: 1.05, weight: "bold")
  // ===== 右：癌细胞分裂 =====
  cell(P, 830, 105, 60, 35)
  arrow(P(818, 125), P(720, 160), lw: 2.5pt, color: black, head: 9)
  arrow(P(842, 125), P(930, 160), lw: 2.5pt, color: black, head: 9)
  cell(P, 710, 180, 60, 35)
  cell(P, 930, 180, 60, 35)
  for (px, xs) in ((710, (670, 750)), (930, (890, 970))) {
    for x in xs {
      arrow(P(px, 200), P(x, 240), lw: 2.5pt, color: black, head: 8)
    }
    cell(P, xs.at(0), 260, 60, 35)
    cell(P, xs.at(1), 260, 60, 35)
  }
  // 下一层 8 个
  for (px, xs) in ((670, (640, 680)), (750, (720, 765)), (890, (860, 905)), (970, (940, 985))) {
    for x in xs {
      arrow(P(px, 280), P(x, 320), lw: 2.5pt, color: black, head: 7)
      cell(P, x, 340, 56, 32, nucw: 16, nach: 10)
    }
  }
  // 再下一层 16 个（挤在一起）
  for (px, xs) in ((640, (600, 640)), (680, (665, 700)), (720, (710, 745)), (765, (755, 790)), (860, (825, 865)), (905, (890, 925)), (940, (930, 965)), (985, (975, 1010))) {
    for x in xs {
      arrow(P(px, 360), P(x, 385), lw: 2pt, color: black, head: 6)
    }
  }
  let xs_rows = ((590, 400), (630, 400), (670, 400), (710, 400), (750, 400), (790, 400), (825, 400), (865, 400), (905, 400), (945, 400), (985, 400), (1020, 400))
  for (x, y) in xs_rows { cell(P, x, y, 52, 30, nucw: 15, nach: 9) }
  // 更下层拥挤细胞
  let xs2 = ((575, 445), (615, 445), (655, 445), (695, 445), (735, 445), (775, 445), (815, 445), (855, 445), (895, 445), (935, 445), (975, 445), (1015, 445), (1050, 445), (610, 475), (680, 475), (750, 475), (830, 475), (910, 475), (990, 475), (1060, 475))
  for (x, y) in xs2 { cell(P, x, y, 50, 28, nucw: 14, nach: 8) }
  for k in range(16) {
    let x = 590 + k * 30
    arrow(P(x, 415), P(x + 8, 435), lw: 1.5pt, color: black, head: 5)
  }
})
