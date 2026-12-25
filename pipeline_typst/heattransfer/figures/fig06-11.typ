// 图 6.11 三次多项式近似与精确 Blasius 速度剖面的比较
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 9.0cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1445
#let ph = 1062
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 绘图框：x = y/δ ∈ [0,1.1]，y = u/u∞ ∈ [0,1]
  let x0 = 165.0
  let x1 = 1290.0
  let yt = 55.0
  let yb = 885.0
  let X(v) = x0 + (x1 - x0) * v / 1.1
  let Y(v) = yb - (yb - yt) * v
  // 左轴、底轴、顶轴
  draw.line(P(x0, yb), P(x0, yt), stroke: 3.4pt)
  draw.line(P(x0, yb), P(x1 + 10, yb), stroke: 3.4pt)
  draw.line(P(x0, yt), P(x1 + 10, yt), stroke: 3.4pt)
  // 刻度：x 每 0.05；0, 0.5, 1.0 标数字
  for k in range(0, 23) {
    let v = k * 0.05
    let x = X(v)
    draw.line(P(x, yb), P(x, yb - 34), stroke: 1.6pt)
    draw.line(P(x, yt), P(x, yt + 34), stroke: 1.6pt)
  }
  L(X(0) - 8, yb + 45, [0], size: 14pt)
  L(X(0.5), yb + 45, [0.5], size: 14pt)
  L(X(1.0), yb + 45, [1.0], size: 14pt)
  // y 轴刻度：0, 0.5, 1.0，次刻度 0.1
  for k in range(0, 11) {
    let v = k * 0.1
    let y = Y(v)
    draw.line(P(x0, y), P(x0 + 34, y), stroke: 1.6pt)
  }
  L(x0 - 38, Y(1.0) - 2, [1.0], size: 14pt)
  L(x0 - 38, Y(0.5), [0.5], size: 14pt)
  L(x0 - 25, Y(0) + 8, [0], size: 14pt)
  // 轴标题
  L(48, (yt + yb) / 2, [无量纲速度 $u \/ u_infinity$], size: 15pt, rot: -90deg)
  L((x0 + x1) / 2, yb + 135, [无量纲竖向位置 $y \/ delta(x)$], size: 15pt)
  // 精确 Blasius 曲线：以 y/δ 为自变量（δ 对应 η≈4.92），由表值映射
  let tab = ((0, 0.0), (0.5, 0.1659), (1.0, 0.3298), (1.5, 0.4868), (2.0, 0.6298), (2.5, 0.7513), (3.0, 0.8460), (3.5, 0.9130), (4.0, 0.9555), (4.5, 0.9795), (5.0, 0.9915), (5.5, 0.9969), (6.0, 0.9990))
  let exact(y_ratio) = {
    // y/δ = η/4.92
    let e = y_ratio * 4.92
    let v = 0.999
    for i in range(0, tab.len() - 1) {
      let a = tab.at(i)
      let b = tab.at(i + 1)
      if e >= a.at(0) and e <= b.at(0) {
        let t = (e - a.at(0)) / (b.at(0) - a.at(0))
        v = a.at(1) + (b.at(1) - a.at(1)) * t
      }
    }
    v
  }
  let pe = ()
  for i in range(0, 111) {
    let s = 1.1 * i / 110.0
    pe = pe + (P(X(s), Y(exact(s))),)
  }
  draw.line(..pe, stroke: 2.4pt)
  // 三次多项式近似：u/u∞ = 3/2 (y/δ) − 1/2 (y/δ)³（y/δ ≤ 1，之后为 1）
  let pa = ()
  for i in range(0, 111) {
    let s = 1.1 * i / 110.0
    let v = if s <= 1.0 { 1.5 * s - 0.5 * s * s * s } else { 1.0 }
    pa = pa + (P(X(s), Y(v)),)
  }
  draw.line(..pa, stroke: 2.4pt)
  // 标注引线
  // Blasius 函数
  draw.line(P(X(0.48), Y(0.66)), P(650, 385), P(760, 385), stroke: 1.8pt)
  arrow((650, 385), (X(0.42), Y(0.60)), stroke: 1.8pt)
  L(940, 380, $u \/ u_infinity = "Blasius 函数"$, size: 16pt)
  // 近似解
  draw.line(P(X(0.38), Y(0.44)), P(640, 625), P(680, 625), stroke: 1.8pt)
  arrow((640, 625), (X(0.34), Y(0.39)), stroke: 1.8pt)
  L(985, 610, $u \/ u_infinity = 3/2 dot y / delta - 1/2 (y / delta)^3$, size: 16pt)
  L(1295, 590, [近似], size: 15pt, anchor: "start")
  L(1295, 645, [溶液], size: 15pt, anchor: "start")
})
