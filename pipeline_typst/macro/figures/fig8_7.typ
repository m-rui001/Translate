// =====================================================================
// 图 8.7 —— 线性技术下的相图：ċ = 0 与 i̇ = 0 直线交于 A
// 原图：pipeline_typst/macro/figures/fig8_7.png（1334×518 px）
// 红色 ċ = 0 直线（c = [(n(n+ρ))/(r−ρ)] f）与绿色 i̇ = 0 直线
// （c = y + rf）交于 A；黑色直线段 S 为鞍点路径，箭头指示运动方向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 518 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-red = rgb(229, 30, 37)
#let c-green = rgb(38, 179, 74)
#let c-ink = rgb(34, 31, 31)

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
  draw.rect(P(0, 0), P(1334, 518), fill: white, stroke: none)

  // 坐标轴（带实心箭头）
  draw.line(P(536, 410), P(536, 40), stroke: 0.7pt + c-ink)
  head((536, 28), (536, 44), 14, 6.5)
  draw.line(P(345, 410), P(912, 410), stroke: 0.7pt + c-ink)
  head((925, 410), (910, 410), 14, 6.5)

  // 红色 ċ = 0 直线与绿色 i̇ = 0 直线
  draw.line(P(537, 409), P(845, 102), stroke: 0.8pt + c-red)
  draw.line(P(460, 332), P(845, 208), stroke: 0.8pt + c-green)

  // 鞍点路径 S（两段直线）
  draw.line(P(575, 331), P(687, 260), stroke: 0.75pt + c-ink)
  draw.line(P(687, 260), P(836, 159), stroke: 0.75pt + c-ink)

  // S 下半段箭头（指向 A，朝右上）
  for (x, y) in ((591, 321), (609, 308), (629, 295), (651, 281)) {
    head((x + 9, y - 6), (x - 6, y + 4), 13, 6)
  }
  // S 上半段箭头（远离 A，朝右上）
  for (x, y) in ((726, 236), (753, 221), (775, 208), (796, 193)) {
    head((x + 9, y - 6), (x - 6, y + 4), 13, 6)
  }

  // ---- 四个区域的孤立方向箭头 ----
  draw.line(P(562, 319), P(562, 292), stroke: 0.75pt + c-ink)
  head((562, 277), (562, 293), 13, 6.5)
  draw.line(P(558, 374), P(586, 374), stroke: 0.75pt + c-ink)
  head((599, 374), (584, 374), 13, 6.5)
  draw.line(P(826, 138), P(797, 138), stroke: 0.75pt + c-ink)
  head((782, 138), (798, 138), 13, 6.5)
  draw.line(P(826, 196), P(826, 225), stroke: 0.75pt + c-ink)
  head((826, 239), (826, 224), 13, 6.5)

  // 稳态 A 的小黑点
  draw.circle(P(687, 260), radius: 5 * u * 1cm, fill: c-ink, stroke: none)

  // ---- 文字标注 ----
  draw.content(P(518, 34), text(size: 10pt, style: "italic")[c], anchor: "center")
  draw.content(P(917, 432), text(size: 10pt, style: "italic")[f], anchor: "center")
  draw.content(P(522, 298), text(size: 10pt, style: "italic")[y], anchor: "center")
  draw.content(P(680, 243), text(font: "Times New Roman", weight: "bold", size: 10pt)[A], anchor: "center")
  draw.content(P(562, 347), text(font: "Times New Roman", style: "italic", size: 10pt)[S], anchor: "center")
  draw.content(P(848, 161), text(font: "Times New Roman", style: "italic", size: 10pt)[S], anchor: "center")

  // ċ = 0 及其表达式
  draw.content(P(816, 91), text(size: 10pt)[#text(style: "italic")[ċ] = 0], anchor: "center")
  draw.content(P(852, 114), text(size: 10pt)[(], anchor: "center")
  draw.content(P(865, 113), text(size: 11pt, style: "italic")[c], anchor: "center")
  draw.content(P(885, 114), text(size: 10pt)[=], anchor: "center")
  draw.content(P(939, 99), text(size: 10pt)[#text(style: "italic")[n]\(#text(style: "italic")[n] + #text(style: "italic")[ρ]\)], anchor: "center")
  draw.line(P(894, 116), P(992, 116), stroke: 0.6pt + c-ink)
  draw.content(P(944, 132), text(size: 10pt)[#text(style: "italic")[r] − #text(style: "italic")[ρ]], anchor: "center")
  draw.content(P(1005, 111), text(size: 11pt, style: "italic")[f], anchor: "center")
  draw.content(P(1018, 114), text(size: 10pt)[)], anchor: "center")

  // i̇ = 0 及其表达式
  draw.content(P(424, 332), text(size: 10pt)[#text(style: "italic")[i̇] = 0], anchor: "center")
  draw.content(P(428, 364), text(size: 10pt)[(#text(style: "italic")[c] = #text(style: "italic")[y] + #text(style: "italic")[r]#text(style: "italic")[f])], anchor: "center")
})
