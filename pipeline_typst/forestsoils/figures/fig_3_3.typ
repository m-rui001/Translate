// =====================================================================
// 图 3.3 —— 火烧严重度（Burn Severity）对土壤性质/养分的影响趋势
// 原图：figures/fig_3_3.png（750×764 px，含页面下方正文 6 行）
// 上半：红色系 Cations（实线）、NH4+（点线）、pH（点划线）随火烧重度
//   上升（NH4+ 在 Moderate 后回落）；绿色系 Soil OM（虚线）、Total N
//   （点划线）、Duff（实线）下降。下半：原截图保留的正文段落（引文
//   年份为蓝色链接色），末行在 “repel-” 处被页面边缘裁切。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 750
#let H = 764
#let u = 13.0 / W
#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#111111")
#let red = rgb("#d8281e")
#let green = rgb("#1a8a3a")
#let blueyear = rgb("#2a4ad8")
#let navy = rgb("#2a2a8a")

#let txt(x, y, body, size: 10pt, anchor: "center", fill: ink, weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}
#let curve(pts, col, t: 3.0pt, dash: none) = {
  let s = if dash == none { (paint: col, thickness: t) } else { (paint: col, thickness: t, dash: dash) }
  draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: s)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(22, 8), P(22, 382), P(672, 382), stroke: (paint: ink, thickness: 2.0pt))
  draw.line(P(22, 38), P(40, 38), stroke: (paint: ink, thickness: 1.8pt))
  for xx in (275, 505) {
    draw.line(P(xx, 382), P(xx, 360), stroke: (paint: ink, thickness: 1.8pt))
  }

  // ---------- 红色系曲线 ----------
  curve(((22, 212), (150, 202), (300, 190), (450, 175), (600, 155), (655, 148)), red, t: 3.0pt, dash: (10pt, 5pt))
  curve(((22, 208), (120, 175), (220, 135), (320, 90), (400, 55), (430, 45), (520, 45), (560, 55), (600, 80), (625, 105), (640, 115)), red, t: 3.2pt, dash: (4pt, 4pt))
  curve(((22, 210), (150, 190), (300, 165), (420, 130), (500, 100), (560, 80), (600, 70), (672, 62)), red, t: 3.2pt)
  // ---------- 绿色系曲线 ----------
  curve(((22, 212), (150, 205), (300, 200), (420, 205), (520, 215), (600, 228), (672, 245)), green, t: 2.8pt, dash: (7pt, 4pt))
  curve(((22, 214), (150, 212), (300, 222), (420, 245), (520, 265), (600, 285), (672, 310)), green, t: 2.8pt, dash: (10pt, 5pt))
  curve(((22, 216), (150, 228), (300, 248), (420, 272), (520, 300), (600, 325), (672, 355)), green, t: 3.2pt)

  // ---------- 曲线文字标签 ----------
  txt(648, 58, [阳离子], size: 9.5pt, fill: red, anchor: "west", weight: "bold")
  txt(655, 110, [NH4+], size: 9.5pt, fill: red, anchor: "west", weight: "bold")
  txt(640, 145, [pH], size: 9.5pt, fill: red, anchor: "west", weight: "bold")
  txt(648, 242, [土壤有机质], size: 9.5pt, fill: green, anchor: "west", weight: "bold")
  txt(655, 308, [全氮], size: 9.5pt, fill: green, anchor: "west", weight: "bold")
  txt(662, 352, [枯落物层], size: 9.5pt, fill: green, anchor: "west", weight: "bold")

  // ---------- x 轴标签 ----------
  txt(144, 416, [低], size: 11pt, fill: navy, weight: "bold")
  txt(370, 416, [中], size: 11pt, fill: navy, weight: "bold")
  txt(575, 416, [高], size: 11pt, fill: navy, weight: "bold")
  txt(370, 454, [火烧严重度], size: 11pt, fill: navy, weight: "bold")

  // ---------- 页面下方正文段落（保留原截图全部文字与裁切） ----------
  let body-size = 12.5pt
  let bt(y, content) = draw.content(P(4, y), anchor: "west", text(font: ("Times New Roman", "Noto Serif SC"), size: body-size, fill: ink, content))
  bt(536, [（DeBano 等 #text(fill: blueyear)[1998]#";" Dekker 与 Ritsema #text(fill: blueyear)[1994]#";" Doerr 等])
  bt(574, [#text(fill: blueyear)[2000, 2009]）。土壤斥水性对土壤学家、])
  bt(612, [水文学家、工程师和土地管理者具有重要意义，])
  bt(650, [因为它关系到径流增加和侵蚀加剧。关于土壤])
  bt(688, [斥水性的许多研究都集中在野火后的效应上，])
  bt(726, [因为土壤斥水性——])
})
