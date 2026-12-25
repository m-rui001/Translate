// =====================================================================
// 图 9.5 —— 常见离散概率分布的形状（均匀、几何、二项、泊松，四面板竖排）
// 原图：figures/9.5.png（760×1587 px）
// 黑色“+”为各参数组合的概率质量；图右侧为颜色图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 8.0
#let u = W / 760
#set page(width: W*1cm, height: 1620 * u * 1cm, margin: 0pt)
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
#let plus(x, y, col, s: 9) = {
  draw.line(P(x - s, y), P(x + s, y), stroke: 1.5pt + col)
  draw.line(P(x, y - s), P(x, y + s), stroke: 1.5pt + col)
}
#let legend(x, y, col, lines) = {
  draw.rect(P(x, y), P(x + 22, y + 22), fill: col, stroke: 1.4pt + K)
  for (i, t) in lines.enumerate() {
    draw.content(P(x + 30, y + 11 + i * 28), text(size: 8.5pt)[#t], anchor: "west")
  }
}
#let axis(x0, x1, y, ticks: (0, 2, 4, 6, 8, 10)) = {
  draw.line(P(x0, y), P(x1, y), stroke: 1.3pt + K)
  for t in ticks {
    let x = x0 + (x1 - x0) * t / 10
    draw.line(P(x, y), P(x, y + 8), stroke: 1.2pt + K)
    draw.content(P(x, y + 26), [#t], anchor: "center")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(760, 1620), fill: white, stroke: none)
  // ---------- 面板 1：离散均匀（取值 1–4，高度相同） ----------
  draw.line(P(58, 318), P(708, 318), stroke: 1.3pt + K)
  for t in range(0, 6) {
    let x = 58 + (708 - 58) * t / 5
    draw.line(P(x, 318), P(x, 326), stroke: 1.2pt + K)
    draw.content(P(x, 344), [#t], anchor: "center")
  }
  for t in range(1, 5) {
    let x = 58 + (708 - 58) * t / 5
    draw.line(P(x, 24), P(x, 316), stroke: 2.0pt + RD)
  }
  draw.line(P(60, 314), P(70, 314), stroke: 2pt + RD)
  draw.line(P(696, 314), P(706, 314), stroke: 2pt + RD)

  // ---------- 面板 2：几何分布 prob=0.2/0.4/0.6 ----------
  axis(30, 708, 750)
  for (k, p) in (0.2, 0.4, 0.6).enumerate() {
    for i in range(0, 11) {
      let pr = p * calc.pow(1 - p, i)
      let x = 30 + (708 - 30) * i / 10
      let y = 745 - 350 * pr / 0.62
      plus(x, y, cols.at(k))
    }
    legend(545, 445 + k * 46, cols.at(k), ([prob=#p],))
  }

  // ---------- 面板 3：二项分布 ----------
  axis(30, 708, 1168)
  for (k, (n, p)) in ((10, 0.2), (10, 0.4), (25, 0.2)).enumerate() {
    for i in range(0, 11) {
      if i <= n {
        let pr = calc.exp(lfact(n) - lfact(i) - lfact(n - i) + i * calc.ln(p) + (n - i) * calc.ln(1 - p))
        let x = 30 + (708 - 30) * i / 10
        let y = 1163 - 330 * pr / 0.32
        plus(x, y, cols.at(k))
      }
    }
    legend(545, 842 + k * 80, cols.at(k), ([size=#n], [prob=#p]))
  }

  // ---------- 面板 4：泊松分布 ----------
  axis(30, 708, 1566)
  for (k, lam) in (2.0, 4.0, 7.0).enumerate() {
    for i in range(0, 11) {
      let pr = calc.exp(-lam + i * calc.ln(lam) - lfact(i))
      let x = 30 + (708 - 30) * i / 10
      let y = 1561 - 330 * pr / 0.30
      plus(x, y, cols.at(k))
    }
    legend(545, 1240 + k * 46, cols.at(k), ([λ=#lam],))
  }
})
