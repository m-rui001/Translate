// 图 16.2 常见磷脂的化学结构（磷脂酰胆碱、磷脂酰丝氨酸）
#import "_kit.typ": *

// 锯齿碳链：从 (x,y) 向下延伸 n 段，每段 (dx,dy)
#let zigzag(x, y, n, dx, dy, lw: 1.2pt, col: black) = {
  let pts = ()
  for k in range(n + 1) {
    let sx = if calc.even(k) { 1 } else { -1 }
    pts.push((x + sx * dx * 0 + (k * dx), y + k * dy))
  }
  // 交替左右折线
  let q = ()
  for k in range(n + 1) {
    let off = if calc.even(k) { 0 } else { 16 }
    q.push(P(x - off, y + k * dy))
  }
  let c = ()
  for pt in q { c.push(pt) }
  draw.line(..c, stroke: (paint: col, thickness: lw))
}

#fig(1230, 876, (u, P) => {
  let fs(n) = fpt(n, u)
  let red = rgb(200, 30, 30)
  let grn = rgb(30, 140, 50)
  let blu = rgb(20, 60, 190)
  txt(P(615, 40), "一些常见磷脂的结构", size: fs(46), weight: "bold")
  // ============ 左：磷脂酰胆碱 ============
  // 胆碱头部
  txt(P(340, 110), "O", size: fs(24), weight: "bold")
  txt(P(360, 108), "N", size: fs(30), weight: "bold")
  txt(P(345, 92), "+", size: fs(20), weight: "bold")
  txt(P(300, 100), "\\", size: fs(24))
  txt(P(385, 100), "/", size: fs(24))
  // 胆碱碳链竖线
  seg(P(348, 120), P(348, 165), lw: 1.5pt, color: black)
  // 磷酸基
  txt(P(305, 196), "O", size: fs(26), weight: "bold", fill: red)
  txt(P(330, 182), "P", size: fs(28), weight: "bold", fill: red)
  txt(P(360, 196), "O", size: fs(26), weight: "bold", fill: red)
  txt(P(360, 222), "O⁻", size: fs(26), weight: "bold", fill: red)
  seg(P(348, 165), P(348, 188), lw: 1.5pt, color: black)
  seg(P(320, 195), P(348, 195), lw: 1.5pt, color: red)
  seg(P(348, 195), P(372, 195), lw: 1.5pt, color: red)
  seg(P(355, 195), P(365, 210), lw: 1.5pt, color: red)
  // 甘油 / 酯键
  txt(P(305, 254), "O", size: fs(26), weight: "bold", fill: grn)
  seg(P(348, 210), P(348, 240), lw: 1.5pt, color: black)
  seg(P(318, 248), P(338, 248), lw: 1.5pt, color: grn)
  seg(P(318, 248), P(318, 280), lw: 1.5pt, color: black)
  txt(P(258, 300), "O", size: fs(26), weight: "bold", fill: grn)
  txt(P(340, 300), "O", size: fs(26), weight: "bold", fill: grn)
  txt(P(300, 300), "C", size: fs(24), weight: "bold")
  seg(P(318, 280), P(275, 288), lw: 1.5pt, color: black)
  seg(P(318, 280), P(340, 300), lw: 1.5pt, color: black)
  // 两条脂肪酸链（锯齿）
  // 羰基
  txt(P(108, 372), "O", size: fs(26), weight: "bold")
  txt(P(90, 340), "O", size: fs(26), weight: "bold")
  seg(P(140, 352), P(140, 380), lw: 1.5pt, color: black)
  seg(P(140, 352), P(112, 372), lw: 1.5pt, color: black)
  seg(P(140, 352), P(168, 340), lw: 1.5pt, color: black)
  // 链 1（饱和，直向下锯齿）
  let chain1 = ((168, 360), (140, 385), (168, 410), (140, 435), (168, 460), (140, 485), (168, 510), (140, 535), (168, 560), (140, 585), (168, 610), (140, 635), (168, 660), (140, 685), (168, 710), (140, 735), (168, 760), (140, 785), (168, 805))
  poly(chain1.map(t => P(t.at(0), t.at(1))), lw: 1.3pt, color: black)
  // 链 2（含双键，弯折）
  txt(P(300, 372), "O", size: fs(26), weight: "bold")
  txt(P(225, 382), "O", size: fs(26), weight: "bold")
  seg(P(245, 350), P(245, 382), lw: 1.5pt, color: black)
  seg(P(245, 350), P(270, 358), lw: 1.5pt, color: black)
  let chain2 = ((270, 382), (245, 405), (272, 430), (245, 455), (272, 480), (245, 505), (272, 530), (245, 555), (272, 580), (245, 605), (272, 630), (255, 660), (285, 670), (265, 700), (305, 715), (295, 745), (340, 760), (330, 790), (380, 800), (378, 830))
  poly(chain2.map(t => P(t.at(0), t.at(1))), lw: 1.3pt, color: black)
  // 双键平行短线
  seg(P(260, 655), P(278, 648), lw: 1.5pt, color: black)
  // 括号：极性头 / 疏水尾
  poly((P(420, 92), P(395, 92), P(395, 385), P(420, 385)), lw: 3pt, color: black)
  poly((P(545, 435), P(520, 435), P(520, 835), P(545, 835)), lw: 3pt, color: black)
  txt(P(620, 245), "极性头部", size: fs(36), weight: "bold")
  txtl(P(690, 520), ("疏水性的", "脂肪酸", "尾"), size: fs(38), lh: 1.05, weight: "bold")
  // 底部名称
  txt(P(250, 855), "磷脂酰胆碱", size: fs(40), weight: "bold")
  // ============ 右：磷脂酰丝氨酸 ============
  // 顶部胆碱样头部
  txt(P(1010, 95), "N", size: fs(28), weight: "bold")
  txt(P(1035, 95), "R₃", size: fs(22), weight: "bold")
  txt(P(1000, 78), "+", size: fs(18), weight: "bold")
  seg(P(1010, 112), P(1010, 165), lw: 1.5pt, color: black)
  // 磷酸
  txt(P(965, 190), "O", size: fs(26), weight: "bold", fill: red)
  txt(P(990, 176), "P", size: fs(28), weight: "bold", fill: red)
  txt(P(1020, 190), "O", size: fs(26), weight: "bold", fill: red)
  txt(P(1020, 216), "O⁻", size: fs(26), weight: "bold", fill: red)
  seg(P(1010, 165), P(1010, 182), lw: 1.5pt, color: black)
  seg(P(980, 190), P(1008, 190), lw: 1.5pt, color: red)
  seg(P(1008, 190), P(1032, 190), lw: 1.5pt, color: red)
  seg(P(1015, 190), P(1025, 206), lw: 1.5pt, color: red)
  // 丝氨酸头
  txt(P(900, 370), "HO", size: fs(26), weight: "bold", fill: blu)
  txt(P(975, 345), "NH", size: fs(26), weight: "bold", fill: blu)
  txt(P(1075, 360), "O", size: fs(26), weight: "bold")
  txt(P(1035, 365), "C", size: fs(24), weight: "bold")
  txt(P(1000, 320), "C", size: fs(24), weight: "bold")
  seg(P(1010, 228), P(1010, 290), lw: 1.5pt, color: black)
  seg(P(1010, 290), P(970, 320), lw: 1.5pt, color: blu)
  seg(P(1010, 290), P(1005, 325), lw: 1.5pt, color: black)
  seg(P(1010, 325), P(1045, 332), lw: 1.5pt, color: black)
  seg(P(1010, 325), P(970, 345), lw: 1.5pt, color: blu)
  seg(P(1045, 332), P(1052, 350), lw: 1.5pt, color: black)
  seg(P(1045, 332), P(1080, 348), lw: 1.5pt, color: black)
  // 两条尾巴：鞘氨醇（蓝）与棕榈酸（黑）
  let sph = ((1005, 365), (975, 390), (1005, 420), (975, 450), (1010, 470), (985, 495), (1020, 515), (995, 540), (1030, 560), (1005, 585), (1040, 605), (1015, 630), (1050, 650), (1025, 675), (1060, 695), (1035, 720), (1070, 740), (1045, 765), (1080, 785), (1055, 810), (1090, 830))
  // 鞘氨醇主链（蓝色斜锯齿）
  let s1 = ((1000, 365), (985, 390), (1010, 415), (990, 440), (1018, 462), (998, 487), (1025, 510), (1005, 535), (1032, 558), (1012, 583), (1040, 605), (1020, 630), (1048, 652), (1028, 677), (1055, 700), (1035, 725), (1062, 748), (1042, 773), (1070, 796), (1050, 820))
  poly(s1.map(t => P(t.at(0), t.at(1))), lw: 1.3pt, color: blu)
  // 双键（反式，在鞘氨醇上部）
  let dbl = ((1005, 405), (1030, 398))
  seg(P(1002, 410), P(1008, 422), lw: 1.5pt, color: blu)
  seg(P(1026, 394), P(1034, 406), lw: 1.5pt, color: blu)
  // 棕榈酸链（黑色）
  let pal = ((1075, 365), (1100, 390), (1072, 420), (1100, 445), (1072, 470), (1100, 495), (1072, 520), (1100, 545), (1072, 570), (1100, 595), (1072, 620), (1100, 645), (1072, 670), (1100, 695), (1072, 720), (1100, 745), (1072, 770), (1100, 795), (1072, 820), (1100, 845))
  poly(pal.map(t => P(t.at(0), t.at(1))), lw: 1.3pt, color: black)
  // 括号
  poly((P(825, 92), P(800, 92), P(800, 372), P(825, 372)), lw: 3pt, color: black)
  poly((P(850, 400), P(825, 400), P(825, 855), P(850, 855)), lw: 3pt, color: black)
  txt(P(900, 245), "极性头部", size: fs(36), weight: "bold")
  txt(P(960, 590), "鞘氨醇", size: fs(34), weight: "bold", fill: blu, rot: 90deg)
  txt(P(1110, 590), "棕榈酸酯", size: fs(34), weight: "bold", rot: 90deg)
  txt(P(1000, 855), "磷脂酰丝氨酸", size: fs(40), weight: "bold")
})
