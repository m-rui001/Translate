// =====================================================================
// 图 9.6 —— 常见离散分布的经验累积分布函数（四面板竖排）
// 原图：figures/9.6.png（760×1450 px）
// 从上到下：均匀（1–5）、几何、二项、泊松；彩色阶梯与右侧图例对应。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 8.0
#let u = W / 760
#set page(width: W*1cm, height: 1450 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#d01818")
#let GR = rgb("#18c018")
#let BL = rgb("#1820e0")
#let cols = (RD, GR, BL)
#let lfact(n) = {
  let s = 0.0
  for i in range(1, n + 1) { s += calc.ln(i) }
  s
}
#let legend(x, y, col, lines) = {
  draw.rect(P(x, y), P(x + 22, y + 22), fill: col, stroke: 1.4pt + K)
  for (i, t) in lines.enumerate() {
    draw.content(P(x + 30, y + 11 + i * 28), text(size: 8.5pt)[#t], anchor: "west")
  }
}
#let marks(pts, x0, x1, yb, yt, maxx, col) = {
  let X(v) = x0 + v / maxx * (x1 - x0)
  let Y(v) = yb - v * (yb - yt)
  for (x, f) in pts {
    let px = X(x)
    let py = Y(f)
    draw.line(P(px - 7, py), P(px + 7, py), stroke: 1.8pt + col)
    draw.line(P(px, py - 7), P(px, py + 7), stroke: 1.8pt + col)
  }
}
#let cdf(pts, x0, x1, yb, yt, maxx, col) = {
  let X(v) = x0 + v / maxx * (x1 - x0)
  let Y(v) = yb - v * (yb - yt)
  let prev = 0.0
  for (x, f) in pts {
    draw.line(P(X(x), Y(prev)), P(X(x), Y(f)), stroke: 1.8pt + col)
    let xe = calc.min(x + 1, maxx)
    if xe > x { draw.line(P(X(x), Y(f)), P(X(xe), Y(f)), stroke: 1.8pt + col) }
    prev = f
  }
}

#context canvas({
  draw.rect(P(0, 0), P(760, 1450), fill: white, stroke: none)
  // ---------- 面板 1：离散均匀 CDF ----------
  let x0 = 62; let x1 = 520
  let bands = ((30, 300, 0, 5), (380, 635, 0, 10), (710, 965, 0, 10), (1050, 1310, 0, 10))
  for (bi, (yt, yb, mn, mx)) in bands.enumerate() {
    let X(v) = x0 + v / mx * (x1 - x0)
    let Y(v) = yb - v * (yb - yt)
    draw.line(P(x0, yt), P(x0, yb), stroke: 1.1pt + K)
    draw.line(P(x0, yb), P(x1, yb), stroke: 1.1pt + K)
    let xt = if bi == 0 { (0, 1, 2, 3, 4, 5) } else { (0, 2, 4, 6, 8, 10) }
    for v in xt {
      draw.line(P(X(v), yb), P(X(v), yb + 7), stroke: 1pt + K)
      draw.content(P(X(v), yb + 26), text(size: 9.5pt)[#v], anchor: "center")
    }
    for (i, lab) in ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0").enumerate() {
      let yv = i * 0.2
      draw.line(P(x0 - 7, Y(yv)), P(x0, Y(yv)), stroke: 1pt + K)
      draw.content(P(x0 - 12, Y(yv)), text(size: 9.5pt)[#lab], anchor: "east")
    }
    if bi == 0 {
      let unif = ()
      for k in range(0, 6) { unif.push((k, k / 5)) }
      cdf(unif, x0, x1, yb, yt, mx, RD)
    }
  }
  // 面板 2：几何 CDF
  let (gyt, gyb, _, gmx) = bands.at(1)
  for (k, p) in (0.2, 0.4, 0.6).enumerate() {
    let data = ()
    for i in range(0, 11) { data.push((i, 1 - calc.pow(1 - p, i + 1))) }
    marks(data, x0, x1, gyb, gyt, gmx, cols.at(k))
    legend(548, 430 + k * 44, cols.at(k), ([prob=#p],))
  }
  // 面板 3：二项 CDF
  let (byt, byb, _, bmx) = bands.at(2)
  for (k, (n, p)) in ((10, 0.2), (10, 0.4), (25, 0.2)).enumerate() {
    let data = ()
    let acc = 0.0
    for i in range(0, 11) {
      if i <= n {
        acc += calc.exp(lfact(n) - lfact(i) - lfact(n - i) + i * calc.ln(p) + (n - i) * calc.ln(1 - p))
      }
      data.push((i, calc.min(1.0, acc)))
    }
    marks(data, x0, x1, byb, byt, bmx, cols.at(k))
    legend(548, 770 + k * 74, cols.at(k), ([size=#n], [prob=#p]))
  }
  // 面板 4：泊松 CDF
  let (pyt, pyb, _, pmx) = bands.at(3)
  for (k, lam) in (2.0, 4.0, 7.0).enumerate() {
    let data = ()
    let acc = 0.0
    for i in range(0, 11) {
      acc += calc.exp(-lam + i * calc.ln(lam) - lfact(i))
      data.push((i, calc.min(1.0, acc)))
    }
    marks(data, x0, x1, pyb, pyt, pmx, cols.at(k))
    legend(548, 1090 + k * 44, cols.at(k), ([λ=#lam],))
  }
})
