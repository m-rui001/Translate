// =====================================================================
// 图 3.13 —— 向错屏蔽（disclination shielding）与裂纹路径示意
// 原图：figures/fig_3_13.png（1026×335）
// (a) 晶界处向错偶极 a_discli 与屏蔽 k_discli、晶内裂纹；
// (b) 晶界位错发射与晶内裂纹；(c) 晶间裂纹沿晶界扩展。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 1026
#let H = 335
#let wcm = 14.5
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 2 * 1cm / 2, margin: 0pt)
#set text(font: ("Times New Roman",), size: 5.0pt, lang: "en")

#let c-ink = rgb("#222222")

// 位错符号 ⊥（rot 可旋转）
#let perp(x, y, rot: 0deg, s: 4.6) = {
  draw.line(P(x, y), P(x - s * calc.sin(rot), y + s * calc.cos(rot)), stroke: black + 1.5pt)
  draw.line(P(x - s * 0.9, y), P(x + s * 0.9, y), stroke: black + 1.5pt)
}

// 空心三角（裂纹/晶界端）
#let tri(x, y, dir: -1) = {
  ln(((x, y - 12), (x + dir * 20, y), (x, y + 12)), close: true, fill: white, stroke: black + 1.3pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =================== (a) ===================
  rect(18, 12, 350, 323, fill: rgb("#eeecec"), stroke: none)
  txt(24, 24, [(a)], size: 7.2pt)
  // 晶界与标注
  draw.line(P(28, 122), P(350, 122), stroke: black + 1.6pt)
  txt(288, 140, [（晶界）], size: 5.8pt)
  txt(118, 38, [$a_("discli")$], size: 7.2pt)
  // 向错偶极距离双箭头
  draw.line(P(34, 52), P(152, 52), stroke: black + 1.2pt)
  ln(((34, 52), (44, 47), (44, 57)), fill: black, stroke: none)
  ln(((152, 52), (142, 47), (142, 57)), fill: black, stroke: none)
  draw.line(P(34, 40), P(34, 64), stroke: black + 1.0pt)
  draw.line(P(152, 40), P(152, 64), stroke: black + 1.0pt)
  // 三角开口（左端）
  tri(40, 122, dir: 1)
  // 向错核心符号（圆内十字）+ 黑色三角
  circ(152, 122, 13, fill: white, stroke: black + 1.6pt)
  draw.line(P(145, 115), P(159, 129), stroke: black + 1.6pt)
  draw.line(P(159, 115), P(145, 129), stroke: black + 1.6pt)
  ln(((162, 122), (166, 110), (178, 122), (166, 134)), close: true, fill: black, stroke: none)
  txt(292, 78, [向错屏蔽], size: 6.1pt)
  txt(292, 100, [$k_("discli")$], size: 6.6pt)
  // 位错符号散点
  for (x, y, r) in ((52, 80, 20deg), (86, 72, -15deg), (116, 86, 25deg), (96, 150, 10deg),
                    (122, 168, -20deg), (70, 160, 30deg), (140, 150, -10deg)) {
    perp(x, y, rot: r)
  }
  // 斜向晶界/裂纹
  draw.line(P(166, 132), P(252, 276), stroke: black + 1.4pt)
  for (x, y) in ((190, 162), (208, 190), (228, 222), (244, 250)) {
    perp(x, y, rot: -62deg, s: 3.6)
  }
  // 晶内裂纹
  ln(((250, 276), (350, 276), (350, 290), (242, 290)), close: true, fill: white, stroke: black + 1.4pt)
  txt(258, 308, [晶内裂纹], size: 5.8pt)

  // =================== (b) ===================
  rect(378, 12, 710, 323, fill: rgb("#eeecec"), stroke: none)
  txt(384, 24, [(b)], size: 7.2pt)
  // 晶界与晶内裂纹
  draw.line(P(382, 182), P(614, 182), stroke: black + 1.6pt)
  tri(406, 182, dir: 1)
  tri(612, 182, dir: 1)
  txt(392, 204, [（晶界）], size: 5.8pt)
  ln(((620, 182), (710, 182), (710, 196), (612, 196)), close: true, fill: white, stroke: black + 1.4pt)
  txt(644, 216, [晶内], size: 5.8pt)
  txt(662, 232, [裂纹], size: 5.8pt)
  // 放射箭头与位错符号
  for (a, b) in (((510, 168), (490, 130)), ((535, 168), (552, 130)),
                 ((510, 196), (492, 232)), ((535, 196), (552, 232))) {
    arrow((a.at(0), a.at(1)), (b.at(0), b.at(1)), stroke: black + 1.4pt, fill: black, head: 9, wing: 3.8)
  }
  for (x, y, r) in ((480, 100, 25deg), (500, 86, -20deg), (566, 104, 20deg),
                    (580, 124, -15deg), (486, 250, 20deg), (508, 264, -25deg),
                    (572, 256, 15deg), (588, 238, -10deg)) {
    perp(x, y, rot: r)
  }

  // =================== (c) ===================
  rect(736, 12, 1010, 323, fill: rgb("#eeecec"), stroke: none)
  txt(742, 24, [(c)], size: 7.2pt)
  txt(748, 118, [晶间], size: 5.8pt)
  txt(748, 134, [裂纹], size: 5.8pt)
  // 晶界（左右两段）与裂纹楔形
  draw.line(P(792, 152), P(1010, 152), stroke: black + 1.6pt)
  txt(908, 172, [（晶界）], size: 5.8pt, anchor: "west")
  tri(836, 152, dir: 1)
  tri(882, 152, dir: -1)
  ln(((744, 152), (792, 152), (792, 244), (836, 244), (878, 152)), close: true, fill: white, stroke: black + 1.5pt)
  // 裂纹尖端灰色三角区
  ln(((790, 200), (806, 244), (836, 244)), close: true, fill: rgb("#9a9a9a"), stroke: none)
  // 裂纹尖端向错/位错链
  for (x, y, r) in ((824, 250, -35deg), (844, 264, -35deg), (862, 280, -35deg), (880, 296, -35deg)) {
    perp(x, y, rot: r)
  }
  arrow((828, 244), (858, 286), stroke: black + 1.6pt, fill: black, head: 10, wing: 4)
})
