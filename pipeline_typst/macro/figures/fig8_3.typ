// =====================================================================
// 图 8.3 —— 从 k_0 出发的资本存量迭代：阶梯式收敛到稳态 k*
// 原图：pipeline_typst/macro/figures/fig8_3.png（1334×696 px）
// 绿色 k_{t+1} 曲线与红色 45° 线的交点给出 k*；
// 黑点线阶梯依次给出 k_0 → k_1 → k_2 → k_3 → k*，虚线标出 k*。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 696 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-red = rgb(237, 28, 36)
#let c-green = rgb(38, 179, 74)
#let c-ink = rgb(34, 31, 31)

// 绿色 k_{t+1} 曲线量取点（原图像素坐标）
#let kcurve = ((394,494),(407,458),(424,416),(440,384),(460,348),(479,320),(497,298),(523,270),(542,254),(570,236),(595,222),(617,214),(646,204),(674,198),(711,194),(749,191),(794,190))
// 阶梯折线：k_0 向上/向右逐步逼近 k*
#let stairs = ((488, 497), (488, 315), (576, 315), (576, 232), (660, 232), (660, 201), (690, 201), (690, 197), (698, 197))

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
  draw.rect(P(0, 0), P(1334, 696), fill: white, stroke: none)

  // k* 的两条黑色虚线
  draw.line(P(393, 196), P(699, 196), stroke: (paint: c-ink, thickness: 0.7pt, dash: (2.8pt, 2.4pt)))
  draw.line(P(699, 196), P(699, 497), stroke: (paint: c-ink, thickness: 0.7pt, dash: (2.8pt, 2.4pt)))

  // 坐标轴（带实心箭头）
  draw.line(P(393, 497), P(393, 40), stroke: 0.7pt + c-ink)
  head((393, 28), (393, 44), 14, 6.5)
  draw.line(P(393, 497), P(850, 497), stroke: 0.7pt + c-ink)
  head((862, 497), (848, 497), 14, 6.5)

  // 红色 45° 线
  draw.line(P(395, 496), P(818, 73), stroke: 0.75pt + c-red)

  // 绿色 k_{t+1} 曲线
  draw.hobby(..kcurve.map(p => P(p.at(0), p.at(1))), stroke: 0.75pt + c-green)

  // 黑点线阶梯
  draw.line(..stairs.map(p => P(p.at(0), p.at(1))), stroke: (paint: c-ink, thickness: 0.85pt, dash: (0.5pt, 2.6pt), cap: "round"))

  // 交点小黑点
  draw.circle(P(698.5, 196.5), radius: 2.2 * u * 1cm, fill: c-ink, stroke: none)

  // ---- 文字标注 ----
  draw.content(P(361, 34), text(size: 10pt)[#text(style: "italic")[k]#sub[#text(size: 7pt)[t+1]]], anchor: "center")
  draw.content(P(361, 197), text(size: 10pt)[#text(style: "italic")[k]#super[#sym.ast]], anchor: "center")
  draw.content(P(485, 521), text(size: 10pt)[#text(style: "italic")[k]#sub[#text(size: 7pt)[0]]], anchor: "center")
  draw.content(P(696, 521), text(size: 10pt)[#text(style: "italic")[k]#super[#sym.ast]], anchor: "center")
  draw.content(P(856, 523), text(size: 10pt)[#text(style: "italic")[k]#sub[#text(size: 7pt)[t]]], anchor: "center")
})
