// =====================================================================
// 图 8.2 —— 资本存量转移动态：k_{t+1} 曲线与 45° 线交于稳态 k*
// 原图：pipeline_typst/macro/figures/fig8_2.png（1334×656 px）
// 绿色曲线为 k_{t+1} 的凹函数，红色直线为 45° 线，交点即 k*；
// 黑色虚线把 k* 分别投到两轴。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 656 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-red = rgb(237, 28, 36)
#let c-green = rgb(38, 179, 74)
#let c-ink = rgb(34, 31, 31)

// 绿色 k_{t+1} 曲线量取点（原图像素坐标）
#let kcurve = ((381,518),(384,508),(389,494),(394,482),(413,436),(432,397),(451,364),(467,340),(489,312),(511,288),(535,268),(559,250),(592,232),(619,222),(645,214),(677,206),(714,202),(758,198),(804,198))

// 实心三角形箭头
#let head(tip, from, len, half) = {
  let (tx, ty) = tip
  let (fx, fy) = from
  let dx = tx - fx
  let dy = ty - fy
  let n = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / n
  let uy = dy / n
  let bx = tx - len * ux
  let by = ty - len * uy
  let px = -uy
  let py = ux
  draw.line(P(tx, ty), P(bx + half * px, by + half * py), P(bx - half * px, by - half * py), close: true, fill: c-ink, stroke: none)
}

#context canvas({
  // 白色满幅底板：固定 bbox，避免画布按内容裁切
  draw.rect(P(0, 0), P(1334, 656), fill: white, stroke: none)

  // 黑色虚线：k* 的水平/竖直投影
  draw.line(P(379, 203), P(699, 203), stroke: (paint: c-ink, thickness: 0.7pt, dash: (2.5pt, 1.9pt)))
  draw.line(P(699, 203), P(699, 523), stroke: (paint: c-ink, thickness: 0.7pt, dash: (2.5pt, 1.9pt)))

  // 坐标轴（带实心箭头）
  draw.line(P(379, 523), P(379, 40), stroke: 0.7pt + c-ink)
  head((379, 28), (379, 44), 14, 6.5)
  draw.line(P(379, 523), P(865, 523), stroke: 0.7pt + c-ink)
  head((877, 523), (862, 523), 14, 6.5)

  // 红色 45° 线
  draw.line(P(382, 520), P(829, 74), stroke: 0.75pt + c-red)

  // 绿色 k_{t+1} 曲线（平滑样条）
  draw.hobby(..kcurve.map(p => P(p.at(0), p.at(1))), stroke: 0.75pt + c-green)

  // 交点小黑点
  draw.circle(P(698.5, 203.5), radius: 2.2 * u * 1cm, fill: c-ink, stroke: none)

  // ---- 文字标注 ----
  draw.content(P(345, 34), text(size: 10pt)[#text(style: "italic")[k]#sub[#text(size: 7pt)[t+1]]], anchor: "center")
  let kstar(x, y) = {
    draw.content(P(x, y), text(size: 10pt, style: "italic")[k], anchor: "center")
    draw.content(P(x + 12, y - 8), text(size: 10pt)[#sym.ast], anchor: "center")
  }
  kstar(356, 205)
  kstar(695, 542)
  draw.content(P(871, 546), text(size: 10pt)[#text(style: "italic")[k]#sub[#text(size: 7pt)[t]]], anchor: "center")
})
