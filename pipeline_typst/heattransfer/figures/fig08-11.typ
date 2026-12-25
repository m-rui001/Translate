// 图 8.11 凝结液膜微元中的热流与质量流（(a) 质量守恒 (b) 能量守恒）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 19.00cm, height: 20.09cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1730
#let ph = 1837
#let u = 14.0 / 1730.0 * 1.35
// 实际使用宽度 1730，高 1837；页面按约 12.6x13.4？改为 12x12.74
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 2.4pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#let panel(x0, title, mode) = {
  // 液膜左边界（壁面，粗竖线+剖面线）
  draw.line(P(x0 + 100, 120), P(x0 + 100, 960), stroke: 3.4pt)
  for k in range(0, 40) {
    let y = 130 + k * 21
    draw.line(P(x0 + 100, y), P(x0 + 60, y - 24), stroke: 1.8pt)
  }
  // 液膜外边界（斜线）
  draw.line(P(x0 + 240, 75), P(x0 + 300, 960), stroke: 3.0pt)
  // 水平微元上下界面
  draw.line(P(x0 + 100, 430), P(x0 + 265, 430), stroke: 2.8pt)
  draw.line(P(x0 + 100, 705), P(x0 + 284, 705), stroke: 2.8pt)
  // 壁面微元厚度 dx 箭头
  arrow((x0 + 82, 470), (x0 + 82, 665), stroke: 2.6pt)
  arrow((x0 + 82, 665), (x0 + 82, 470), stroke: 2.6pt)
  L(x0 + 20, 565, [dx], size: 17pt)
  // 底部坐标 y 轴箭头与 x 轴箭头
  draw.line(P(x0 + 100, 1000), P(x0 + 420, 1000), stroke: 2.6pt)
  arrow((x0 + 420, 1000), (x0 + 490, 1000), stroke: 2.6pt)
  L(x0 + 505, 1000, [y], size: 17pt)
  draw.line(P(x0 + 100, 960), P(x0 + 100, 1100), stroke: 2.6pt)
  arrow((x0 + 100, 1090), (x0 + 100, 1140), stroke: 2.6pt)
  L(x0 + 60, 1095, [x], size: 17pt)
  L(x0 + 300, 1000, [$delta$], size: 18pt)
  // 标题
  L(x0 + 260, 1195, title, size: 18pt)
  if mode == "mass" {
    // 质量流箭头：向下流入微元、向下离开、侧向流入 dm
    arrow((x0 + 185, 290), (x0 + 185, 425), stroke: 2.6pt)
    L(x0 + 160, 250, $dot(m)$, size: 17pt)
    arrow((x0 + 190, 705), (x0 + 190, 850), stroke: 2.6pt)
    L(x0 + 195, 900, $dot(m) + dif dot(m)$, size: 17pt)
    // 侧向流入 dm
    arrow((x0 + 470, 545), (x0 + 280, 580), stroke: 2.6pt)
    L(x0 + 520, 540, $dif dot(m)$, size: 17pt)
  } else {
    // 能量：q 向左，h_fg dm 向左
    arrow((x0 + 265, 555), (x0 + 60, 590), stroke: 2.6pt)
    L(x0 + 10, 555, [q], size: 17pt)
    arrow((x0 + 470, 545), (x0 + 290, 580), stroke: 2.6pt)
    L(x0 + 515, 540, $h_"fg" dif dot(m)$, size: 17pt)
  }
}
#context canvas({
  draw.rect(P(0, 0), P(pw, 1837), fill: white, stroke: none)
  panel(0, [a) 质量平衡], "mass")
  panel(820, [b) 能量平衡], "energy")
})
