// =====================================================================
//  图 ch13_fig03 —— 猕猴大脑皮层视觉/眼动决策相关脑区
//  FEF（额叶眼动区）、LIP（外侧顶内区）、MT（颞中区）、SC（上丘）
//  及相互投射箭头（灰阶脑轮廓示意）
//  原图：figures/ch13_fig03.png（685×453）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 453, wcm: 14.0)
#let (P, rect, circle, txt, ln, arr, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.u)
#set page(width: 14.0cm, height: 453 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(685, 453), fill: white, stroke: none)

  // 脑轮廓（侧面观，黑色粗轮廓）
  let brain = ((95, 230), (70, 190), (68, 140), (92, 90), (140, 52), (200, 34), (260, 48), (310, 62), (360, 50),
    (420, 62), (478, 90), (520, 130), (548, 180), (560, 230), (545, 275), (505, 300), (470, 330),
    (430, 350), (390, 330), (355, 300), (330, 330), (300, 380), (250, 400), (190, 396), (140, 370),
    (105, 330), (88, 285))
  draw.line(..brain.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 5pt), smooth: true, close: true, fill: rgb("#bdbdbd"))

  // 内部灰质分区（浅灰/深灰斑块）
  let region(pts, shade) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), fill: shade, stroke: st(rgb("#9a9a9a"), 1pt), smooth: true, close: true)
  region(((140, 110), (200, 80), (270, 86), (300, 120), (280, 160), (210, 176), (150, 160)), rgb("#8e8e8e"))
  region(((300, 92), (370, 96), (420, 126), (410, 170), (350, 192), (292, 164)), rgb("#d8d8d8"))
  region(((430, 150), (490, 160), (518, 200), (500, 246), (450, 250), (420, 216)), rgb("#8e8e8e"))
  region(((210, 210), (280, 196), (340, 220), (330, 268), (270, 290), (215, 262)), rgb("#d8d8d8"))
  region(((380, 220), (440, 210), (480, 246), (455, 300), (400, 310), (368, 276)), rgb("#8e8e8e"))
  region(((120, 200), (180, 186), (220, 220), (200, 270), (150, 280), (110, 246)), rgb("#d0d0d0"))
  region(((260, 300), (320, 290), (350, 330), (320, 372), (260, 384), (226, 340)), rgb("#d0d0d0"))
  region(((430, 300), (480, 280), (510, 296), (480, 330), (440, 344)), rgb("#d0d0d0"))

  // 脑沟（黑色细线）
  for pts in (((200, 60), (240, 90), (230, 130)), ((330, 70), (360, 110), (340, 150)), ((450, 110), (480, 150), (470, 200)),
    ((170, 300), (220, 320), (240, 360))) {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 3pt), smooth: true)
  }

  // ---------- 脑区标签 ----------
  txt(230, 116, [FEF], size: 22pt, weight: "bold")
  txt(455, 118, [LIP], size: 22pt, weight: "bold")
  txt(470, 210, [MT], size: 22pt, weight: "bold")
  txt(105, 298, [SC], size: 22pt, weight: "bold")

  // ---------- 投射箭头 ----------
  // FEF <-> LIP 双向
  arr((286, 108), (420, 112), col: ink, t: 2.4pt, scale: 0.7, both: true)
  // FEF -> MT
  arr((282, 134), (438, 204), col: ink, t: 2.4pt, scale: 0.7)
  // SC -> FEF
  arr((150, 278), (214, 130), col: ink, t: 2.4pt, scale: 0.7)
  // LIP -> MT（斜向下）
  arr((472, 132), (486, 190), col: ink, t: 2.4pt, scale: 0.7)
})