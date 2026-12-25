// =====================================================================
// 图 11.11 —— 相变路径示意：γ_p → γ_{T/3} → γ_{T/2} → γ_T 及向 α'、ε、γ_90、ε_dT 的转变
// 原图：figures/fig_11_11.png（1015×719）
// 上排为切变（Shear on d_γ），下排为切变/Shuffle 路径产物（e-h）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 1015
#let H = 719
#let wcm = 15.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "en")

#let edge = rgb("#3f66b0")
#let green = rgb("#2f8a3a")
#let pink = rgb("#e0457a")
#let ballfill = rgb("#b8c8e8")

// 蓝色球（原子）
#let ball(x, y, r) = {
  circ(x, y, r, fill: ballfill, stroke: rgb("#6f86b8") + 0.7pt)
  circ(x - r * 0.25, y - r * 0.28, r * 0.5, fill: rgb("#dfe6f5"), stroke: none)
}

// 粗蓝棱线四面体
#let tet(pts, edges, th: 1.7pt, col: edge) = {
  for (i, j) in edges {
    let a = pts.at(i)
    let b = pts.at(j)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: col + th)
  }
}

// 双向粗黑箭头
#let barrow(a, b, stem: 5pt, head: 14, wing: 8) = {
  let (x0, y0) = a
  let (x1, y1) = b
  let dx = x1 - x0
  let dy = y1 - y0
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d
  let uy = dy / d
  let nx = -uy
  let ny = ux
  draw.line(P(x0 + ux * head, y0 + uy * head), P(x1 - ux * head, y1 - uy * head), stroke: black + stem)
  ln(((x0, y0), (x0 + ux * head + nx * wing, y0 + uy * head + ny * wing), (x0 + ux * head - nx * wing, y0 + uy * head - ny * wing)), fill: black, stroke: none)
  ln(((x1, y1), (x1 - ux * head + nx * wing, y1 - uy * head + ny * wing), (x1 - ux * head - nx * wing, y1 - uy * head - ny * wing)), fill: black, stroke: none)
}

