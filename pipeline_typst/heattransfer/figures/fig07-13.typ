// 图 7.13 Giedt 对空气横掠圆柱时沿周向局部传热的测量
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.20cm, height: 18.77cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1028
#let ph = 1606
#let u = 12.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 绘图区：θ ∈ [0, 180]，Nu_D ∈ [0, 800]
  let x0 = 190.0
  let x1 = 975.0
  let yt = 55.0
  let yb = 1410.0
  let X(t) = x0 + (x1 - x0) * t / 180.0
  let Y(n) = yb - (yb - yt) * n / 800.0
  draw.rect(P(x0, yt), P(x1, yb), stroke: 3.0pt)
  // x 轴刻度：0,40,80,120,160（每 5° 小刻度，每 20° 中刻度）
  for k in range(0, 37) {
    let t = k * 5
    let xx = X(t)
    let h = if calc.rem(t, 40) == 0 { 34.0 } else if calc.rem(t, 20) == 0 { 26.0 } else { 16.0 }
    draw.line(P(xx, yb), P(xx, yb - h), stroke: 1.8pt)
    draw.line(P(xx, yt), P(xx, yt + h), stroke: 1.8pt)
  }
  L(X(0), yb + 45, [0], size: 16pt)
  L(X(40), yb + 45, [40], size: 16pt)
  L(X(80), yb + 45, [80], size: 16pt)
  L(X(120), yb + 45, [120], size: 16pt)
  L(X(160), yb + 45, [160], size: 16pt)
  L(X(180), yb + 88, [自驻点起算的], size: 17pt)
  L(X(180), yb + 130, [角度 $theta degree$], size: 17pt)
  // y 轴刻度每 50（标 0,100..800）
  for k in range(0, 17) {
    let n = k * 50
    let yy = Y(n)
    let h = if calc.rem(n, 100) == 0 { 34.0 } else { 18.0 }
    draw.line(P(x0, yy), P(x0 + h, yy), stroke: 1.8pt)
    draw.line(P(x1, yy), P(x1 - h, yy), stroke: 1.8pt)
    if calc.rem(n, 100) == 0 {
      L(x0 - 45, yy + 4, str(n), size: 16pt)
    }
  }
  L(52, (yt + yb) / 2, [$"Local Nusselt number, Nu"_D = h(theta) D \/ k$], size: 17pt, rot: -90deg)
  // 五条 Re 曲线（数据点 + 折线）
  // 定义每条曲线：Re 标签、数据点列表、符号类型
  let filled = rgb("#222")
  let curves = (
    ("219,000", "f", 400, ((0, 540), (20, 538), (42, 523), (62, 478), (73, 450), (78, 422), (82, 392), (86, 362), (92, 475), (101, 540), (110, 780), (120, 738), (140, 430), (158, 487), (172, 553), (178, 555))),
    ("170,000", "t", 350, ((0, 455), (20, 448), (42, 432), (62, 395), (73, 368), (78, 345), (82, 317), (86, 268), (98, 310), (110, 622), (120, 572), (140, 432), (158, 445), (172, 542), (178, 545))),
    ("140,000", "o", 400, ((0, 420), (20, 405), (42, 382), (62, 342), (73, 295), (78, 270), (82, 248), (86, 235), (95, 285), (106, 438), (120, 412), (140, 310), (160, 350), (178, 385))),
    ("101,300", "o", 340, ((0, 322), (20, 315), (42, 302), (62, 268), (73, 240), (78, 205), (86, 150), (93, 168), (98, 230), (108, 265), (120, 282), (140, 305), (160, 345), (178, 358))),
    ("70,800", "o", 420, ((0, 265), (20, 258), (42, 243), (62, 205), (73, 190), (78, 160), (82, 120), (86, 105), (93, 112), (103, 122), (118, 142), (132, 160), (140, 200), (160, 175), (178, 196))),
  )
  let mark(shape, x, y, sz: 13) = {
    if shape == "f" {
      draw.circle(P(x, y), radius: sz * u, fill: filled, stroke: filled)
    } else if shape == "t" {
      let pts = ((x, y - sz), (x + sz, y + sz * 0.85), (x - sz, y + sz * 0.85))
      draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 2.4pt)
    } else {
      draw.circle(P(x, y), radius: sz * u, fill: white, stroke: 2.4pt)
    }
  }
  for ci in range(0, curves.len()) {
    let c = curves.at(ci)
    let pts = c.at(3)
    // 平滑折线（按点顺序连线，用二次中点平滑）
    let linepts = ()
    for i in range(0, pts.len()) {
      let p = pts.at(i)
      linepts.push((X(p.at(0)), Y(p.at(1))))
    }
    let raw = ()
    for p in linepts { raw.push(P(p.at(0), p.at(1))) }
    draw.line(..raw, stroke: 2.6pt)
    for p in pts {
      mark(c.at(1), X(p.at(0)), Y(p.at(1)))
    }
  }
  // Re 标签（左侧沿曲线位置）
  L(320, Y(618), $"Re"_D = 219,000$, size: 16pt, anchor: "start")
  L(300, Y(482), [170,000], size: 16pt, anchor: "start")
  L(360, Y(385), [140,000], size: 16pt, anchor: "start")
  L(320, Y(300), [101,300], size: 16pt, anchor: "start")
  L(300, Y(230), [70,800], size: 16pt, anchor: "start")
})
