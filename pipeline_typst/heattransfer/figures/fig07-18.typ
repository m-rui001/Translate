// 图 7.18 Kalish–Dwyer 公式的几何修正系数 C（随 D/P 变化）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.12cm, height: 8.67cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1072
#let ph = 713
#let u = 13.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.6pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 绘图区：D/P ∈ [0, 0.8]，C ∈ [1.5, 4.0]
  let x0 = 185.0
  let x1 = 990.0
  let yt = 55.0
  let yb = 545.0
  let X(r) = x0 + (x1 - x0) * r / 0.8
  let Y(c) = yb - (yb - yt) * (c - 1.5) / 2.5
  draw.rect(P(x0, yt), P(x1, yb), stroke: 3.4pt)
  // x 轴刻度 0..0.8 步长 0.1（顶边也有）
  for k in range(0, 9) {
    let xx = X(k * 0.1)
    draw.line(P(xx, yb), P(xx, yb - 24), stroke: 2.2pt)
    draw.line(P(xx, yt), P(xx, yt + 24), stroke: 2.2pt)
    L(xx, yb + 34, if k == 0 { [0] } else { str(k * 0.1) }, size: 15pt)
  }
  // y 轴刻度 1.5..4.0
  for k in range(0, 6) {
    let v = 1.5 + k * 0.5
    let yy = Y(v)
    draw.line(P(x0, yy), P(x0 + 24, yy), stroke: 2.2pt)
    draw.line(P(x1, yy), P(x1 - 24, yy), stroke: 2.2pt)
    L(x0 - 32, yy + 4, str(v), size: 15pt)
  }
  L(68, (yt + yb) / 2, [C], size: 20pt)
  L((x0 + x1) / 2, yb + 88, [D/P], size: 20pt)
  // 曲线：C(D/P)，由 2.0 起缓慢上升，后段变陡（按原图数据拟合）
  let data = ((0.0, 2.0), (0.1, 2.01), (0.2, 2.04), (0.3, 2.08), (0.4, 2.15), (0.5, 2.25), (0.6, 2.42), (0.65, 2.55), (0.7, 2.74), (0.74, 2.95), (0.77, 3.2), (0.79, 3.45), (0.8, 3.75))
  let pts = ()
  for d in data {
    pts.push(P(X(d.at(0)), Y(d.at(1))))
  }
  draw.line(..pts, stroke: 3.0pt)
  // ===== 左上方插入示意：管束几何 D、P、Flow =====
  // 三个圆（顺排两圆 + 后方一圆）
  let r = 30.0
  let c1 = (395.0, 150.0)
  let c2 = (395.0, 238.0)
  let c3 = (500.0, 194.0)
  for c in (c1, c2, c3) {
    draw.circle(P(c.at(0), c.at(1)), radius: r * u, stroke: 2.4pt, fill: white)
  }
  // 圆心连线虚线（竖向与斜向）
  draw.line(P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), stroke: 1.8pt, dash: (8pt, 6pt))
  draw.line(P(c1.at(0), c1.at(1)), P(c3.at(0), c3.at(1)), stroke: 1.8pt, dash: (8pt, 6pt))
  draw.line(P(c2.at(0), c2.at(1)), P(c3.at(0), c3.at(1)), stroke: 1.8pt, dash: (8pt, 6pt))
  // Flow 箭头与文字
  arrow((240, 180), (350, 180), stroke: 2.4pt)
  L(300, 210, [流动], size: 14pt)
  // D 标注（斜向双箭头）
  arrow((600, 120), (640, 185), stroke: 2.2pt)
  arrow((640, 185), (600, 120), stroke: 2.2pt)
  L(650, 155, [D], size: 15pt)
  // P 标注（斜向双箭头）
  arrow((425, 275), (485, 250), stroke: 2.2pt)
  arrow((485, 250), (425, 275), stroke: 2.2pt)
  L(455, 300, [P], size: 15pt)
})
