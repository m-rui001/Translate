// =====================================================================
// 图 21.2 —— A：信贷供给收紧（XS 左移），利差 ω 上升
// 原图：pipeline_typst/macro/figures/fig21_2.png（1334×334 px）
// 红色为向下倾斜的信用需求曲线；两条绿色为 XS 与 XS′。
// 画布加高至 460 px 并纵向拉伸图形，使旋转轴标题完整不被裁切。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 460 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
// 原图像素 y（58–322）映射到新画布 y（80–400），纵向放大 1.212 倍
#let Y(y) = 80 + (y - 58) * 1.212
#let c-red = rgb(210, 25, 25)
#let c-green = rgb(30, 160, 55)
#let c-dgreen = rgb(10, 110, 40)

#let red = ((495,140),(530,165),(560,185),(590,205),(620,225),(650,242),(675,262),(695,285),(710,310),(716,322))
#let xs1 = ((678,315),(680,290),(686,268),(695,245),(706,215),(716,180),(724,150),(730,120))
#let xs2 = ((700,315),(703,285),(710,260),(720,235),(732,205),(745,175),(755,150),(763,120))

#context canvas({
  draw.rect(P(0, 0), P(1334, 460), fill: white, stroke: none)

  // 标题
  draw.content(P(615, 28), text(size: 14pt)[A：信贷供给收紧], anchor: "center")

  // 纵轴
  draw.line(P(450, Y(320)), P(450, 80), stroke: 0.7pt)
  draw.line(P(444, 94), P(450, 79), P(456, 94), close: true, fill: black, stroke: none)
  draw.content(P(428, 88), text(size: 13pt, style: "italic")[ω], anchor: "center")
  draw.content(P(330, 240), rotate(-90deg, reflow: true, text(size: 9.5pt, weight: "bold")[利差]), anchor: "center")
  draw.content(P(370, 240), rotate(-90deg, reflow: true, text(size: 9.5pt, weight: "bold")[贷款人与借款人]), anchor: "center")

  // 三条曲线
  draw.hobby(..red.map(p => P(p.at(0), Y(p.at(1)))), stroke: 1pt + c-red)
  draw.hobby(..xs1.map(p => P(p.at(0), Y(p.at(1)))), stroke: 1pt + c-dgreen)
  draw.hobby(..xs2.map(p => P(p.at(0), Y(p.at(1)))), stroke: 1pt + c-green)
  draw.content(P(730, 126), text(size: 13pt)[#text(style: "italic")[XS]′], anchor: "center")
  draw.content(P(810, 126), text(size: 13pt, style: "italic")[XS], anchor: "center")

  // 点 E、E′
  draw.circle(P(690, Y(305)), radius: 3.4 * u, fill: black, stroke: none)
  draw.circle(P(715, Y(322)), radius: 3.4 * u, fill: black, stroke: none)
  draw.content(P(660, 350), text(size: 13pt, style: "italic")[E], anchor: "center")
  draw.content(P(734, 418), text(size: 13pt)[#text(style: "italic")[E]′], anchor: "center")

  // 虚线
  draw.line(P(450, Y(305)), P(690, Y(305)), stroke: 0.7pt, dash: (4pt, 3pt))
  draw.line(P(450, Y(322)), P(715, Y(322)), stroke: 0.7pt, dash: (4pt, 3pt))
  draw.content(P(438, Y(305) - 8), text(size: 10pt)[#text(style: "italic")[ω]#sub[2]], anchor: "east")
  draw.content(P(438, Y(322) + 8), text(size: 10pt)[#text(style: "italic")[ω]#sub[1]], anchor: "east")

  // 左移箭头
  draw.line(P(740, Y(250)), P(722, Y(264)), stroke: 0.9pt)
  draw.line(P(726, Y(254)), P(720, Y(265)), P(732, Y(264)), close: true, fill: black, stroke: none)
})
