// =====================================================================
// 图 6.94 —— CFM 技术（连续纤维增材制造的专利线稿图）
// 原图：figures/fig6.94.jpg（778×454）
// 结构：左侧机器人手臂（标号 1、18、19、20、21、8、8a、14、12、2）
//       在平台 22（零件 25、26）上方操作；右侧料卷组 3/4/5 与
//       中间成型箱 9（内部件 6、7、8a、12）；虚线表示纤维/引导路径。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 454
#let kit = kit(W, H, wcm: 14.5)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 14.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let rawc = rgb("#444444")
#let line = rgb("#222222")
#let w = 1.1pt

// 标号引线
#let lab(n, x, y, tx, ty) = {
  ln((x, y), (tx, ty), stroke: st(line, 0.8pt))
  txt(tx + (if tx < x {-4} else {4}), ty - 4, n, size: 10pt, fill: black, anchor: if tx < x {"east"} else {"west"})
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧：机器人手臂 =================
  // 底座（多层圆柱）
  draw.rect(P(112, 292), P(178, 330), fill: white, stroke: w + line)
  ell(145, 292, 33, 10, fill: white, stroke: w + line)
  ell(145, 330, 33, 10, fill: white, stroke: w + line)
  // 立柱（带电机）
  draw.rect(P(122, 210), P(170, 282), fill: white, stroke: w + line)
  ell(146, 210, 24, 8, fill: white, stroke: w + line)
  // 关节球
  circle(146, 212, 20, fill: white, stroke: w + line)
  // 大臂（斜向左上）
  draw.rect(P(100, 150), P(140, 210), fill: white, stroke: w + line)
  circle(138, 140, 24, fill: white, stroke: w + line)
  circle(138, 140, 14, fill: white, stroke: w + line)
  // 前臂（水平向右）
  draw.rect(P(138, 112), P(238, 150), fill: white, stroke: w + line)
  draw.rect(P(160, 118), P(220, 138), fill: white, stroke: w + line)
  // 腕部关节
  circle(242, 128, 20, fill: white, stroke: w + line)
  circle(242, 128, 11, fill: white, stroke: w + line)
  // 末端工具（喷头）
  pl(((258, 120), (288, 116), (296, 130), (286, 144), (260, 148)), close: true, fill: white, stroke: w + line)
  ln((286, 130), (302, 132), stroke: w + line)
  // 料卷（安装在手腕上方）
  circle(252, 84, 24, fill: white, stroke: w + line)
  circle(252, 84, 16, fill: white, stroke: w + line)
  circle(252, 84, 6, fill: white, stroke: w + line)
  // 连接线缆
  ln((260, 96), (288, 100), stroke: st(line, 0.8pt))

  // ================= 平台与成型件 =================
  // 底板（大平行四边形）
  pl(((44, 356), (420, 384), (512, 336), (138, 308)), close: true, fill: white, stroke: w + line)
  ln((44, 356), (44, 370), stroke: w + line)
  ln((44, 370), (420, 398), stroke: w + line)
  ln((420, 398), (512, 350), stroke: w + line)
  ln((512, 336), (512, 350), stroke: w + line)
  // 打印件 25：叶片形（带密集斜线纹理）
  let blade = ((152, 320), (178, 330), (250, 302), (300, 268), (282, 262), (250, 286), (228, 292), (214, 270), (196, 296), (168, 312))
  pl(blade, close: true, fill: white, stroke: st(line, 1.0pt))
  // 叶片内部斜线（连续纤维纹理）
  for k in range(0, 14) {
    let x0 = 170 + k * 8
    ln((x0, 306 - k * 1.2), (x0 + 42, 296 - k * 1.6), stroke: st(rawc, 0.5pt))
  }
  let rawc = rgb("#444444")

  // ================= 中间：成型箱 9 =================
  // 箱体上表面
  pl(((368, 178), (486, 222), (586, 178), (472, 142)), close: true, fill: white, stroke: w + line)
  // 箱体正面
  pl(((368, 178), (486, 222), (486, 304), (368, 256)), close: true, fill: white, stroke: w + line)
  // 箱体右侧
  pl(((486, 222), (586, 178), (586, 254), (486, 304)), close: true, fill: white, stroke: w + line)
  // 箱内：纤维卷轴 6 与压辊/导头
  ell(474, 188, 26, 16, fill: white, stroke: w + line)
  ell(474, 188, 14, 8, fill: white, stroke: w + line)
  // 内部卷轴（右侧小圆）
  ell(544, 178, 18, 12, fill: white, stroke: w + line)
  ell(544, 178, 8, 5, fill: white, stroke: w + line)
  // 导丝（虚线曲线）
  pl(((296, 132), (330, 150), (370, 172), (430, 190), (470, 192)), stroke: st(line, 1.0pt, dash: (3pt, 2pt)))
  pl(((470, 192), (520, 150), (556, 140), (576, 142)), stroke: st(line, 1.0pt, dash: (3pt, 2pt)))
  // 箱内小方向箭头
  pl(((420, 196), (440, 186), (438, 198)), stroke: st(line, 0.8pt))
  pl(((500, 182), (520, 190), (510, 196)), stroke: st(line, 0.8pt))

  // ================= 右侧：供料卷组 =================
  // 水平连杆
  ln((590, 122), (694, 112), stroke: st(line, 1.2pt))
  ln((590, 122), (694, 112), stroke: st(line, 2.4pt, dash: (4pt, 3pt)))
  // 三个卷盘（灰色圆柱）
  for (cx, cy) in ((606, 106), (672, 98), (738, 120)) {
    draw.rect(P(cx - 24, cy + 8), P(cx + 24, cy + 72), fill: rgb("#d8d8d8"), stroke: w + line)
    ell(cx, cy + 72, 24, 10, fill: rgb("#c8c8c8"), stroke: w + line)
    // 绕线横纹
    for k in range(5) {
      ell(cx, cy + 20 + k * 10, 24, 10, stroke: st(rawc, 0.6pt))
    }
    // 卷盘上下圆盘
    ell(cx, cy + 8, 24, 10, fill: rgb("#e8e8e8"), stroke: w + line)
  }
  // 卷盘小轴
  for (cx, cy) in ((606, 106), (672, 98), (738, 120)) {
    circle(cx, cy, 10, fill: white, stroke: w + line)
    circle(cx, cy, 4, fill: white, stroke: w + line)
  }

  // ================= 标号 =================
  lab([1], 68, 224, 12, 240)
  lab([18], 168, 148, 104, 172)
  lab([19], 188, 94, 152, 56)
  lab([20], 238, 94, 228, 54)
  lab([21], 246, 168, 268, 190)
  lab([8a], 288, 118, 312, 64)
  lab([12], 318, 94, 356, 78)
  lab([2], 340, 104, 372, 44)
  lab([14], 310, 140, 340, 110)
  lab([8], 292, 158, 330, 168)
  lab([7], 430, 114, 438, 76)
  lab([3], 488, 82, 496, 50)
  lab([12], 424, 190, 452, 130)
  lab([11], 608, 54, 618, 32)
  lab([5], 682, 52, 676, 26)
  lab([4], 738, 52, 750, 26)
  lab([4], 770, 62, 778, 40)
  lab([12], 562, 190, 624, 172)
  lab([3], 602, 130, 618, 150)
  lab([5], 596, 170, 612, 206)
  lab([3], 632, 176, 646, 206)
  lab([4], 662, 64, 680, 42)
  lab([5], 736, 188, 752, 206)
  lab([4], 754, 64, 766, 46)
  lab([6], 492, 244, 520, 238)
  lab([9], 560, 240, 590, 264)
  lab([10], 320, 270, 328, 344)
  lab([22], 8, 366, 38, 388)
  lab([25], 118, 310, 96, 356)
  lab([26], 150, 342, 170, 384)
})
