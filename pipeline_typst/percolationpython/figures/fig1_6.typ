// 图 1.6：有限尺寸下跨越概率 Π(p,L)（上）与 P(p,L)（下）随占据概率 p 的变化
// 原图 1309×831 px；三条曲线对应 L = 50、100、200，曲线在 p_c ≈ 0.5927 处陡升。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1309
#let H = 831
#let w-cm = 14
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

// 绘图区域与原图一致：x ∈ [0.4, 1.0]，上下面板 y ∈ [0, 1]
#let x0 = 103
#let x1 = 1293
#let X(p) = x0 + (p - 0.4) / 0.6 * (x1 - x0)
// 上下面板的像素边框
#let panels = ((14, 345), (410, 740))

// 有限尺寸标度：用中心在 p_c 的 logistic 近似陡升；下半面板在 p > p_c 后接上幂律尾
#let pc = 0.5927
#let sig(p, w) = 1 / (1 + calc.exp(-(p - pc) / w))
#let Ls = ((50, 0.022, 0.011), (100, 0.013, 0.006), (200, 0.008, 0.0035))
#let cols = (rgb("#1f77b4"), rgb("#ff7f0e"), rgb("#2ca02c"))

// 坐标轴：四边刻度朝内、只标 0、0.2…1
#let frame(top) = {
  let (yt, yb) = top
  draw.rect(P(x0, yt), P(x1, yb), stroke: 1.1pt + black)
  for k in range(0, 21) {
    let p = 0.4 + k * 0.03
    let len = if calc.rem(k, 2) == 0 { 11 } else { 5 }
    draw.line(P(X(p), yb), P(X(p), yb - len), stroke: 0.8pt + black)
    draw.line(P(X(p), yt), P(X(p), yt + len), stroke: 0.8pt + black)
  }
  for k in range(0, 6) {
    let v = k * 0.2
    let yy = yb - v * (yb - yt)
    draw.line(P(x0, yy), P(x0 + 11, yy), stroke: 0.8pt + black)
    draw.line(P(x1, yy), P(x1 - 11, yy), stroke: 0.8pt + black)
    draw.content(P(x0 - 22, yy - 9), text(size: 6.6pt)[#if k == 0 [0] else if k == 5 [1] else [#calc.round(v, digits: 1)]])
  }
  for k in range(0, 7) {
    let p = 0.4 + k * 0.1
    let lab = if k == 0 [0.4] else if k == 6 [1.0] else [#calc.round(p, digits: 1)]
    draw.content(P(X(p), yb + 30), text(size: 6.6pt)[#lab])
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for (yt, yb) in panels {
    frame((yt, yb))
  }
  // 横轴标签 p（上下面板各一个）
  draw.content(P(720, 397), text(size: 9pt, style: "italic")[p])
  draw.content(P(720, 792), text(size: 9pt, style: "italic")[p])
  // 纵轴标签（旋转，自下而上）
  draw.content(P(44, 240), text(size: 9pt, rotate(-90deg, reflow: true)[Π(p, L)]))
  draw.content(P(44, 640), text(size: 9pt, rotate(-90deg, reflow: true)[P(p, L)]))

  // 上面板：Π(p,L)
  let (yt, yb) = panels.at(0)
  let Yt(v) = yb - v * (yb - yt)
  for (i, (L, w, _)) in Ls.enumerate() {
    let pts = ()
    for k in range(0, 121) {
      let p = 0.4 + k * 0.005
      pts.push(P(X(p), Yt(sig(p, w))))
    }
    draw.line(..pts, stroke: 1.4pt + cols.at(i))
  }
  // 下面板：P(p,L)
  let (yt2, yb2) = panels.at(1)
  let Yb(v) = yb2 - v * (yb2 - yt2)
  for (i, (L, _, w2)) in Ls.enumerate() {
    let pts = ()
    for k in range(0, 121) {
      let p = 0.4 + k * 0.005
      let v = sig(p, w2) * calc.pow(p, 1.15)
      pts.push(P(X(p), Yb(v)))
    }
    draw.line(..pts, stroke: 1.4pt + cols.at(i))
  }
})
