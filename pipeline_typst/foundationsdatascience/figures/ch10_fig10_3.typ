// 图 10.3：L1 范数（菱形）与 L2 范数（圆）下最近解的几何比较
#set page(width: 15cm, height: 4.48cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1685.0
#let PH = 503.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 左图：L1 菱形 ----------
  let cx = 255.0
  let cy = 250.0
  draw.line(P(cx, 5), P(cx, 500), stroke: 1.0pt)
  draw.line(P(15, cy), P(510, cy), stroke: 1.0pt)
  // 菱形（L1 球）
  draw.line(P(cx, cy - 165), P(cx + 160, cy), P(cx, cy + 165), P(cx - 160, cy), close: true, stroke: 1.1pt)
  // 支撑直线：过菱形右顶点 (cx+160, cy)，左上延至纵轴附近
  draw.line(P(cx - 10, 2), P(cx + 220, 332), stroke: 1.1pt)
  // 解点（右顶点）
  draw.circle(P(cx + 160, cy), radius: 12 * u, fill: black)
  draw.content(P(625, 195), anchor: "center", text(size: 14pt)[1-范数解])
  draw.line(P(438, 192), P(cx + 166, cy - 8), stroke: 1.0pt, mark: (end: "stealth", fill: black, scale: 0.7))

  // ---------- 右图：L2 圆 ----------
  let cx2 = 1150.0
  let cy2 = 250.0
  draw.line(P(cx2, 5), P(cx2, 500), stroke: 1.0pt)
  draw.line(P(900, cy2), P(1400, cy2), stroke: 1.0pt)
  draw.circle(P(cx2, cy2), radius: 155 * u, stroke: 1.1pt)
  // 切线：与圆相切于 (cx2+110, cy2-110)（半径 r=155 对应 45° 方向）
  draw.line(P(cx2 - 20, 10), P(cx2 + 315, 345), stroke: 1.1pt)
  // 切点
  draw.circle(P(cx2 + 110, cy2 - 110), radius: 12 * u, fill: black)
  draw.content(P(1480, 155), anchor: "center", text(size: 14pt)[2-范数解])
  draw.line(P(1318, 162), P(cx2 + 114, cy2 - 112), stroke: 1.0pt, mark: (end: "stealth", fill: black, scale: 0.7))
})
