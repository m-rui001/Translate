// F00102：条件典型集（Conditionally Typical Set）在输出序列集合中的示意
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 610 / 2197, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 2197
#let H = 610
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let shd = rgb("#c8c8c8")

#let T(x, y, body, sz: 24, fnt: "Times New Roman", col: ink) = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: col, body)
)
#let RBox(x0, y0, x1, y1, rad: 26, sh: 9) = {
  draw.rect(P(x0 + sh, y0 + sh), P(x1 + sh, y1 + sh), radius: L(rad), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), radius: L(rad), fill: white, stroke: (paint: ink, thickness: L(3.2)))
}
// 水平箭头：由 x0 指向 x1，箭头为实心三角
#let HArrow(x0, x1, y, w: 3.6, head: 34) = {
  let dir = if x1 > x0 { 1 } else { -1 }
  draw.line(P(x0, y), P(x1 - dir * head * 0.6, y), stroke: (paint: ink, thickness: L(w)))
  draw.line(
    P(x1, y), P(x1 - dir * head, y - 15), P(x1 - dir * head * 0.72, y),
    P(x1 - dir * head, y + 15), close: true, fill: ink, stroke: none,
  )
}
// 灰度线性插值
#let grayAt(t) = {
  let v = int(55 + t * (210 - 55))
  rgb(v, v, v)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左、右两个大集合框
  RBox(6, 6, 755, 585)
  RBox(862, 6, 1760, 585)

  // 标题与大符号
  T(380, 70, "所有", sz: 24, fnt: "Arial")
  T(380, 118, "输入序列", sz: 24, fnt: "Arial")
  T(378, 205, [$cal(X)^n$], sz: 46)
  T(1310, 70, "所有", sz: 24, fnt: "Arial")
  T(1310, 118, "输出序列", sz: 24, fnt: "Arial")
  T(1308, 205, [$cal(Y)^n$], sz: 46)

  // 左框内输入序列 x^n 及其圆点
  T(220, 400, [$x^n$], sz: 34)
  draw.circle(P(310, 418), radius: L(8), fill: ink, stroke: none)

  // 灰度渐变锥形：从 x^n 点张开到条件典型集左缘
  let ax = 310
  let bx = 896
  let cy = 418.5
  let n = 28
  for i in range(n) {
    let t0 = i / n
    let t1 = (i + 1) / n
    let x0 = ax + (bx - ax) * t0
    let x1 = ax + (bx - ax) * t1
    let h0 = 107.5 * t0
    let h1 = 107.5 * t1
    let col = grayAt(t0 + 0.5 / n)
    draw.line(
      P(x0, cy - h0), P(x1, cy - h1), P(x1, cy + h1), P(x0, cy + h0),
      close: true, fill: col, stroke: none,
    )
  }

  // 条件典型集圆角框
  RBox(896, 308, 1282, 531, rad: 24, sh: 0)
  T(1089, 398, "条件", sz: 25, fnt: "Arial")
  T(1089, 452, "典型集", sz: 25, fnt: "Arial")

  // 指向条件典型集的方括号
  draw.line(P(1290, 311), P(1325, 311), P(1325, 532), P(1290, 532), stroke: (paint: ink, thickness: L(3)))

  // 右侧：2^{nH(Y|X)} 箭头
  HArrow(1450, 1332, 434)
  T(1570, 434, [$2^(n H(Y|X))$], sz: 34)

  // 最右：全集大小尺寸线与 2^{n log|Y|}
  draw.line(P(1819, 6), P(1819, 585), stroke: (paint: ink, thickness: L(3)))
  draw.line(P(1788, 6), P(1820, 6), stroke: (paint: ink, thickness: L(3)))
  draw.line(P(1788, 585), P(1820, 585), stroke: (paint: ink, thickness: L(3)))
  HArrow(1938, 1826, 297)
  T(2070, 282, [$2^(n log abs(cal(Y)))$], sz: 34)
})
