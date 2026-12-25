// =====================================================================
// 图 4.5 —— 含半主动导向元件的梁—质量系统及其隔离体受力图
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-05.png（997×582 px）
// (a) 系统示意：质量 mA 受激励 Fex，位移 zA；经 V 形半主动导向杆（铰盘力矩
//     Mf,L、Mf,R，摆角 αL、αR，杆长 lkin）与中央弹簧 ks、阻尼器 bs（力 Fμ）
//     连接水平梁 mB、ΘB；梁两端由弹簧 kL/kR、阻尼器 bL/bR 支承，位移 zL、zR、
//     zB；下方标注几何参数 a、lB/2、lB−a、lB。
// (b) 各部件隔离体受力图：Fex、Fge,L/R、Fk,S、Fb,S 及支承反力 Fk,L/R、Fb,L/R。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 997
#set page(width: 14cm, height: 582 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-gray = rgb("#9a9a9a")

// 竖直箭头（y 向下坐标）：从 y0 指向 y1
#let varrow(x, y0, y1, lw: 1.1pt, head: 8) = {
  let dir = if y1 < y0 { -1 } else { 1 }
  draw.line(P(x, y0), P(x, y1 - dir * head * 0.7), stroke: lw + c-ink)
  draw.line(P(x, y1), P(x - 4, y1 - dir * head), P(x + 4, y1 - dir * head), close: true, fill: c-ink, stroke: none)
}

// 水平箭头：从 x0 指向 x1（y 固定）
#let harrow(x0, x1, y, lw: 1.0pt, head: 7) = {
  let dir = if x1 < x0 { -1 } else { 1 }
  draw.line(P(x0, y), P(x1 - dir * head * 0.7, y), stroke: lw + c-ink)
  draw.line(P(x1, y), P(x1 - dir * head, y - 3.5), P(x1 - dir * head, y + 3.5), close: true, fill: c-ink, stroke: none)
}

// 固定端/地面阴影线
#let ground(x0, x1, y, depth: 9, step: 9) = {
  draw.line(P(x0, y), P(x1, y), stroke: 1.1pt + c-ink)
  let x = x0 + 4
  while x < x1 {
    draw.line(P(x, y), P(x - 6, y + depth), stroke: 0.8pt + c-ink)
    x += step
  }
}

// 竖直弹簧
#let spring(x, y0, y1, w: 9, coils: 5) = {
  let lead = 8
  let ys = y0 + lead
  let ye = y1 - lead
  let pts = ((x, y0), (x, ys))
  for i in range(coils * 2) {
    let frac = (i + 0.5) / (coils * 2)
    let xx = if calc.rem(i, 2) == 0 { x + w } else { x - w }
    pts.push((xx, ys + (ye - ys) * frac))
  }
  pts.push((x, ye))
  pts.push((x, y1))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt + c-ink)
}

// 阻尼器（缸筒 + 活塞杆 + 活塞）
#let dashpot(x, y0, y1, hw: 9) = {
  let ym = (y0 + y1) / 2
  draw.line(P(x, y0), P(x, ym - 8), stroke: 1.1pt + c-ink)
  draw.line(P(x, ym + 8), P(x, y1), stroke: 1.1pt + c-ink)
  draw.line(P(x - hw, ym - 16), P(x - hw, ym + 8), P(x + hw, ym + 8), P(x + hw, ym - 16), stroke: 1.1pt + c-ink)
  draw.line(P(x - hw * 0.8, ym - 8), P(x + hw * 0.8, ym - 8), stroke: 1.1pt + c-ink)
}

// 小铰圆
#let pin(x, y, r: 3.5) = {
  draw.circle(P(x, y), radius: r * u, fill: white, stroke: 1.0pt + c-ink)
}

// 尺寸线：双箭头 + 中间文字（文字处断线）
#let dimline(x0, x1, y, label, lx: none, half-gap: 11) = {
  let lx = if lx == none { (x0 + x1) / 2 } else { lx }
  draw.line(P(x0, y), P(lx - half-gap, y), stroke: 0.9pt + c-ink)
  draw.line(P(lx + half-gap, y), P(x1, y), stroke: 0.9pt + c-ink)
  draw.line(P(x0, y), P(x0 + 7, y - 3), P(x0 + 7, y + 3), close: true, fill: c-ink, stroke: none)
  draw.line(P(x1, y), P(x1 - 7, y - 3), P(x1 - 7, y + 3), close: true, fill: c-ink, stroke: none)
  draw.content(P(lx, y), text(size: 9.5pt)[#label], anchor: "center")
}

// 小摆动工字形连接件（用于 S 元件与 L/R 支承）：中心 (x,y)，宽 w
#let iframe(x, y, w: 15) = {
  draw.line(P(x - w, y - 4), P(x + w, y - 4), stroke: 1.0pt + c-ink)
  draw.line(P(x - w, y + 2), P(x + w, y + 2), stroke: 1.0pt + c-ink)
  draw.line(P(x - w * 0.6, y - 4), P(x - w * 0.6, y + 2), stroke: 1.0pt + c-ink)
  draw.line(P(x + w * 0.6, y - 4), P(x + w * 0.6, y + 2), stroke: 1.0pt + c-ink)
}

