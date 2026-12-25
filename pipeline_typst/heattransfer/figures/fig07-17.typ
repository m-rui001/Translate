// 图 7.17 流动不严格垂直于换热管时的换热系数修正
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.02cm, height: 7.91cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1042
#let ph = 632
#let u = 13.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 绘图框：φ 从左 90° 到右 10°；比值 0.4..1.0
  let x0 = 235.0
  let x1 = 955.0
  let yt = 62.0
  let yb = 500.0
  let X(phi) = x0 + (x1 - x0) * (90.0 - phi) / 80.0
  let Y(v) = yb - (yb - yt) * (v - 0.4) / 0.6
  draw.rect(P(x0, yt), P(x1, yb), stroke: 3.4pt)
  // x 轴刻度：90,70,50,30,10
  for phi in (90, 70, 50, 30, 10) {
    let xx = X(phi)
    draw.line(P(xx, yb), P(xx, yb - 34), stroke: 2.6pt)
    draw.line(P(xx, yt), P(xx, yt + 34), stroke: 2.6pt)
    L(xx, yb + 40, str(phi), size: 18pt)
  }
  // y 轴刻度 0.4,0.6,0.8,1.0
  for v in (0.4, 0.6, 0.8, 1.0) {
    let yy = Y(v)
    draw.line(P(x0, yy), P(x0 + 34, yy), stroke: 2.6pt)
    draw.line(P(x1, yy), P(x1 - 34, yy), stroke: 2.6pt)
    L(x0 - 45, yy + 4, str(v), size: 18pt)
  }
  // 轴标题
  L(60, (yt + yb) / 2, [$ overline(h) " at " phi \/ h " at " 90 degree$], size: 19pt, rot: -90deg)
  L((x0 + x1) / 2, yb + 95, [来流与管轴倾角 $phi$], size: 17pt)
  // 曲线（经数据点插值的平滑曲线）
  let data = ((90, 1.0), (80, 0.99), (70, 0.955), (60, 0.91), (50, 0.845), (40, 0.76), (30, 0.655), (20, 0.535), (10, 0.40))
  let pts = ()
  for d in data {
    pts.push(P(X(d.at(0)), Y(d.at(1))))
  }
  draw.line(..pts, stroke: 2.8pt)
})
