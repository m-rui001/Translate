// =====================================================================
// 图 13.16(a) —— 整个经济模型中的工资决定（CeTZ 重绘）
// 原图：pipeline_typst/allocationmicro/figures/fig13_16a.png（948×785 px）
// 纵轴：Wage, w；横轴：Number of workers, H。绿色为工资曲线 w^N(H)，
// 蓝色水平线为竞争条件决定的工资 w^c；二者交于 n 点（H=80）。
// H=90 处竖直虚线为劳动供给（Supply of labor）；顶部 γ 处水平虚线。
// 轴下方大括号：0—80 employed, n；80—90 unemployed, u。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 948
#let H = 785
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)

#let cgreen = rgb("#78a969")
#let cblue = rgb("#2f6fb5")

#canvas({
  bg(W, H, u)
  let x0 = 102
  let yTop = 45
  let yAxis = 605
  let nX = 785
  let supX = 858
  let yWC = 312

  // ---------- 坐标轴 ----------
  draw.line(P(x0, yAxis, u), P(900, yAxis, u), stroke: (paint: ink, thickness: lw(1.8, u)))
  draw.line(P(x0, yAxis, u), P(x0, 28, u), stroke: (paint: ink, thickness: lw(1.8, u)))
  draw.content(P(x0 - 22, yAxis + 24, u), anchor: "east", text(font: pfont, size: 10pt)[0])
  draw.content(P(nX, yAxis + 26, u), anchor: "center", text(font: pfont, size: 10pt)[80])
  draw.content(P(supX, yAxis + 26, u), anchor: "center", text(font: pfont, size: 10pt)[90])
  draw.content(P(x0 - 30, yWC, u), anchor: "east", text(font: pfont, size: 10pt)[$w^c$])
  draw.content(P(x0 - 28, yTop, u), anchor: "east", text(font: pfont, size: 10pt)[$γ$])
  draw.content(P(320, yAxis + 110, u), anchor: "center", text(font: pfont, size: 10pt)[劳动者数量 H])
  draw.content(P(18, 340, u), anchor: "center", rotate(-90deg, reflow: true,
    text(font: pfont, size: 10pt)[工资 w]))

  // ---------- 顶部 γ 水平虚线与 H=90 劳动供给竖虚线 ----------
  draw.line(P(x0, yTop, u), P(supX, yTop, u), stroke: (paint: gray, thickness: lw(1.2, u), dash: (6pt, 5pt)))
  draw.line(P(supX, yTop, u), P(supX, yAxis, u), stroke: (paint: gray, thickness: lw(1.2, u), dash: (6pt, 5pt)))
  draw.content(P(supX - 12, 55, u), anchor: "east", text(font: pfont, size: 9pt)[劳动供给])

  // ---------- 竞争条件工资 w^c：实线到 n，之后虚线到供给线 ----------
  draw.line(P(x0, yWC, u), P(nX, yWC, u), stroke: (paint: cblue, thickness: lw(2.6, u)))
  draw.line(P(nX, yWC, u), P(supX, yWC, u), stroke: (paint: cblue, thickness: lw(2.2, u), dash: (6pt, 5pt)))
  // n 点到 H=80 的竖直虚线
  draw.line(P(nX, yWC, u), P(nX, yAxis, u), stroke: (paint: gray, thickness: lw(1.2, u), dash: (6pt, 5pt)))
  // 交点 n
  draw.circle(P(nX, yWC, u), radius: 5.5 * u, fill: ink, stroke: none)
  draw.content(P(nX - 14, yWC - 22, u), anchor: "east", text(font: pfont, size: 10pt)[n])

  // ---------- 工资曲线 w^N(H)（绿色） ----------
  let wage = ((x0, 532), (180, 520), (300, 512), (420, 493), (520, 462), (600, 425),
              (665, 388), (715, 355), (745, 345), (762, 335), (775, 322), (785, 312),
              (793, 255), (800, 190), (807, 120), (813, 72), (819, 45))
  curve(wage, u, color: cgreen, w: lw(3.0, u), seg: 12)

  // 曲线与竞争条件交点 n（重绘圆点确保在上层）
  draw.circle(P(nX, yWC, u), radius: 5.5 * u, fill: ink, stroke: none)

  // ---------- 文字注释 ----------
  draw.content(P(700, 178, u), anchor: "center", text(font: pfont, size: 10pt)[工资曲线 $w^N (H)$])
  draw.content(P(330, 148, u), anchor: "center", text(font: pfont, size: 9.5pt)[竞争条件])
  draw.content(P(330, 172, u), anchor: "center", text(font: pfont, size: 9.5pt)[决定])
  draw.content(P(330, 196, u), anchor: "center", text(font: pfont, size: 9.5pt)[工资 $w^c$])

  // ---------- 轴下方大括号与标签 ----------
  let brace(a, b, y0) = {
    let mid = (a + b) / 2
    curve(((a, y0), (a + 4, y0 + 12), (a + 18, y0 + 14), (mid - 18, y0 + 14), (mid, y0 + 26),
           (mid + 18, y0 + 14), (b - 18, y0 + 14), (b - 4, y0 + 12), (b, y0)), u, color: ink, w: lw(1.6, u))
  }
  brace(x0, nX, 638)
  brace(nX, supX, 638)
  draw.content(P((x0 + nX) / 2, 682, u), anchor: "center", text(font: pfont, size: 10pt)[就业 n])
  draw.content(P((nX + supX) / 2, 682, u), anchor: "center", text(font: pfont, size: 10pt)[失业 u])
})
