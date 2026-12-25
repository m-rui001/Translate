// 图 1.8：一维链（L = 1, 2, 3, 4）上的 Π(p,L)（上）与 P(p,L)（下）随 p 的变化曲线
// 原图 1390×1116 px；线型依次为实线、点线、虚线、点划线。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1390
#let H = 1116
#let w-cm = 14
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let x0 = 111
#let x1 = 1371
#let X(p) = x0 + p * (x1 - x0)

// 各面板像素边框（上：Π，下：P）
#let top = (24, 442)
#let bot = (603, 1019)

// 四种线型
#let dashes = (none, "dotted", "dashed", "dash-dotted")

// 上面板 Π(p,L) 的采样控制点（p, Π），由原图逐点量取
#let pi-curves = (
  // L=1：对角直线
  ((0.0, 0.0), (0.2, 0.2), (0.4, 0.4), (0.6, 0.6), (0.8, 0.8), (1.0, 1.0)),
  // L=2：平滑 S 形（两端趋于 0/1）
  ((0.0, 0.0), (0.05, 0.007), (0.1, 0.028), (0.2, 0.104), (0.3, 0.216), (0.4, 0.352), (0.5, 0.5), (0.6, 0.648), (0.7, 0.784), (0.8, 0.896), (0.9, 0.972), (1.0, 1.0)),
  // L=3：更陡的 S 形
  ((0.0, 0.0), (0.05, 0.002), (0.1, 0.010), (0.2, 0.045), (0.3, 0.12), (0.4, 0.25), (0.5, 0.44), (0.6, 0.65), (0.7, 0.81), (0.8, 0.92), (0.9, 0.98), (1.0, 1.0)),
  // L=4：最陡
  ((0.0, 0.0), (0.05, 0.001), (0.1, 0.004), (0.2, 0.025), (0.3, 0.08), (0.4, 0.19), (0.5, 0.37), (0.6, 0.58), (0.7, 0.77), (0.8, 0.90), (0.9, 0.975), (1.0, 1.0)),
)

// 下面板 P(p,L) 的采样控制点（p, P）
#let p-curves = (
  ((0.0, 0.0), (0.2, 0.2), (0.4, 0.4), (0.6, 0.6), (0.8, 0.8), (1.0, 1.0)),
  ((0.0, 0.0), (0.05, 0.005), (0.1, 0.022), (0.2, 0.085), (0.3, 0.17), (0.4, 0.285), (0.5, 0.42), (0.6, 0.56), (0.7, 0.69), (0.8, 0.81), (0.9, 0.915), (1.0, 1.0)),
  ((0.0, 0.0), (0.05, 0.002), (0.1, 0.009), (0.2, 0.035), (0.3, 0.08), (0.4, 0.185), (0.5, 0.31), (0.6, 0.455), (0.7, 0.615), (0.8, 0.775), (0.9, 0.91), (1.0, 1.0)),
  ((0.0, 0.0), (0.05, 0.001), (0.1, 0.004), (0.2, 0.02), (0.3, 0.055), (0.4, 0.14), (0.5, 0.25), (0.6, 0.40), (0.7, 0.575), (0.8, 0.755), (0.9, 0.905), (1.0, 1.0)),
)

// 线性插值控制点（p 递增）
#let interp(curve, p) = {
  let n = curve.len()
  for i in range(n - 1) {
    let (xa, ya) = curve.at(i)
    let (xb, yb) = curve.at(i + 1)
    if p >= xa and p <= xb {
      let t = (p - xa) / (xb - xa)
      return ya + t * (yb - ya)
    }
  }
  return curve.at(n - 1).at(1)
}

// 绘制一个面板（含四边向内刻度与图例）
#let panel(box, curves) = {
  let (yt, yb) = box
  let Y(v) = yb - v * (yb - yt)
  draw.rect(P(x0, yt), P(x1, yb), stroke: 1.1pt + black)
  // 刻度：x 每 0.1，y 每 0.2
  for k in range(0, 11) {
    let xx = X(k / 10)
    draw.line(P(xx, yb), P(xx, yb - 12), stroke: 0.8pt + black)
    draw.line(P(xx, yt), P(xx, yt + 12), stroke: 0.8pt + black)
    let labs = ("0", "0.1", "0.2", "0.3", "0.4", "0.5", "0.6", "0.7", "0.8", "0.9", "1")
    draw.content(P(xx, yb + 30), text(size: 7.5pt)[#labs.at(k)])
  }
  for k in range(0, 6) {
    let v = k * 0.2
    let yy = Y(v)
    draw.line(P(x0, yy), P(x0 + 12, yy), stroke: 0.8pt + black)
    draw.line(P(x1, yy), P(x1 - 12, yy), stroke: 0.8pt + black)
    draw.content(P(x0 - 34, yy - 9), text(size: 7.5pt)[#if k == 0 [0] else if k == 5 [1] else [#calc.round(v, digits: 1)]])
  }
  // 曲线
  for (i, curve) in curves.enumerate() {
    let pts = ()
    for k in range(0, 201) {
      let p = k / 200
      pts.push(P(X(p), Y(interp(curve, p))))
    }
    draw.line(..pts, stroke: (paint: black, thickness: 1.5pt, dash: dashes.at(i)))
  }
  // 图例框（左上角）
  let lx = 170
  let ly = yt + 42
  draw.rect(P(lx, ly), P(lx + 272, ly + 176), fill: white, stroke: 1.0pt + black)
  for i in range(4) {
    let yy = ly + 28 + i * 40
    draw.line(P(lx + 22, yy), P(lx + 120, yy), stroke: (paint: black, thickness: 1.5pt, dash: dashes.at(i)))
    draw.content(P(lx + 155, yy - 9), text(size: 8pt, style: "italic")[#("L=" + str(i + 1))])
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  panel(top, pi-curves)
  panel(bot, p-curves)
  // 轴标题
  draw.content(P(712, top.at(1) + 75), text(size: 10pt, style: "italic")[p])
  draw.content(P(712, bot.at(1) + 75), text(size: 10pt, style: "italic")[p])
  draw.content(P(45, 240), text(size: 10pt, rotate(-90deg, reflow: true)[Π(p, L)]))
  draw.content(P(45, 820), text(size: 10pt, rotate(-90deg, reflow: true)[P(p, L)]))
})
