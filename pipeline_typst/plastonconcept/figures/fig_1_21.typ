// =====================================================================
// 图 1.21 —— 外加应力下变形模式形核的自由能曲线与原子结构演化示意
// 原图：figures/fig_1_21.png（669×965）
// (a) 自由能–反应坐标曲线：黑=无应力，红=受应力；ΔG0、ΔG1 为形核势垒。
// (b-1)～(b-3) 三阶段晶格原子示意：红色=塑变子（局部缺陷区），
// 绿色=基体原子；蓝色粗箭头=加载方向/塑性变形扩展，细斜线=滑移/孪生迹线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 669
#let H = 965
#let wcm = 11.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 9pt, lang: "en")

#let c-red = rgb("#e02020")
#let c-blue = rgb("#3f5fc0")
#let c-green = rgb("#8ccfa5")
#let c-green-edge = rgb("#64a984")
#let c-atom-red = rgb("#ef6c62")
#let c-atom-red-edge = rgb("#d24c44")
#let c-data-blue = rgb("#2f55b5")

// 折线（像素坐标）
#let line(pts, stroke: black + 2.2pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
}

// 粗块箭头（实心箭身 + 三角头）
#let block-arrow(a, b, col, w: 6pt, head: 16, wing: 9, both: false) = {
  let (x0, y0) = a
  let (x1, y1) = b
  let dx = x1 - x0
  let dy = y1 - y0
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d
  let uy = dy / d
  let nx = -uy
  let ny = ux
  let h = if both { head } else { 0 }
  draw.line(P(x0 + ux * h, y0 + uy * h), P(x1 - ux * head, y1 - uy * head), stroke: col + w)
  ln(((x1, y1), (x1 - ux * head + nx * wing, y1 - uy * head + ny * wing),
      (x1 - ux * head - nx * wing, y1 - uy * head - ny * wing)), fill: col, stroke: none)
  if both {
    ln(((x0, y0), (x0 + ux * head + nx * wing, y0 + uy * head + ny * wing),
        (x0 + ux * head - nx * wing, y0 + uy * head - ny * wing)), fill: col, stroke: none)
  }
}

// 六角密堆原子点阵（dx=7.15 px，dy=7.2 px，奇数行偏移半个间距）
#let lattice(x0, y0, cols, rows, r: 3.15, skip: ()) = {
  for j in range(0, rows) {
    let yy = y0 + j * 7.2
    let off = if calc.rem(j, 2) == 1 { 3.575 } else { 0 }
    for i in range(0, cols) {
      let xx = x0 + i * 7.15 + off
      let hidden = false
      for s in skip {
        if calc.sqrt((xx - s.at(0)) * (xx - s.at(0)) + (yy - s.at(1)) * (yy - s.at(1))) < s.at(2) {
          hidden = true
        }
      }
      if not hidden {
        circ(xx, yy, r, fill: c-green, stroke: c-green-edge + 0.45pt)
      }
    }
  }
}

