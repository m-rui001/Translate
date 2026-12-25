// ============================================================
// 图 46-5：光泽反射瓣与视线/反射方向（849×255 像素）
// 左右两图：灰色地面上的反射点、虚线视线 V、实线反射方向 R，
// 蓝色半透明瓣表示 BRDF 反射瓣，右侧更宽。
// ============================================================
#set page(width: 849pt, height: 255pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 15pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(130, 150, 220)

// 眼睛图标（V 附近的三角指示）
#let eye(cx, cy) = {
  draw.line(..(P(cx - 18, cy), P(cx + 14, cy - 9), P(cx - 2, cy + 14)), close: true, fill: white, stroke: 1.4pt + black)
  draw.line(P(cx - 2, cy + 2), P(cx + 10, cy + 12), stroke: 1.4pt + black)
}
// 旋转椭圆（蓝色瓣）
#let lobe(cx, cy, rx, ry, ang) = {
  let pts = ()
  for i in range(40) {
    let a = 2 * calc.pi * i / 40
    let x = rx * calc.cos(a)
    let y = ry * calc.sin(a)
    pts.push(P(cx + x * calc.cos(ang) - y * calc.sin(ang), cy + x * calc.sin(ang) + y * calc.cos(ang)))
  }
  draw.line(..pts, close: true, fill: blue.transparentize(35%), stroke: 1.2pt + black)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 255), fill: white, stroke: none)
  // ---------- 左图 ----------
  draw.rect(P(18, 168), P(390, 185), fill: rgb(220, 220, 220), stroke: none)
  // 反射点
  draw.circle(P(205, 165), radius: 3.5, fill: rgb(90, 90, 90), stroke: none)
  // 视线 V（虚线）
  draw.line(P(205, 165), P(128, 92), stroke: (paint: black, thickness: 1.4pt, dash: (6pt, 4pt)), mark: (end: "stealth", scale: 0.65, fill: black))
  eye(85, 88)
  draw.content(P(128, 92), anchor: "west", text(size: 15pt)[V])
  // 反射方向 R
  draw.line(P(205, 165), P(322, 22), stroke: 1.4pt + black)
  draw.circle(P(322, 22), radius: 3, fill: black, stroke: none)
  draw.content(P(300, 88), anchor: "west", text(size: 15pt)[R])
  // 蓝色反射瓣（沿 R 方向）
  lobe(232, 130, 15, 48, -0.62)
  // 瓣内虚线小箭头
  draw.line(P(208, 160), P(248, 118), stroke: (paint: black, thickness: 1.2pt, dash: (4pt, 3pt)), mark: (end: "stealth", scale: 0.5, fill: black))

  // ---------- 右图 ----------
  draw.rect(P(460, 168), P(845, 182), fill: rgb(120, 120, 120), stroke: none)
  draw.circle(P(648, 165), radius: 3.5, fill: rgb(60, 60, 60), stroke: none)
  draw.line(P(648, 165), P(568, 95), stroke: (paint: black, thickness: 1.4pt, dash: (6pt, 4pt)), mark: (end: "stealth", scale: 0.65, fill: black))
  eye(532, 92)
  draw.content(P(568, 95), anchor: "west", text(size: 15pt)[V])
  draw.line(P(648, 165), P(760, 48), stroke: 1.4pt + black)
  draw.circle(P(760, 48), radius: 3, fill: black, stroke: none)
  draw.content(P(738, 98), anchor: "west", text(size: 15pt)[R])
  // 更宽的蓝色瓣
  lobe(690, 128, 30, 52, -0.45)
  draw.line(P(652, 162), P(720, 112), stroke: (paint: black, thickness: 1.2pt, dash: (4pt, 3pt)), mark: (end: "stealth", scale: 0.5, fill: black))

  // 底部绿色分隔线
  draw.line(P(14, 212), P(836, 212), stroke: 5pt + rgb(0, 71, 49))
})
