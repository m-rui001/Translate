// =====================================================================
// 图 2.9 —— Fe 与 Ta 纳米压痕过程原子构型截面（0、1.85、1.96 nm 压入深度）
// 原图：figures/fig_2_9.png（838×509）
// 原子按颜色区分结构类型：红=压头接触表层、绿=表面/堆垛层错、蓝=位错核等。
// 显微原子快照用规则彩色点阵 + 环状位错线作矢量近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 838
#let H = 509
#let wcm = 12.5
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 9pt, lang: "en")

#let c-red = rgb("#e06670")
#let c-red2 = rgb("#e89098")
#let c-green = rgb("#4caf86")
#let c-cyan = rgb("#52b7b0")
#let c-blue = rgb("#4650b0")
#let c-blue2 = rgb("#6a6ac0")
#let c-purple = rgb("#8a5cb5")

// 确定性伪随机（-1..1）
#let rnd(i, j) = calc.sin(i * 12.9898 + j * 78.233) * 0.5

// 点
#let dot(x, y, col, r: 1.85) = circ(x, y, r, fill: col, stroke: none)

// 平直表面原子条：红/绿/蓝三层（底层色带 + 规则原子点）
#let flat-strip(x0, x1, y0) = {
  rect(x0 - 2, y0 - 1.6, x1 + 2, y0 + 1.8, fill: c-red2, stroke: none)
  rect(x0 - 2, y0 + 1.6, x1 + 2, y0 + 5.4, fill: rgb("#7fc9a4"), stroke: none)
  rect(x0 - 2, y0 + 5.2, x1 + 2, y0 + 9.4, fill: rgb("#7f86c8"), stroke: none)
  let n = int((x1 - x0) / 3.6)
  for i in range(0, n + 1) {
    let x = x0 + i * 3.6
    dot(x, y0, c-red, r: 1.75)
    dot(x, y0 + 3.8, c-green, r: 1.75)
    dot(x, y0 + 7.4, c-blue, r: 1.75)
    dot(x, y0 + 10.4, c-blue2, r: 1.4)
  }
}

// 凹坑表面条：表层红；下方绿色层随抛物线弯曲逐层加深，底部蓝色
#let bowl-strip(x0, x1, y0, cx, half, depth) = {
  let off(x) = {
    let t = (x - cx) / half
    if calc.abs(t) < 1 { 1 - t * t } else { 0 }
  }
  let xs = ()
  let n = int((x1 - x0) / 3)
  for i in range(0, n + 1) { xs.push(x0 + i * 3) }
  // 绿色带（上边界=y0+2.5+0.3*off，下边界=y0+9+0.85*off）
  let top = xs.map(x => (x, y0 + 2.2 + 0.3 * depth * off(x)))
  let mid = xs.map(x => (x, y0 + 9.0 + 0.85 * depth * off(x)))
  let bot = xs.map(x => (x, y0 + 9.0 + depth * off(x)))
  ln(top + mid.rev(), close: true, fill: rgb("#5eb98e"), stroke: none)
  ln(mid + bot.rev(), close: true, fill: rgb("#4c53ad"), stroke: none)
  // 红色表层线
  draw.line(..xs.map(x => P(x, y0)), stroke: c-red + 2.4pt)
  // 原子点（表层与底部）
  for x in xs {
    let o = depth * off(x)
    dot(x, y0, c-red, r: 1.55)
    dot(x, y0 + 3.6 + 0.25 * o, c-green, r: 1.6)
    dot(x, y0 + 8.5 + o, c-blue, r: 1.7)
  }
}

// 椭圆团簇（由原子点填充）
#let blob(cx, cy, rx, ry, cols, density: 1.0) = {
  let step = 3.6 / density
  let ny = int(2 * ry / step)
  for j in range(-int(ny / 2), int(ny / 2) + 1) {
    let y = cy + j * step
    let half = rx * calc.sqrt(calc.max(0, 1 - ((y - cy) / ry) * ((y - cy) / ry)))
    let nx = int(2 * half / step)
    for i in range(-int(nx / 2), int(nx / 2) + 1) {
      let x = cx + i * step + rnd(i, j) * 0.9
      let idx = calc.rem(int(calc.abs(rnd(i * 3.1, j * 1.7)) * 10), cols.len())
      dot(x + rnd(j, i) * 0.5, y + rnd(i, j + 2) * 0.6, cols.at(idx), r: 1.7)
    }
  }
}

