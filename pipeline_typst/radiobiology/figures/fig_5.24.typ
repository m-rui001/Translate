// =====================================================================
// 图 5.24 —— 晚期/慢性正常组织反应（Late/chronic normal tissue responses）时间轴
// 原图：fig_5.24.png（933×781 px）
// 纯 CeTZ 手绘：Months→Years→Decades 圆角框；两条带缺口横幅；
// 底部圆角框内血管/实质损伤→萎缩/纤维化/坏死→功能障碍。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 781
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 水平细箭头
#let thin-arrow(x1, y, x2, color: rgb("#222222")) = {
  draw.line(P(x1, y), P(x2, y), stroke: (paint: color, thickness: 1.6pt))
  draw.line(P(x2, y), P(x2 - 18, y - 8), stroke: (paint: color, thickness: 1.6pt))
  draw.line(P(x2, y), P(x2 - 18, y + 8), stroke: (paint: color, thickness: 1.6pt))
}

// 左端内凹、右端尖出的长横幅（chevron banner）
#let banner(y1, y2, color, label) = {
  let tip = 32
  let notch = 34
  let ymid = (y1 + y2) / 2
  let pts = (
    P(36 + notch, y1), P(930 - tip, y1), P(930, ymid), P(930 - tip, y2),
    P(36 + notch, y2), P(36, ymid),
  )
  draw.line(..pts, close: true, fill: color, stroke: none)
  T(478, ymid, label, size: 11pt, fill: white)
}

// 紫色粗下箭头
#let down-arrow(cx, y1, y2, color: rgb("#9a4d9c")) = {
  draw.rect(P(cx - 12, y1), P(cx + 12, y2 - 22), fill: color, stroke: none)
  draw.line(P(cx - 26, y2 - 22), P(cx + 26, y2 - 22), P(cx, y2), close: true, fill: color, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  T(466, 28, [晚期/慢性正常组织反应], size: 12pt)

  // 时间轴圆角框
  draw.rect(P(10, 60), P(924, 176), fill: white, stroke: (paint: rgb("#8a2f8d"), thickness: 1.6pt), radius: 8pt)
  T(78, 118, [数月], size: 11pt)
  thin-arrow(190, 118, 326)
  T(465, 118, [数年], size: 11pt)
  thin-arrow(568, 118, 708)
  T(790, 118, [数十年], size: 11pt)

  // 两条横幅
  banner(205, 262, rgb("#1f4e9c"), [修复与重塑循环])
  banner(290, 347, rgb("#8e3a96"), [慢性炎症])

  // 底部圆角框
  draw.rect(P(206, 386), P(738, 764), fill: rgb("#edf3fa"), stroke: (paint: rgb("#8a2f8d"), thickness: 1.4pt), radius: 10pt)
  T(472, 430, [血管与实质损伤], size: 10pt)
  T(472, 454, [成纤维细胞分化], size: 10pt)
  T(472, 478, [巨噬细胞募集], size: 10pt)
  down-arrow(472, 496, 578)
  T(472, 596, [萎缩/纤维化/坏死], size: 10pt)
  down-arrow(472, 612, 694)
  T(472, 714, [功能障碍/功能丧失], size: 10pt)
})
