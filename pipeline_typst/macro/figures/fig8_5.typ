// =====================================================================
// 图 8.5 —— 拉姆齐模型的相图：k̇ = 0 曲线、ċ = 0 曲线与鞍点路径 S
// 原图：pipeline_typst/macro/figures/fig8_5.png（1334×591 px）
// 红色为 k̇ = 0（c = F(k)）曲线，绿色为 ċ = 0 曲线；二者交于稳态 A。
// 黑色直线 S 为鞍点路径，沿线箭头指示运动方向；四个孤立箭头给出
// 各区域的 (k̇, ċ) 符号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 591 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-red = rgb(229, 30, 37)
#let c-green = rgb(38, 179, 74)
#let c-ink = rgb(34, 31, 31)

// 红色 k̇ = 0 曲线与绿色 ċ = 0 曲线量取点（原图像素坐标）
#let kdot0 = ((449,491),(468,442),(488,404),(512,368),(531,346),(544,332),(557,322),(577,308),(608,292),(636,285),(648,284),(671,284),(689,286),(703,290),(717,294),(736,304),(759,318),(784,340),(813,375),(833,406),(853,446),(872,494))
#let cdot0 = ((453,494),(463,492),(477,488),(496,478),(517,462),(534,444),(554,416),(562,402),(577,370),(585,350),(600,302),(613,236),(622,160),(627,64))

// 实心三角形箭头：tip 为尖端、from 为方向参考点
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
  draw.rect(P(0, 0), P(1334, 591), fill: white, stroke: none)

  // A 点的两条黑色点线投影
  draw.line(P(447, 296), P(608, 296), stroke: (paint: c-ink, thickness: 0.85pt, dash: (0.5pt, 2.4pt), cap: "round"))
  draw.line(P(608, 296), P(608, 496), stroke: (paint: c-ink, thickness: 0.85pt, dash: (0.5pt, 2.4pt), cap: "round"))

  // 坐标轴（带实心箭头）
  draw.line(P(447, 496), P(447, 40), stroke: 0.7pt + c-ink)
  head((447, 27), (447, 44), 14, 6.5)
  draw.line(P(447, 496), P(903, 496), stroke: 0.7pt + c-ink)
  head((915, 496), (900, 496), 14, 6.5)

  // 红色 k̇ = 0 曲线与绿色 ċ = 0 曲线
  draw.hobby(..kdot0.map(p => P(p.at(0), p.at(1))), stroke: 0.8pt + c-red)
  draw.hobby(..cdot0.map(p => P(p.at(0), p.at(1))), stroke: 0.8pt + c-green)

  // 鞍点路径 S（过低点 A 的两段直线）
  draw.line(P(447, 496), P(608, 296), stroke: 0.75pt + c-ink)
  draw.line(P(608, 296), P(708, 190), stroke: 0.75pt + c-ink)

  // S 下半段的箭头（指向 A，朝右上）
  for y in (405, 387, 368, 349, 330) {
    let x = 447 + (496 - y) * (161 / 200)
    head((x + 8, y - 10), (x - 4, y + 5), 12, 5.5)
  }
  // S 上半段的箭头（远离 A，朝右上）
  for (x, y) in ((626, 267), (642, 250), (660, 231), (677, 214)) {
    head((x + 9, y - 9), (x - 4, y + 5), 13, 6)
  }

  // ---- 四个区域的孤立方向箭头 ----
  // 左：向上
  draw.line(P(477, 441), P(477, 415), stroke: 0.75pt + c-ink)
  head((477, 400), (477, 418), 13, 6.5)
  // 左下：向右
  draw.line(P(500, 461), P(530, 461), stroke: 0.75pt + c-ink)
  head((544, 461), (528, 461), 13, 6.5)
  // 上方：向左
  draw.line(P(651, 118), P(622, 118), stroke: 0.75pt + c-ink)
  head((608, 118), (624, 118), 13, 6.5)
  // 右侧：向下
  draw.line(P(683, 263), P(683, 292), stroke: 0.75pt + c-ink)
  head((683, 305), (683, 290), 13, 6.5)

  // 稳态 A 的小黑点
  draw.circle(P(608, 296), radius: 5 * u * 1cm, fill: c-ink, stroke: none)

  // ---- 文字标注 ----
  draw.content(P(432, 33), text(size: 10pt, style: "italic")[c], anchor: "center")
  draw.content(P(590, 48), text(size: 10pt)[#text(style: "italic")[ċ] = 0], anchor: "center")
  draw.content(P(910, 517), text(size: 10pt, style: "italic")[k], anchor: "center")
  draw.content(P(601, 516), text(size: 10pt)[#text(style: "italic")[k]#super[#sym.ast]], anchor: "center")
  draw.content(P(432, 294), text(size: 10pt, style: "italic")[c̄], anchor: "center")
  draw.content(P(592, 277), text(font: "Times New Roman", weight: "bold", size: 10pt)[A], anchor: "center")
  draw.content(P(522, 419), text(font: "Times New Roman", style: "italic", size: 10pt)[S], anchor: "center")
  draw.content(P(714, 171), text(font: "Times New Roman", style: "italic", size: 10pt)[S], anchor: "center")
  draw.content(P(843, 297), text(size: 10pt)[#text(style: "italic")[k̇] = 0 (#text(style: "italic")[c] = #text(style: "italic")[F]\(#text(style: "italic")[k]\)], anchor: "center")
})