// 红色原子（塑变子缺陷区），带轻微抖动使其区别于规则基体
#let red-atoms(x0, y0, cols, rows, jitter: 0.9) = {
  for j in range(0, rows) {
    for i in range(0, cols) {
      let dx = jitter * calc.sin(i * 12.9898 + j * 78.233)
      let dy = jitter * calc.cos(i * 4.1414 + j * 27.31)
      circ(x0 + i * 7.2 + dx, y0 + j * 7.2 + dy, 3.2, fill: c-atom-red, stroke: c-atom-red-edge + 0.45pt)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =================== (a) 自由能曲线 ===================
  // 坐标轴：x 轴 y=371.5（x 91→656），y 轴 x=91.5（y 25→455）
  line(((91.5, 371.5), (656, 371.5)), stroke: black + 1.1pt)
  line(((91.5, 371.5), (91.5, 25)), stroke: black + 1.1pt)
  line(((91.5, 371.5), (91.5, 455)), stroke: black + 1.1pt)
  // 轴箭头（仅 x 轴右端，原图 y 轴顶端无线头）
  ln(((656, 371.5), (645, 366.5), (645, 376.5)), fill: black, stroke: none)

  // 自由能参考虚线
  draw.line(P(92, 94.5), P(338, 94.5), stroke: (paint: black, thickness: 1.3pt, dash: "dashed"))
  draw.line(P(92, 184), P(334, 184), stroke: (paint: c-red, thickness: 1.3pt, dash: "dashed"))
  txt(58, 100, [$Delta G_0$], size: 10.5pt)
  txt(58, 158, [$Delta G_1$], size: 10.5pt, fill: c-red)

  // 黑色自由能曲线（无应力）
  line(((95, 352), (120, 340), (150, 325), (180, 305), (210, 280), (240, 252),
        (270, 215), (300, 170), (330, 120), (355, 97), (375, 95), (400, 108),
        (430, 140), (460, 172), (490, 203), (520, 232), (550, 252), (580, 262),
        (610, 268), (648, 272)), stroke: black + 2.0pt)
  // 红色自由能曲线（受机械载荷/应力）
  line(((95, 352), (120, 364), (150, 353), (180, 336), (210, 314), (240, 285),
        (270, 248), (300, 215), (330, 192), (355, 186), (380, 190), (400, 204),
        (422, 241), (452, 289), (482, 333), (512, 374), (542, 412), (572, 431),
        (602, 438), (632, 441), (660, 442)), stroke: c-red + 2.0pt)

  // 曲线上的关键状态点标签
  txt(350, 127, [(B)], size: 14pt, weight: "bold")
  txt(604, 322, [(C)], size: 14pt, weight: "bold")
  draw.line(P(628, 326), P(656, 326), stroke: black + 1.2pt)
  ln(((656, 326), (646, 321), (646, 331)), fill: black, stroke: none)
  txt(57, 432, [(A)], size: 14pt, weight: "bold")
  txt(462, 140, [无应力], size: 10.5pt, anchor: "west")

  // 蓝色粗箭头：右侧向下（应力降低势垒），左侧双向（应力→无应力可逆）
  block-arrow((450, 230), (494, 275), c-data-blue, w: 5pt, head: 15, wing: 9)
  block-arrow((181, 296), (235, 236), c-data-blue, w: 5pt, head: 14, wing: 8.5, both: true)

  // 面板与坐标轴标题
  txt(28, 18, [(a)], size: 14pt, weight: "bold")
  txt(38, 205, [自由能], size: 10.5pt, rot: -90deg)
  txt(74, 392, [0], size: 10.5pt)
  txt(260, 404, [反应坐标（塑性应变）], size: 9.5pt, weight: "bold")
  txt(165, 360, [(b-1)], size: 9.5pt)
  txt(288, 320, [(b-2)], size: 9.5pt)
  txt(448, 300, [(b-3)], size: 9.5pt)

  // 红色说明：受机械载荷（应力）时的曲线
  txt(430, 470, [机械加载], size: 10.5pt, fill: c-red, anchor: "west")
  txt(444, 494, [（应力）下], size: 10.5pt, fill: c-red, anchor: "west")

  // =================== (b-1)～(b-3) 原子晶格 ===================
  // 三个点阵区域
  lattice(112, 594, 20, 31)
  lattice(294, 590, 21, 32, skip: ((354, 689, 21),))
  lattice(483, 590, 22, 32, skip: ((601, 662, 20),))

  // 面板编号
  txt(105, 570, [(b-1)], size: 9.5pt)
  txt(285, 570, [(b-2)], size: 9.5pt)
  txt(485, 570, [(b-3)], size: 9.5pt)

  // 上下拉伸应力 σ 块箭头与标注
  for cx in (182, 366, 552) {
    block-arrow((cx, 588), (cx, 560), black, w: 8pt, head: 13, wing: 11)
    block-arrow((cx, 818), (cx, 846), black, w: 8pt, head: 13, wing: 11)
    txt(cx, 554, [$sigma$], size: 12pt)
    txt(cx, 858, [$sigma$], size: 12pt)
  }

  // ---------- (b-1)：红色缺陷团簇 + 黑色椭圆轮廓 ----------
  ell(136, 701, 25, 26, fill: white, stroke: black + 1.3pt)
  // 椭圆内红色原子（6×7 网格裁入椭圆）
  for j in range(0, 7) {
    for i in range(0, 6) {
      let xx = 114 + i * 7.2 + (if calc.rem(j, 2) == 1 { 3.4 } else { 0 })
      let yy = 676 + j * 7.2
      if ((xx - 136) * (xx - 136)) / 26.5 / 26.5 + ((yy - 701) * (yy - 701)) / 27.0 / 27.0 < 1 {
        circ(xx, yy, 3.1, fill: c-atom-red, stroke: c-atom-red-edge + 0.45pt)
      }
    }
  }

  // ---------- (b-2)：滑移迹线、蓝色双向箭头与红色原子团 ----------
  // 三组细斜线（滑移面迹线，成对）
  for (a, b, c, d) in (
    ((300, 706), (392, 655), (304, 712), (396, 661)),
    ((302, 736), (398, 682), (306, 742), (402, 688)),
    ((306, 764), (404, 710), (310, 770), (408, 716)),
  ) {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: c-data-blue + 0.9pt)
    draw.line(P(c.at(0), c.at(1)), P(d.at(0), d.at(1)), stroke: c-data-blue + 0.9pt)
  }
  block-arrow((298, 694), (345, 655), c-data-blue, w: 7pt, head: 17, wing: 10, both: true)
  red-atoms(340, 672, 4, 5)
  // 细蓝箭头指向缺陷区
  arrow((318, 728), (350, 708), stroke: c-data-blue + 1.0pt, fill: c-data-blue, head: 11, wing: 4.5)

  // ---------- (b-3)：红色缺陷团簇、滑移线与扩展箭头 ----------
  red-atoms(587, 645, 4, 5)
  for (a, b, c, d) in (
    ((492, 754), (584, 668), (496, 760), (588, 674)),
    ((524, 740), (592, 676), (528, 746), (596, 682)),
  ) {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: c-data-blue + 0.9pt)
    draw.line(P(c.at(0), c.at(1)), P(d.at(0), d.at(1)), stroke: c-data-blue + 0.9pt)
  }
  block-arrow((558, 690), (617, 648), c-data-blue, w: 8pt, head: 18, wing: 11)
  arrow((526, 738), (556, 664), stroke: c-data-blue + 1.0pt, fill: c-data-blue, head: 12, wing: 5)
  // 细斜弧线（缺陷左侧应变场）
  draw.line(..((493, 776), (510, 748), (534, 720), (560, 700)).map(p => P(p.at(0), p.at(1))),
            stroke: c-data-blue + 0.8pt)

  // =================== 底部说明与引线 ===================
  // 红色说明：集体激活原子
  txt(200, 886, [原子的集体激活], size: 10.5pt, fill: c-red)
  arrow((66, 872), (100, 742), stroke: c-red + 1.1pt, fill: c-red, head: 10, wing: 4.2)
  arrow((238, 874), (350, 712), stroke: c-red + 1.1pt, fill: c-red, head: 10, wing: 4.2)

  // 蓝色说明：扩展后残留的晶格缺陷
  arrow((446, 872), (512, 742), stroke: c-data-blue + 1.1pt, fill: c-data-blue, head: 10, wing: 4.2)
  txt(524, 882, [扩展后遗留的点阵缺陷，], size: 10.5pt, fill: c-data-blue)
  txt(524, 906, [如孪晶、马氏体等], size: 10.5pt, fill: c-data-blue)
  txt(524, 930, [], size: 10.5pt, fill: c-data-blue)
})
