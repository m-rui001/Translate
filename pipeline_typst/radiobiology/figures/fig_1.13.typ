// =====================================================================
// 图 1.13 —— 仅放疗（Radiumhemmet 结果）：1910–1923 年各部位癌/肉瘤病例
// 治疗数、治愈数及治愈率统计表。
// 原图：fig_1.13.png（1246×1207 px）
// 纯 CeTZ：表头、竖线分栏、行内容（左对齐病名/行名，右列数字居中）。
// 中文字号按栏宽与行距重排，避免与分隔线和数字重叠。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1246
#let H = 1207
#let wcm = 15
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

// 行文字（左对齐）
#let L(x, y, s, size: 10pt, style: "normal", weight: "regular") = {
  draw.content(P(x, y), text(size: size, style: style, weight: weight)[#s], anchor: "west")
}
// 数字居中
#let C(x, y, s, weight: "regular") = T(x, y, s, size: 10.5pt, weight: weight)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外框与顶部分隔线
  draw.rect(P(8, 10), P(1238, 1198), fill: none, stroke: (paint: black, thickness: 2.4pt))
  draw.line(P(8, 105), P(1238, 105), stroke: (paint: black, thickness: 2pt))

  // 标题（单行）
  T(675, 58, [仅放射治疗（Radiumhemmet 的结果）], size: 14pt)

  // 表头
  T(85, 150, [病例], size: 9pt)
  T(85, 180, [收治], size: 9pt)
  T(85, 210, [年份], size: 9pt)
  T(880, 160, [病例], size: 10pt)
  T(880, 194, [总数], size: 10pt)
  T(1085, 155, [治愈病例], size: 10pt)
  T(1020, 204, [例数], size: 9pt)
  T(1160, 204, [百分比], size: 9pt)
  // 表头竖线
  draw.line(P(168, 105), P(168, 1198), stroke: (paint: black, thickness: 2pt))
  draw.line(P(810, 105), P(810, 1198), stroke: (paint: black, thickness: 2pt))
  draw.line(P(950, 105), P(950, 1198), stroke: (paint: black, thickness: 2pt))
  draw.line(P(1120, 105), P(1120, 1198), stroke: (paint: black, thickness: 2pt))
  draw.line(P(168, 228), P(1238, 228), stroke: (paint: black, thickness: 2pt))
  draw.line(P(950, 180), P(1238, 180), stroke: (paint: black, thickness: 2pt))

  // ================= 内容行 =================

  // 1910–1915 皮肤癌
  L(18, 302, [1910–1915], size: 10.5pt)
  L(180, 302, [皮肤癌], size: 11.5pt, style: "italic")
  L(216, 336, [收治病例总数], size: 10pt)
  C(880, 336, [207])
  C(1035, 336, [142])
  C(1178, 336, [69%])
  L(216, 370, [无淋巴结转移的可手术病例], size: 10pt)
  C(880, 370, [182])
  C(1035, 370, [142])
  C(1178, 370, [78%])

  // 1910–1917 唇癌
  L(18, 434, [1910–1917], size: 10.5pt)
  L(180, 434, [唇癌], size: 11.5pt, style: "italic")
  L(216, 468, [收治病例总数], size: 10pt)
  C(880, 468, [66])
  C(1035, 468, [45])
  C(1178, 468, [68%])
  L(216, 502, [无淋巴结转移的可手术病例], size: 10pt)
  C(880, 502, [52])
  C(1035, 502, [45])
  C(1178, 502, [86%], weight: "bold")

  // 1916–1921 口腔癌
  L(18, 562, [1916–1921], size: 10.5pt)
  L(180, 562, [口腔癌], size: 11.5pt, style: "italic")
  L(180, 594, [（舌癌；舌下癌；下颌癌；颊癌）], size: 9.5pt)
  L(216, 630, [收治病例总数], size: 10pt)
  C(880, 630, [113])
  C(1035, 630, [21])
  C(1178, 630, [18%])
  L(216, 662, [无淋巴结转移病例], size: 10pt)
  C(880, 662, [68])
  C(1035, 662, [21])
  C(1178, 662, [31%])
  L(264, 694, [可手术原发肿瘤], size: 10pt)
  C(880, 694, [29])
  C(1035, 694, [16])
  C(1178, 694, [55%], weight: "bold")
  L(264, 726, [局部复发], size: 10pt)
  C(880, 726, [19])
  C(1035, 726, [4])
  C(1178, 726, [21%])
  L(264, 758, [不可手术原发肿瘤], size: 10pt)
  C(880, 758, [20])
  C(1035, 758, [1])
  C(1178, 758, [5%])
  L(216, 790, [无显性转移的舌癌], size: 10pt, style: "italic")
  C(880, 790, [11])
  C(1035, 790, [6])
  C(1178, 790, [60%])

  // 1914–1923 子宫颈癌
  L(18, 858, [1914–1923], size: 10.5pt)
  L(180, 858, [子宫颈癌], size: 11.5pt, style: "italic")
  L(216, 896, [检查病例总数], size: 10pt)
  C(880, 896, [790])
  C(1035, 896, [163])
  C(1178, 896, [20.6%])
  L(216, 930, [收治病例总数], size: 10pt)
  C(880, 930, [737])
  C(1035, 930, [163])
  C(1178, 930, [21.1%])
  L(216, 964, [可手术及交界病例], size: 10pt, style: "italic")
  C(880, 964, [188])
  C(1035, 964, [76])
  C(1178, 964, [40.4%], weight: "bold")

  // 1913–1921 子宫体癌
  L(18, 1010, [1913–1921], size: 10.5pt)
  L(180, 1010, [子宫体癌], size: 11.5pt, style: "italic")
  L(216, 1044, [检查病例总数（均接受治疗）], size: 10pt)
  C(880, 1044, [46])
  C(1035, 1044, [20])
  C(1178, 1044, [43.5%])
  L(216, 1078, [可手术及交界病例], size: 10pt)
  C(880, 1078, [25])
  C(1035, 1078, [15])
  C(1178, 1078, [60%], weight: "bold")

  // 1910–1922 肉瘤
  L(18, 1120, [1910–1922], size: 10.5pt)
  L(180, 1120, [肉瘤], size: 11.5pt, style: "italic")
  L(216, 1150, [原发肿瘤], size: 10pt, style: "italic")
  C(880, 1150, [238])
  C(1035, 1150, [58])
  C(1178, 1150, [24%])
  L(216, 1180, [术后复发], size: 10pt, style: "italic")
  C(880, 1180, [154])
  C(1035, 1180, [28])
  C(1178, 1180, [18%])
})
