// ============================================================
// 图 25-6：(a) 两帧可见半球的重叠区域（绿色）与差异（黄色楔形），
// 标注 "Hemi. of S_i"（蓝）与 "Hemi. of S_{i-1}"（红）；
// (b) 四维/多通道椭球体积与其 x,y,z 轴（彩色椭球近似）。
// 849×380 像素。
// ============================================================
#set page(width: 849pt, height: 380pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let ellipse(pos, radius: (1, 1), fill: none, stroke: none) = {
  let (cx, cy) = pos
  let (rx, ry) = radius
  let pts = ()
  for i in range(40) {
    let a = i * 9deg
    pts.push((cx + calc.cos(a) * rx, cy + calc.sin(a) * ry))
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}
#let greenc = rgb(120, 185, 95)
#let yellowc = rgb(250, 205, 80)
#let bluec = rgb(70, 130, 200)
#let redc = rgb(220, 70, 70)
#let semi = (r: 96, ry: 70)

// 半圆/半椭圆（通过弧线 + 直线闭合）
#let half-dome(cx, cy, r, ry, fillc) = {
  let pts = ()
  for k in range(0, 41) {
    let a = 180deg + k * 4.5deg
    pts.push(P(cx + calc.cos(a) * r, cy + calc.sin(a) * ry + 40))
  }
  draw.line(..pts, close: true, fill: fillc, stroke: 1pt + rgb(80, 80, 80))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 380), fill: white, stroke: none)

  // ---------- (a) 左：半球合成 ----------
  // 整体绿色半椭圆（两半球并集）
  let cx = 160; let cy = 170
  // 绿色主体
  let pts = ()
  for k in range(0, 41) {
    let a = 180deg + k * 4.5deg
    pts.push(P(cx + calc.cos(a) * 118, cy + calc.sin(a) * 78 + 40))
  }
  draw.line(..pts, close: true, fill: greenc, stroke: none)
  // 黄色差异楔形（右下小扇形）
  let wedge = (P(cx, cy + 40), P(cx + 118 * calc.cos(160deg), cy + 40 + 78 * calc.sin(160deg)), P(cx + 118, cy + 40), P(cx + 40, cy + 40))
  draw.line(..wedge, close: true, fill: yellowc, stroke: none)
  // 边界弧线：蓝色（半圆上弧）与红色（下半弧）
  let arcb = ()
  let arcr = ()
  for k in range(0, 41) {
    let a = 180deg + k * 4.5deg
    arcb.push(P(cx + calc.cos(a) * 118, cy + 40 + calc.sin(a) * 78))
    let b = 180deg + k * 4.5deg + 40deg
    arcr.push(P(cx + calc.cos(a) * 118, cy + 40 + calc.sin(a) * 78))
  }
  draw.line(..arcb, close: true, fill: none, stroke: 1.4pt + bluec)
  // 红色弧线下移（半椭圆的另一半球边界）
  let arcr2 = ()
  for k in range(0, 41) {
    let a = 190deg + k * 4deg
    arcr2.push(P(cx + calc.cos(a) * 118, cy + 56 + calc.sin(a) * 78))
  }
  draw.line(..arcr2, close: true, fill: none, stroke: 1.4pt + redc)
  draw.line(P(cx - 118, cy + 40), P(cx + 118, cy + 40), stroke: 1.2pt + rgb(80, 80, 80))
  // 标注
  draw.content(P(cx - 20, cy + 128), anchor: "center", text(size: 12pt, fill: bluec, style: "italic")[Hemi. of S#sub[i]])
  draw.content(P(cx + 88, cy + 116), anchor: "center", text(size: 12pt, fill: redc, style: "italic")[Hemi. of S#sub[i−1]])
  draw.content(P(150, 352), anchor: "center", text(size: 14pt)[(a)])

  // ---------- (b) 右：彩色椭球体积 ----------
  // 外框菱形（灰色平面）
  let ox = 560; let oy = 200
  draw.line(..(P(ox, oy - 110), P(ox + 150, oy - 20), P(ox, oy + 90), P(ox - 150, oy - 20)), close: true, fill: rgb(225, 225, 225), stroke: 1pt + rgb(120, 120, 120))
  // 4 个方向椭球（绿/蓝/橙/紫）
  ellipse(P(ox - 52, oy - 30), radius: (56, 34), fill: rgb(150, 195, 120).transparentize(20%), stroke: 1pt + rgb(80, 110, 60))
  ellipse(P(ox + 52, oy - 30), radius: (56, 34), fill: rgb(130, 175, 220).transparentize(20%), stroke: 1pt + rgb(60, 90, 130))
  ellipse(P(ox - 52, oy + 26), radius: (56, 34), fill: rgb(215, 150, 110).transparentize(20%), stroke: 1pt + rgb(120, 80, 50))
  ellipse(P(ox + 52, oy + 26), radius: (56, 34), fill: rgb(180, 140, 200).transparentize(20%), stroke: 1pt + rgb(90, 60, 120))
  // 3 条坐标轴穿过原点
  draw.line(P(ox - 130, oy - 20), P(ox + 130, oy - 20), stroke: 1pt + black)
  draw.line(P(ox - 30, oy - 110), P(ox + 30, oy + 90), stroke: 1pt + black)
  draw.line(P(ox, oy - 130), P(ox, oy + 110), stroke: 1.2pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  // 刻度标签
  draw.content(P(ox - 138, oy - 18), anchor: "east", text(size: 11pt)[−1.0])
  draw.content(P(ox + 135, oy - 18), anchor: "west", text(size: 11pt)[1.0])
  draw.content(P(ox + 8, oy - 122), anchor: "west", text(size: 11pt)[1.0])
  draw.content(P(ox + 8, oy + 102), anchor: "west", text(size: 11pt)[−1.0])
  draw.content(P(ox + 140, oy + 42), anchor: "west", text(size: 12pt, weight: "bold")[z])
  draw.content(P(ox + 62, oy + 88), anchor: "west", text(size: 12pt, weight: "bold")[y])
  draw.content(P(ox - 104, oy + 42), anchor: "east", text(size: 12pt, weight: "bold")[x])
  draw.content(P(560, 352), anchor: "center", text(size: 14pt)[(b)])

  draw.line(P(14, 362), P(836, 362), stroke: 4pt + rgb(0, 71, 49))
})
