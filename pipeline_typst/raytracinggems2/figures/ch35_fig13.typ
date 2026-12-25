// ============================================================
// 图 35-13：椭球与轴向参数示意（左）及一维函数 f 与导数 f′ 的
// 定义域区间（右）。849×308 像素。
// ============================================================
#set page(width: 849pt, height: 308pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(160, 200, 230)
#let dblue = rgb(50, 110, 190)
#let dgreen = rgb(130, 190, 80)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 308), fill: white, stroke: none)

  // ---------- 左：倾斜椭圆与轴线 ----------
  let cx = 165; let cy = 160
  // 倾斜椭圆（旋转 30° 近似：用短轴/长轴点参数）
  let pts = ()
  for i in range(48) {
    let a = i * 7.5deg
    let ux = 92 * calc.cos(a); let uy = 44 * calc.sin(a)
    let rx = 34deg
    let x = cx + ux * calc.cos(rx) - uy * calc.sin(rx)
    let y = cy + ux * calc.sin(rx) + uy * calc.cos(rx)
    pts.push((x, -y))
  }
  draw.line(..pts, close: true, fill: rgb(235, 235, 235), stroke: 1.3pt + black)
  // 轴
  draw.line(P(28, 230), P(350, 110), stroke: 1.4pt + black)
  draw.line(P(cx, cy), P(cx - 4, cy - 62), stroke: 1.4pt + black)
  draw.circle(P(cx, cy), radius: 4, fill: red, stroke: none)
  draw.content(P(cx - 26, cy + 24), anchor: "center", text(size: 12pt)[O])
  draw.content(P(cx + 16, cy - 58), anchor: "center", text(size: 12pt)[$X_b$])
  // 红色短轴方向
  draw.line(P(cx - 40, cy + 14), P(cx - 25, cy - 12), stroke: 1.4pt + red, mark: (end: "stealth", scale: 0.5, fill: red))
  // 红色点与箭头（左端）
  draw.line(P(30, 226), P(42, 222), stroke: 1.6pt + red, mark: (end: "stealth", scale: 0.5, fill: red))

  // ---------- 右：函数图 ----------
  let x0 = 470; let x1 = 812; let y0 = 210; let y1 = 40
  // 蓝色填充区域（两段）
  draw.rect(P(x0, y0), P(552, y1 + 20), fill: blue.transparentize(50%), stroke: none)
  draw.rect(P(700, y0), P(x1, y1 + 20), fill: blue.transparentize(50%), stroke: none)
  // 坐标轴
  draw.line(P(x0, y0), P(x1, y0), stroke: 1.3pt + black, mark: (end: "stealth", scale: 0.55, fill: black))
  draw.line(P(x0 + 60, y0), P(x0 + 60, y1), stroke: 1.3pt + black, mark: (end: "stealth", scale: 0.55, fill: black))
  // 虚线竖线
  for x in (x0 + 60, 552, 640, 700) {
    draw.line(P(x, y0), P(x, y1 + 16), stroke: (paint: rgb(150, 150, 150), thickness: 1pt, dash: "dashed"))
  }
  // f 曲线（蓝）
  let ptsf = ()
  let ptsg = ()
  for k in range(61) {
    let t = k / 60
    let x = x0 + t * (x1 - x0)
    let yf = y0 - 120 * calc.pow(calc.sin(t * 3.14), 1.0) - 20
    let yg = y0 - 60 - 55 * t
    ptsf.push((x, -yf))
    ptsg.push((x, -yg))
  }
  draw.line(..ptsf, stroke: 1.8pt + dblue)
  draw.line(..ptsg, stroke: 1.8pt + dgreen)
  // 标签
  draw.content(P(558, 80), anchor: "west", text(size: 14pt, style: "italic")[$f$])
  draw.content(P(760, 160), anchor: "east", text(size: 14pt, style: "italic")[$f'$])
  // x 轴刻度
  for (x, lab) in ((x0, $s_0$), (552, $-ξ$), (640, $0$), (700, $ξ$), (x1, $s_1$)) {
    draw.line(P(x, y0), P(x, y0 - 5), stroke: 1pt + black)
    draw.content(P(x, y0 + 16), anchor: "center", text(size: 12pt)[#lab])
  }

  draw.line(P(14, 290), P(836, 290), stroke: 4pt + rgb(0, 71, 49))
})
