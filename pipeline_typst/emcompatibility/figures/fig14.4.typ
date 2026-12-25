// 图 14.4 三个电路共用接地平面的共地阻抗耦合（上：地回路串联；下：星形接地）
#import "./_kit.typ": *
#fig(677, 425, 12.5, u => {
  let bc = rgb("#1f4e9c")
  // 电路框
  let boxes = ((54, 34, 132, 110, "电路1"), (176, 32, 254, 108, "电路2"), (288, 32, 366, 108, "电路3"))
  for b in boxes {
    rect(u, b.at(0), b.at(1), b.at(2), b.at(3), fill: white, stroke: 1.0pt + ink)
    txt(u, (b.at(0) + b.at(2)) / 2, (b.at(1) + b.at(3)) / 2 - 12, b.at(4), size: 8pt)
  }
  // ---------- 上：串联地回路 ----------
  // 公共地母线
  ln(u, (10, 132), (424, 132), stroke: 1.0pt + ink)
  // 地墙（斜线阴影）
  for i in range(0, 60) {
    let x = 14 + i * 6.8
    ln(u, (x, 146), (x + 4, 138), stroke: 0.35pt + rgb("#777777"))
  }
  ln(u, (10, 140), (424, 140), stroke: 0.7pt + ink)
  // 左端接地
  ln(u, (22, 140), (22, 150), stroke: 0.9pt + ink)
  ln(u, (12, 150), (32, 150), stroke: 1.0pt + ink)
  ln(u, (16, 155), (28, 155), stroke: 1.0pt + ink)
  ln(u, (20, 160), (24, 160), stroke: 1.0pt + ink)
  // Zg1、Zg2、Zg3 串联框
  let zg(x0, x1, lab, y) = {
    rect(u, x0, y - 12, x1, y + 12, fill: white, stroke: 0.9pt + ink)
    txt(u, (x0 + x1) / 2, y, lab, size: 7.5pt)
  }
  // 上图中 Zg1 在最左支路，Zg2/Zg3 在线上
  zg(44, 80, "$Z_{g1}$", 118)
  rect(u, 44, 118, 80, 142, fill: white, stroke: 0.9pt + ink)
  zg(188, 226, "$Z_{g2}$", 118)
  rect(u, 188, 118, 226, 142, fill: white, stroke: 0.9pt + ink)
  zg(300, 338, "$Z_{g3}$", 118)
  rect(u, 300, 118, 338, 142, fill: white, stroke: 0.9pt + ink)
  // 接地连线
  ln(u, (22, 132), (44, 132), stroke: 0.9pt + ink)
  ln(u, (80, 132), (188, 132), stroke: 0.9pt + ink)
  ln(u, (226, 132), (300, 132), stroke: 0.9pt + ink)
  ln(u, (338, 132), (394, 132), stroke: 0.9pt + ink)
  // 电路垂直连接
  ln(u, (62, 110), (62, 118), stroke: 0.9pt + ink)
  ln(u, (122, 110), (122, 118), stroke: 0.9pt + ink)
  ln(u, (112, 110), (112, 128), stroke: 0.9pt + ink)
  ln(u, (112, 128), (176, 128), stroke: 0.9pt + ink)
  circ(u, 176, 128, 3.5, fill: ink)
  ln(u, (176, 128), (176, 112), stroke: 0.9pt + ink)
  ln(u, (232, 108), (232, 118), stroke: 0.9pt + ink)
  ln(u, (232, 132), (270, 132), stroke: 0.9pt + ink)
  ln(u, (270, 132), (270, 112), stroke: 0.9pt + ink)
  ln(u, (312, 108), (312, 118), stroke: 0.9pt + ink)
  ln(u, (312, 132), (356, 132), stroke: 0.9pt + ink)
  ln(u, (356, 132), (356, 112), stroke: 0.9pt + ink)
  // 电流标注与箭头
  txt(u, 28, 104, "$V_{g1}=I_{g1} Z_{g1}$", size: 6pt)
  arr(u, (44, 116), (32, 116), col: bc, t: 0.7pt, scale: 0.3)
  txt(u, 108, 146, "$I_{g1}=I_1+I_2+I_3$", size: 6pt, fill: bc)
  arr(u, (120, 132), (104, 132), col: bc, t: 0.8pt, scale: 0.3)
  txt(u, 168, 104, "$V_{g2}=I_{g2} Z_{g2}$", size: 6pt)
  txt(u, 170, 146, "$I_{g2}=I_2+I_3$", size: 6pt, fill: bc)
  arr(u, (178, 132), (162, 132), col: bc, t: 0.8pt, scale: 0.3)
  txt(u, 296, 104, "$V_(g3)=I_(g3) Z_(g3)$", size: 6pt)
  txt(u, 292, 146, "$I_{g3}=I_3$", size: 6pt, fill: bc)
  arr(u, (288, 132), (274, 132), col: bc, t: 0.8pt, scale: 0.3)
  // 杂散电容（虚线）

  // ---------- 下：星形接地 ----------
  // 地母线
  ln(u, (10, 390), (424, 390), stroke: 1.0pt + ink)
  for i in range(0, 60) {
    let x = 14 + i * 6.8
    ln(u, (x, 404), (x + 4, 396), stroke: 0.35pt + rgb("#777777"))
  }
  ln(u, (10, 398), (424, 398), stroke: 0.7pt + ink)
  ln(u, (22, 398), (22, 408), stroke: 0.9pt + ink)
  ln(u, (12, 408), (32, 408), stroke: 1.0pt + ink)
  ln(u, (16, 413), (28, 413), stroke: 1.0pt + ink)
  // 三个电路 (放大 上移)
  let boxes2 = ((44, 240, 122, 316, "电路1"), (166, 238, 244, 314, "电路2"), (278, 238, 356, 314, "电路3"))
  for b in boxes2 {
    rect(u, b.at(0), b.at(1), b.at(2), b.at(3), fill: white, stroke: 1.0pt + ink)
    txt(u, (b.at(0) + b.at(2)) / 2, (b.at(1) + b.at(3)) / 2 - 12, b.at(4), size: 8pt)
  }
  // 垂直 Zg 分支
  let vbranch(x, lab, vlab) = {
    ln(u, (x, 316), (x, 330), stroke: 0.9pt + ink)
    rect(u, x - 12, 330, x + 12, 370, fill: white, stroke: 0.9pt + ink)
    txt(u, x + 18, 350, "$" + lab + "$", size: 7.5pt, anchor: "left")
    txt(u, x + 32, 342, "$" + vlab + "$", size: 6.5pt, anchor: "left")
    ln(u, (x, 370), (x, 390), stroke: 0.9pt + ink)
    ln(u, (x, 336), (x, 364), stroke: 0.6pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
  }
  // 图中画法：电路1 下方 Zg1 横框在左边，实际上画垂直小框更易懂，按原图横框近似
  // 保持原图布局：左侧 Zg1 横框，中间 Zg2，右侧 Zg3
  rect(u, 14, 326, 50, 350, fill: white, stroke: 0.9pt + ink)
  txt(u, 32, 338, "$Z_{g1}$", size: 7.5pt)
  rect(u, 118, 342, 154, 366, fill: white, stroke: 0.9pt + ink)
  txt(u, 136, 354, "$Z_{g2}$", size: 7.5pt)
  rect(u, 244, 358, 280, 382, fill: white, stroke: 0.9pt + ink)
  txt(u, 262, 370, "$Z_{g3}$", size: 7.5pt)
  // 连接：各电路到各自 Zg 再到地
  ln(u, (62, 316), (62, 338), stroke: 0.9pt + ink)
  ln(u, (62, 338), (50, 338), stroke: 0.9pt + ink)
  ln(u, (14, 338), (8, 338), stroke: 0.9pt + ink)
  ln(u, (8, 338), (8, 390), stroke: 0.9pt + ink)
  ln(u, (190, 314), (190, 354), stroke: 0.9pt + ink)
  ln(u, (190, 354), (154, 354), stroke: 0.9pt + ink)
  ln(u, (118, 354), (8, 354), stroke: 0.9pt + ink)
  ln(u, (302, 314), (302, 370), stroke: 0.9pt + ink)
  ln(u, (302, 370), (280, 370), stroke: 0.9pt + ink)
  ln(u, (244, 370), (8, 370), stroke: 0.9pt + ink)
  // 电流标注
  txt(u, 34, 310, "$V_{g1}=I_{g1} Z_{g1}$", size: 6pt)
  arr(u, (58, 326), (46, 326), col: bc, t: 0.7pt, scale: 0.3)
  txt(u, 96, 330, "$I_{g1}=I_1$", size: 6pt, fill: bc)
  arr(u, (86, 338), (70, 338), col: bc, t: 0.8pt, scale: 0.3)
  txt(u, 180, 336, "$V_{g2}=I_{g2} Z_{g2}$", size: 6pt)
  txt(u, 168, 370, "$I_{g2}=I_2$", size: 6pt, fill: bc)
  arr(u, (168, 354), (154, 354), col: bc, t: 0.8pt, scale: 0.3)
  txt(u, 314, 352, "$V_{g3}=I_{g3} Z_{g3}$", size: 6pt)
  txt(u, 300, 386, "$I_{g3}=I_3$", size: 6pt, fill: bc)
  arr(u, (300, 370), (288, 370), col: bc, t: 0.8pt, scale: 0.3)
  // 杂散电容
  for x in (196, 308, 402) {
    ln(u, (x, 314), (x, 390), stroke: 0.5pt + gray, dash: (3pt, 2pt))
    circ(u, x, 384, 5, stroke: 0.7pt + ink)
    txt(u, x + 8, 374, "$C_\\text{stray}$", size: 5.5pt, anchor: "left")
  }
  // 上图的杂散电容标注
  for x in (196, 320, 408) {
    circ(u, x, 126, 5, stroke: 0.7pt + ink)
    txt(u, x + 8, 122, "$C_\\text{stray}$", size: 5.5pt, anchor: "left")
  }
})
