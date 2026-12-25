// =====================================================================
// 图 6.4 —— 放射性皮肤损伤的期相演变照片示意（1a Day 0 / 1b 3 weeks / 1c 5 months）
// 原图：fig_6.4.png（925×649 px）
// 注：原图为临床照片，本图用矢量色块/椭圆/箭头作示意近似，
// 保留面板编号、时间标签、溃疡与标尺、红晕与箭头位置。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 925
#let H = 649
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 皮肤纹理背景（肤色渐变 + 细纹）
#let skin(x1, y1, x2, y2, base: rgb("#d9b49a")) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: base, stroke: none)
  for k in range(14) {
    let yy = y1 + (k + 0.5) * (y2 - y1) / 14
    let pts = ()
    for i in range(20) {
      let t = i / 19
      pts.push(P(x1 + t * (x2 - x1), yy + 3 * calc.sin(t * 900deg + k * 20deg)))
    }
    draw.line(..pts, stroke: (paint: base.darken(8%), thickness: 0.8pt))
  }
}

// 不规则伤口
#let wound(cx, cy, rx, ry) = {
  let pts = ()
  for i in range(40) {
    let a = i / 40 * 360deg
    let rr = 1 + 0.12 * calc.sin(5 * a + 20deg) + 0.08 * calc.cos(9 * a)
    pts.push(P(cx + rx * rr * calc.cos(a), cy + ry * rr * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: rgb("#f6efe2"), stroke: rgb("#c9a88a"))
  // 中央结痂
  for (dx, dy, r) in ((0, -4, 18), (-12, 8, 12), (14, 10, 10), (2, 14, 9)) {
    draw.circle(P(cx + dx, cy + dy), radius: r * u, fill: rgb("#4a3a2a"), stroke: none)
  }
  // 淡黄渗出
  for (dx, dy) in ((-36, 18), (34, 24), (-24, 34), (26, -18)) {
    draw.circle(P(cx + dx, cy + dy), radius: 5 * u, fill: rgb("#f2e6b8"), stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 面板 a ----------
  skin(12, 12, 372, 266)
  T(28, 30, [*a*], size: 12pt, fill: white, weight: "bold")
  wound(180, 120, 76, 58)
  // 黑色标记圈
  let mark = ()
  for i in range(40) {
    let a = i / 40 * 360deg
    mark.push(P(180 + 108 * calc.cos(a), 136 + 78 * calc.sin(a)))
  }
  draw.line(..mark, close: true, stroke: (paint: rgb("#2a1a10"), thickness: 4pt, dash: (10pt, 6pt)))
  // 标尺
  draw.rect(P(28, 218), P(356, 266), fill: rgb("#e8e0d0"), stroke: rgb("#8a7a6a"))
  for i in range(0, 11) {
    let x = 40 + i * 30
    let h = if calc.rem(i, 2) == 0 { 20 } else { 12 }
    draw.line(P(x, 218), P(x, 218 + h), stroke: 1.2pt)
  }
  for i in range(0, 5) {
    T(48 + i * 60, 252, str(i), size: 10pt)
  }
  // 红色小出血点
  for (x, y) in ((250, 140), (258, 150), (245, 160), (262, 132)) {
    draw.circle(P(x, y), radius: 3 * u, fill: rgb("#c94a4a"), stroke: none)
  }
  T(58, 298, [*1a：第 0 天*], size: 11pt)

  // ---------- 面板 b ----------
  skin(492, 12, 914, 268, base: rgb("#d2a88e"))
  T(506, 30, [*b*], size: 12pt, fill: white, weight: "bold")
  // 红斑
  for k in range(6) {
    draw.circle(P(688, 150), radius: (86 - k * 12) * u, fill: rgb("#d98a82").lighten(k * 5%), stroke: none)
  }
  // 中央结痂/浅溃疡
  let wound2 = ()
  for i in range(30) {
    let a = i / 30 * 360deg
    wound2.push(P(688 + 34 * calc.cos(a), 146 + 26 * calc.sin(a)))
  }
  draw.line(..wound2, close: true, fill: rgb("#d9a8a0"), stroke: rgb("#b88a82"))
  for (dx, dy, r) in ((-6, 0, 12), (10, -6, 8), (4, 8, 8)) {
    draw.circle(P(688 + dx, 146 + dy), radius: r * u, fill: rgb("#a06a5a"), stroke: none)
  }
  // 体毛小线条
  for k in range(18) {
    let x = 520 + k * 21
    let y = 90 + calc.rem(k * 37, 150)
    draw.line(P(x, y), P(x + 8, y + 12), stroke: (paint: rgb("#a08878"), thickness: 0.8pt))
  }
  T(706, 298, [*1b：3 周*], size: 11pt)

  // ---------- 面板 c ----------
  skin(376, 330, 914, 640, base: rgb("#c99d80"))
  T(390, 348, [*c*], size: 12pt, fill: white, weight: "bold")
  // 苍白区与红斑
  for k in range(4) {
    draw.circle(P(560, 430), radius: (88 - k * 16) * u, fill: rgb("#e2c4a8").lighten(k * 4%), stroke: none)
  }
  for k in range(4) {
    draw.circle(P(740, 520), radius: (92 - k * 18) * u, fill: rgb("#d9a090").lighten(k * 4%), stroke: none)
  }
  // 医疗胶带/导管（顶部）
  draw.line(P(392, 386), P(520, 360), stroke: (paint: rgb("#f4f4f4"), thickness: 10pt))
  draw.rect(P(506, 340), P(560, 366), fill: rgb("#e8e8e8"), stroke: rgb("#c8c8c8"))
  draw.rect(P(566, 354), P(620, 372), fill: rgb("#c94a4a"), stroke: rgb("#8a2a2a"))
  draw.rect(P(632, 358), P(700, 372), fill: rgb("#f2f2f2"), stroke: rgb("#c8c8c8"))
  // 白色箭头（指向上方损伤）
  for (x1, y1, x2, y2) in ((420, 400, 462, 432), (548, 408, 560, 442), (410, 480, 458, 500), (650, 540, 624, 506), (650, 470, 610, 470)) {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: white, thickness: 3pt))
    draw.line(P(x2, y2), P(x2 + 6, y2 - 14), stroke: (paint: white, thickness: 3pt))
    draw.line(P(x2, y2), P(x2 + 14, y2 - 4), stroke: (paint: white, thickness: 3pt))
  }
  T(230, 622, [*1c：5 个月*], size: 11pt)
})
