// =====================================================================
// 图 8.27 —— 会话数量随处理器速度与内存容量的等高线图
// 原图：figures/8.27.png（766×750 px）
// 横轴：处理器速度（GHz，0.1–4，对数刻度）；纵轴：内存（MB，63–4095）。
// 等高线标注 6–11，颜色由蓝到绿到红再到蓝（近似原图彩虹色阶）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 766
#set page(width: W*1cm, height: 750 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")

#let contour(xs, ys, col, lab) = {
  let pts = ()
  for i in range(xs.len()) { pts.push(P(xs.at(i), ys.at(i))) }
  for i in range(pts.len() - 1) {
    draw.line(pts.at(i), pts.at(i + 1), stroke: 1.6pt + col)
  }
  let k = int(pts.len() / 2)
  draw.rect(P(xs.at(k) - 12, ys.at(k) - 9), P(xs.at(k) + 12, ys.at(k) + 9), fill: white, stroke: none)
  draw.content(P(xs.at(k), ys.at(k)), text(size: 8pt)[#lab], anchor: "center")
}

#let mk(n, amp, phase, cx, cy, rx, ry) = {
  let xs = (); let ys = ()
  for i in range(n) {
    let t = 6.283185 * i / (n - 1)
    xs.push(cx + rx * calc.cos(t) * (1 + 0.12 * calc.sin(3 * t + phase)))
    ys.push(cy + ry * calc.sin(t) * (1 + 0.1 * calc.cos(2 * t + phase)))
  }
  (xs, ys)
}

#context canvas({
  draw.rect(P(0, 0), P(766, 750), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (100, 40, 720, 670)
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.2pt + K)
  for (i, t) in ("0.1", "0.3", "0.7", "2", "4").enumerate() {
    let x = x0 + (i + 0.5) * (x1 - x0) / 5
    draw.line(P(x, y1), P(x, y1 + 7), stroke: 1pt + K)
    draw.content(P(x, y1 + 26), [#t], anchor: "center")
  }
  for (i, t) in ("63", "127", "255", "511", "1023", "2047", "4095").enumerate() {
    let y = y1 - (i + 0.5) * (y1 - y0) / 7
    draw.line(P(x0 - 7, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 12, y), [#t], anchor: "east")
  }
  let cols = (rgb("#3B4CC0"), rgb("#3AA5E8"), rgb("#3CC46A"), rgb("#B8D43C"), rgb("#F2B830"), rgb("#E8603C"), rgb("#C03060"), rgb("#6040B0"), rgb("#3070D0"))
  for k in range(9) {
    let (xs, ys) = mk(60, 1, k * 0.7, 300 + 18 * k, 380 - 12 * k, 320 - 34 * k, 290 - 30 * k)
    let cx = xs.at(30); let cy = ys.at(30)
    contour(xs, ys, cols.at(k), str(11 - k))
  }
  draw.content(P(410, 725), [处理器速度（GHz）], anchor: "center")
  draw.content(P(40, 355), text(rotate(-90deg, reflow: true)[内存大小（MB）]), anchor: "center")
})
