// F00103：输入典型集与条件典型集（各以 2^{nH(Y|X)} 条、总计 2^{nH(Y)}）的关系示意
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 948 / 2345, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 2345
#let H = 948
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let shd = rgb("#c8c8c8")

#let T(x, y, body, sz: 24, fnt: "Times New Roman", col: ink) = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: col, body)
)
#let RBox(x0, y0, x1, y1, rad: 32, sh: 10) = {
  draw.rect(P(x0 + sh, y0 + sh), P(x1 + sh, y1 + sh), radius: L(rad), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), radius: L(rad), fill: white, stroke: (paint: ink, thickness: L(3.2)))
}
#let HArrow(x0, x1, y, w: 4, head: 38) = {
  let dir = if x1 > x0 { 1 } else { -1 }
  draw.line(P(x0, y), P(x1 - dir * head * 0.6, y), stroke: (paint: ink, thickness: L(w)))
  draw.line(
    P(x1, y), P(x1 - dir * head, y - 17), P(x1 - dir * head * 0.72, y),
    P(x1 - dir * head, y + 17), close: true, fill: ink, stroke: none,
  )
}
#let Dots(x, y, gap: 28) = {
  for k in (-1, 0, 1) { draw.circle(P(x, y + k * gap), radius: L(6), fill: ink, stroke: none) }
}
#let grayAt(t) = {
  let v = int(55 + t * (210 - 55))
  rgb(v, v, v)
}
// 从 (ax, ay) 张到 (bx, y0..y1) 的灰度渐变锥
#let Cone(ax, ay, bx, y0, y1) = {
  let cy = (y0 + y1) / 2
  let half = (y1 - y0) / 2
  let n = 28
  for i in range(n) {
    let t0 = i / n
    let t1 = (i + 1) / n
    let x0 = ax + (bx - ax) * t0
    let x1 = ax + (bx - ax) * t1
    let col = grayAt(t0 + 0.5 / n)
    draw.line(
      P(x0, ay - half * t0), P(x1, cy - half * t1), P(x1, cy + half * t1), P(x0, ay + half * t0),
      close: true, fill: col, stroke: none,
    )
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左右两个大集合框
  RBox(6, 6, 790, 908)
  RBox(914, 6, 2040, 922)

  // 标题与 X^n / Y^n
  T(398, 70, "所有", sz: 24, fnt: "Arial")
  T(398, 120, "输入序列", sz: 24, fnt: "Arial")
  T(398, 208, [$cal(X)^n$], sz: 46)
  T(1477, 70, "所有", sz: 24, fnt: "Arial")
  T(1477, 120, "输出序列", sz: 24, fnt: "Arial")
  T(1477, 208, [$cal(Y)^n$], sz: 46)

  // 左侧：输入典型集
  RBox(75, 294, 564, 893, rad: 36, sh: 0)
  T(320, 340, "输入", sz: 25, fnt: "Arial")
  T(320, 392, "典型集", sz: 25, fnt: "Arial")
  T(288, 502, [$x^n (1)$], sz: 34)
  T(302, 771, [$x^n (M)$], sz: 34)
  draw.circle(P(459, 502), radius: L(8), fill: ink, stroke: none)
  draw.circle(P(459, 771), radius: L(8), fill: ink, stroke: none)
  Dots(322, 625)

  // 右侧：输出典型集
  RBox(1045, 287, 1945, 858, rad: 40, sh: 0)
  T(1465, 336, "输出", sz: 25, fnt: "Arial")
  T(1465, 390, "典型集", sz: 25, fnt: "Arial")

  // 两个条件典型集框及其括号
  for (y0, y1, ty) in ((437, 588, 512), (700, 851, 775)) {
    RBox(1089, y0, 1464, y1, rad: 26, sh: 0)
    T(1276, ty - 28, "条件", sz: 24, fnt: "Arial")
    T(1276, ty + 28, "典型集", sz: 24, fnt: "Arial")
    draw.line(
      P(1485, y0), P(1520, y0), P(1520, y1), P(1485, y1),
      stroke: (paint: ink, thickness: L(3)),
    )
    HArrow(1632, 1526, ty)
    T(1790, ty, [$2^(n H(Y|X))$], sz: 34)
  }

  // 两条锥形渐变：由 x^n(1)、x^n(M) 指向条件典型集
  Cone(459, 502, 1089, 437, 588)
  Cone(459, 771, 1089, 700, 851)

  Dots(1276, 644)

  // 右侧总括号与 2^{nH(Y)}
  draw.line(P(1968, 290), P(1998, 290), P(1998, 870), P(1968, 870), stroke: (paint: ink, thickness: L(3)))
  HArrow(2105, 2002, 572)
  T(2240, 568, [$2^(n H(Y))$], sz: 34)
})
