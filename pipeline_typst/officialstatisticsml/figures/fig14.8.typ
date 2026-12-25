// 图 14.8　每次 LLM 调用的累计成本分解（For Instructions / For Text data / For Answers）
// 横轴为调用序号（约 1–200），纵轴 Costs in USD 0–0.13；三段堆叠面积/柱。
#set page(width: 15cm, height: 15cm * 735 / 1147, margin: 0pt)
#set text(font: ("Calibri", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1147
#let H = 735
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 110
  let x1 = 1120
  let y0 = 85
  let y1 = 660
  let Y(v) = y1 - v / 0.13 * (y1 - y0)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.2pt + luma(15))
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.2pt + luma(15))
  let yl = ("0.00", "0.02", "0.04", "0.06", "0.08", "0.10", "0.12", "0.14")
  for k in range(0, 8) {
    let v = k * 0.02
    draw.line(P(x0, Y(v)), P(x0 - 7, Y(v)), stroke: 1.0pt + luma(15))
    draw.content(P(x0 - 12, Y(v)), anchor: "east", text(size: 8.0pt, fill: luma(20))[#(yl.at(k))])
  }
  draw.content(P(34, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 9.4pt, fill: luma(15))[Costs in USD]))

  // 图例
  draw.rect(P(400, 38), P(445, 58), fill: luma(35), stroke: none)
  draw.content(P(452, 48), anchor: "west", text(size: 8.2pt, fill: luma(15))[For Instructions])
  draw.rect(P(600, 38), P(645, 58), fill: luma(125), stroke: none)
  draw.content(P(652, 48), anchor: "west", text(size: 8.2pt, fill: luma(15))[For Text data])
  draw.rect(P(790, 38), P(835, 58), fill: luma(30), stroke: none)
  draw.content(P(842, 48), anchor: "west", text(size: 8.2pt, fill: luma(15))[For Answers])

  // 累计成本曲线（随调用次数上升，末端约 250 次陡升至 0.13）
  let n = 240
  let X(i) = x0 + i / (n - 1) * (x1 - x0)
  let base = ()
  let textv = ()
  let ans = ()
  for i in range(n) {
    let t = i / (n - 1)
    let b = 0.004 + 0.03 * t + 0.002 * calc.sin(i * 2.1)
    let tx = 0.004 + 0.045 * t + 0.04 * calc.pow(t, 6) + 0.003 * calc.sin(i * 1.7)
    let an = 0.002 + 0.012 * t + 0.05 * calc.pow(t, 10) + 0.002 * calc.cos(i * 2.3)
    base.push(b)
    textv.push(tx)
    ans.push(an)
  }
  // 柱（细竖条）堆叠：Answers 深色，Text data 中灰，Instructions 深色
  let bw = (x1 - x0) / n
  for i in range(n) {
    let yb = base.at(i)
    let yt = yb + textv.at(i)
    let ya = yt + ans.at(i)
    draw.rect(P(X(i), Y(yb)), P(X(i) + bw * 0.85, y1), fill: luma(35), stroke: none)
    draw.rect(P(X(i), Y(yt)), P(X(i) + bw * 0.85, Y(yb)), fill: luma(120), stroke: none)
    draw.rect(P(X(i), Y(ya)), P(X(i) + bw * 0.85, Y(yt)), fill: luma(30), stroke: none)
  }
})
