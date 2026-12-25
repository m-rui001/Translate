// 图 13.6  显著性过滤器：全部 100 个样本（左）与 P < 0.05 的样本（右）的均值-标准差散点
#set page(width: 15cm, height: 7.77cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let PXW = 1409
#let PXH = 730
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

// 确定性伪随机数（模拟原图中 100 个样本与筛出的 35 个样本）
#let rnd(i, s) = calc.abs(calc.rem(calc.sin(i * 12.9898 + s * 78.233) * 43758.5453, 1))

#let panel(x0, title, n, ylo, yhi, xhi, seed) = {
  let sx(v) = x0 + 172 * v
  let sy(v) = 578 - 191.2 * v
  // 边框（仅左、下轴）
  draw.line(P(x0, 100), P(x0, 578), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(x0, 578), P(x0 + 523, 578), stroke: (paint: black, thickness: 0.9pt))
  // y 轴刻度
  for i in range(0, 11) {
    let v = i / 4
    let y = sy(v)
    let major = calc.even(i)
    draw.line(P(x0 - (if major { 11 } else { 6 }), y), P(x0, y), stroke: (paint: black, thickness: if major { 0.8pt } else { 0.55pt }))
    if major {
      let lab = if i == 0 { "0" } else if i == 10 { "2.5" } else { str(i / 4) }
      draw.content(P(x0 - 22, y), anchor: "east", text(size: fs(34))[#lab])
    }
  }
  // x 轴刻度
  for i in range(0, 6) {
    let v = i / 2
    let x = sx(v)
    draw.line(P(x, 578), P(x, 588), stroke: (paint: black, thickness: 0.8pt))
    let lab = if i == 0 { "0.0" } else { str(i / 2) + if calc.odd(i) { "5" } else { "" } }
    let lab2 = if i == 0 { "0.0" } else if calc.even(i) { str(i / 2) + ".0" } else { str(i / 2) + ".5" }
    draw.content(P(x, 612), text(size: fs(34))[#lab2])
  }
  // 真实参数参考线（x=1、y=1）
  draw.line(P(sx(1), 100), P(sx(1), 578), stroke: (paint: black, thickness: 1.0pt))
  draw.line(P(x0, sy(1)), P(x0 + 523, sy(1)), stroke: (paint: black, thickness: 1.0pt))
  // 散点（半透明灰）
  for i in range(n) {
    let r1 = rnd(i, seed)
    let r2 = rnd(i, seed + 5)
    let xv = 0.32 + xhi * r1
    let yv = ylo + (yhi - ylo) * r2
    draw.circle(P(sx(xv), sy(yv)), radius: 10 * u,
      fill: rgb(120, 120, 120).transparentize(32%),
      stroke: (paint: rgb(70, 70, 70), thickness: 0.5pt))
  }
  // 标题与轴标题
  draw.content(P(x0 + 250, 42), text(size: fs(36))[#title])
  draw.content(P(x0 + 250, 660), text(size: fs(36))[标准差 #emph[s]])
}

// 旋转的纵轴标题
#let ylab = text(size: fs(36), rotate(-90deg, reflow: true)[样本均值 #emph[x̄]])

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)
  panel(137, "全部样本", 100, 0.12, 2.10, 1.38, 1)
  panel(853, "P < 0.05 的样本", 35, 0.40, 1.75, 1.22, 21)
  content(P(48, 340), ylab)
  content(P(760, 340), ylab)
})
