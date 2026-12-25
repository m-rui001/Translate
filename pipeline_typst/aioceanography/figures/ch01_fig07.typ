// =====================================================================
// 图 ch01_fig07 —— 含多个隐藏层的深度神经网络
// 原图 924×424：输入层 3 节点、4 个隐藏层各 4 节点、输出层 3 节点，逐层全连接
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 424
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 各层 x 坐标与节点 y 坐标
#let xs = (124, 258, 388, 518, 648, 782)
// 输入/输出 3 节点行（y），隐藏层 4 节点行
#let y3 = (74, 154, 234)
#let y4 = (30, 104, 178, 252)
#let cols = ()
#let r = 20

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 节点坐标表
  let layer-ys = (y3, y4, y4, y4, y4, y3)
  // 逐层全连接
  for li in range(5) {
    for ya in layer-ys.at(li) {
      for yb in layer-ys.at(li + 1) {
        ln(((xs.at(li) + r, ya), (xs.at(li + 1) - r, yb)), stroke: 0.65pt)
      }
    }
  }
  // 画节点：输入蓝、隐藏灰、输出黄
  for li in range(6) {
    let fillc = if li == 0 { rgb("#a8d8ea") } else if li == 5 { rgb("#ffe699") } else { rgb("#d9d9d9") }
    for y in layer-ys.at(li) { circ(xs.at(li), y, r, fill: fillc, stroke: none) }
  }
  // 输入标签与箭头
  let xl = ($x_m^((1))$, $x_m^((2))$, $x_m^((3))$)
  for i in range(3) {
    arr((44, y3.at(i)), (xs.at(0) - r - 5, y3.at(i)), stroke: 0.75pt, scale: 0.55)
    txt(8, y3.at(i), xl.at(i), size: 10pt, anchor: "west")
  }
  // 输出标签与箭头
  let yl = ($y_m^((1))$, $y_m^((2))$, $y_m^((3))$)
  for i in range(3) {
    arr((xs.at(5) + r + 5, y3.at(i)), (858, y3.at(i)), stroke: 0.75pt, scale: 0.55)
    txt(868, y3.at(i), yl.at(i), size: 10pt, anchor: "west")
  }
  // 底部层名
  let names = ("输入层", "隐藏层", "隐藏层", "隐藏层", "隐藏层", "输出层")
  for li in range(6) {
    arr((xs.at(li), 298), (xs.at(li), 338), stroke: 0.75pt, scale: 0.55)
    txt(xs.at(li), 366, names.at(li), size: 10.5pt, weight: "bold")
  }
})
