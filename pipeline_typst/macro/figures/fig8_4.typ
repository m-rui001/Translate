// =====================================================================
// 图 8.4 —— 储蓄曲线外移：稳态由 k*_old 移至 k*_new
// 原图：pipeline_typst/macro/figures/fig8_4.png（1334×706 px）
// 蓝色为原 k_{t+1} 曲线、黄色为外移后的新曲线；两条曲线分别与红色
// 45° 线交于 k*_old 与 k*_new。点线阶梯展示从旧稳态向新稳态过渡。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 706 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-red = rgb(229, 30, 37)
#let c-yellow = rgb(247, 191, 19)
#let c-blue = rgb(66, 149, 209)
#let c-ink = rgb(34, 31, 31)

// 黄色（新）与蓝色（旧）k_{t+1} 曲线量取点（原图像素坐标）
#let knew = ((423,599),(440,554),(458,510),(482,461),(504,423),(526,390),(555,354),(585,324),(608,306),(643,282),(670,268),(705,254),(728,248),(765,239),(816,232),(862,229),(917,228))
#let kold = ((422,604),(444,558),(470,508),(490,475),(506,452),(528,424),(557,396),(576,380),(596,368),(623,354),(661,340),(688,332),(720,326),(750,322),(800,318),(852,316),(917,316))
// 过渡阶梯（点线）
#let stairs = ((698, 330), (698, 257), (772, 257), (772, 241), (788, 241), (788, 234), (794, 234))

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
  draw.rect(P(0, 0), P(1334, 706), fill: white, stroke: none)

  // 稳态的黑色虚线投影（旧稳态 k*_old、新稳态 k*_new）
  draw.line(P(420, 330), P(698, 330), stroke: (paint: c-ink, thickness: 0.7pt, dash: (2.8pt, 2.4pt)))
  draw.line(P(698, 330), P(698, 583), stroke: (paint: c-ink, thickness: 0.7pt, dash: (2.8pt, 2.4pt)))
  draw.line(P(420, 233), P(794, 233), stroke: (paint: c-ink, thickness: 0.7pt, dash: (2.8pt, 2.4pt)))
  draw.line(P(794, 233), P(794, 583), stroke: (paint: c-ink, thickness: 0.7pt, dash: (2.8pt, 2.4pt)))

  // 坐标轴（带实心箭头）
  draw.line(P(420, 583), P(420, 40), stroke: 0.7pt + c-ink)
  head((420, 28), (420, 44), 14, 6.5)
  draw.line(P(420, 583), P(992, 583), stroke: 0.7pt + c-ink)
  head((1004, 583), (990, 583), 14, 6.5)

  // 红色 45° 线
  draw.line(P(422, 606), P(947, 82), stroke: 0.75pt + c-red)

  // 新旧两条 k_{t+1} 曲线
  draw.hobby(..kold.map(p => P(p.at(0), p.at(1))), stroke: 0.75pt + c-blue)
  draw.hobby(..knew.map(p => P(p.at(0), p.at(1))), stroke: 0.75pt + c-yellow)

  // 过渡点线阶梯
  draw.line(..stairs.map(p => P(p.at(0), p.at(1))), stroke: (paint: c-ink, thickness: 0.85pt, dash: (0.5pt, 2.6pt), cap: "round"))

  // 两个稳态处的小黑点
  draw.circle(P(698, 330), radius: 2.2 * u * 1cm, fill: c-ink, stroke: none)
  draw.circle(P(794, 233.5), radius: 2.2 * u * 1cm, fill: c-ink, stroke: none)

  // ---- 文字标注 ----
  draw.content(P(382, 34), text(size: 10pt)[#text(style: "italic")[k]#sub[#text(size: 7pt)[t+1]]], anchor: "center")
  draw.content(P(1000, 635), text(size: 10pt)[#text(style: "italic")[k]#sub[#text(size: 7pt)[t]]], anchor: "center")

  // y 轴上的 k*_new 与 k*_old
  draw.content(P(378, 237), text(size: 10pt)[#text(style: "italic")[k]#super[#sym.ast]#sub[#text(size: 7.5pt, style: "italic")[新]]], anchor: "center")
  draw.content(P(376, 336), text(size: 10pt)[#text(style: "italic")[k]#super[#sym.ast]#sub[#text(size: 7.5pt, style: "italic")[旧]]], anchor: "center")

  // x 轴上的 k*_old 与 k*_new
  draw.content(P(693, 638), text(size: 10pt)[#text(style: "italic")[k]#super[#sym.ast]#sub[#text(size: 7.5pt, style: "italic")[旧]]], anchor: "center")
  draw.content(P(797, 636), text(size: 10pt)[#text(style: "italic")[k]#super[#sym.ast]#sub[#text(size: 7.5pt, style: "italic")[新]]], anchor: "center")
})
