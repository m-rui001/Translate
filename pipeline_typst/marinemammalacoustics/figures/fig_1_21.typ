// 图 1.21：表面声道问题的水平波数
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1022
#let H = 824
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 坐标轴：real(k) 0.39–0.43，imag(k) −1×10⁻⁴–0
  ln(P, ((89, 38), (985, 38)), thick: 0.8pt)
  ln(P, ((89, 38), (89, 735)), thick: 0.8pt)
  ln(P, ((89, 735), (985, 735)), thick: 0.8pt)
  for k in range(0, 9) {
    let x = 89 + k / 8 * 896
    let v = 0.39 + k * 0.005
    ln(P, ((x, 735), (x, 744)), thick: 0.8pt)
    tx(P, x, 764, if k == 8 { "0.43" } else { str(calc.round(v, digits: 3)) }, size: 9pt)
  }
  for k in range(0, 11) {
    let y = 38 + k / 10 * 697
    ln(P, ((89, y), (80, y)), thick: 0.8pt)
    tx(P, 74, y, if k == 0 { "0" } else { str(-k / 10) }, size: 9pt, anchor: "east")
  }
  tx(P, 540, 800, "Re(k)", size: 10pt)
  tx(P, 32, 386, "Im(k)", size: 10pt, rot: -90deg)
  tx(P, 108, 22, "×10⁻⁴", size: 9pt, anchor: "west")
  // 水平波数散点（空心蓝圈）：从 (−1, 0.3905) 上升到 (0, 0.4127)，再近水平延伸到 0.4258
  let pts = ()
  for i in range(0, 230) {
    let t = i / 229
    let re = 0.3905 + 0.0353 * calc.pow(1 - t, 2.35)
    let im = if t < 0.58 { -0.99 * calc.pow(1 - t / 0.58, 2.1) } else { 0 }
    pts = pts + ((89 + (re - 0.39) / 0.04 * 896, 38 + (-im) * 697),)
  }
  for i in rstep(0, 230, 4) {
    let q = pts.at(i)
    circ(P, q.at(0), q.at(1), 4.8, fill: white, stroke: rgb("#2a5aa0"), sw: 0.8pt)
  }
})