// 位错环（空心椭圆环，环壁由原子点组成）
#let ring(cx, cy, rx, ry, thick, cols) = {
  for k in range(0, int(thick / 1.7)) {
    let t = k / calc.max(1, int(thick / 1.7) - 1)
    let a = rx - t * thick
    let b = ry - t * thick
    let n = int(2 * 3.1416 * calc.sqrt((a * a + b * b) / 2) / 2.6)
    for i in range(0, n) {
      let ang = 2 * 3.1416 * i / n
      let wob = 1 + 0.10 * calc.sin(3 * ang + k * 1.3) + 0.06 * calc.sin(5 * ang + k)
      let x = cx + a * wob * calc.cos(ang) + rnd(i, k) * 1.3
      let y = cy + b * wob * calc.sin(ang) + rnd(k, i) * 1.3
      let idx = calc.rem(int(calc.abs(rnd(i * 1.3, k * 2.1)) * 10), cols.len())
      dot(x, y, cols.at(idx), r: 1.75)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 顶部坐标系 ----------
  // 原点：纸面外轴 [010] 用 ⊗ 表示；面内 [100] 向上、[001] 向右
  circ(425, 98, 9.5, fill: white, stroke: black + 1.8pt)
  draw.line(P(418, 91), P(432, 105), stroke: black + 1.6pt)
  draw.line(P(432, 91), P(418, 105), stroke: black + 1.6pt)
  arrow((425, 88), (425, 28), stroke: black + 1.6pt, fill: black, head: 10, wing: 4)
  arrow((434, 98), (492, 98), stroke: black + 1.6pt, fill: black, head: 10, wing: 4)
  txt(386, 14, [[100]], size: 10pt)
  txt(496, 113, [[001]], size: 10pt)
  txt(368, 112, [[010]], size: 10pt)

  // ---------- (a) Fe ----------
  txt(12, 82, [(a) Fe], size: 12.5pt, anchor: "west")
  // (i) z_ind = 0 nm
  draw.line(P(50, 137), P(262, 137), stroke: rgb("#777777") + 1.6pt)
  flat-strip(52, 260, 158)
  // (ii) z_ind = 1.85 nm
  draw.line(P(300, 137), P(536, 137), stroke: rgb("#777777") + 1.6pt)
  bowl-strip(302, 534, 160, 420, 65, 50)
  blob(360, 214, 10, 8, (c-blue, c-blue2, c-purple, c-blue))
  blob(408, 212, 11, 9, (c-blue, c-blue2, c-purple, c-blue))
  blob(452, 214, 10, 8, (c-blue, c-blue2, c-purple, c-blue))
  // (iii) z_ind = 1.96 nm
  draw.line(P(580, 137), P(835, 137), stroke: rgb("#777777") + 1.6pt)
  flat-strip(582, 832, 156)
  // 两个大位错环
  ring(650, 207, 41, 36, 11, (c-blue, c-blue2, c-blue, c-purple))
  ring(764, 208, 42, 38, 11, (c-blue, c-blue2, c-blue, c-purple))
  // 中央位错缠结
  blob(702, 186, 26, 30, (c-blue, c-blue2, c-purple, c-cyan), density: 1.0)
  blob(648, 170, 18, 12, (c-blue, c-cyan, c-green))
  blob(768, 170, 20, 13, (c-blue, c-cyan, c-green))

  // ---------- (b) Ta ----------
  txt(12, 276, [(b) Ta], size: 12.5pt, anchor: "west")
  // (i) z_ind = 0 nm
  draw.line(P(52, 324), P(275, 324), stroke: rgb("#777777") + 1.6pt)
  flat-strip(54, 273, 336)
  // (ii) z_ind = 1.85 nm
  draw.line(P(297, 324), P(562, 324), stroke: rgb("#777777") + 1.6pt)
  bowl-strip(299, 560, 337, 420, 62, 36)
  blob(425, 399, 16, 11, (c-blue, c-blue2, c-purple, c-blue))
  // (iii) z_ind = 1.96 nm
  draw.line(P(588, 323), P(838, 323), stroke: rgb("#777777") + 1.6pt)
  flat-strip(590, 836, 335)
  blob(700, 404, 72, 49, (c-blue, c-blue2, c-blue, c-purple, c-cyan), density: 0.85)
  blob(700, 370, 52, 24, (c-cyan, c-blue, c-blue2, c-green), density: 0.6)

  // ---------- 压入深度标注 ----------
  txt(148, 301, [$z_("ind")$ = 0 nm], size: 11pt)
  txt(420, 301, [$z_("ind")$ = 1.85 nm], size: 11pt)
  txt(688, 301, [$z_("ind")$ = 1.96 nm], size: 11pt)
})