// 单向粗黑箭头
#let sarrow(a, b, head: 14, wing: 8) = {
  let (x0, y0) = a
  let (x1, y1) = b
  let dx = x1 - x0
  let dy = y1 - y0
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d
  let uy = dy / d
  let nx = -uy
  let ny = ux
  draw.line(P(x0, y0), P(x1 - ux * head * 0.6, y1 - uy * head * 0.6), stroke: black + 5pt)
  ln(((x1, y1), (x1 - ux * head + nx * wing, y1 - uy * head + ny * wing), (x1 - ux * head - nx * wing, y1 - uy * head - ny * wing)), fill: black, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) γp 原子簇 =================
  txt(20, 22, [(a)], size: 12.5pt)
  txt(58, 25, [γ_p], size: 13pt)
  for (x, y, r) in (
    (78, 188, 26), (62, 210, 24), (100, 215, 27), (118, 178, 30),
    (105, 130, 27), (138, 102, 26), (165, 140, 26), (158, 170, 27), (192, 190, 26),
  ) { ball(x, y, r) }
  let tp = ((45, 190), (130, 238), (250, 214), (148, 63))
  for (i, j) in ((0, 1), (1, 2), (2, 3), (3, 0), (1, 3), (0, 2)) {
    let a = tp.at(i)
    let b = tp.at(j)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: edge + 2.4pt)
  }
  txt(22, 190, [$A_gamma$], size: 14pt)
  txt(130, 262, [$B_gamma$], size: 14pt)
  txt(262, 216, [$C_gamma$], size: 14pt)
  txt(148, 48, [$D_gamma$], size: 14pt)

  // ================= (b) γT/3 =================
  txt(228, 22, [(b)], size: 12.5pt)
  txt(268, 26, [$gamma_("T/3")$], size: 13pt)
  txt(320, 104, [沿 $d_gamma$ 剪切], size: 11.5pt, fill: green)
  let tb = ((342, 200), (400, 68), (510, 212), (388, 218))
  tet(tb, ((0, 1), (1, 2), (2, 0), (0, 3), (3, 1), (3, 2)))
  draw.line(P(468, 212), P(410, 212), stroke: pink + 2.0pt)
  ln(((406, 212), (418, 207), (418, 217)), fill: pink, stroke: none)
  txt(450, 238, [$(C delta)\/d_gamma$], size: 11pt, fill: pink)

  // ================= (c) γT/2 =================
  txt(512, 22, [(c)], size: 12.5pt)
  txt(556, 26, [$gamma_("T/2")$], size: 13pt)
  txt(485, 104, [沿 $d_gamma$ 剪切], size: 11.5pt, fill: green)
  let tc = ((592, 200), (602, 68), (762, 212), (606, 218))
  tet(tc, ((0, 1), (1, 2), (2, 0), (0, 3), (3, 1), (3, 2)))
  draw.line(P(722, 212), P(660, 212), stroke: pink + 2.0pt)
  ln(((656, 212), (668, 207), (668, 217)), fill: pink, stroke: none)
  txt(690, 238, [$(C delta)\/d_gamma$], size: 11pt, fill: pink)

  // ================= (d) γT =================
  txt(760, 22, [(d)], size: 12.5pt)
  txt(805, 26, [$gamma_T$], size: 13pt)
  txt(690, 104, [沿 $d_gamma$ 剪切], size: 11.5pt, fill: green)
  let td = ((808, 74), (813, 200), (998, 208), (872, 232))
  tet(td, ((0, 1), (1, 2), (0, 2), (1, 3), (3, 2)))
  draw.line(P(945, 208), P(885, 208), stroke: pink + 2.0pt)
  ln(((881, 208), (893, 203), (893, 213)), fill: pink, stroke: none)
  txt(912, 236, [$(C delta)\/d_gamma$], size: 11pt, fill: pink)

  // 上排水平双向箭头
  barrow((270, 153), (320, 153))
  barrow((520, 153), (570, 153))
  barrow((775, 153), (812, 153))

  // ================= 分支箭头 =================
  sarrow((360, 266), (152, 428))
  txt(245, 345, [沿 $a_gamma$ 剪切], size: 11.5pt, fill: green, rot: -44deg)
  sarrow((612, 266), (400, 426))
  txt(480, 350, [沿 $c_gamma$ shuffling], size: 11.5pt, fill: green, rot: -43deg)
  sarrow((612, 256), (612, 426))
  txt(578, 342, [沿 $c_gamma$ 剪切], size: 11.5pt, fill: green, rot: 90deg)
  sarrow((622, 258), (790, 426))
  txt(712, 344, [沿 $c_gamma$ shuffling], size: 11.5pt, fill: green, rot: 43deg)

  // ================= (e) α'V1 =================
  txt(28, 452, [(e)], size: 12.5pt)
  txt(72, 456, [$alpha'_("V1")$], size: 13pt)
  let te = ((98, 488), (58, 630), (150, 665), (250, 630))
  tet(te, ((0, 1), (0, 2), (0, 3), (1, 2), (2, 3), (1, 3)))
  // 粉色 Bα/aγ 箭头
  draw.line(P(162, 600), P(138, 558), stroke: pink + 2.0pt)
  ln(((134, 552), (140, 566), (150, 560)), fill: pink, stroke: none)
  txt(165, 585, [$(B alpha)\/a_gamma$], size: 11pt, fill: pink, rot: 0deg)
  txt(72, 472, [$D_(alpha')$], size: 13pt)
  txt(22, 622, [$A_(alpha')$], size: 13pt)
  txt(112, 682, [$B_(alpha')$], size: 13pt)
  txt(240, 654, [$C_(alpha')$], size: 13pt)

  // ================= (f) εd =================
  txt(308, 452, [(f)], size: 12.5pt)
  txt(348, 456, [$epsilon_d$], size: 13pt)
  let dsh = (paint: black, thickness: 1.0pt, dash: "dashed")
  // 虚线立方体网格
  for (x0, y0, x1, y1) in ((310, 505, 435, 615), (385, 505, 515, 615), (310, 580, 435, 690), (385, 580, 515, 690)) {
    draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: dsh)
  }
  // 蓝色四面体骨架
  let tf = ((385, 505), (425, 675), (515, 645), (330, 600))
  tet(tf, ((0, 1), (1, 2), (2, 0), (0, 3), (3, 1), (1, 2)))
  // 粉色相变区域
  ln(((380, 620), (442, 612), (455, 650), (420, 675)), fill: rgb("#f4a0b0").transparentize(20%), stroke: none)
  ln(((342, 618), (380, 620), (420, 675), (385, 660)), fill: rgb("#f4a0b0").transparentize(30%), stroke: none)

  // ================= (g) γ90 =================
  txt(548, 452, [(g)], size: 12.5pt)
  txt(588, 456, [$gamma_("90")$], size: 13pt)
  let tg = ((625, 470), (608, 585), (680, 612), (788, 660))
  tet(tg, ((0, 1), (0, 2), (1, 2), (1, 3), (2, 3)))

  // ================= (h) εdT =================
  txt(798, 452, [(h)], size: 12.5pt)
  txt(835, 456, [$epsilon_("dT")$], size: 13pt)
  let th = ((822, 488), (815, 612), (875, 640), (945, 655), (938, 548))
  tet(th, ((0, 1), (0, 4), (1, 2), (2, 3), (4, 3), (1, 4), (2, 4)))
  ln(((845, 600), (905, 570), (942, 648), (875, 638)), fill: rgb("#f4a0b0").transparentize(20%), stroke: none)
})
