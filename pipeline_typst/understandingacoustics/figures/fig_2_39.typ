// =====================================================================
// 图 2.39 —— 两电荷之间的势能曲线 U(x)（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_39.png（517×252 px）
//
// 左：竖直线上相距较远的两电荷 q；右：势能 U(x) 曲线，虚线分别为
// 重力项 mgx（线性上升）与静电项 q²/x（双曲线下降），实线为二者之和（有极小值）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 517
#let H = 252
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.3pt)
#let dash = (paint: ink, thickness: 1.3pt, dash: (3.2pt, 2.4pt))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：两电荷 =================
  // 两条竖直平行线
  draw.line(P(11, 18), P(11, 238), stroke: st)
  draw.line(P(44, 18), P(44, 238), stroke: st)
  // 两个电荷圆圈
  draw.circle(P(30, 70), radius: 15 * u, stroke: st, fill: white)
  draw.content(P(30, 70), text(size: 10pt, fill: ink, font: ("Arial",))[q], anchor: "center")
  draw.circle(P(30, 215), radius: 15 * u, stroke: st, fill: white)
  draw.content(P(30, 215), text(size: 10pt, fill: ink, font: ("Arial",))[q], anchor: "center")

  // ================= 右：U(x) 图 =================
  // 坐标轴（无箭头，与原图一致）
  draw.line(P(190, 8), P(190, 238), stroke: st)
  draw.line(P(190, 238), P(515, 238), stroke: st)
  draw.content(P(180, 26), text(size: 9pt, fill: ink, font: ("Arial",))[U(x)], anchor: "east")
  draw.content(P(508, 248), text(size: 9pt, fill: ink, font: ("Arial",))[y], anchor: "center")
  // 横轴刻度与标签 y（原图此处刻度下方标 y）
  draw.line(P(252, 238), P(252, 228), stroke: st)
  draw.content(P(252, 247), text(size: 9pt, fill: ink, font: ("Arial",))[y], anchor: "center")

  // 静电项 q²/x（虚线双曲线）
  let p1 = ()
  for i in range(0, 150) {
    let x = 198 + i * 2
    let y = 238 - 3300 / (x - 185)
    if y > 6 and y < 238 { p1.push(P(x, y)) }
  }
  draw.line(..p1, stroke: dash)

  // 重力项 mgx（虚线直线）
  let mg(x) = 233 - 0.793 * (x - 195)
  draw.line(P(195, mg(195)), P(470, mg(470)), stroke: dash)

  // 总势能 U = mgx + q²/x（实线）
  let p2 = ()
  for i in range(0, 135) {
    let x = 198 + i * 2
    let v1 = 3300 / (x - 185)
    let v2 = 0.793 * (x - 195)
    let y = 238 - (v1 + v2)
    if y > 6 and y < 238 { p2.push(P(x, y)) }
  }
  draw.line(..p2, stroke: stroke(paint: ink, thickness: 1.8pt))

  // 曲线标注（无衬线正体，与原图一致）
  draw.content(P(455, 68), text(size: 9pt, fill: ink, font: ("Arial",))[mgx], anchor: "center")
  draw.content(P(426, 198), text(size: 9pt, fill: ink, font: ("Arial",))[q#super[2]/x], anchor: "center")
})
