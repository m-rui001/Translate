// =====================================================================
// 图 9.18 —— Slashdot 文稿访问量密度及混合模型拟合（上 REBMIX，下 normalmixEM）
// 原图：figures/9.18.png（755×520 px）
// 横轴：发布后分钟数（对数）；纵轴：访问量密度。
// 每个面板：黑色总密度曲线 + 若干彩色正态分量（红/绿/蓝/青/紫）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 755
#set page(width: W*1cm, height: 520 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let cols = (rgb("#D04040"), rgb("#28A040"), rgb("#2860D0"), rgb("#20A0A8"), rgb("#8030A8"))

#let panel(x0, yt, w, h, title, xlabels: false) = {
  draw.line(P(x0, yt), P(x0, yt + h), stroke: 1pt + K)
  draw.line(P(x0, yt + h), P(x0 + w, yt + h), stroke: 1pt + K)
  draw.content(P(x0 + w / 2, yt - 14), text(size: 9pt)[#title], anchor: "center")
  for (i, lab) in ("0.00", "0.05", "0.10", "0.15", "0.20", "0.25", "0.30").enumerate() {
    let yy = yt + h - i / 6 * h
    draw.line(P(x0 - 6, yy), P(x0, yy), stroke: 0.9pt + K)
    draw.content(P(x0 - 10, yy), text(size: 7pt)[#lab], anchor: "east")
  }
  for v in (2, 4, 6, 8, 10) {
    let xx = x0 + (calc.ln(v) / calc.ln(10)) * w
    draw.line(P(xx, yt + h), P(xx, yt + h + 6), stroke: 0.9pt + K)
    if xlabels { draw.content(P(xx, yt + h + 20), text(size: 7.5pt)[#v], anchor: "center") }
  }
  // 彩色分量
  for k in range(5) {
    let mu = 0.2 + k * 0.15
    let sd = 0.06 + 0.02 * calc.rem(k, 2)
    let pts = ()
    for i in range(51) {
      let t = i / 50
      let v = 0.5 * calc.exp(-calc.pow((t - mu) / sd, 2) / 2)
      pts.push(P(x0 + t * w, yt + h - v * h))
    }
    for i in range(50) { draw.line(pts.at(i), pts.at(i + 1), stroke: (paint: cols.at(k), thickness: 0.9pt)) }
  }
  // 黑色总密度
  let pts = ()
  for i in range(81) {
    let t = i / 80
    let v = 0.0
    for k in range(5) {
      let mu = 0.2 + k * 0.15
      let sd = 0.06 + 0.02 * calc.rem(k, 2)
      v += 0.5 * calc.exp(-calc.pow((t - mu) / sd, 2) / 2)
    }
    pts.push(P(x0 + t * w, yt + h - calc.min(1, v * 0.75) * h))
  }
  for i in range(80) { draw.line(pts.at(i), pts.at(i + 1), stroke: 1.4pt + K) }
}

#context canvas({
  draw.rect(P(0, 0), P(755, 520), fill: white, stroke: none)
  panel(80, 40, 620, 170, "REBMIX")
  panel(80, 290, 620, 170, "normalmixEM", xlabels: true)
  draw.content(P(390, 506), [发布后分钟数（对数）], anchor: "center")
  draw.content(P(22, 140), text(rotate(-90deg, reflow: true)[密度]), anchor: "center")
  draw.content(P(22, 390), text(rotate(-90deg, reflow: true)[密度]), anchor: "center")
})
