// 图 19.9 非洲爪蟾卵母细胞胞质因子注射实验
#import "_kit.typ": *

// 卵母细胞（大圆 + 生发泡/纺锤）
#let oocyte(P, cx, cy, r, gv) = {
  circ(P(cx, cy), r, fill: white, stroke: (paint: black, thickness: 2.5pt))
  if gv {
    circ(P(cx + r * 0.32, cy - r * 0.05), r * 0.3, fill: white, stroke: (paint: rgb(170, 170, 170), thickness: 3pt))
    for k in range(9) {
      let a = (k * 40) * 1deg
      let x = cx + r * 0.32 + r * 0.18 * calc.cos(a)
      let y = cy - r * 0.05 + r * 0.18 * calc.sin(a)
      seg(P(x - 8, y - 6), P(x + 8, y + 6), lw: 2pt, color: rgb(120, 120, 120))
    }
  } else {
    circ(P(cx + r * 0.32, cy - r * 0.05), r * 0.3, fill: rgb(180, 180, 180), stroke: (paint: rgb(170, 170, 170), thickness: 3pt))
  }
}

#fig(1216, 977, (u, P) => {
  let fs(n) = fpt(n, u) * 0.5694
  let blue = rgb(20, 40, 220)
  let pur = rgb(90, 70, 190)
  txtl(P(608, 22), (
    "首次分离出细胞质因子",
    "控制细胞周期的非洲爪蟾卵：",
  ), size: fs(56), lh: 1.08, weight: "bold")
  // 上方卵母细胞（GSBD 期）
  oocyte(P, 260, 430, 118, true)
  txtl(P(435, 325), (
    "青蛙卵母细胞生发囊泡破裂",
    "阶段（即第一次减数分裂）",
  ), size: fs(46), lh: 1.08, weight: "bold", anchor: "left")
  // 弧形箭头 1：提取胞质
  bez((P(220, 555), P(215, 635), P(240, 690), P(268, 700)), lw: 5pt, color: black)
  arrow(P(258, 696), P(278, 704), lw: 5pt, color: black, head: 16)
  txt(P(185, 640), "1", size: fs(50), weight: "bold", fill: blue)
  txt(P(255, 600), "提取细胞质", size: fs(46), weight: "bold", anchor: "left")
  // 微量注射器（水平）
  seg(P(355, 655), P(395, 655), lw: 4pt, color: black)
  rect(P(395, 637), P(440, 673), fill: white, color: black, lw: 3pt)
  rect(P(440, 641), P(520, 669), fill: white, color: black, lw: 3pt)
  seg(P(520, 655), P(550, 655), lw: 4pt, color: black)
  seg(P(550, 646), P(592, 655), lw: 2pt, color: black)
  seg(P(550, 664), P(592, 655), lw: 2pt, color: black)
  seg(P(592, 655), P(630, 655), lw: 2pt, color: black)
  txt(P(525, 610), "2", size: fs(50), weight: "bold", fill: blue)
  // 右侧卵母细胞（注射前）
  oocyte(P, 815, 575, 118, false)
  txtl(P(955, 545), ("卵母细胞，在……之前", "第一次减数分裂"), size: fs(47), lh: 1.08, weight: "bold", anchor: "left")
  // 斜向箭头 3 到下方细胞
  seg(P(685, 665), P(575, 770), lw: 5pt, color: black)
  arrow(P(579, 766), P(555, 790), lw: 5pt, color: black, head: 18)
  txt(P(555, 670), "3", size: fs(50), weight: "bold", fill: blue)
  // 下方卵母细胞（提前 GVBD）
  oocyte(P, 400, 845, 118, true)
  txtl(P(655, 815), (
    "过早生发囊泡",
    "第一次减数分裂的崩溃",
    "注射细胞的分裂。",
  ), size: fs(46), lh: 1.08, weight: "bold", anchor: "left")
  // 底部结论
  txt(P(25, 955), "结论：细胞质因子诱导", size: fs(48), weight: "bold", anchor: "left")
  txt(P(820, 955), "成熟期", size: fs(48), weight: "bold", fill: pur, anchor: "left", style: "italic")
})
