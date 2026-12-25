// ============================================================
// 图 1.1 PubMed 历年收录的文章数量（1781–2019）
// 原图：ch01_ch01-0008_0_pubmed-1.png（864×576）
// 依据原图像素量取：灰色面积 + 黑色折线，背景浅灰网格。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, lgray, gridc

#let W = 864
#let H = 576
#let k = kit(W, H, wcm: 11.0)
#let P = k.P
#let rect = k.rect
#let pl = k.pl
#let txt = k.txt
#let hline = k.hline
#let vline = k.vline

#set page(width: 11.0cm, height: 11.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

// 折线采样点（原图像素坐标，已按曲线形状逐点量取）
#let curve-pts = (
  (186, 469), (617, 468), (629, 447), (641, 435), (653, 434), (665, 429),
  (677, 411), (689, 399), (701, 390), (713, 381), (725, 366), (737, 343),
  (749, 333), (761, 319), (773, 284), (785, 216), (797, 129), (809, 68), (816, 59),
)
// 横轴刻度（年份 → 像素 x）：1800/1850/1900/1950/2000
#let xticks = ((235, "1800"), (367, "1850"), (500, "1900"), (633, "1950"), (765, "2000"))
// 纵轴刻度（值 → 像素 y），每 250000 一格
#let yticks = ((469, "0"), (392, "250000"), (314, "500000"), (236, "750000"), (158, "1000000"), (79, "1250000"))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 背景网格 ----
  for (x, _) in xticks { vline(x, 41, 470, col: gridc, t: 0.5pt) }
  for (y, _) in yticks { hline(169, 833, y, col: gridc, t: 0.5pt) }
  // 次网格
  for x in (169, 302, 434, 567, 700, 833) { vline(x, 41, 470, col: gridc, t: 0.5pt) }
  for y in (119, 197, 275, 353, 431) { hline(169, 833, y, col: gridc, t: 0.5pt) }

  // ---- 灰色面积 + 黑色曲线 ----
  let area = ((186, 469),) + curve-pts + ((816, 469),)
  pl(area, fill: rgb("#c9c9c9"), stroke: none, close: true)
  pl(curve-pts, stroke: st(rgb("#222222"), 0.9pt))

  // ---- 刻度文字 ----
  for (x, s) in xticks { txt(x, 497, s, size: 8pt, fill: rgb("#4d4d4d")) }
  for (y, s) in yticks { txt(160, y, s, size: 8pt, fill: rgb("#4d4d4d"), anchor: "east") }
})
