// 图 7.5 空气在内径 1 in.、长 60 in. 管道中的传热（Kreith 数据）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12.51cm, height: 11.20cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 998
#let ph = 930
#let u = 12.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.2pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 双对数图：Re_D ∈ [500, 1e5]，Nu_D ∈ [1, 200]
  let x0 = 185.0
  let x1 = 930.0
  let yt = 42.0
  let yb = 800.0
  let X(v) = x0 + (x1 - x0) * (calc.log(v, base: 10) - calc.log(500, base: 10)) / (5.0 - calc.log(500, base: 10))
  let Y(v) = yb - (yb - yt) * (calc.log(v, base: 10) - 0) / (calc.log(200, base: 10))
  draw.rect(P(x0, yt), P(x1, yb), stroke: 3.0pt)
  // 刻度：x 500, 1e3, 1e4, 1e5；次刻度
  let xlabs = ((500, "500"), (1000, "10^3"), (10000, "10^4"), (100000, "10^5"))
  for lb in xlabs {
    let xx = X(lb.at(0))
    draw.line(P(xx, yb), P(xx, yb - 28), stroke: 2.0pt)
    draw.line(P(xx, yt), P(xx, yt + 28), stroke: 2.0pt)
    L(xx, yb + 40, if lb.at(0) == 1000 { $10^3$ } else if lb.at(0) == 10000 { $10^4$ } else if lb.at(0) == 100000 { $10^5$ } else { [500] }, size: 16pt)
  }
  for pp in (3, 4) {
    for m in range(2, 10) {
      let xx = X(m * calc.pow(10, pp))
      if xx > x0 + 5 and xx < x1 - 5 {
        draw.line(P(xx, yb), P(xx, yb - 24), stroke: 1.6pt)
        draw.line(P(xx, yt), P(xx, yt + 24), stroke: 1.6pt)
      }
    }
  }
  // y 轴刻度 1,2,5,10,20,50,100,200
  let ylabs = ((1, "1"), (2, "2"), (5, "5"), (10, "10"), (20, "20"), (50, "50"), (100, "100"), (200, "200"))
  for lb in ylabs {
    let yy = Y(lb.at(0))
    draw.line(P(x0, yy), P(x0 + 32, yy), stroke: 2.0pt)
    draw.line(P(x1, yy), P(x1 - 32, yy), stroke: 2.0pt)
    L(x0 - 48, yy + 4, lb.at(1), size: 16pt)
  }
  for pp in (0, 1, 2) {
    for m in range(2, 10) {
      let yy = Y(m * calc.pow(10, pp))
      if yy > yt + 5 and yy < yb - 5 {
        draw.line(P(x0, yy), P(x0 + 18, yy), stroke: 1.5pt)
        draw.line(P(x1, yy), P(x1 - 18, yy), stroke: 1.5pt)
      }
    }
  }
  L(50, (yt + yb) / 2, [$"努塞尔数, Nu"_D = (overline(h) D) \/ k$], size: 16pt, rot: -90deg)
  L((x0 + x1) / 2, yb + 100, [$"Reynolds number, Re"_D = u_"avg" D \/ nu$], size: 16pt)
  // 水平参考线 Nu = 3.66
  draw.line(P(x0, Y(3.66)), P(X(4300), Y(3.66)), stroke: 2.2pt)
  L(X(4700), Y(3.66) - 4, [3.66], size: 15pt, anchor: "start")
  // 湍流相关线：Nu = 0.023 Re^0.8 Pr^0.4（Pr=0.71）
  let red = rgb("#a4161a")
  let line = ()
  for i in range(0, 51) {
    let lr = calc.log(2300, base: 10) + (5.0 - calc.log(2300, base: 10)) * i / 50.0
    let r = calc.pow(10, lr)
    let nn = 0.023 * calc.pow(r, 0.8) * calc.pow(0.71, 0.4)
    line = line + (P(X(r), Y(calc.min(200, nn))),)
  }
  draw.line(..line, stroke: 2.6pt + red)
  // 数据点：空心圆
  let data = ((560, 3.0), (600, 2.8), (720, 3.5), (800, 3.2), (900, 3.8), (1200, 3.7), (1500, 4.4), (1700, 5.0), (2000, 4.5), (2300, 5.8), (2500, 6.2), (2800, 6.6), (3100, 8.5), (3600, 8.2), (4200, 13.0), (4800, 12.0), (5600, 13.5), (6500, 20.5), (7400, 19.5), (8400, 22.5), (9800, 24.0), (11000, 32.0), (12500, 28.0), (14000, 30.0), (16000, 35.0), (19000, 40.0), (22000, 48.0), (26000, 58.0), (30000, 52.0), (36000, 68.0), (42000, 80.0), (50000, 95.0), (56000, 88.0), (68000, 120.0), (76000, 110.0), (90000, 150.0), (100000, 190.0))
  for d in data {
    draw.circle(P(X(d.at(0)), Y(d.at(1))), radius: 12 * u, fill: white, stroke: 2.2pt)
  }
  // 标注：Turbulent flow 引线
  L(700, 170, [湍流], size: 17pt, anchor: "start")
  draw.line(P(675, 185), P(620, 230), P(640, 260), stroke: 2.0pt)
  arrow((620, 230), (655, 288), stroke: 2.0pt)
  L(555, 300, [$overline("Nu")_D prop "Re"_D^0.8$], size: 17pt)
  // Air, Pr = 0.71
  L(660, 510, ["空气，Pr" = 0.71], size: 17pt, anchor: "start")
})
