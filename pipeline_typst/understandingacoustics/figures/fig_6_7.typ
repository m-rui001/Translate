// =====================================================================
// 图 6.7 —— 球坐标/柱坐标微元扇形上的应力分量示意
// 原图：pipeline_typst/understandingacoustics/figures/fig_6_7.png（542×327 px）
// 说明：虚线从原点引出张角 dθ；扇环四条边上分别标注 ∂dr、∂(r+dr)dθ、∂r dθ 等应力。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 542
#let Hp = 327
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let ink = luma(10)
#let grey = luma(110)

// 箭头（像素坐标输入）
#let arrow(x0, y0, x1, y1, al: 10, wid: 0.8pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: wid + ink)
  let dx = x1 - x0
  let dy = y1 - y0
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  let px = -uy * al * 0.42
  let py = ux * al * 0.42
  draw.line(P(x1, y1), P(x1 - ux * al + px, y1 - uy * al + py), stroke: wid + ink)
  draw.line(P(x1, y1), P(x1 - ux * al - px, y1 - uy * al - py), stroke: wid + ink)
}

// 双向箭头
#let darrow(x0, y0, x1, y1, al: 10, wid: 0.8pt) = {
  arrow(x0, y0, x1, y1, al: al, wid: wid)
  arrow(x1, y1, x0, y0, al: al, wid: wid)
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 扇环顶点
  let A = (18, 266)
  let B = (232, 118)
  let C = (400, 26)
  let D = (540, 182)
  let E = (286, 268)

  // 虚线：原点至内、外弧端点
  draw.line(P(..A), P(..B), stroke: (paint: grey, thickness: 0.7pt, dash: (3pt, 2.5pt)))
  draw.line(P(..A), P(..E), stroke: (paint: grey, thickness: 0.7pt, dash: (3pt, 2.5pt)))

  // 扇环轮廓（四边形 B-C-D-E）
  draw.line(P(..B), P(..C), P(..D), P(..E), close: true, stroke: 1.0pt + ink)

  // 顶点处张角弧 dθ
  draw.bezier(P(88, 244), P(104, 236), P(112, 226), P(116, 214), stroke: 0.8pt + ink)
  draw.line(P(116, 214), P(107, 219), stroke: 0.8pt + ink)
  draw.line(P(116, 214), P(114, 224), stroke: 0.8pt + ink)
  draw.content(P(100, 226), text(size: 11.5pt)[$d theta$], anchor: "north")

  // 内边（左侧斜边 B-E）向外的应力箭头 ∂r dθ
  arrow(232, 198, 150, 196, al: 10)
  draw.content(P(205, 186), text(size: 11.5pt, rotate(-14deg)[$partial r d theta$]), anchor: "south")

  // 上边（B-C 顶边）法向应力 ∂dr（指向左上）
  arrow(310, 86, 266, 40, al: 10)
  draw.content(P(292, 56), text(size: 11.5pt, rotate(-38deg)[$partial d r$]), anchor: "west")

  // 外边（C-D 右边）应力 ∂(r+dr)dθ（指向右上）
  draw.content(P(468, 100), text(size: 11.5pt, rotate(-58deg)[$partial (r + d r) d theta$]), anchor: "center")
  arrow(452, 122, 496, 84, al: 10)

  // 下边（E-D 底边）应力 ∂dr（指向下方）
  arrow(404, 196, 422, 258, al: 10)
  draw.content(P(434, 228), text(size: 11.5pt, rotate(72deg)[$partial d r$]), anchor: "center")

  // 径向 dr：中线上双向箭头，中间断开标注 dr
  darrow(300, 176, 360, 158, al: 10)
  darrow(418, 148, 472, 130, al: 10)
  draw.content(P(385, 146), text(size: 11.5pt)[$d r$], anchor: "center")
})
