// 图 14.4：例 14.20 的电视屏幕（左，粉色圆角矩形）与例 14.21 的椭圆体（右）的局部渲染截条。
// 原图为两幅 3D 渲染图的横向窄条裁切，此处按原图逐点量取轮廓做矢量近似重绘。
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：与原图 (924, 174) 同比例
#let W = 15.0
#let H = 15.0 * 174 / 924
#let u = W / 924
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#context canvas({
  // 白色满幅底板，固定包围盒
  draw.rect(P(0, 0), P(924, 174), fill: white, stroke: none)

  // 左侧电视屏幕：可见右边缘与右下圆角（圆心 (72,49)，半径 75px）
  // 路径顺序：左上 → 右上直线段 → 右下 90° 圆弧 → 底边 → 左边闭合
  let pink = (P(0, 0), P(147, 0), P(147, 49))
  for i in range(1, 31) {
    let a = 90deg * i / 30
    pink.push(P(72 + 75 * calc.cos(a), 49 + 75 * calc.sin(a)))
  }
  pink.push(P(0, 124))
  draw.line(close: true, ..pink,
    fill: rgb("#e580ff"), stroke: (paint: rgb("#9900bb"), thickness: 1.6pt))

  // 右侧绿色多面体：顶部被裁切，可见四顶点与内部棱线
  // A 左上、B 右上、C 右尖点、D 左下尖点；P 为棱线上端
  let A = P(354, 0)
  let Pb = P(454, 0)
  let B = P(565, 0)
  let C = P(602, 88)
  let D = P(319, 146)
  // 左侧暗面
  draw.line(close: true, ..(A, Pb, D), fill: rgb("#046806"), stroke: none)
  // 右侧亮面
  draw.line(close: true, ..(Pb, B, C, D), fill: rgb("#0a8a08"), stroke: none)
  // 右上边缘窄亮带
  draw.line(close: true, ..(B, P(586, 30), C), fill: rgb("#129e0e"), stroke: none)
  // 内部棱线与外轮廓
  draw.line(Pb, D, stroke: (paint: rgb("#025202"), thickness: 0.8pt))
  draw.line(close: true, ..(A, B, C, D), stroke: (paint: rgb("#025502"), thickness: 1.1pt))
})
