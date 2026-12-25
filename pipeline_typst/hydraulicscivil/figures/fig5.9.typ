// =====================================================================
// 图 5.9 —— 流体力学基本方程的逻辑关系流程图
// 原图：figures/fig5.9.png（1137×837）
// 由本构方程（CONSTITUTIVE EQUATION / 无粘项）经 Cauchy 方程 insert，
// 分别导出 Navier-Stokes / Euler；再由 Cauchy 经 Gauss 定理得 MOMENTUM，
// 由 Euler 沿流线积分得 BERNOULLI；左下为可压缩本构关系。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1137
#let H = 837
#let k = kit(W, H, wcm: 14.0)
#let (P, arr, txt, u) = (k.P, k.arr, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let orange = rgb("#d2601a")
#let green = rgb("#2f8a3a")

// 简单方框 + 居中标题
#let tbox(x0, y0, x1, y1, title, size: 6.5pt) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: st(ink, 1.4pt))
  txt((x0 + x1) / 2, (y0 + y1) / 2 + 1, title, size: size)
}
// 无边框外框（细线）
#let fbox(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: st(ink, 0.8pt))
}
// 数学公式
#let eq(x, y, body, size: 6.5pt) = {
  draw.content(P(x, y), anchor: "center", text(size: size, fill: ink, body))
}
// 橙色说明文字
#let note(x, y, body) = {
  txt(x, y, body, size: 6.5pt, fill: orange)
}
// 绿色旋转文字
#let gtxt(x, y, body, ang: -60deg) = {
  txt(x, y, body, size: 6.5pt, fill: green, angle: ang)
}
// 带圈加号
#let plus(x, y) = {
  draw.circle(P(x, y), radius: 18 * u, stroke: st(ink, 1.3pt))
  draw.line(P(x - 10, y), P(x + 10, y), stroke: st(ink, 1.3pt))
  draw.line(P(x, y - 10), P(x, y + 10), stroke: st(ink, 1.3pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================== 左列 ==================
  // 1) 本构方程（不可压缩）
  fbox(38, 40, 272, 165)
  tbox(52, 45, 268, 110, [本构方程])
  eq(154, 130, [$tau_(i j) = -p delta_(i j) + 2 eta s_(i j)$])
  note(150, 155, [不可压缩])

  // 2) NAVIER-STOKES
  fbox(32, 218, 265, 392)
  tbox(38, 222, 258, 280, [纳维–斯托克斯方程])
  eq(148, 313, [$frac(d u_i, d t) = -frac(1, rho) frac(partial p, partial x_i) + g_i + nu frac(partial^2 u_i, partial x_j^2)$], size: 6.2pt)
  note(150, 340, [不可压缩])
  tbox(68, 352, 232, 390, [力的平衡])

  // 3) 可压缩本构方程（虚线外框）
  draw.rect(P(30, 508), P(268, 795), stroke: st(ink, 0.9pt, dash: (4pt, 3pt)))
  tbox(48, 520, 260, 595, [不可压缩本构方程])
  eq(148, 645, [$tau_(i j) = -p delta_(i j) - frac(2, 3) eta frac(partial u_i, partial x_j) delta_(i j) + 2 eta s_(i j)$], size: 6.2pt)
  note(150, 698, [可压缩])
  tbox(52, 715, 240, 760, [#h(2pt)应力与应变之间的关系], size: 6.2pt)

  // ================== 中列 ==================
  // NEWTON
  fbox(435, 10, 615, 95)
  tbox(455, 15, 600, 58, [牛顿定律])
  eq(530, 82, [$F = m dot a$])
  // 向下箭头
  arr((530, 97), (530, 124), t: 1.3pt, scale: 0.75)

  // CAUCHY
  tbox(460, 130, 600, 175, [柯西方程])
  eq(530, 198, [$frac(d u_i, d t) = g_i + frac(1, rho) frac(partial tau_(i j), partial x_j)$], size: 6.2pt)
  note(512, 225, [适用于任意连续介质])

  // 文字框
  fbox(452, 250, 668, 407)
  for (i, ln) in (
    "单位体积内质量的",
    "加速度",
    "等于所受",
    "力之和（体积力 +",
    "表面力）",
  ).enumerate() {
    txt(560, 268 + i * 19, ln, size: 6.2pt)
  }
  // 向下箭头 + Gauss 定理与空间固定积分
  arr((530, 409), (530, 500), t: 1.3pt, scale: 0.75)
  gtxt(505, 455, [高斯定理], ang: -90deg)
  txt(545, 455, [对固定空间体积积分], size: 6pt, fill: green, anchor: "west")

  // MOMENTUM
  fbox(455, 502, 668, 713)
  tbox(490, 508, 635, 552, [动量方程])
  eq(560, 612, [$rho Q v_l + p_l A_l = rho Q v_r + p_r A_r + F$], size: 6.2pt)
  note(557, 638, [适用于任意封闭体积])
  tbox(485, 668, 650, 706, [受力分析])

  // ================== 右列 ==================
  // 无粘项本构
  fbox(760, 25, 1040, 215)
  tbox(762, 30, 1035, 100, [无黏性项本构方程], size: 6.5pt)
  eq(898, 122, [$tau_(i j) = -p delta_(i j)$], size: 6.2pt)
  note(898, 145, [不可压缩、])
  note(898, 168, [无摩擦])

  // EULER
  fbox(782, 220, 985, 415)
  tbox(792, 225, 968, 280, [欧拉方程])
  eq(884, 312, [$frac(d u_i, d t) = -frac(1, rho) frac(partial p, partial x_i) + g_i$], size: 6.5pt)
  note(884, 340, [不可压缩、])
  note(884, 362, [无摩擦])
  tbox(792, 378, 968, 412, [力的平衡])

  // 向下箭头 + 沿流线积分
  arr((900, 417), (900, 500), t: 1.3pt, scale: 0.75)
  gtxt(880, 458, [沿流线积分], ang: -90deg)

  // BERNOULLI
  fbox(782, 505, 985, 800)
  tbox(795, 525, 975, 568, [伯努利方程])
  eq(884, 608, [$frac(v^2, 2 g) + frac(p, rho g) + z = "const."$], size: 6.2pt)
  note(884, 650, [不可压缩、])
  note(884, 672, [无摩擦])
  tbox(782, 692, 965, 728, [能量分析])

  // ================== 连接与加号 ==================
  plus(352, 296)
  plus(720, 296)
  // 左：本构 → 加号（insert）
  arr((272, 138), (332, 282), t: 1.2pt, scale: 0.7)
  gtxt(298, 208, [代入], ang: -56deg)
  // 左：CAUCHY → 加号 → NAVIER-STOKES
  arr((458, 292), (374, 292), t: 1.2pt, scale: 0.7)
  arr((334, 302), (268, 320), t: 1.2pt, scale: 0.7)

  // 右：无粘本构 → 加号（insert）
  arr((762, 152), (704, 280), t: 1.2pt, scale: 0.7)
  gtxt(716, 212, [代入], ang: 58deg)
  // 右：CAUCHY → 加号 → EULER
  arr((668, 292), (700, 292), t: 1.2pt, scale: 0.7)
  arr((736, 298), (782, 312), t: 1.2pt, scale: 0.7)
})
