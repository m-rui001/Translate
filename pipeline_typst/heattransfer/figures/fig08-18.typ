// 图 8.18 习题 8.9 的构型（绕竖直轴旋转的矩形平板上的膜状凝结）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 9.06cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 758
#let ph = 624
#let u = 11.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.6pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 旋转轴（竖直细线，带剖面线示意）
  draw.line(P(115, 40), P(115, 570), stroke: 2.4pt)
  for k in range(0, 26) {
    let y = 50 + k * 20
    draw.line(P(115, y), P(103, y + 10), stroke: 1.4pt)
  }
  // 平板（透视平行四边形，竖直方向为 L，水平为宽度）
  // 前表面：左上 (130,135) → 右上 (430,70) → 右下 (430,530) → 左下 (130,560)
  draw.line(P(130, 135), P(430, 70), P(435, 530), P(135, 560), close: true, stroke: 3.6pt)
  // 平板厚度：右侧面与顶面
  draw.line(P(430, 70), P(455, 85), P(460, 545), P(435, 530), stroke: 2.8pt)
  draw.line(P(130, 135), P(155, 105), P(452, 45), P(430, 70), stroke: 2.0pt)
  // 底面/顶面（薄片示意）
  // 膜（δ）标注：前表面靠右的边薄层
  draw.line(P(250, 430), P(330, 405), P(330, 425), P(250, 452), close: true, stroke: 2.0pt, fill: white)
  draw.line(P(330, 405), P(355, 420), P(310, 560), stroke: 1.8pt)
  draw.line(P(250, 452), P(310, 560), stroke: 1.8pt)
  draw.line(P(355, 420), P(395, 530), stroke: 2.2pt)
  // δ 标注引线
  L(250, 325, [$delta$], size: 16pt)
  arrow((278, 330), (300, 395), stroke: 2.4pt)
  // ω 旋转弧箭头（顶部左角）
  let arc = ()
  for i in range(0, 17) {
    let a = calc.pi * 0.1 + calc.pi * 1.1 * i / 16.0
    arc.push(P(148 + 48 * calc.cos(a), 108 + 48 * calc.sin(a)))
  }
  draw.line(..arc, stroke: 2.4pt)
  arrow((arc.at(9).at(0), arc.at(9).at(1)), (arc.at(10).at(0), arc.at(10).at(1)), stroke: 2.4pt)
  L(72, 110, [$omega$], size: 16pt)
  // L 尺寸标注（上边上方，双向箭头）
  draw.line(P(175, 95), P(165, 160), stroke: 1.8pt)
  draw.line(P(495, 55), P(525, 130), stroke: 1.8pt)
  arrow((185, 100), (480, 42), stroke: 2.4pt)
  arrow((480, 42), (185, 100), stroke: 2.4pt)
  L(340, 35, [L], size: 16pt)
  L(485, 32, [L], size: 16pt)
  // Tw < Tsat 标注（板面上，斜排）
  L(330, 470, [$T_w < T_"sat"$], size: 16pt, rot: -14deg)
  // 蒸汽环境点阵与 Tsat 标签（右侧）
  for k in range(0, 70) {
    let rx = calc.sin(k * 11.7) * 439.0
    let ry = calc.sin(k * 23.3 + 0.7) * 91.0
    let fx = rx - calc.floor(rx)
    let fy = ry - calc.floor(ry)
    draw.circle(P(500 + fx * 230, 150 + fy * 360), radius: 1.8 * u, fill: rgb("#333"), stroke: none)
  }
  L(640, 330, [$T_"sat"$], size: 18pt)
})
