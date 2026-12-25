// =====================================================================
// 图 9.1 —— 储蓄率上升：稳态由 k*_old 移至 k*_new
// 原图：pipeline_typst/macro/figures/fig9_1.png（1334×686 px）
// 黄色为外移后的新 k_{t+1} 曲线、绿色为原曲线，红色为 45° 线；
// 虚线标出 k_0 与两个稳态；点线阶梯展示从 k_0 出发的迭代路径。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 686 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-red = rgb(229, 30, 37)
#let c-yellow = rgb(247, 191, 19)
#let c-green = rgb(38, 179, 74)
#let c-ink = rgb(34, 31, 31)
#let c-dash = rgb(60, 60, 60)

// 黄色（新）与绿色（旧）k_{t+1} 曲线量取点（原图像素坐标）
#let knew = ((345,606),(366,548),(382,510),(402,469),(425,428),(451,390),(475,360),(505,328),(526,310),(556,290),(573,280),(604,264),(650,248),(689,240),(735,233),(800,229),(841,229))
#let kold = ((348,602),(364,566),(387,521),(409,483),(428,455),(455,422),(477,400),(502,380),(524,366),(548,354),(580,342),(612,333),(647,326),(689,322),(733,318),(841,316))
// 点线迭代阶梯（从 45° 线上的 (k_0,k_0) 出发逐步逼近 k*_new）
#let stairs = ((459, 495), (459, 418), (536, 418), (536, 361), (594, 361), (594, 337), (617, 337), (617, 332), (622, 332))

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
  draw.rect(P(0, 0), P(1334, 686), fill: white, stroke: none)

  // 黑色虚线：k_0、k*_new、k*_old 的投影
  draw.line(P(459, 495), P(459, 609), stroke: (paint: c-dash, thickness: 0.8pt, dash: (2.9pt, 2.5pt)))
  draw.line(P(344, 331), P(622, 331), stroke: (paint: c-dash, thickness: 0.8pt, dash: (2.9pt, 2.5pt)))
  draw.line(P(622, 331), P(622, 609), stroke: (paint: c-dash, thickness: 0.8pt, dash: (2.9pt, 2.5pt)))
  draw.line(P(344, 235), P(719, 235), stroke: (paint: c-dash, thickness: 0.8pt, dash: (2.9pt, 2.5pt)))
  draw.line(P(719, 235), P(719, 609), stroke: (paint: c-dash, thickness: 0.8pt, dash: (2.9pt, 2.5pt)))

  // 坐标轴（带实心箭头）
  draw.line(P(344, 609.5), P(344, 40), stroke: 0.7pt + c-ink)
  head((344, 28), (344, 44), 14, 6.5)
  draw.line(P(344, 609.5), P(915, 609.5), stroke: 0.7pt + c-ink)
  head((927, 609.5), (912, 609.5), 14, 6.5)

  // 红色 45° 线
  draw.line(P(346, 608), P(871, 83), stroke: 0.8pt + c-red)

  // 新旧两条 k_{t+1} 曲线
  draw.hobby(..kold.map(p => P(p.at(0), p.at(1))), stroke: 0.8pt + c-green)
  draw.hobby(..knew.map(p => P(p.at(0), p.at(1))), stroke: 0.8pt + c-yellow)

  // 点线迭代阶梯
  draw.line(..stairs.map(p => P(p.at(0), p.at(1))), stroke: (paint: c-ink, thickness: 0.85pt, dash: (0.5pt, 2.2pt), cap: "round"))

  // 两个稳态处的小黑点
  draw.circle(P(622, 331), radius: 2.5 * u * 1cm, fill: c-ink, stroke: none)
  draw.circle(P(719, 235), radius: 2.5 * u * 1cm, fill: c-ink, stroke: none)

  // ---- 文字标注 ----
  draw.content(P(303, 34), text(size: 10pt)[#text(style: "italic")[k]#sub[#text(size: 7pt)[t+1]]], anchor: "center")
  draw.content(P(916, 635), text(size: 10pt)[#text(style: "italic")[k]#sub[#text(size: 7pt)[t]]], anchor: "center")

  let kstar-sub(x, y, subtxt) = {
    draw.content(P(x, y), text(size: 10pt)[#text(style: "italic")[k]#super[#sym.ast]#sub[#text(size: 7.5pt, style: "italic")[#subtxt]]], anchor: "center")
  }
  // y 轴上的两个稳态标签
  kstar-sub(303, 232, [旧])
  kstar-sub(303, 331, [新])
  // x 轴上的 k_0、k*_new、k*_old
  draw.content(P(460, 634), text(size: 10pt)[#text(style: "italic")[k]#sub[#text(size: 7pt)[0]]], anchor: "center")
  kstar-sub(619, 634, [新])
  kstar-sub(716, 634, [旧])
})
