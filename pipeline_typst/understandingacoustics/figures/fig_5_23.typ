// =====================================================================
// 图 5.23 —— 单质相图示意：α, β, γ, δ 四个相及其晶体结构（单胞形状与每个单胞原子数）
// 原图：pipeline_typst/understandingacoustics/figures/fig_5_23.png（753×659 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 753
#let Hp = 659
#let Wc = 12.5
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "en")

#let ink = luma(35)

// 带高光的原子球
#let atom(x, y, r, base, dark) = {
  draw.circle(P(x, y), radius: r * u, fill: base, stroke: 0.5pt + dark)
  draw.circle(P(x - r * 0.3, y - r * 0.3), radius: r * 0.32 * u, fill: white.transparentize(55%), stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)
  draw.rect(P(2, 2), P(750, 656), stroke: 0.8pt + ink, fill: none)
  // 四边刻度
  for i in range(1, 14) {
    let x = i * 50 + 5
    draw.line(P(x, 2), P(x, 12), stroke: 0.7pt + ink)
    draw.line(P(x, 656), P(x, 646), stroke: 0.7pt + ink)
  }
  for i in range(1, 13) {
    let y = i * 50 + 5
    draw.line(P(2, y), P(12, y), stroke: 0.7pt + ink)
    draw.line(P(750, y), P(740, y), stroke: 0.7pt + ink)
  }

  // ---------- 相界曲线（阶梯状） ----------
  // 左段：从低温相向 β 相上升的平滑段
  draw.bezier(P(125, 550), P(240, 515), P(340, 500), P(398, 484), stroke: 1.4pt + ink)
  // β 竖直段（下方实线、上方点线）
  draw.line(P(400, 482), P(400, 430), stroke: 1.5pt + ink)
  draw.line(P(400, 430), P(400, 362), stroke: (paint: ink, thickness: 1.3pt, dash: (1.5pt, 3pt)))
  // β 台阶向右上折
  draw.line(P(400, 362), P(406, 340), P(455, 330), P(474, 316), P(488, 305), stroke: 1.4pt + ink)
  draw.line(P(488, 305), P(490, 292), stroke: 1.4pt + ink)
  // γ 左边竖直点线
  draw.line(P(490, 292), P(490, 258), stroke: (paint: ink, thickness: 1.3pt, dash: (1.5pt, 3pt)))
  // γ 底边斜线
  draw.bezier(P(490, 258), P(530, 250), P(560, 238), P(585, 220), stroke: 1.4pt + ink)
  // δ 左边竖直点线
  draw.line(P(590, 218), P(595, 200), P(595, 95), stroke: (paint: ink, thickness: 1.3pt, dash: (1.5pt, 3pt)))
  // δ 顶部边界
  draw.bezier(P(595, 95), P(595, 60), P(598, 50), P(615, 50), stroke: 1.4pt + ink)
  draw.bezier(P(615, 50), P(660, 50), P(700, 58), P(736, 68), stroke: 1.4pt + ink)

  // ---------- α 相（单斜，蓝色） ----------
  let blue-a = rgb("#6f7fc4")
  let blue-d = rgb("#3c4a8c")
  // 单胞线框
  draw.line(P(135, 340), P(199, 340), P(185, 366), P(121, 366), stroke: 0.7pt + luma(120), close: true)
  draw.line(P(121, 366), P(121, 478), P(185, 478), P(185, 366), stroke: 0.7pt + luma(120))
  draw.line(P(135, 340), P(135, 452), P(199, 452), P(199, 340), stroke: 0.7pt + luma(120))
  draw.line(P(121, 430), P(185, 430), stroke: 0.6pt + luma(140))
  draw.line(P(128, 340), P(128, 452), stroke: 0.6pt + luma(140))
  // 原子
  for (ax, ay) in ((160, 361), (192, 351), (150, 397), (155, 412), (152, 446), (205, 402), (205, 445), (157, 471), (174, 465)) {
    atom(ax, ay, 11, blue-a, blue-d)
  }
  draw.content(P(173, 313), text(size: 11pt, style: "italic")[α], anchor: "center")
  draw.content(P(198, 505), text(size: 11.5pt)[单斜], anchor: "center", fill: rgb("#2a2a55"))
  draw.content(P(198, 528), text(size: 11.5pt)[每个晶胞 16 个原子], anchor: "center", fill: rgb("#2a2a55"))

  // ---------- β 相（体心单斜，绿色） ----------
  let green-a = rgb("#7db287")
  let green-d = rgb("#3f6b4a")
  // 单胞线框
  draw.line(P(418, 368), P(535, 368), P(535, 488), P(418, 488), stroke: 0.7pt + luma(120), close: true)
  for x in (458, 490, 518) {
    draw.line(P(x, 368), P(x, 488), stroke: 0.6pt + luma(140))
  }
  draw.line(P(418, 398), P(535, 398), stroke: 0.6pt + luma(140))
  draw.line(P(418, 460), P(535, 460), stroke: 0.6pt + luma(140))
  // 原子（按原图排布，示意近似）
  let beta-pts = (
    (424, 372), (440, 370), (458, 372), (474, 371), (490, 370), (506, 372), (522, 371), (532, 370),
    (446, 400), (470, 405), (480, 422), (444, 432), (466, 440), (500, 425), (515, 412), (524, 432),
    (438, 452), (458, 460), (476, 472), (492, 468), (510, 462), (524, 470),
    (424, 486), (442, 488), (460, 486), (478, 489), (496, 487), (514, 488), (532, 487),
    (470, 385), (492, 450), (512, 445),
  )
  for (ax, ay) in beta-pts {
    atom(ax, ay, 9.5, green-a, green-d)
  }
  draw.content(P(432, 288), text(size: 12pt, style: "italic", fill: rgb("#2d6b4f"))[β], anchor: "center")
  draw.content(P(368, 545), text(size: 11.5pt, fill: rgb("#1f6b45"))[体心单斜], anchor: "west")
  draw.content(P(368, 570), text(size: 11.5pt, fill: rgb("#1f6b45"))[每个晶胞 34 个原子], anchor: "west")

  // ---------- γ 相（橙色，体心正交示意） ----------
  let orange-a = rgb("#e0a068")
  let orange-d = rgb("#a8652c")
  draw.line(P(498, 108), P(583, 108), P(583, 223), P(498, 223), stroke: 0.7pt + luma(120), close: true)
  draw.line(P(525, 108), P(525, 223), stroke: 0.6pt + luma(140))
  draw.line(P(558, 108), P(558, 223), stroke: 0.6pt + luma(140))
  draw.line(P(498, 165), P(583, 165), stroke: 0.6pt + luma(140))
  let gamma-pts = (
    (499, 108), (522, 106), (546, 110), (568, 107), (583, 110),
    (497, 148), (507, 125), (525, 170), (545, 160), (558, 140), (575, 155),
    (497, 218), (520, 225), (545, 222), (568, 220), (582, 218),
    (528, 188), (555, 190), (540, 130), (512, 195),
  )
  for (ax, ay) in gamma-pts {
    atom(ax, ay, 8.5, orange-a, orange-d)
  }
  draw.content(P(558, 70), text(size: 12pt, style: "italic", fill: rgb("#b0742e"))[γ], anchor: "center")
  draw.content(P(512, 272), text(size: 11.5pt, fill: rgb("#b0742e"))[体心正交], anchor: "west")
  draw.content(P(512, 297), text(size: 11.5pt, fill: rgb("#b0742e"))[每个晶胞 8 个原子], anchor: "west")

  // ---------- δ 相（红色，体心正交） ----------
  let red-a = rgb("#d68585")
  let red-d = rgb("#8f3f3f")
  draw.line(P(610, 68), P(718, 78), P(718, 155), P(610, 145), stroke: 0.7pt + luma(120), close: true)
  draw.line(P(636, 71), P(636, 148), stroke: 0.6pt + luma(140))
  draw.line(P(663, 73), P(663, 151), stroke: 0.6pt + luma(140))
  draw.line(P(690, 76), P(690, 153), stroke: 0.6pt + luma(140))
  let delta-pts = (
    (616, 72), (631, 69), (648, 74), (663, 70), (679, 75), (697, 73), (713, 80),
    (615, 100), (633, 96), (650, 103), (667, 98), (684, 104), (700, 100), (714, 108),
    (616, 138), (632, 145), (646, 132), (661, 147), (676, 136), (691, 152), (704, 140), (714, 150),
    (623, 120), (638, 112), (670, 122), (686, 130), (652, 86), (704, 120),
  )
  for (ax, ay) in delta-pts {
    atom(ax, ay, 8.5, red-a, red-d)
  }
  draw.content(P(680, 26), text(size: 12pt, style: "italic")[δ], anchor: "center")
})
