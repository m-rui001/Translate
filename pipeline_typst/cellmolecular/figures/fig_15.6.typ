// 图 15.6 将 cDNA 克隆入质粒载体（接头连接与酶切）
#import "_kit.typ": *

#fig(1082, 763, (u, P) => {
  let fs(n) = fpt(n, u) * 0.7682
  let grn = rgb(0, 150, 30)
  let red = rgb(220, 20, 20)
  txt(P(540, 30), "将cDNA克隆到质粒载体中", size: fs(42), weight: "bold")
  // 左上：环状质粒
  oval(P(165, 160), 105, 105, fill: white, color: black, lw: 4pt)
  oval(P(165, 160), 82, 82, fill: white, color: black, lw: 4pt)
  txt(P(165, 160), "质粒", size: fs(34), weight: "bold")
  // 线性化箭头
  arrow(P(140, 295), P(140, 430), lw: 3pt, color: black, head: 14)
  txtl(P(210, 300), ("通过……使线性化", "用……酶切", "限制", "核酸内切酶"), size: fs(31), lh: 1.12, weight: "bold", anchor: "left")
  // 左下：带粘性末端的线性质粒（开口圆环）
  arc(P(170, 555), 100, 100, 118, 422, lw: 4pt, color: black)
  arc(P(170, 555), 74, 74, 120, 420, lw: 4pt, color: black)
  // 两端短竖线表示粘性末端
  for i in range(3) {
    seg(P(120 + i * 10, 500 + i * 4), P(120 + i * 10, 520 + i * 4), lw: 2.5pt, color: black)
    seg(P(220 - i * 10, 500 + i * 4), P(220 - i * 10, 520 + i * 4), lw: 2.5pt, color: black)
  }
  txtl(P(170, 680), ("线性质粒", "具有“粘性末端”"), size: fs(30), lh: 1.12, weight: "bold")
  // 右上：双链 cDNA（绿色双线）
  txt(P(620, 88), "双链cDNA", size: fs(32), weight: "bold", fill: grn)
  let seg_pair = (y, x0, x1, c) => {
    seg(P(x0, y), P(x1, y), lw: 3pt, color: c)
    seg(P(x0, y + 9), P(x1, y + 9), lw: 3pt, color: c)
  }
  for (y, x0, x1) in ((135, 520, 645), (172, 476, 522), (172, 684, 770), (215, 542, 680), (250, 470, 545), (250, 648, 725)) {
    seg_pair(y, x0, x1, grn)
  }
  // 向下箭头 + DNA ligase 说明
  arrow(P(960, 288), P(960, 405), lw: 2.5pt, color: black, head: 12)
  txtl(P(780, 288), ("合成的", "接头（=）", "带限制性", "核酸内切酶位点，", "DNA 连接酶"), size: fs(30), lh: 1.1, weight: "bold", anchor: "left")
  txt(P(930, 288), "接头（=）", size: fs(30), weight: "bold", fill: red, anchor: "left")
  txt(P(760, 310), "DNA", size: fs(31), weight: "bold", anchor: "left")
  txt(P(760, 345), "连接酶", size: fs(31), weight: "bold", anchor: "left")
  // 接头连接后的 cDNA（绿色双链，两端红色接头）
  for (y, x0, x1) in ((435, 520, 760), (470, 480, 548), (470, 680, 760), (505, 540, 700)) {
    seg_pair(y, x0, x0 + 45, red)
    seg_pair(y, x0 + 45, x1 - 45, grn)
    seg_pair(y, x1 - 45, x1, red)
  }
  // 向下箭头 + 酶切说明
  arrow(P(950, 545), P(950, 640), lw: 2.5pt, color: black, head: 12)
  txtl(P(650, 555), ("限制", "核酸内切酶"), size: fs(32), lh: 1.1, weight: "bold")
  txt(P(945, 570), "（消化", size: fs(30), weight: "bold", anchor: "left")
  txt(P(1065, 570), "接头）", size: fs(30), weight: "bold", fill: red, anchor: "left")
  // 底部：带粘性末端的 ds-cDNA
  for (y, x0, x1) in ((650, 540, 720), (680, 480, 560), (680, 680, 765), (705, 535, 690)) {
    seg_pair(y, x0, x1, grn)
    // 红色粘性末端短线
    seg(P(x0 + 15, y - 10), P(x0 + 15, y), lw: 2pt, color: black)
    seg(P(x0 + 25, y - 10), P(x0 + 25, y), lw: 2pt, color: black)
    seg(P(x1 - 15, y + 9), P(x1 - 15, y + 19), lw: 2pt, color: black)
    seg(P(x1 - 25, y + 9), P(x1 - 25, y + 19), lw: 2pt, color: black)
  }
  txt(P(540, 725), "具有“粘性末端”的双链cDNA", size: fs(38), weight: "bold")
  txt(P(930, 725), "黏性末端", size: fs(38), weight: "bold", fill: rgb(20, 40, 220))
  txt(P(540, 458), "", size: fs(20))
})
