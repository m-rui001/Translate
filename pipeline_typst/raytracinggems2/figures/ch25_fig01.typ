// ============================================================
// 图 25-1：重投影/阴影重建中的光源、遮挡体与可见点几何
//（849×363 像素）(a) 帧 i 与 i-1 的光源 L_i/L_{i-1}、遮挡物 B、
// 地面点 S；(b) 含可视平面 S^V、法线 n(S) 与交点 I 的构造。
// ============================================================
#set page(width: 849pt, height: 363pt, margin: 0pt)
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
#let plane = rgb(200, 175, 215)
#let lightc = rgb(250, 220, 140)
#let blockc = rgb(200, 150, 80)
#let blue = rgb(60, 120, 190)
#let red = rgb(200, 60, 60)

#let label(x, y, s, size: 13pt) = draw.content(P(x, y), anchor: "center", text(size: size, style: "italic")[#s])

// 椭圆光源
#let lamp(x, y, r) = {
  ellipse(P(x, y), radius: (r, r * 0.28), fill: lightc, stroke: 1pt + rgb(150, 120, 30))
}

// (a) 图：x 基准 0..420
#let diagramA(ox) = {
  // 地面平行四边形
  draw.line(..(P(ox + 30, 292), P(ox + 280, 292), P(ox + 420, 328), P(ox + 120, 328)), close: true, fill: plane, stroke: 1pt + rgb(90, 80, 100))
  // 光源
  lamp(ox + 150, 62, 48)
  lamp(ox + 280, 108, 48)
  // 遮挡物
  draw.line(P(ox + 54, 140), P(ox + 184, 160), stroke: 7pt + blockc)
  draw.line(P(ox + 280, 176), P(ox + 360, 200), stroke: 7pt + blockc)
  // 路径：L_i -> B_i -> S_i（蓝/红）
  draw.line(P(ox + 150, 80), P(ox + 130, 150), P(ox + 170, 292), stroke: 1.4pt + blue, mark: (end: "stealth", scale: 0.55, fill: blue))
  draw.line(P(ox + 280, 126), P(ox + 310, 186), P(ox + 340, 310), stroke: 1.4pt + red, mark: (end: "stealth", scale: 0.55, fill: red))
  // 虚线
  draw.line(P(ox + 170, 292), P(ox + 340, 310), stroke: (paint: rgb(120, 120, 120), thickness: 1pt, dash: "dashed"))
  // 地面点
  draw.circle(P(ox + 170, 292), radius: 4, fill: blue, stroke: none)
  draw.circle(P(ox + 340, 310), radius: 4, fill: red, stroke: none)
  label(ox + 150, 36, $L_i$)
  label(ox + 280, 82, $L_(i-1)$)
  label(ox + 118, 132, $B_i$)
  label(ox + 318, 192, $B_(i-1)$)
  label(ox + 160, 274, $S_i$)
  label(ox + 352, 288, $S_(i-1)$)
  label(ox + 52, 290, [Frame (i)])
  label(ox + 300, 320, [Frame (i-1)])
  label(ox + 128, 350, [(a)])
}

// (b) 图：x 基准 430..849
#let diagramB(ox) = {
  draw.line(..(P(ox + 50, 292), P(ox + 290, 292), P(ox + 400, 328), P(ox + 150, 328)), close: true, fill: plane, stroke: 1pt + rgb(90, 80, 100))
  // 光源
  lamp(ox + 160, 58, 42)
  lamp(ox + 350, 58, 42)
  label(ox + 160, 34, $L_i$)
  label(ox + 350, 34, $L_(i-1)$)
  label(ox + 342, 94, [Light])
  // 遮挡物
  draw.line(P(ox + 60, 180), P(ox + 160, 200), stroke: 7pt + blockc)
  draw.line(P(ox + 250, 130), P(ox + 330, 160), stroke: 7pt + blockc)
  label(ox + 120, 160, $B_i$)
  label(ox + 310, 146, $B_(i-1)$)
  label(ox + 280, 112, [Blocker])
  // 可视平面网格（左侧）
  for k in range(4) {
    draw.line(P(ox + 78 + k * 14, 130 - k * 2), P(ox + 88 + k * 14, 190 - k * 4), stroke: 0.8pt + rgb(120, 120, 120))
    draw.line(P(ox + 78, 130 + k * 15), P(ox + 120, 122 + k * 15), stroke: 0.8pt + rgb(120, 120, 120))
  }
  label(ox + 90, 222, $S^V$)
  // 虚线路径与绿法线
  draw.line(P(ox + 160, 76), P(ox + 160, 198), P(ox + 295, 310), stroke: 1.2pt + red)
  draw.line(P(ox + 350, 76), P(ox + 322, 166), P(ox + 200, 292), stroke: 1.2pt + blue)
  draw.line(P(ox + 230, 258), P(ox + 242, 202), stroke: 1.6pt + rgb(80, 160, 60), mark: (end: "stealth", scale: 0.5, fill: rgb(80, 160, 60)))
  label(ox + 252, 210, $n(S)$)
  label(ox + 238, 252, [I])
  label(ox + 210, 280, $S_i$)
  label(ox + 318, 316, $S_(i-1)$)
  label(ox + 140, 292, [Frame (i)])
  label(ox + 280, 324, [Frame (i-1)])
  label(ox + 250, 350, [(b)])
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 363), fill: white, stroke: none)
  diagramA(0)
  diagramB(420)
  // 中间竖分隔
  draw.line(P(424, 20), P(424, 330), stroke: 0.8pt + rgb(190, 190, 190))
  draw.line(P(14, 348), P(836, 348), stroke: 4pt + rgb(0, 71, 49))
})
