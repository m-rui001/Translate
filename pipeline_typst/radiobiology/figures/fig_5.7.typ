// =====================================================================
// 图 5.7 —— 电离辐射生物学效应的五个"R"：6 个椭圆汇入中央方框
// 原图：fig_5.7.png（617×291 px）
// 纯 CeTZ 手绘：浅灰填充、暗红描边的六个椭圆与深红箭头指向中央框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 617
#let H = 291
#let wcm = 12
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8.5pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

#let ecol = rgb("#8f1d2c")
#let efill = rgb("#eeeeee")

// 椭圆 + 居中文字
#let ell(cx, cy, rx, ry, lines, lh: 19) = {
  let pts = ()
  for i in range(72) {
    let a = i / 72 * 360deg
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: efill, stroke: (paint: ecol, thickness: 1.5pt))
  let yy = cy - (lines.len() - 1) * lh / 2
  for ln in lines {
    T(cx, yy, ln, size: 8.5pt, fill: rgb("#2a2a5a"))
    yy += lh
  }
}

// 深红箭头（指向中央）
#let arrow(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ecol, thickness: 1.6pt))
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let nx = -uy
  let ny = ux
  draw.line(P(x2, y2), P(x2 - ux * 10 + nx * 5, y2 - uy * 10 + ny * 5), stroke: (paint: ecol, thickness: 1.6pt))
  draw.line(P(x2, y2), P(x2 - ux * 10 - nx * 5, y2 - uy * 10 - ny * 5), stroke: (paint: ecol, thickness: 1.6pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 六个椭圆
  ell(285, 28, 94, 24, ([放射敏感性],))
  ell(505, 28, 96, 24, ([修复/恢复],))
  ell(112, 78, 102, 28, ([免疫应答], [再激活]))
  ell(220, 186, 90, 26, ([再群体化],))
  ell(338, 238, 94, 25, ([再分布],))
  ell(490, 254, 116, 27, ([(再)氧合],))
  // 中央框
  draw.rect(P(336, 98), P(510, 156), fill: white, stroke: (paint: rgb("#555555"), thickness: 1pt))
  T(423, 116, [电离辐射的], size: 9pt)
  T(423, 138, [生物学效应], size: 9pt)

  // 箭头
  arrow(300, 60, 350, 96)
  arrow(492, 60, 448, 96)
  arrow(262, 78, 336, 112)
  arrow(282, 166, 356, 138)
  arrow(338, 214, 380, 158)
  arrow(490, 228, 424, 156)
})
