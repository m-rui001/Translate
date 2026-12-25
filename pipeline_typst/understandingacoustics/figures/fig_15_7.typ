// 图 15.7：四个不同振幅的波剖面（蓝/橙/黄/紫），两端过零点、中段出现波谷与波峰
#set page(width: 14cm, height: 11.09cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 776
#let H = 615
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let cols = (rgb("#4a90c2"), rgb("#e08a5a"), rgb("#e3c45c"), rgb("#9a72a8"))

// 归一化剖面形状：0 → -1（x=250）→ +1（x=560）→ 0（x=770）
#let g(x) = if x <= 250 {
  -calc.sin(calc.pi / 2 * x / 250)
} else if x <= 560 {
  -calc.cos(calc.pi * (x - 250) / 310)
} else if x <= 770 {
  calc.cos(calc.pi / 2 * (x - 560) / 210)
} else {
  0
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 四条曲线
  let amps = (295, 245, 205, 150)
  for (i, A) in amps.enumerate() {
    let pts = range(0, 771).map(x => P(x, 300 + A * g(x)))
    draw.line(..pts, stroke: 1.8pt + cols.at(i))
  }
})
