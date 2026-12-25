// =====================================================================
// 图 7.6 —— 静态调用百分比与动态调用百分比（处理器对比）
// 原图：figures/7.6.png（759×708 px）
// 青色对角线为 y=x 参考线；红色文字标注各处理器/程序名称。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 759
#set page(width: W*1cm, height: 740 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let CY = rgb("#00FFFF")
#let R = rgb("#FF0000")

// 红色标注：(x, y, 文本, 锚点)
#let labels = (
  (150, 625, "RT", "west"),
  (146, 540, "3230", "west"),
  (320, 508, "Clipper", "west"),
  (320, 396, "80386", "west"),
  (420, 342, "68020", "west"),
  (450, 289, "32015", "west"),
  (582, 296, "3B15", "west"),
  (622, 140, "HCX-9", "west"),
  (658, 42, "VAX-11", "west"),
)

#context canvas({
  draw.rect(P(0, 0), P(759, 740), fill: white, stroke: none)
  draw.line(P(137, 15), P(137, 645), stroke: 1.1pt + K)
  draw.line(P(137, 645), P(732, 645), stroke: 1.1pt + K)
  for (x, t) in ((186, "6"), (312, "7"), (438, "8"), (564, "9"), (690, "10")) {
    draw.line(P(x, 645), P(x, 652), stroke: 1pt + K)
    draw.content(P(x, 678), [#t], anchor: "center")
  }
  for (y, t) in ((94, "3.0"), (265, "2.5"), (436.5, "2.0"), (608, "1.5")) {
    draw.line(P(129, y), P(137, y), stroke: 1pt + K)
    draw.content(P(124, y), [#t], anchor: "east")
  }
  draw.content(P(425, 716), [静态调用（百分比）], anchor: "center")
  draw.content(P(48, 370), text(rotate(-90deg, reflow: true)[动态调用（百分比）]), anchor: "center")
  // 对角参考线
  draw.line(P(143, 627), P(725, 95), stroke: 1.1pt + CY)
  for (x, y, t, anc) in labels {
    draw.content(P(x, y), text(fill: R)[#t], anchor: anc)
  }
})
