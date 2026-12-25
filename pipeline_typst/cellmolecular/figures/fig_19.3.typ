// 图 19.3 真核细胞周期研究第一步：3H-胸苷脉冲标记与放射自显影
#import "_kit.typ": *

// 培养细胞（圆内橙核；分裂期画成橙色 X）
#let cell(P, x, y, r, mitotic: false) = {
  circ(P(x, y), r, fill: white, stroke: (paint: rgb(60, 60, 60), thickness: 1.5pt))
  let org = rgb(240, 130, 30)
  if mitotic {
    oval(P(x, y), r * 0.62, r * 0.4, fill: rgb(255, 220, 200), color: rgb(180, 120, 90), lw: 1.2pt)
    // 十字/纺锤线（棕/灰）
    seg(P(x - r * 0.5, y - r * 0.35), P(x + r * 0.5, y + r * 0.35), lw: 1.5pt, color: rgb(140, 100, 80))
    seg(P(x - r * 0.5, y + r * 0.35), P(x + r * 0.5, y - r * 0.35), lw: 1.5pt, color: rgb(140, 100, 80))
    // 两个小块染色体（橙色 X 状）
    seg(P(x - r * 0.3, y - r * 0.3), P(x + r * 0.1, y + r * 0.3), lw: 3pt, color: org)
    seg(P(x - r * 0.1, y - r * 0.35), P(x + r * 0.3, y + r * 0.25), lw: 3pt, color: org)
  } else {
    oval(P(x, y), r * 0.34, r * 0.38, fill: org, color: rgb(170, 90, 20), lw: 1pt)
  }
}

// 玻片（白色平行四边形 + 黑色边框）
#let slide(P, x0, y0, w, h) = {
  poly((P(x0, y0), P(x0 + w, y0 - h * 0.45), P(x0 + w, y0 - h * 0.45 + h), P(x0, y0 + h)), close: true, fill: rgb(245, 245, 245), color: black, lw: 4pt)
}
#let slide_inner(P, x0, y0, w, h) = {
  poly((P(x0 + 20, y0 + 14), P(x0 + w - 20, y0 - h * 0.45 + 24), P(x0 + w - 20, y0 - h * 0.45 + h - 14), P(x0 + 20, y0 + h - 14)), close: true, fill: rgb(235, 235, 235), color: rgb(150, 150, 150), lw: 1.5pt)
}

#fig(1046, 793, (u, P) => {
  let fs(n) = fpt(n, u) * 0.5755
  txtl(P(523, 15), ("计算真核细胞周期", "– 步骤 1"), size: fs(52), lh: 1.05, weight: "bold")
  // 左侧培养细胞
  txtl(P(85, 150), ("培养的", "细胞"), size: fs(46), lh: 1.02, weight: "bold")
  cell(P, 95, 245, 18)
  cell(P, 130, 220, 18, mitotic: true)
  cell(P, 70, 280, 18)
  cell(P, 128, 265, 18)
  cell(P, 85, 318, 18)
  cell(P, 128, 308, 18)
  // 箭头与说明
  arrow(P(160, 250), P(495, 250), lw: 5pt, color: black, head: 14)
  txt(P(320, 200), "用 3H-T 孵育细胞 5’；", size: fs(40), weight: "bold")
  txt(P(350, 290), "将细胞铺在载玻片上", size: fs(40), weight: "bold")
  // 右上文字
  txtl(P(760, 130), ("大多数细胞处于间期", "（事实上​​，只有 7% 处于有丝分裂状态）。"), size: fs(42), lh: 1.05, weight: "bold")
  // 第 1 张玻片：铺展细胞
  slide(P, 455, 235, 565, 90)
  let cells1 = ((520, 275, 16, false), (560, 300, 16, false), (600, 280, 16, true), (640, 305, 16, false), (675, 285, 16, false), (715, 300, 16, false), (750, 280, 16, true), (785, 300, 16, false), (825, 280, 16, false), (860, 295, 16, false), (895, 275, 16, false), (580, 325, 16, false), (650, 340, 16, false), (720, 335, 16, true), (790, 330, 16, false), (860, 325, 16, false), (545, 350, 16, true), (610, 365, 16, false), (680, 370, 16, false), (760, 360, 16, false), (830, 355, 16, false), (900, 340, 16, false), (940, 315, 16, true))
  for (x, y, r, m) in cells1 { cell(P, x, y, r, mitotic: m) }
  // 第 2 张玻片：涂乳胶/胶片
  txtl(P(50, 380), ("在载玻片上涂上乳液或", "用薄膜覆盖；暴露..."), size: fs(40), lh: 1.05, weight: "bold", style: "italic", anchor: "left")
  slide(P, 455, 390, 565, 90)
  slide_inner(P, 455, 390, 565, 90)
  // 第 3 张玻片：显影（黑点）
  txtl(P(50, 540), ("制作幻灯片或胶片以", "获取放射自显影"), size: fs(40), lh: 1.05, weight: "bold", style: "italic", anchor: "left")
  slide(P, 455, 530, 565, 90)
  slide_inner(P, 455, 530, 565, 90)
  let spots = ((600, 565), (660, 575), (705, 560), (760, 590), (825, 575), (870, 560), (720, 610), (640, 620))
  for (x, y) in spots { circ(P(x, y), 9, fill: black) }
  // 第 4 张玻片：对齐黑点与细胞
  txtl(P(50, 690), ("将胶片上的黑点与", "载玻片上的细胞"), size: fs(40), lh: 1.05, weight: "bold", style: "italic", anchor: "left")
  slide(P, 455, 680, 565, 90)
  slide_inner(P, 455, 680, 565, 90)
  let cells2 = ((520, 715, 16, false), (560, 740, 16, false), (600, 720, 16, true), (640, 745, 16, false), (675, 725, 16, false), (715, 740, 16, false), (750, 720, 16, true), (785, 740, 16, false), (825, 720, 16, false), (860, 735, 16, false), (895, 715, 16, false), (580, 765, 16, false), (650, 780, 16, false), (720, 775, 16, true), (790, 770, 16, false), (860, 765, 16, false), (545, 790, 16, true), (610, 805, 16, false), (680, 810, 16, false), (760, 800, 16, false), (830, 795, 16, false), (900, 780, 16, false), (940, 755, 16, true))
  for (x, y, r, m) in cells2 { cell(P, x, y, r, mitotic: m) }
  // 叠加黑色放射斑点（仅在间期细胞上）
  let spots2 = ((515, 710), (555, 735), (635, 740), (670, 720), (710, 735), (780, 739), (820, 720), (855, 735), (890, 710), (575, 760), (645, 775), (785, 765), (855, 760), (610, 800), (675, 805), (755, 795), (825, 790), (895, 775))
  for (x, y) in spots2 { circ(P(x + 4, y + 4), 8, fill: black) }
  // 底部结论
  txt(P(520, 775), "结论：有丝分裂中的细胞没有放射性！", size: fs(44), weight: "bold")
})
