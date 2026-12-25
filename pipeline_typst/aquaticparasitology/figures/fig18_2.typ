// =====================================================================
// 图 18.2 —— 专性（Specialist）与泛性（Generalist）寄生虫的生活史示意
// 原图：figures/fig18_2.png（1670 × 833 px）
//   · 两列：左列 Monoxenous parasite（单宿主生活史，仅一个宿主 H 与
//     寄生虫 P 之间的循环）；右列 Heteroxenous parasite（异宿主生活史，
//     包括终宿主 H、中间宿主 P 与转续/副宿主 h 的多环节循环）；
//   · 两行：上行 Specialist（专性：只利用单一宿主种类，节点记为 Hx/Px/hx）；
//     下行 Generalist（泛性：可利用多种宿主，节点记为 H1,H2,H3 等多行堆叠）；
//   · 循环由粗黑弧形箭头表示传播方向，外侧伴以浅灰弧线表示替代路径/
//     宿主替换；中部一条横线分隔两行。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 910
#let u = 14.0 / W
#let S(x) = x * u * 1cm
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(30), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(30), fill: black, anchor: "center", ang: 0deg, weight: "regular", style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, style: style, rotate(ang, reflow: true, body)), anchor: anchor)

// 弧线：数学角（0°=正东，逆时针为正），可 a1<a0；proj 为椭圆参数
#let arcpts(cx, cy, rx, ry, a0, a1) = {
  let n = 48
  let pts = ()
  for i in range(0, n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push((cx + rx * calc.cos(a), cy - ry * calc.sin(a)))
  }
  pts
}
#let arcline(cx, cy, rx, ry, a0, a1, th: 7, col: black) = {
  draw.line(..arcpts(cx, cy, rx, ry, a0, a1).map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: S(th)))
}
// 带箭头的弧线（箭头位于 a1 端）
#let arcarrow(cx, cy, rx, ry, a0, a1, th: 7, col: black, hl: 34, hw: 13) = {
  arcline(cx, cy, rx, ry, a0, a1, th: th, col: col)
  let a = a1 * 1deg
  let ex = cx + rx * calc.cos(a); let ey = cy - ry * calc.sin(a)
  // 屏幕坐标下的切线方向（沿 a 增大方向）
  let tx = -rx * calc.sin(a); let ty = -ry * calc.cos(a)
  let tl = calc.sqrt(tx * tx + ty * ty)
  let ux = tx / tl; let uy = ty / tl
  // 箭头朝向与弧线行进方向一致（a1<a0 时反向）
  let sgn = if a1 >= a0 { 1 } else { -1 }
  let dx = sgn * ux; let dy = sgn * uy
  let bx = ex - dx * hl; let by = ey - dy * hl
  let px = -dy; let py = dx
  draw.line(P(ex, ey), P(bx + px * hw, by + py * hw), P(bx - px * hw, by - py * hw), close: true, fill: col, stroke: none)
}
#let grey = rgb("#c6c6c6")
// 单一循环组：monoxenous (H 在顶，P 在底)
#let mono(cx, cy, rx, ry, h: [H#sub[x]], p: [P#sub[x]], th: 7) = {
  // 外圈浅灰弧（示意可替代路径）
  arcline(cx, cy, rx + 16, ry + 16, 250, 130, th: th + 2, col: grey)
  arcline(cx, cy, rx + 16, ry + 16, 70, -70, th: th + 2, col: grey)
  // 左侧上行黑弧（P → H）
  arcarrow(cx, cy, rx, ry, 268, 94, th: th)
  // 右侧下行黑弧（H → P）
  arcarrow(cx, cy, rx, ry, 90, -86, th: th)
  T(cx, cy - ry - 18, h, size: S(34), style: "italic", weight: "bold")
  T(cx, cy + ry + 18, p, size: S(34), style: "italic", weight: "bold")
}
// 异宿主循环组：H 在顶（可多行），P 在右上，h 在底（可多行）
#let hetero(cx, cy, rx, ry, hlines, hlines_bottom, th: 6.5) = {
  // 外圈浅灰弧
  arcline(cx, cy, rx + 14, ry + 14, 240, 140, th: th + 2, col: grey)
  arcline(cx, cy, rx + 14, ry + 14, 75, 10, th: th + 2, col: grey)
  arcline(cx, cy, rx + 14, ry + 14, 0, -70, th: th + 2, col: grey)
  // 左弧：h → H
  arcarrow(cx, cy, rx, ry, 265, 100, th: th)
  // 右上弧：H → P
  arcarrow(cx, cy, rx, ry, 88, 22, th: th)
  // 右下弧：P → h
  arcarrow(cx, cy, rx, ry, 8, -80, th: th)
  // 节点文字
  let n = hlines.len()
  for i in range(0, n) {
    T(cx - rx * 0.18, cy - ry - 22 - (n - 1 - i) * 34, hlines.at(i), size: S(32), style: "italic", weight: "bold")
  }
  let m = hlines_bottom.len()
  for i in range(0, m) {
    T(cx - rx * 0.18, cy + ry + 22 + i * 34, hlines_bottom.at(i), size: S(32), style: "italic", weight: "bold")
  }
  T(cx + rx + 6, cy - 4, [P#sub[x]], size: S(32), style: "italic", weight: "bold")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 列标题与行标题 =====================
  T(380, 22, [单宿主寄生虫], size: S(40), weight: "bold")
  T(1290, 22, [异宿主寄生虫], size: S(40), weight: "bold")
  draw.line(P(0, 496), P(W, 496), stroke: (paint: black, thickness: S(3)))
  T(797, 293, [专一型], size: S(38), weight: "bold")
  T(797, 623, [广谱型], size: S(38), weight: "bold")

  // ===================== Specialist 行 =====================
  mono(314, 223, 84, 104)
  hetero(1298, 231, 104, 112, ([H#sub[x]],), ([h#sub[x]],))

  // ===================== Generalist 行：单宿主 =====================
  mono(76, 668, 72, 100, h: [H#sub[1]], th: 6.5)
  mono(346, 668, 78, 100, h: [H#sub[2]], th: 6.5)
  mono(569, 668, 78, 100, h: [H#sub[3]], th: 6.5)
  // ===================== Generalist 行：异宿主（三组） =====================
  hetero(1093, 658, 112, 120, ([H#sub[1]], [H#sub[2]], [H#sub[3]]), ([h#sub[x]],))
  hetero(1298, 682, 106, 118, ([H#sub[x]],), ([h#sub[1]], [h#sub[2]], [h#sub[3]]))
  hetero(1532, 672, 103, 122, ([H#sub[1]], [H#sub[2]], [H#sub[3]]), ([h#sub[1]], [h#sub[2]], [h#sub[3]]))
})
