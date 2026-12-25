// 图 17.33 MAP 激酶的作用（转录因子与其他核蛋白）
#import "_kit.typ": *

#fig(917, 939, (u, P) => {
  let fs(n) = fpt(n, u) * 0.5634
  let red = rgb(235, 20, 20)
  txt(P(458, 50), "MAP激酶的一些作用", size: fs(48), weight: "bold")
  // 细胞核大圆
  oval(P(480, 505), 410, 410, fill: white, color: black, lw: 1.5pt)
  txt(P(150, 195), "细胞核", size: fs(36), weight: "bold", rot: -48deg)
  // MAP kinase（粉红圆角胶囊 + 红色 P）
  rect(P(325, 170), P(540, 225), fill: rgb(250, 160, 160), color: rgb(200, 100, 100), lw: 1pt, r: 15)
  txt(P(435, 200), "MAP激酶", size: fs(36), weight: "bold")
  txt(P(315, 150), "P", size: fs(48), weight: "bold", fill: red)
  // 分支箭头
  arrow(P(430, 235), P(230, 320), lw: 1.5pt, color: black, head: 12)
  arrow(P(450, 235), P(680, 320), lw: 1.5pt, color: black, head: 12)
  // 左框：transcription factors
  rect(P(150, 335), P(385, 465), fill: rgb(230, 230, 230), color: black, lw: 1.5pt)
  txtl(P(267, 365), ("转录", "因子"), size: fs(42), lh: 1.05, weight: "bold")
  txt(P(115, 385), "P-", size: fs(46), weight: "bold", fill: red)
  // 右框：other nuclear proteins
  rect(P(590, 370), P(830, 500), fill: rgb(230, 230, 230), color: black, lw: 1.5pt)
  txtl(P(710, 400), ("其他", "核的", "蛋白质"), size: fs(42), lh: 1.05, weight: "bold")
  txt(P(545, 420), "P-", size: fs(46), weight: "bold", fill: red)
  // DNA 双螺旋（蓝色）
  let helix = ((80, 480), (95, 505), (120, 525), (150, 530), (185, 520), (215, 535), (250, 555), (285, 565), (315, 558), (340, 575), (365, 600), (390, 615), (410, 635))
  poly(helix.map(t => P(t.at(0), t.at(1))), lw: 2.5pt, color: rgb(40, 40, 220))
  let helix2 = ((80, 500), (95, 480), (120, 490), (150, 500), (185, 510), (215, 500), (250, 505), (285, 525), (315, 545), (340, 535), (365, 545), (390, 565), (410, 580))
  poly(helix2.map(t => P(t.at(0), t.at(1))), lw: 2.5pt, color: rgb(40, 40, 220))
  // 双螺旋横档
  for k in range(12) {
    let x = 90 + k * 27
    let y = 500 + k * 3
    seg(P(x, y - 8), P(x + 8, y + 12), lw: 1.5pt, color: rgb(40, 40, 220))
  }
  // DNA binding 箭头
  txtl(P(330, 505), ("DNA", "绑定"), size: fs(40), lh: 1.02, weight: "bold")
  arrow(P(270, 470), P(230, 560), lw: 2pt, color: black, head: 12)
  // changes in gene activity + 大弯箭头
  txtl(P(115, 650), ("变化", "在基因中", "活动"), size: fs(34), lh: 1.05, weight: "bold", anchor: "left")
  bez((P(250, 650), P(255, 730), P(265, 790), P(300, 840)), lw: 2.5pt, color: black)
  arrow(P(292, 832), P(305, 846), lw: 2.5pt, color: black, head: 12)
  // changes in protein activity + 大弯箭头
  txtl(P(690, 600), ("变化", "在蛋白质中", "活动"), size: fs(36), lh: 1.05, weight: "bold")
  bez((P(650, 505), P(640, 600), P(620, 720), P(585, 830)), lw: 2.5pt, color: black)
  arrow(P(592, 820), P(582, 840), lw: 2.5pt, color: black, head: 12)
  // 底部文字
  txtl(P(460, 860), ("细胞增殖，", "分化"), size: fs(44), lh: 1.05, weight: "bold")
})