#canvas({
  draw.rect(P(0, 0), P(997, 582), fill: white, stroke: none)

  // ============================ (a) 系统示意 ============================
  // 顶部激励箭头 Fex 与质量块 mA
  varrow(261, 10, 60, lw: 1.5pt, head: 10)
  draw.content(P(292, 26), text(size: 9.5pt)[$F_"ex"$], anchor: "center")
  draw.rect(P(193, 67), P(330, 117), fill: white, stroke: 1.3pt + c-ink)
  draw.content(P(262, 93), text(size: 10pt)[$m_A$], anchor: "center")
  // 质量块两侧的导向固定端（小段地面斜线）
  draw.line(P(185, 67), P(185, 97), stroke: 1.0pt + c-ink)
  for i in range(5) {
    draw.line(P(185, 70 + i * 6), P(178, 64 + i * 6), stroke: 0.8pt + c-ink)
  }
  draw.line(P(338, 67), P(338, 97), stroke: 1.0pt + c-ink)
  for i in range(5) {
    draw.line(P(338, 70 + i * 6), P(345, 64 + i * 6), stroke: 0.8pt + c-ink)
  }

  // 质量块位移 zA
  varrow(153, 153, 90, lw: 1.0pt, head: 8)
  ground(124, 180, 153)
  draw.content(P(128, 117), text(size: 9.5pt)[$z_A$], anchor: "center")

  // 杆长 lkin 标注（右上双箭头）
  draw.line(P(350, 48), P(392, 128), stroke: 0.9pt + c-ink)
  draw.line(P(350, 48), P(360, 55), P(351, 60), close: true, fill: c-ink, stroke: none)
  draw.line(P(392, 128), P(382, 121), P(391, 116), close: true, fill: c-ink, stroke: none)
  draw.content(P(410, 70), text(size: 9.5pt)[$l_"kin"$], anchor: "center")

  // 半主动导向 V 形杆：左上—左铰—左下；右侧对称
  draw.line(P(193, 117), P(130, 187), stroke: 1.2pt + c-ink)
  draw.line(P(130, 187), P(207, 257), stroke: 1.2pt + c-ink)
  draw.line(P(330, 117), P(392, 187), stroke: 1.2pt + c-ink)
  draw.line(P(392, 187), P(317, 257), stroke: 1.2pt + c-ink)
  // 侧向铰盘
  draw.circle(P(130, 187), radius: 7 * u, fill: white, stroke: 1.2pt + c-ink)
  draw.circle(P(392, 187), radius: 7 * u, fill: white, stroke: 1.2pt + c-ink)
  draw.circle(P(130, 187), radius: 2 * u, fill: c-ink, stroke: none)
  draw.circle(P(392, 187), radius: 2 * u, fill: c-ink, stroke: none)

  // 摆角 αL、αR 的弧形箭头
  draw.arc(P(130, 187), start: 200deg, stop: 300deg, radius: 34 * u, stroke: 0.9pt + c-ink)
  draw.line(P(130 + 34 * calc.cos(-60deg), 187 + 34 * calc.sin(-60deg)), P(130 + 34 * calc.cos(-60deg) - 2, 187 + 34 * calc.sin(-60deg) + 7), stroke: 0.9pt + c-ink)
  draw.arc(P(392, 187), start: 240deg, stop: 340deg, radius: 34 * u, stroke: 0.9pt + c-ink)
  draw.content(P(165, 180), text(size: 9.5pt)[$alpha_L$], anchor: "center")
  draw.content(P(360, 180), text(size: 9.5pt)[$alpha_R$], anchor: "center")
  // 铰盘力矩 Mf,L、Mf,R
  draw.arc(P(130, 187), start: 110deg, stop: 250deg, radius: 30 * u, stroke: 1.0pt + c-ink)
  draw.line(P(130 + 30 * calc.cos(250deg), 187 + 30 * calc.sin(250deg)), P(130 + 30 * calc.cos(250deg) + 6, 187 + 30 * calc.sin(250deg) + 4), stroke: 1.0pt + c-ink)
  draw.arc(P(392, 187), start: 290deg, stop: 70deg, radius: 30 * u, stroke: 1.0pt + c-ink)
  draw.content(P(55, 192), text(size: 9.5pt)[$M_(f,L)$], anchor: "center")
  draw.content(P(462, 192), text(size: 9.5pt)[$M_(f,R)$], anchor: "center")

  // 中央弹簧 ks 与阻尼器 bs（力 Fμ）
  draw.line(P(262, 117), P(262, 148), stroke: 1.1pt + c-ink)
  spring(240, 148, 246, w: 9, coils: 5)
  draw.line(P(240, 246), P(240, 257), stroke: 1.1pt + c-ink)
  dashpot(284, 148, 246, hw: 9)
  draw.line(P(284, 117), P(284, 148), stroke: 1.1pt + c-ink)
  draw.line(P(284, 246), P(284, 257), stroke: 1.1pt + c-ink)
  draw.content(P(207, 165), text(size: 9.5pt)[$k_s$], anchor: "center")
  draw.content(P(310, 148), text(size: 9.5pt)[$b_s$], anchor: "center")
  draw.content(P(305, 195), text(size: 9.5pt)[$F_mu$], anchor: "center")

  // 水平梁 mB、ΘB
  draw.rect(P(68, 245), P(455, 257), fill: white, stroke: 1.3pt + c-ink)
  pin(105, 245)
  pin(430, 245)
  pin(207, 257)
  pin(317, 257)
  draw.content(P(288, 282), text(size: 9.5pt)[$m_B$、], anchor: "center")
  draw.content(P(345, 282), text(size: 9.5pt)[$Theta_B$], anchor: "center")
  // 梁端带符号的坐标 x、z（左侧梁端）
  varrow(102, 245, 218, lw: 0.9pt, head: 7)
  harrow(102, 140, 245, lw: 0.9pt, head: 7)
  draw.content(P(96, 225), text(size: 9pt)[$z$], anchor: "center")
  draw.content(P(130, 236), text(size: 9pt)[$x$], anchor: "center")
  // 梁右端摆角 φ 示意（浅灰两条射线 + 圆弧）
  draw.line(P(440, 238), P(468, 238), stroke: 0.8pt + c-gray)
  draw.line(P(468, 238), P(508, 250), stroke: 0.8pt + c-gray)
  draw.arc(P(468, 238), start: 180deg, stop: 158deg, radius: 34 * u, stroke: 0.9pt + c-ink)
  draw.content(P(508, 222), text(size: 9.5pt)[$phi$], anchor: "center")

  // 位移 zL、zB、zR
  varrow(62, 335, 300, lw: 1.0pt, head: 8)
  ground(38, 86, 335)
  draw.content(P(45, 305), text(size: 9.5pt)[$z_L$], anchor: "center")
  varrow(267, 307, 260, lw: 1.0pt, head: 8)
  ground(242, 292, 307)
  draw.content(P(242, 283), text(size: 9.5pt)[$z_B$], anchor: "center")
  varrow(466, 335, 300, lw: 1.0pt, head: 8)
  ground(442, 490, 335)
  draw.content(P(492, 305), text(size: 9.5pt)[$z_R$], anchor: "center")

  // 左支承：kL、bL
  let sup(x, kx, bx, k-label, b-label) = {
    draw.line(P(x, 257), P(x, 288), stroke: 1.1pt + c-ink)
    draw.line(P(x - 15, 288), P(x + 15, 288), stroke: 1.2pt + c-ink)
    let xs = x - 7
    let xd = x + 11
    spring(xs, 288, 355, w: 8, coils: 5)
    dashpot(xd, 288, 355, hw: 6)
    draw.line(P(x - 15, 355), P(x + 15, 355), stroke: 1.2pt + c-ink)
    draw.line(P(x, 355), P(x, 364), stroke: 1.1pt + c-ink)
    ground(x - 20, x + 20, 364)
    draw.content(P(xs - 30, 326), text(size: 9.5pt)[#k-label], anchor: "center")
    draw.content(P(xd + 28, 322), text(size: 9.5pt)[#b-label], anchor: "center")
  }
  sup(105, 0, 0, $k_L$, $b_L$)
  sup(430, 0, 0, $k_R$, $b_R$)
  draw.content(P(58, 400), text(size: 10pt)[L], anchor: "center")
  draw.content(P(470, 400), text(size: 10pt)[R], anchor: "center")

  // 下方几何尺寸标注：a、lB/2、lB−a、lB
  for (xx, ys, yb) in ((105, 364, 552), (205, 257, 452), (267, 257, 488), (327, 257, 518), (430, 364, 552)) {
    draw.line(P(xx, ys), P(xx, yb), stroke: 0.8pt + c-ink)
  }
  dimline(105, 205, 437, $a$, lx: 165)
  dimline(105, 267, 472, $l_B \/ 2$, lx: 190)
  dimline(105, 327, 505, $l_B - a$, lx: 205)
  dimline(105, 430, 540, $l_B$, lx: 175)

  draw.content(P(262, 560), text(size: 10pt)[(a)], anchor: "center")

  // ============================ (b) 隔离体受力图 ============================
  // 顶部质量块与激励力
  varrow(771, 48, 96, lw: 1.4pt, head: 9)
  draw.content(P(793, 56), text(size: 9.5pt)[$F_"ex"$], anchor: "center")
  draw.rect(P(716, 100), P(827, 145), fill: white, stroke: 1.3pt + c-ink)
  // 质量块底部小吊点
  draw.circle(P(771, 154), radius: 3.2 * u, fill: white, stroke: 1.0pt + c-ink)
  draw.line(P(771, 145), P(771, 151), stroke: 1.0pt + c-ink)

  // 两侧向上的 Fge,L、Fge,R（作用在质量块底面）
  varrow(716, 192, 148, lw: 1.1pt, head: 8)
  varrow(829, 192, 148, lw: 1.1pt, head: 8)
  draw.content(P(680, 185), text(size: 9pt)[$F_"ge,L"$], anchor: "center")
  draw.content(P(857, 185), text(size: 9pt)[$F_"ge,R"$], anchor: "center")

  // 中央 S 元件（上端连接质量块，下端连接梁）
  draw.line(P(771, 157), P(771, 166), stroke: 1.0pt + c-ink)
  draw.line(P(756, 166), P(787, 166), stroke: 1.0pt + c-ink)
  draw.line(P(756, 166), P(750, 173), stroke: 1.0pt + c-ink)
  draw.line(P(787, 166), P(793, 173), stroke: 1.0pt + c-ink)
  // 中间一对向上（Fk,S、Fb,S）与一对向下箭头
  varrow(756, 225, 186, lw: 1.0pt, head: 7)
  varrow(793, 225, 186, lw: 1.0pt, head: 7)
  varrow(756, 262, 300, lw: 1.0pt, head: 7)
  varrow(793, 262, 300, lw: 1.0pt, head: 7)
  draw.content(P(740, 240), text(size: 9pt)[$F_"k,S"$], anchor: "center")
  draw.content(P(807, 240), text(size: 9pt)[$F_"b,S"$], anchor: "center")
  // 下端 S 元件接头
  draw.line(P(756, 306), P(787, 306), stroke: 1.0pt + c-ink)
  draw.line(P(756, 306), P(750, 299), stroke: 1.0pt + c-ink)
  draw.line(P(787, 306), P(793, 299), stroke: 1.0pt + c-ink)
  draw.line(P(771, 306), P(771, 314), stroke: 1.0pt + c-ink)
  draw.circle(P(771, 316), radius: 3.2 * u, fill: white, stroke: 1.0pt + c-ink)

  // 水平梁
  draw.rect(P(620, 338), P(918, 348), fill: white, stroke: 1.2pt + c-ink)
  pin(624, 348)
  pin(914, 348)

  // 梁上方两侧向下的 Fge,L、Fge,R
  varrow(716, 280, 337, lw: 1.1pt, head: 8)
  varrow(829, 280, 337, lw: 1.1pt, head: 8)
  draw.content(P(680, 302), text(size: 9pt)[$F_"ge,L"$], anchor: "center")
  draw.content(P(857, 302), text(size: 9pt)[$F_"ge,R"$], anchor: "center")

  // 梁两端支承隔离体：L、R 两个小接头与 Fk、Fb 反力
  let supportfb(x, tag) = {
    // 梁下小吊点与工字形接头
    draw.line(P(x, 348), P(x, 360), stroke: 1.0pt + c-ink)
    draw.circle(P(x, 361), radius: 3.0 * u, fill: white, stroke: 1.0pt + c-ink)
    iframe(x, 371, w: 15)
    // 两个向上反力
    varrow(x - 15, 410, 378, lw: 1.0pt, head: 8)
    varrow(x + 12, 410, 378, lw: 1.0pt, head: 8)
  }
  supportfb(624, "L")
  supportfb(914, "R")
  draw.content(P(572, 415), text(size: 9pt)[$F_"k,L"$], anchor: "center")
  draw.content(P(660, 415), text(size: 9pt)[$F_"b,L"$], anchor: "center")
  draw.content(P(852, 415), text(size: 9pt)[$F_"k,R"$], anchor: "center")
  draw.content(P(948, 415), text(size: 9pt)[$F_"b,R"$], anchor: "center")
  draw.content(P(624, 445), text(size: 10pt)[L], anchor: "center")
  draw.content(P(910, 445), text(size: 10pt)[R], anchor: "center")

  draw.content(P(760, 555), text(size: 10pt)[(b)], anchor: "center")
})
