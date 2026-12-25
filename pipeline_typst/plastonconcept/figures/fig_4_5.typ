// =====================================================================
// 图 4.5 —— HCP 常规晶胞与扩展晶胞、母相/切变母相/孪晶的原子排列
// 原图：figures/fig_4_5.png（1016×895 px）
// (a) HCP 常规晶胞（菱形棱柱线框 + 2 个蓝球原子 + a,b,c 轴）；
// (b) 扩展晶胞（绿/紫/粉色三维板 + 8 个蓝球原子 + K1/K2/P 标注 + a',b',c',η1,η2 轴）；
// (c)(d)(e) 2D 投影图：Parent(P6_3/mmc)、Sheared-parent(C2/m 或 Cmcm)、Twin(P6_3/mmc)，
//     平行四边形框内白圈与灰球两种原子位置。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1016
#let H = 895
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "en")

#let ink = rgb("#1a1a1a")

// 折线 / 多边形
#let poly(pts, fill: none, stroke: ink + 1.2pt, closed: false) = {
  draw.line(..pts.map(q => P(q.at(0), q.at(1))), close: closed, fill: fill, stroke: stroke)
}
// 实心三角箭头
#let tri(tip, dir, len, hw, c: ink) = {
  let n = calc.sqrt(dir.at(0) * dir.at(0) + dir.at(1) * dir.at(1))
  let ux = dir.at(0) / n
  let uy = dir.at(1) / n
  let bx = tip.at(0) - ux * len
  let by = tip.at(1) - uy * len
  let qx = -uy * hw
  let qy = ux * hw
  draw.line(P(tip.at(0), tip.at(1)), P(bx - qx, by - qy), P(bx + qx, by + qy),
    close: true, fill: c, stroke: c + 0.3pt)
}
// 单箭头
#let arrow(a, b, th: 2.2pt, head: 15, hw: 6.5, c: ink) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let n = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / n
  let uy = dy / n
  draw.line(P(a.at(0), a.at(1)), P(b.at(0) - ux * head * 0.8, b.at(1) - uy * head * 0.8), stroke: c + th)
  tri(b, (dx, dy), head, hw, c: c)
}
// 蓝色原子球（径向渐变）
#let blue-atom(c, r: 14) = {
  draw.circle(
    P(c.at(0), c.at(1)), radius: r * u,
    fill: gradient.radial(center: (35%, 35%), radius: 85%, (rgb("#f2f8ff"), 0%), (rgb("#9dc4ea"), 45%), (rgb("#5d90cf"), 100%)),
    stroke: rgb("#3e6aa8") + 1.2pt,
  )
}
// 面板 cde 的两种原子
#let open-atom(c, r: 9.5) = {
  draw.circle(P(c.at(0), c.at(1)), radius: r * u, fill: white, stroke: ink + 1.5pt)
}
#let grey-atom(c, r: 9.5) = {
  draw.circle(
    P(c.at(0), c.at(1)), radius: r * u,
    fill: gradient.radial(center: (35%, 35%), radius: 80%, (rgb("#b8b8b8"), 0%), (rgb("#868686"), 60%), (rgb("#6a6a6a"), 100%)),
    stroke: ink + 1.4pt,
  )
}
// 文本辅助
#let txt(x, y, body, size: 13pt, anchor: "center", weight: "regular", style: "normal", rot: 0deg) = {
  let t = text(size: size, weight: weight, style: style)[#body]
  if rot == 0deg {
    draw.content(P(x, y), t, anchor: anchor)
  } else {
    draw.content(P(x, y), box(rotate(rot, reflow: true, t)), anchor: anchor)
  }
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== (a) HCP 常规晶胞 =====================
  txt(241, 30, [(a) HCP 常规晶胞], size: 14pt)
  let edge = rgb("#9a9a9a") + 1.0pt
  // 菱形棱柱：上下菱形 + 4 条竖棱
  poly(((108, 82), (240, 70), (354, 85), (222, 90)), stroke: edge, closed: true)
  poly(((108, 300), (240, 298), (354, 305), (222, 308)), stroke: edge, closed: true)
  draw.line(P(108, 82), P(108, 300), stroke: edge)
  draw.line(P(222, 90), P(222, 308), stroke: edge)
  draw.line(P(240, 70), P(240, 298), stroke: edge)
  draw.line(P(354, 85), P(354, 305), stroke: edge)
  // 两个原子
  blue-atom((188, 135), r: 16)
  blue-atom((270, 246), r: 16)
  // 晶轴 a、b、c
  arrow((216, 303), (268, 303), th: 1.6pt, head: 11, hw: 4.8)
  arrow((216, 303), (160, 303), th: 1.6pt, head: 11, hw: 4.8)
  arrow((216, 303), (216, 270), th: 1.6pt, head: 11, hw: 4.8)
  txt(283, 305, [a], size: 13pt, style: "italic")
  txt(146, 309, [b], size: 13pt, style: "italic")
  txt(215, 260, [c], size: 13pt, style: "italic")

  // ===================== (b) 扩展晶胞 =====================
  txt(770, 30, [(b) 扩展晶胞], size: 14pt)
  let c-top = rgb("#a6e39a")
  let c-front = rgb("#8fdc7e")
  let c-right = rgb("#79c868")
  let c-left = rgb("#8c8cc8")
  let c-bottom = rgb("#f47a7a")
  let ol = rgb("#7a7a7a") + 1.0pt
  // 各面（前后遮挡顺序：后面 → 侧面 → 前面）
  poly(((952, 69), (975, 396), (960, 396), (938, 100)), fill: c-right, stroke: ol, closed: true)
  poly(((618, 64), (952, 69), (938, 100), (622, 76)), fill: c-top, stroke: ol, closed: true)
  poly(((618, 64), (622, 76), (645, 412), (625, 400)), fill: c-left, stroke: ol, closed: true)
  poly(((622, 76), (938, 100), (960, 396), (645, 412)), fill: c-front, stroke: ol, closed: true)
  poly(((645, 412), (960, 396), (968, 404), (652, 420)), fill: c-bottom, stroke: ol, closed: true)
  // 8 个原子
  for c in ((692, 87), (931, 143), (795, 169), (675, 229), (877, 262), (778, 308), (640, 333), (861, 403)) {
    blue-atom(c, r: 14.5)
  }
  // K2 及其引线
  draw.line(P(700, 150), P(638, 174), stroke: ink + 1.2pt)
  txt(724, 142, [$K_2$], size: 15pt)
  // K1 及其引线
  draw.line(P(822, 396), P(792, 412), stroke: ink + 1.2pt)
  txt(838, 380, [$K_1$], size: 15pt)
  // P 标记
  txt(919, 94, [P], size: 15pt)
  // 坐标系 a',b',c'
  let org = (496, 439)
  arrow(org, (489, 385), th: 1.5pt, head: 10, hw: 4.5)
  arrow(org, (539, 406), th: 1.5pt, head: 10, hw: 4.5)
  arrow(org, (554, 440), th: 1.5pt, head: 10, hw: 4.5)
  txt(490, 367, [$c'$], size: 13pt)
  txt(548, 386, [$b'$], size: 13pt)
  txt(572, 440, [$a'$], size: 13pt)
  // η1、η2 箭头与标注（自板左下角出发）
  arrow((625, 411), (622, 357), th: 1.5pt, head: 10, hw: 4.5)
  arrow((625, 411), (673, 416), th: 1.5pt, head: 10, hw: 4.5)
  txt(591, 364, [$eta_2$], size: 12pt)
  txt(641, 437, [$eta_1$], size: 12pt)

  // ===================== (c)(d)(e) 2D 投影 =====================
  // 标题
  txt(139, 533, [(c) 母相], size: 14.5pt)
  txt(142, 583, [$P 6_3 \/ m m c$], size: 14.5pt)
  txt(515, 533, [(d) 切变母相], size: 14.5pt)
  txt(525, 583, [$C 2 \/ m$ 或 $C m c m$], size: 14.5pt)
  txt(851, 533, [(e) 孪晶], size: 14.5pt)
  txt(856, 583, [$P 6_3 \/ m m c$], size: 14.5pt)

  // 三个平行四边形边框
  poly(((13, 616), (277, 616), (301, 876), (36, 876)), stroke: ink + 1.5pt, closed: true)
  poly(((398, 616), (660, 616), (640, 876), (374, 876)), stroke: ink + 1.5pt, closed: true)
  poly(((738, 616), (1002, 616), (979, 876), (715, 876)), stroke: ink + 1.5pt, closed: true)

  // (c) 原子
  for c in ((163, 692), (270, 670), (151, 800), (42, 822)) { grey-atom(c) }
  for c in ((91, 627), (79, 735), (234, 757), (222, 865)) { open-atom(c) }
  // (d) 原子
  for c in ((532, 688), (650, 673), (506, 804), (388, 819)) { grey-atom(c) }
  for c in ((471.6, 623), (446, 738), (591.9, 754), (566, 868)) { open-atom(c) }
  // (e) 原子
  for c in ((852, 691), (745, 670), (865, 800), (972, 822)) { grey-atom(c) }
  for c in ((924, 626), (781, 757), (936, 735), (793, 865)) { open-atom(c) }
})
