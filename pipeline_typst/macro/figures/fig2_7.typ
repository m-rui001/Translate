// =====================================================================
// 图 2.7 —— 黄金律储蓄率与消费：c(s) 的峰值位于 s_gold
// 原图：pipeline_typst/macro/figures/fig2_7.png（1334×619 px）
// 红色倒 U 形曲线 c(s) 按原图像素逐点量取并做 RDP 简化；
// 峰值 (s_gold, c_gold) 用黑色虚线投向两轴。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 619 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-red = rgb(229, 30, 37)
#let c-ink = rgb(34, 31, 31)

// 红色 c(s) 曲线量取点（原图像素坐标）
#let ccurve = ((477,492),(480,486),(489,463),(500,438),(509,421),(521,400),(533,381),(545,366),(556,353),(572,336),(584,326),(602,313),(613,307),(630,298),(649,292),(662,289),(678,287),(693,286),(709,288),(726,291),(741,296),(756,303),(768,309),(784,320),(795,328),(811,342),(823,356),(835,370),(848,388),(860,407),(868,422),(880,446),(888,465),(897,488),(901,495))

// 实心三角形箭头
#let tri(tip, dir, len, half) = {
  let (x, y) = tip
  if dir == "up" {
    draw.line(P(x, y), P(x - half, y + len), P(x + half, y + len), close: true, fill: c-ink, stroke: none)
  } else {
    draw.line(P(x, y), P(x - len, y - half), P(x - len, y + half), close: true, fill: c-ink, stroke: none)
  }
}

#context canvas({
  // 白色满幅底板：固定 bbox，避免画布按内容裁切
  draw.rect(P(0, 0), P(1334, 619), fill: white, stroke: none)

  // 峰值处的两条黑色虚线
  draw.line(P(476, 285), P(688, 285), stroke: (paint: c-ink, thickness: 0.7pt, dash: (3pt, 2.8pt)))
  draw.line(P(688, 286), P(688, 499), stroke: (paint: c-ink, thickness: 0.7pt, dash: (3pt, 2.8pt)))

  // 红色 c(s) 曲线
  draw.hobby(..ccurve.map(p => P(p.at(0), p.at(1))), stroke: 0.9pt + c-red)

  // 坐标轴（带实心箭头）
  draw.line(P(475.5, 499), P(475.5, 40), stroke: 0.8pt + c-ink)
  tri((475.5, 26), "up", 15, 9)
  draw.line(P(475.5, 499), P(934, 499), stroke: 0.8pt + c-ink)
  tri((945, 499), "right", 12, 6)

  // ---- 文字标注 ----
  draw.content(P(460, 35), text(size: 10pt, style: "italic")[c], anchor: "center")
  draw.content(P(452, 284), text(size: 10pt, style: "italic")[c#sub[#text(size: 7.5pt, style: "italic")[黄金]]], anchor: "east")
  draw.content(P(689, 521), text(size: 10pt, style: "italic")[s#sub[#text(size: 7.5pt, style: "italic")[黄金]]], anchor: "center")
  draw.content(P(940, 514), text(size: 10pt, style: "italic")[s], anchor: "center")
})
