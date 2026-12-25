// ============================================================
//  图：脑背侧面（FoN_OER_18-7_Dorsal-Surface-of-Brain，1281x801）
//  两大脑半球俯视图：蓝色额叶、粉色顶叶、橙色枕叶；
//  标注左/右大脑半球、中央沟、中央前回/后回与纵裂。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 801 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 单个半球（side: -1 左，1 右），中心 x 由 cx 给定
#let hemi(cx, side) = {
  // 整体外轮廓（半椭圆）
  let pts = (
    P(cx, 150), P(cx + side * 50, 165), P(cx + side * 95, 205), P(cx + side * 120, 265),
    P(cx + side * 130, 340), P(cx + side * 125, 420), P(cx + side * 105, 500),
    P(cx + side * 75, 560), P(cx + side * 40, 590), P(cx, 598),
  )
  // 额叶（上部蓝色）
  draw.line(..(P(cx, 150), P(cx + side * 50, 165), P(cx + side * 95, 205), P(cx + side * 120, 265), P(cx + side * 128, 330), P(cx, 340)), close: true, fill: rgb("#48aade"), stroke: none)
  // 顶叶（中部粉色）
  draw.line(..(P(cx, 340), P(cx + side * 128, 330), P(cx + side * 130, 360), P(cx + side * 125, 420), P(cx + side * 105, 500), P(cx + side * 75, 560), P(cx + side * 40, 580), P(cx, 585)), close: true, fill: rgb("#ec7aa3"), stroke: none)
  // 枕叶（下部边缘橙色）
  draw.line(..(P(cx, 565), P(cx + side * 40, 570), P(cx + side * 75, 552), P(cx + side * 68, 580), P(cx + side * 40, 592), P(cx, 598)), close: true, fill: rgb("#e8892e"), stroke: none)
  // 外轮廓
  draw.line(..pts, close: true, stroke: 2.4pt + black, fill: none)
  // 脑沟纹理
  for i in range(9) {
    let y = 190 + i * 42
    draw.bezier(P(cx + side * 12, y + 12), P(cx + side * 70, y), P(cx + side * 35, y + 14), P(cx + side * 95, y - 4), stroke: 1.1pt + black)
    draw.bezier(P(cx + side * 70, y), P(cx + side * 110, y + 22), P(cx + side * 86, y + 14), P(cx + side * 108, y + 20), stroke: 1.1pt + black)
  }
  // 中央沟（斜向黑线）
  draw.bezier(P(cx + side * 118, 320), P(cx + side * 70, 350), P(cx + side * 100, 330), P(cx + side * 40, 365), stroke: 2.4pt + black)
  draw.bezier(P(cx + side * 40, 365), P(cx + side * 20, 378), P(cx + side * 30, 372), P(cx + side * 12, 384), stroke: 2.4pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 801), fill: white, stroke: none)

  hemi(645, -1)
  hemi(658, 1)
  // 纵裂（中央粗黑线）
  draw.bezier(P(650, 150), P(646, 300), P(652, 220), P(648, 340), stroke: 6pt + black)
  draw.bezier(P(648, 340), P(654, 460), P(650, 400), P(652, 500), stroke: 6pt + black)
  draw.bezier(P(652, 500), P(650, 600), P(654, 550), P(650, 598), stroke: 6pt + black)

  // 顶部括号
  draw.line(P(330, 105), P(950, 105), stroke: 1.6pt + black)
  draw.line(P(330, 105), P(330, 130), stroke: 1.6pt + black)
  draw.line(P(950, 105), P(950, 130), stroke: 1.6pt + black)
  T(P(470, 55), [左大脑], size: 10pt)
  T(P(470, 85), [半球], size: 10pt)
  T(P(820, 55), [右大脑], size: 10pt)
  T(P(820, 85), [半球], size: 10pt)

  // 标签
  T(P(960, 250), [额叶], size: 10pt, anchor: "start")
  ARR(P(955, 255), P(905, 265), stroke: 0.9pt + black, scale: 0.42)
  T(P(330, 330), [中央前回], size: 10pt, anchor: "end")
  T(P(320, 360), [初级运动], size: 10pt, anchor: "end")
  T(P(320, 388), [皮层], size: 10pt, anchor: "end")
  ARR(P(335, 330), P(520, 355), stroke: 0.9pt + black, scale: 0.42)
  ARR(P(335, 370), P(505, 380), stroke: 0.9pt + black, scale: 0.42)
  T(P(960, 360), [中央沟], size: 10pt, anchor: "start")
  ARR(P(955, 365), P(890, 380), stroke: 0.9pt + black, scale: 0.42)
  T(P(280, 480), [中央后回], size: 10pt, anchor: "end")
  T(P(280, 510), [初级躯体感觉], size: 10pt, anchor: "end")
  T(P(280, 540), [皮层], size: 10pt, anchor: "end")
  ARR(P(295, 470), P(520, 430), stroke: 0.9pt + black, scale: 0.42)
  ARR(P(290, 500), P(510, 460), stroke: 0.9pt + black, scale: 0.42)
  T(P(960, 500), [顶叶], size: 10pt, anchor: "start")
  ARR(P(955, 505), P(890, 510), stroke: 0.9pt + black, scale: 0.42)
  T(P(960, 620), [枕叶], size: 10pt, anchor: "start")
  ARR(P(955, 615), P(900, 590), stroke: 0.9pt + black, scale: 0.42)
  T(P(640, 660), [纵裂], size: 10pt)
  ARR(P(640, 645), P(648, 600), stroke: 0.9pt + black, scale: 0.42)
})
