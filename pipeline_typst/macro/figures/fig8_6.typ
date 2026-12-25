// =====================================================================
// 图 8.6 —— 相图（高储蓄/低储蓄情形）：A 为鞍点稳态
// 原图：pipeline_typst/macro/figures/fig8_6.png（1334×595 px）
// 红色 k̇ = 0 拱形曲线、绿色 ċ = 0 曲线交于 A；虚线为 A 的投影；
// 黑色直线段 S 为鞍点路径，沿线箭头指示方向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 595 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-red = rgb(229, 30, 37)
#let c-green = rgb(38, 179, 74)
#let c-ink = rgb(34, 31, 31)

// 红色 k̇ = 0 曲线与绿色 ċ = 0 曲线量取点（原图像素坐标）
#let kdot0 = ((382,493),(398,452),(421,406),(447,368),(464,348),(476,336),(490,324),(510,310),(538,296),(566,288),(597,285),(625,288),(655,298),(685,315),(701,328),(721,346),(749,381),(765,406),(784,442),(805,495))
#let cdot0 = ((390,496),(396,496),(416,494),(457,486),(493,476),(527,464),(531,461),(534,460),(560,448),(595,426),(631,396),(659,365),(675,344),(688,324),(696,310),(714,272),(727,237),(739,192),(746,154),(750,122),(754,60))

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
  draw.rect(P(0, 0), P(1334, 595), fill: white, stroke: none)

  // A 点的两条黑色虚线投影
  draw.line(P(380, 318.5), P(690, 318.5), stroke: (paint: c-ink, thickness: 0.7pt, dash: (2.9pt, 2.5pt)))
  draw.line(P(690, 318.5), P(690, 498), stroke: (paint: c-ink, thickness: 0.7pt, dash: (2.9pt, 2.5pt)))

  // 坐标轴（带实心箭头）
  draw.line(P(380, 498), P(380, 40), stroke: 0.7pt + c-ink)
  head((380, 28), (380, 44), 14, 6.5)
  draw.line(P(380, 498), P(850, 498), stroke: 0.7pt + c-ink)
  head((862, 498), (848, 498), 14, 6.5)

  // 红色 k̇ = 0 曲线与绿色 ċ = 0 曲线
  draw.hobby(..kdot0.map(p => P(p.at(0), p.at(1))), stroke: 0.8pt + c-red)
  draw.hobby(..cdot0.map(p => P(p.at(0), p.at(1))), stroke: 0.8pt + c-green)

  // 鞍点路径 S 的两段直线
  draw.line(P(594, 356), P(690, 318.5), stroke: 0.75pt + c-ink)
  draw.line(P(690, 318.5), P(795, 255), stroke: 0.75pt + c-ink)

  // S 下半段箭头（指向 A，朝右上）
  for (x, y) in ((606, 352), (626, 348), (646, 343), (665, 336)) {
    head((x + 10, y - 4), (x - 6, y + 3), 13, 6)
  }
  // S 上半段箭头（远离 A，朝右上）
  for (x, y) in ((717, 297), (733, 286), (750, 275), (768, 263)) {
    head((x + 9, y - 7), (x - 6, y + 5), 13, 6)
  }

  // ---- 四个区域的孤立方向箭头 ----
  draw.line(P(412, 443), P(412, 418), stroke: 0.75pt + c-ink)
  head((412, 401), (412, 420), 13, 6.5)
  draw.line(P(511, 462), P(540, 462), stroke: 0.75pt + c-ink)
  head((553, 462), (538, 462), 13, 6.5)
  draw.line(P(778, 119), P(748, 119), stroke: 0.75pt + c-ink)
  head((729, 119), (746, 119), 13, 6.5)
  draw.line(P(778, 413), P(778, 443), stroke: 0.75pt + c-ink)
  head((778, 456), (778, 441), 13, 6.5)

  // 稳态 A 的小黑点
  draw.circle(P(690, 318.5), radius: 5 * u * 1cm, fill: c-ink, stroke: none)

  // ---- 文字标注 ----
  draw.content(P(363, 34), text(size: 10pt, style: "italic")[c], anchor: "center")
  draw.content(P(718, 49), text(size: 10pt)[#text(style: "italic")[ċ] = 0], anchor: "center")
  draw.content(P(813, 402), text(size: 10pt)[#text(style: "italic")[k̇] = 0], anchor: "center")
  draw.content(P(844, 518), text(size: 10pt, style: "italic")[k], anchor: "center")
  draw.content(P(690, 518), text(size: 10pt)[#text(style: "italic")[k]#super[#sym.ast]], anchor: "center")
  draw.content(P(364, 315), text(size: 10pt, style: "italic")[c̄], anchor: "center")
  draw.content(P(687, 298), text(font: "Times New Roman", weight: "bold", size: 10pt)[A], anchor: "center")
  draw.content(P(592, 375), text(font: "Times New Roman", style: "italic", size: 10pt)[S], anchor: "center")
  draw.content(P(808, 242), text(font: "Times New Roman", style: "italic", size: 10pt)[S], anchor: "center")
})
