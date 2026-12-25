// =====================================================================
// 图 2.5 —— 索洛模型中的净储蓄与资本增长
// 原图：pipeline_typst/macro/figures/fig2_5.png（1334×611 px）
// 红色 s·f(k)/k 曲线与黄色 n+δ 水平线相交于 k*；k<k* 时增长率为正，
// k>k* 时为负。坐标沿用原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 611 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-red = rgb(229, 30, 37)
#let c-yellow = rgb(247, 191, 19)
#let c-ink = rgb(34, 31, 31)

// 红色 s·f(k)/k 曲线量取点（原图像素坐标）
#let sf = ((469,88),(532,169),(550,192),(579,226),(589,236),(624,272),(643,288),(649,294),(664,306),(668,308),(672,312),(676,314),(680,316),(686,322),(698,330),(704,332),(706,334),(732,350),(754,360),(777,370),(801,380),(827,388),(853,394))

// 实心三角形箭头：tip 为尖端，dir 为指向（"up"/"down"/"left"/"right"）
#let tri(tip, dir, len: 12, half: 6) = {
  let (x, y) = tip
  if dir == "up" {
    draw.line(P(x, y), P(x - half, y + len), P(x + half, y + len), close: true, fill: c-ink, stroke: none)
  } else if dir == "down" {
    draw.line(P(x, y), P(x - half, y - len), P(x + half, y - len), close: true, fill: c-ink, stroke: none)
  } else if dir == "right" {
    draw.line(P(x, y), P(x - len, y - half), P(x - len, y + half), close: true, fill: c-ink, stroke: none)
  } else {
    draw.line(P(x, y), P(x + len, y - half), P(x + len, y + half), close: true, fill: c-ink, stroke: none)
  }
}

#context canvas({
  // 白色满幅底板：固定 bbox，避免画布按内容裁切
  draw.rect(P(0, 0), P(1334, 611), fill: white, stroke: none)

  // 两条竖直虚线（k_poor 与 k*）
  draw.line(P(475.5, 90), P(475.5, 480), stroke: (paint: c-ink, thickness: 0.8pt, dash: (3pt, 2.6pt)))
  draw.line(P(629.5, 277), P(629.5, 480), stroke: (paint: c-ink, thickness: 0.8pt, dash: (3pt, 2.6pt)))

  // 黄色 n+δ 水平线
  draw.line(P(452, 275.5), P(853, 275.5), stroke: 0.9pt + c-yellow)

  // 红色 s·f(k)/k 曲线
  draw.hobby(..sf.map(p => P(p.at(0), p.at(1))), stroke: 0.9pt + c-red)

  // 坐标轴（带实心箭头）
  draw.line(P(452, 488), P(452, 30), stroke: 0.8pt + c-ink)
  tri((452, 19), "up", len: 15, half: 6.5)
  draw.line(P(452, 488), P(912, 488), stroke: 0.8pt + c-ink)
  tri((921, 488), "right", len: 15, half: 6.5)

  // 竖直双向箭头（增长率正/负区间）
  draw.line(P(523, 174), P(523, 260), stroke: 0.8pt + c-ink)
  tri((523, 167), "up", len: 12, half: 5.5)
  tri((523, 267), "down", len: 12, half: 5.5)
  draw.line(P(806, 290), P(806, 367), stroke: 0.8pt + c-ink)
  tri((806, 283), "up", len: 12, half: 5.5)
  tri((806, 373), "down", len: 12, half: 5.5)

  // 横轴上的小箭头（k* 左侧向右、右侧向左）
  for x in (504, 535, 568, 600) {
    tri((x + 5, 488), "right", len: 10, half: 5)
  }
  for x in (660, 693, 726, 759) {
    tri((x - 5, 488), "left", len: 10, half: 5)
  }

  // ---- 文字标注 ----
  // 纵轴标题（旋转 90°）
  draw.content(P(429, 254), rotate(-90deg, reflow: true, text(size: 8pt)[净储蓄]), anchor: "center")

  // Growth rate > 0
  draw.content(P(568, 131), text(size: 8pt, style: "italic")[增长], anchor: "center")
  draw.content(P(566, 162), text(size: 8pt, style: "italic")[率], anchor: "center")
  draw.content(P(631, 152), text(size: 8pt)[> 0], anchor: "center")

  // n + δ
  draw.content(P(892, 276), text(size: 8.5pt)[#text(style: "italic")[n] + #text(style: "italic")[δ]], anchor: "center")

  // Growth rate < 0
  draw.content(P(852, 317), text(size: 8pt, style: "italic")[增长], anchor: "center")
  draw.content(P(850, 344), text(size: 8pt, style: "italic")[率], anchor: "center")
  draw.content(P(923, 336), text(size: 8pt)[< 0], anchor: "center")

  // s·f(k)/k
  draw.content(P(905, 393), text(size: 8.5pt, style: "italic")[s·f(k)/k], anchor: "center")

  // 横轴标签：k_poor、k*、k
  draw.content(P(487, 508), text(size: 11pt, style: "italic")[k#sub[#text(size: 7.5pt, style: "italic")[贫困]]], anchor: "center")
  draw.content(P(633, 506), text(size: 11pt, style: "italic")[#text(style: "italic")[k]#super[#sym.ast]], anchor: "center")
  draw.content(P(918, 510), text(size: 11pt, style: "italic")[k], anchor: "center")
})
