// =====================================================================
// 图 11.3 —— T′ 冲击下债券与储蓄的两段式路径
// 原图：pipeline_typst/macro/figures/fig11_3.png（1334×752 px）
// 上：债券先升后降，在 T 时刻回到 0；下：储蓄先升后出现跳跃下降再降。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 752 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(200, 20, 20)

#context canvas({
  draw.rect(P(0, 0), P(1334, 752), fill: white, stroke: none)

  // ---------- 上：债券 ----------
  draw.line(P(493, 333), P(493, 25), stroke: 0.7pt)
  draw.line(P(487, 36), P(493, 24), P(499, 36), close: true, fill: black, stroke: none)
  draw.line(P(493, 333), P(802, 333), stroke: 0.7pt)
  draw.line(P(792, 328), P(805, 333), P(792, 338), close: true, fill: black, stroke: none)
  draw.content(P(425, 35), text(size: 11pt, style: "italic")[债券], anchor: "center")
  draw.content(P(464, 333), text(size: 10pt)[#text(style: "italic")[b]#sub[0]], anchor: "center")
  draw.content(P(813, 333), text(size: 10pt, style: "italic")[t], anchor: "center")
  draw.content(P(597, 355), text(size: 10pt)[#text(style: "italic")[T]#super[′]], anchor: "center")
  draw.content(P(694, 355), text(size: 10pt, style: "italic")[T], anchor: "center")
  // 第一段：加速上升至 T′ 峰值；第二段：平滑回落至 T
  draw.hobby(P(495, 335), P(530, 328), P(565, 305), P(585, 275), P(591, 245), P(593, 210), stroke: 1pt + red)
  draw.hobby(P(593, 210), P(620, 215), P(650, 229), P(675, 258), P(690, 295), P(696, 333), stroke: 1pt + red)
  // 点线
  draw.line(P(593, 210), P(593, 333), stroke: 0.7pt, dash: (1.2pt, 2pt))
  draw.line(P(696, 333), P(696, 400), stroke: 0.7pt, dash: (1.2pt, 2pt))

  // ---------- 下：储蓄 ----------
  draw.line(P(493, 533), P(802, 533), stroke: 0.7pt)
  draw.line(P(792, 528), P(805, 533), P(792, 538), close: true, fill: black, stroke: none)
  draw.line(P(493, 380), P(493, 690), stroke: 0.7pt)
  draw.line(P(487, 392), P(493, 379), P(499, 392), close: true, fill: black, stroke: none)
  draw.line(P(487, 678), P(493, 691), P(499, 678), close: true, fill: black, stroke: none)
  draw.content(P(425, 678), text(size: 11pt, style: "italic")[储蓄], anchor: "center")
  draw.content(P(464, 501), text(size: 10pt)[#text(style: "italic")[s]#sub[0]], anchor: "center")
  draw.content(P(813, 533), text(size: 10pt, style: "italic")[t], anchor: "center")
  draw.content(P(597, 555), text(size: 10pt)[#text(style: "italic")[T]#super[′]], anchor: "center")
  draw.content(P(694, 555), text(size: 10pt, style: "italic")[T], anchor: "center")
  // 上升段
  draw.hobby(P(495, 500), P(530, 496), P(565, 480), P(585, 460), P(591, 445), P(593, 435), stroke: 1pt + red)
  // 跳跃后的下降段
  draw.hobby(P(593, 595), P(615, 598), P(645, 608), P(670, 625), P(688, 645), P(696, 650), stroke: 1pt + red)
  // 点线（T′ 与 T）
  draw.line(P(593, 400), P(593, 660), stroke: 0.7pt, dash: (1.2pt, 2pt))
  draw.line(P(696, 333), P(696, 676), stroke: 0.7pt, dash: (1.2pt, 2pt))
})
