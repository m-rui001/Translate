// =====================================================================
// pivot —— 箱体绕接触边枢转（pivot）的力旋量/摩擦锥分析
// 原图：pipeline_typst/manipulation/figures/pivot.png（1498×966 px）
// 红色 Box B 压在米色地面，接触点 A（地面）与 C（手指）；绿色为摩擦锥，
// 蓝/绿/黄箭头为各方向力，右侧与左下为摩擦约束公式。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1498
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 966 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10.5pt, lang: "en")

#let arrowhead(x, y, dx, dy, len: 16, w: 7, col: black) = {
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x, y), P(x - len * ux + w * uy, y - len * uy - w * ux), stroke: (paint: col, thickness: 2.4pt))
  draw.line(P(x, y), P(x - len * ux - w * uy, y - len * uy + w * ux), stroke: (paint: col, thickness: 2.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(1498, 966), fill: white, stroke: none)

  // 地面（米色长条）
  draw.rect(P(225, 665), P(1415, 745), fill: rgb("#fff2cc"), stroke: 3.2pt)

  // 摩擦锥（半透明浅绿）
  draw.line(P(478, 820), P(642, 820), P(560, 675), close: true, fill: rgb("#d9ead3").transparentize(40%), stroke: rgb("#b6d7a8"))
  draw.line(P(560, 675), P(478, 820), stroke: rgb("#b6d7a8"))
  draw.line(P(1020, 160), P(1150, 80), P(1150, 250), close: true, fill: rgb("#d9ead3").transparentize(40%), stroke: rgb("#b6d7a8"))
  draw.line(P(1150, 250), P(1020, 160), stroke: rgb("#b6d7a8"))

  // 红色箱体 Box B（顺时针倾斜约 4°）
  let boxred = rgb("#c00000")
  draw.line(P(520, 195), P(980, 148), P(1035, 622), P(558, 668), close: true, fill: boxred, stroke: 2.4pt)
  draw.line(P(558, 668), P(520, 195), stroke: 2.4pt)
  draw.content(P(585, 225), text(size: 10pt, style: "italic")[Box #text(style: "italic")[B]], anchor: "center")

  // A 点（地面接触点）及 Frame A
  draw.circle(P(555, 665), radius: 9 * u * 1cm, fill: rgb("#34a853"), stroke: none)
  draw.content(P(630, 688), text(size: 10pt)[Frame #text(style: "italic")[A]], anchor: "center")
  // 地面水平摩擦力（蓝箭头）
  draw.line(P(430, 668), P(545, 668), stroke: (paint: rgb("#2e75d6"), thickness: 3.2pt))
  draw.line(P(552, 668), P(535, 656), stroke: (paint: rgb("#2e75d6"), thickness: 3.2pt))
  draw.line(P(552, 668), P(535, 680), stroke: (paint: rgb("#2e75d6"), thickness: 3.2pt))
  // 地面法向力（绿箭头）
  draw.line(P(560, 820), P(560, 682), stroke: (paint: rgb("#34a853"), thickness: 3.2pt))
  draw.line(P(560, 675), P(548, 692), stroke: (paint: rgb("#34a853"), thickness: 3.2pt))
  draw.line(P(560, 675), P(572, 692), stroke: (paint: rgb("#34a853"), thickness: 3.2pt))

  // 重力 mg（黄色箭头）
  draw.line(P(775, 405), P(775, 522), stroke: (paint: rgb("#f1c232"), thickness: 4pt))
  draw.line(P(775, 530), P(762, 512), stroke: (paint: rgb("#f1c232"), thickness: 4pt))
  draw.line(P(775, 530), P(788, 512), stroke: (paint: rgb("#f1c232"), thickness: 4pt))
  draw.content(P(725, 430), text(size: 10pt, style: "italic")[$m g$], anchor: "center")

  // C 点（手指接触点）及 Frame C
  draw.circle(P(1010, 160), radius: 9 * u * 1cm, fill: rgb("#34a853"), stroke: none)
  draw.content(P(900, 140), text(size: 10pt)[Frame #text(style: "italic")[C]], anchor: "center")
  // 手指法向力（绿箭头）
  draw.line(P(1145, 168), P(1028, 168), stroke: (paint: rgb("#34a853"), thickness: 3.2pt))
  draw.line(P(1020, 168), P(1038, 156), stroke: (paint: rgb("#34a853"), thickness: 3.2pt))
  draw.line(P(1020, 168), P(1038, 180), stroke: (paint: rgb("#34a853"), thickness: 3.2pt))
  // 手指切向力（蓝箭头）
  draw.line(P(995, 290), P(1010, 178), stroke: (paint: rgb("#2e75d6"), thickness: 3.2pt))
  draw.line(P(1010, 168), P(997, 183), stroke: (paint: rgb("#2e75d6"), thickness: 3.2pt))
  draw.line(P(1010, 168), P(1023, 183), stroke: (paint: rgb("#2e75d6"), thickness: 3.2pt))

  // 倾斜角 θ ≈ 0 与虚线
  draw.line(P(1035, 620), P(1290, 598), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  draw.content(P(1215, 578), $theta approx 0$, anchor: "center")

  // 力的标注
  draw.content(P(430, 630), $f^A_"ground,x"$, anchor: "center")
  draw.content(P(545, 852), $f^A_"ground,z"$, anchor: "center")
  draw.content(P(1070, 268), $f^C_"finger,x"$, anchor: "center")
  draw.content(P(1200, 165), $f^C_"finger,z"$, anchor: "center")
  draw.content(P(1075, 342), $abs(f^C_"finger,x") <= mu^C f^C_"finger,z"$, anchor: "center")
  draw.content(P(228, 788), $abs(f^A_"ground,x") <= mu^A f^A_"ground,z"$, anchor: "center")
})
