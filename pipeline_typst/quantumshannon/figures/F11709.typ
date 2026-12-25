// F11709：参考系保持下的压缩–解压缩编码线路：R 直通、A^n → U_m → Compress → U^N → Decompress → 测量 → U_m* 
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 737 / 1873, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1873
#let H = 737
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let purple = rgb("#92278f")
#let gray = rgb("#8a8a8a")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 30, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1, sw: 5.5) = {
  draw.rect(P(x0 + 8, y0 + 8), P(x1 + 8, y1 + 8), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(sw)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左侧文字
  T(120, 22, "参考", sz: 30, fnt: "Arial")
  T(105, 310, "Alice", sz: 30, fnt: "Arial")
  T(90, 690, "Bob", sz: 30, fnt: "Arial")
  T(55, 502, [$|phi angle_(A^n B^n R^n)$], sz: 32)

  // 虚线分界：y=195 全宽、y=336 右半、y=518 全宽、x=1005 竖线
  draw.line(P(0, 195), P(W, 195), stroke: (paint: gray, thickness: L(5), dash: "dashed"))
  draw.line(P(1005, 336), P(W, 336), stroke: (paint: gray, thickness: L(5), dash: "dashed"))
  draw.line(P(0, 518), P(W, 518), stroke: (paint: gray, thickness: L(5), dash: "dashed"))
  draw.line(P(1005, 336), P(1005, 518), stroke: (paint: gray, thickness: L(5), dash: "dashed"))

  // 紫色 R 参考线（上支）与 E^n 线
  draw.line(
    P(168, 193), P(266, 92), P(1645, 92), P(1873, 300),
    stroke: (paint: purple, thickness: L(6.5)), join: "round",
  )
  T(292, 62, [$R_1$], sz: 32)

  // 红色 A1 线
  draw.line(P(168, 193), P(266, 298), P(1840, 298), stroke: (paint: red, thickness: L(6.5)), join: "round")
  T(320, 268, [$A_1$], sz: 32)

  // 红色 A^n → U_m
  draw.line(P(168, 517), P(266, 415), P(366, 415), stroke: (paint: red, thickness: L(6.5)), join: "round")
  T(315, 388, [$A^n$], sz: 30)

  // 蓝色 B^n 线
  draw.line(P(168, 517), P(266, 622), P(1174, 622), stroke: (paint: blue, thickness: L(6.5)), join: "round")
  T(310, 592, [$B^n$], sz: 30)

  // U_m 与 Compress / U^N 箱
  Box(366, 376, 444, 458)
  T(405, 417, [$U_m$], sz: 28)
  // A1 上的控制点与竖线
  draw.circle(P(416, 298), radius: L(13), fill: ink, stroke: none)
  draw.line(P(416, 298), P(416, 376), stroke: (paint: ink, thickness: L(5)))

  draw.line(P(444, 415), P(548, 415), stroke: (paint: red, thickness: L(6.5)))
  Box(548, 354, 888, 481)
  T(718, 418, [$U_(A^n -> B'^n E^n)^cal(N)$], sz: 34)

  // U^N 输出：红 → 紫 E^n，以及红 → 蓝 B'^n
  draw.line(P(888, 383), P(1010, 383), stroke: (paint: red, thickness: L(6.5)))
  draw.line(P(1010, 383), P(1543, 383), P(1680, 517), stroke: (paint: purple, thickness: L(6.5)), join: "round")
  T(1090, 358, [$E^n$], sz: 30)
  draw.line(P(888, 508), P(1005, 508), P(1052, 565), stroke: (paint: red, thickness: L(6.5)), join: "round")

  // 蓝色 B'''^n 与 B^n 进入测量箱
  draw.line(P(1052, 565), P(1174, 565), stroke: (paint: blue, thickness: L(6.5)))
  T(1140, 540, [$B'''^n$], sz: 26)
  // 测量箱
  Box(1170, 536, 1310, 647)
  let cx = 1240
  let cy = 640
  let pts = ()
  for i in range(25) {
    let ang = 180deg - i * 180deg / 24
    pts.push(P(cx + 36 * calc.cos(ang), cy - 34 * calc.sin(ang)))
  }
  draw.line(..pts, stroke: (paint: ink, thickness: L(4)))
  draw.line(P(1240, 632), P(1264, 572), P(1270, 578), close: true, fill: ink, stroke: none)

  // 测量后的蓝线：B''' 与 B^n 继续右行
  draw.line(P(1310, 565), P(1635, 565), P(1680, 517), stroke: (paint: blue, thickness: L(6.5)), join: "round")
  draw.line(P(1310, 622), P(1497, 622), stroke: (paint: blue, thickness: L(6.5)))
  Box(1493, 587, 1572, 668)
  T(1532, 627, [$U_m^*$], sz: 28)
  draw.line(P(1572, 622), P(1635, 622), P(1680, 517), stroke: (paint: blue, thickness: L(6.5)), join: "round")

  // |0⟩ 辅助比特 B1 与 CNOT、控制点
  T(1060, 692, [$|0 angle$], sz: 34)
  draw.line(P(1120, 701), P(1670, 701), stroke: (paint: blue, thickness: L(6.5)))
  T(1188, 676, [$B_1$], sz: 30)
  // ⊕ 位于 x=1240
  draw.circle(P(1240, 701), radius: L(14), fill: white, stroke: (paint: ink, thickness: L(4)))
  draw.line(P(1224, 701), P(1256, 701), stroke: (paint: ink, thickness: L(4)))
  draw.line(P(1240, 685), P(1240, 717), stroke: (paint: ink, thickness: L(4)))
  draw.line(P(1240, 647), P(1240, 687), stroke: (paint: ink, thickness: L(4.5)))
  // U_m* 控制点
  draw.circle(P(1532, 701), radius: L(13), fill: ink, stroke: none)
  draw.line(P(1532, 668), P(1532, 701), stroke: (paint: ink, thickness: L(4.5)))

  // B1 右端斜上汇入右侧顶点
  draw.line(P(1670, 701), P(1873, 300), stroke: (paint: blue, thickness: L(6.5)), join: "round")
})
