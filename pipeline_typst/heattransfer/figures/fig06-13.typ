// 图 6.13 存在速度或温度梯度时气体中的动量与能量传递（分子碰撞平面）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.70cm, height: 8.38cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1299
#let ph = 835
#let u = 13.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.6pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 坐标轴：y 竖直（向上），横轴为 T 或 u
  arrow((218, 725), (218, 45), stroke: 3.0pt)
  arrow((218, 725), (1245, 725), stroke: 3.2pt)
  L(1198, 790, [温度 T 或速度 u], size: 14pt)
  // 三条水平虚线：y+ℓ/2、y、y−ℓ/2
  draw.line(P(200, 175), P(1070, 175), stroke: 2.2pt, dash: (30pt, 14pt))
  draw.line(P(200, 378), P(965, 378), stroke: 2.2pt, dash: (30pt, 14pt))
  draw.line(P(200, 600), P(1235, 600), stroke: 2.2pt, dash: (30pt, 14pt))
  L(95, 175, $y + ell \/ 2$, size: 16pt)
  L(155, 378, $y$, size: 16pt)
  L(95, 600, $y - ell \/ 2$, size: 16pt)
  // 梯度曲线（温度/速度剖面）：随 y 增加而向左减小的曲线
  let grad = ()
  let gpts = ((290, 68), (330, 185), (375, 290), (435, 420), (505, 530), (575, 610), (640, 665))
  for p in gpts { grad = grad + (P(p.at(0), p.at(1)),) }
  draw.line(..grad, stroke: 4.6pt)
  // 曲线上圆点与标注
  draw.circle(P(348, 265), radius: 12 * u, fill: black, stroke: none)
  draw.line(P(360, 265), P(430, 260), stroke: 2.0pt)
  L(435, 258, [温度或速度梯度], size: 15pt, anchor: "start")
  // 上方文字
  L(425, 92, [分子发生下一次碰撞的近似平面], size: 15pt, anchor: "start")
  L(425, 140, [穿越 y 的分子将发生下一次碰撞], size: 15pt, anchor: "start")
  // 中间文字（右侧）
  L(990, 378, [参考平面], size: 15pt, anchor: "start")
  L(990, 430, [所关注的], size: 15pt, anchor: "start")
  // 下方文字
  L(530, 548, [分子发生下一次碰撞的近似平面], size: 15pt, anchor: "start")
  L(530, 592, [穿越 y 的分子上次碰撞处], size: 15pt, anchor: "start")
})
