// ============================================================
// 图 49-6：反射向量 r 与虚像 X_virtual（849×397 像素）
// 相机经表面点反射观测物体 X；n 为法向，v 为入射方向，
// r 为反射方向；虚线连接真实与虚像。
// ============================================================
#set page(width: 849pt, height: 397pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 16pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gd = rgb(130, 200, 40)
#let dg = rgb(90, 90, 90)

#let cloud(cx, cy) = {
  let pts = ()
  for i in range(30) {
    let a = 2 * calc.pi * i / 30
    let r = 24 + 5 * calc.sin(3 * a + 1)
    pts.push(P(cx + r * 1.2 * calc.cos(a), cy + r * 0.8 * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: white, stroke: 1.6pt + black)
}
#let camera(cx, cy, ang) = {
  let pts = ()
  for (dx, dy) in ((-22, -16), (22, -16), (22, 16), (-22, 16)) {
    pts.push(P(cx + dx * calc.cos(ang) - dy * calc.sin(ang), cy + dx * calc.sin(ang) + dy * calc.cos(ang)))
  }
  draw.line(..pts, close: true, fill: dg, stroke: none)
  let tri = ()
  for (dx, dy) in ((-6, 14), (6, 14), (0, 28)) {
    tri.push(P(cx + dx * calc.cos(ang) - dy * calc.sin(ang), cy + dx * calc.sin(ang) + dy * calc.cos(ang)))
  }
  draw.line(..tri, close: true, fill: rgb(150, 150, 150), stroke: none)
}
#let garr(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 2pt + gd, mark: (end: "stealth", scale: 0.7, fill: gd))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 397), fill: white, stroke: none)
  // 表面
  draw.line(P(190, 180), P(660, 180), stroke: 1.6pt + black)
  // 相机与连线
  camera(215, 48, -0.5)
  draw.line(P(235, 62), P(405, 180), stroke: 1.4pt + black)
  draw.line(P(405, 180), P(585, 355), stroke: 1.4pt + black)
  // 实际物体 X
  draw.line(P(405, 180), P(608, 62), stroke: 1.4pt + black)
  cloud(612, 42)
  draw.content(P(578, 48), anchor: "east", text(size: 16pt, style: "italic")[$X$])
  // 虚像
  draw.line(P(582, 66), P(582, 330), stroke: (paint: black, thickness: 1.4pt, dash: (6pt, 5pt)))
  cloud(592, 348)
  draw.content(P(558, 325), anchor: "east", text(size: 15pt, style: "italic")[$X_("virtual")$])
  // 绿色向量
  garr(405, 180, 320, 118)
  draw.content(P(318, 128), anchor: "east", text(size: 17pt)[v])
  garr(405, 180, 405, 112)
  draw.content(P(424, 132), anchor: "west", text(size: 17pt, weight: "bold")[n])
  garr(405, 180, 482, 130)
  draw.content(P(498, 132), anchor: "west", text(size: 17pt)[r])
  // 底部绿色分隔线
  draw.line(P(16, 378), P(832, 378), stroke: 5pt + rgb(0, 71, 49))
})
