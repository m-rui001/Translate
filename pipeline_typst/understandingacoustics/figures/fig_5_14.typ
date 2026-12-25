// =====================================================================
// 图 5.14 —— 磁致伸缩效应中试件在磁场中的受力/伸长方向示意（四格，左上空白）
// 原图：pipeline_typst/understandingacoustics/figures/fig_5_14.png（953×787 px）
// 右上与右下：N、S 极间的斜置圆棒，两个向下箭头 + 一个向上箭头（压缩）；
// 左下：圆棒受水平方向箭头（伸长）。原图下缘两格有裁切，按可见部分重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 953
#let Hp = 787
#let Wc = 14
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")

#let ink = luma(30)
#let st = 1.8pt + ink
#let thin = 1.1pt + ink

// 磁极（半椭圆状端面）与阴影线
#let pole(cx, cy, rx, ry, flip) = {
  // 极面轮廓
  let pts = ()
  for i in range(0, 17) {
    let a = -calc.pi / 2 + calc.pi * i / 16
    pts.push(P(cx + flip * rx * calc.sin(a), cy - ry * calc.cos(a)))
  }
  draw.line(..pts, stroke: st, smooth: true)
  // 极面阴影（细斜线填充）
  for k in range(-8, 9) {
    let xx = cx + k * rx / 10
    let y0 = cy - ry * 0.92 + calc.abs(k) * ry * 0.12
    let y1 = cy + ry * 0.92 - calc.abs(k) * ry * 0.16
    draw.line(P(xx, y0), P(xx + flip * 6, y1), stroke: 0.5pt + luma(90))
  }
}

// 椭圆采样点
#let ellipse(cx, cy, rx, ry, n) = {
  let arr = ()
  for i in range(0, n + 1) {
    let a = 2 * calc.pi * i / n
    arr.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  arr
}

// 圆棒（从 (x0,y0) 到 (x1,y1)，半径 r）
#let rod(x0, y0, x1, y1, r) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / len
  let ny = dx / len
  // 圆柱体上下母线
  draw.line(P(x0 + nx * r, y0 + ny * r), P(x1 + nx * r, y1 + ny * r), stroke: 1.6pt + ink)
  draw.line(P(x0 - nx * r, y0 - ny * r), P(x1 - nx * r, y1 - ny * r), stroke: 1.6pt + ink)
  // 前端椭圆（略倾斜的圆）
  let rx = r * 0.85
  let ry = r
  draw.line(..ellipse(x0, y0, rx, ry, 40), stroke: 1.6pt + ink, smooth: true)
  // 后端近似小圆
  draw.line(..ellipse(x1, y1, rx * 0.75, ry * 0.75, 28), stroke: 1.2pt + ink, smooth: true)
}
// 单格（N 左、S 右），mode "compress" 或 "tension"
#let cell(ox, oy, mode, clip-bottom: false) = {
  // 极靴与极面
  draw.line(P(ox + 0, oy + 55), P(ox + 60, oy + 60), P(ox + 86, oy + 95), stroke: st)
  draw.line(P(ox + 0, oy + 105), P(ox + 50, oy + 108), P(ox + 82, oy + 150), stroke: thin)
  pole(ox + 92, oy + 125, 34, 62, 1)
  draw.content(P(ox + 30, oy + 125), anchor: "center", text(size: 17pt, weight: "bold")[N])

  // S 极
  pole(ox + 205, oy + 165, 28, 74, 1)
  draw.line(P(ox + 205, oy + 91), P(ox + 250, oy + 82), P(ox + 300, oy + 92), stroke: st)
  draw.line(P(ox + 190, oy + 240), P(ox + 250, oy + 245), P(ox + 300, oy + 215), stroke: thin)
  draw.content(P(ox + 245, oy + 160), anchor: "center", text(size: 17pt, weight: "bold")[S])

  // 斜置圆棒（指向右上）
  rod(ox + 128, oy + 122, ox + 238, oy + 55, 19)

  if mode == "compress" {
    // 两个向下箭头 + 一个向上箭头
    draw.line(P(ox + 150, oy - 2), P(ox + 150, oy + 74), stroke: 1.8pt + ink, mark: (end: "stealth", scale: 0.75))
    draw.line(P(ox + 168, oy + 8), P(ox + 168, oy + 70), stroke: 1.8pt + ink, mark: (end: "stealth", scale: 0.75))
    draw.line(P(ox + 152, oy + 220), P(ox + 152, oy + 140), stroke: 1.8pt + ink, mark: (end: "stealth", scale: 0.75))
  } else {
    // 水平向右箭头（沿棒轴 / 指向极间）
    draw.line(P(ox + 85, oy + 140), P(ox + 122, oy + 128), stroke: 1.8pt + ink, mark: (end: "stealth", scale: 0.75))
    draw.line(P(ox + 82, oy + 158), P(ox + 118, oy + 158), stroke: 1.8pt + ink, mark: (end: "stealth", scale: 0.75))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 左上：空白（原图如此）
  // 右上：压缩格
  cell(470, 45, "压缩")
  // 左下：拉伸格（下缘被原图裁切）
  cell(0, 545, "拉伸")
  // 右下：压缩格（下缘被裁切）
  cell(470, 540, "压缩")
})
