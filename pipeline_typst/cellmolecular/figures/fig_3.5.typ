// =====================================================================
// 图 3.5 —— 维持多肽三级结构的相互作用
// 原图：figures/fig_3.5.png（909×624）
// 紫色曲线代表折叠的多肽主链，标出盐桥、氢键、疏水相互作用、二硫键。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st, purple

#let W = 909
#let H = 624
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, ln, poly, curve, txt, u) = (k.P, k.circle, k.ln, k.poly, k.curve, k.txt, k.u)
#let circle_dot(x, y) = circle(x, y, 1.3, fill: ink)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let vpurple = rgb("#6a3d9f")
#let ggray = rgb("#8a8a8a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(454, 30, [支配多肽三级结构的相互作用], size: 13.5pt, weight: "bold")

  // ---------------- 多肽主链（紫色粗曲线） ----------------
  curve(((195, 108), (180, 90), (150, 95), (125, 150), (115, 210), (110, 250),
         (135, 275), (120, 310), (130, 335), (160, 330), (180, 300), (150, 270),
         (175, 230), (215, 170), (260, 140), (320, 138), (385, 145), (420, 180),
         (436, 240), (430, 310), (400, 380), (370, 420), (330, 450), (290, 430),
         (255, 360), (240, 340), (240, 400), (275, 455), (300, 485), (250, 490),
         (245, 510), (290, 510), (350, 480), (420, 455), (500, 440), (560, 430),
         (620, 420), (650, 390), (650, 330), (600, 260), (540, 180), (510, 130),
         (550, 95), (640, 100), (740, 115), (820, 150), (845, 240), (850, 380),
         (830, 480), (770, 555), (690, 590), (560, 600), (430, 590), (330, 555),
         (260, 530), (180, 520), (300, 550), (420, 580)),
         stroke: st(vpurple, 4pt))

  // ---------------- 盐桥（顶部左侧） ----------------
  txt(390, 62, [盐桥（离子键）], size: 10pt, style: "italic", weight: "bold")
  let grp(x, y, s) = txt(x, y, s, size: 8.2pt)
  grp(270, 120, [CH#sub[2]])
  ln((295, 120), (330, 120), stroke: st(ink, 1.1pt))
  grp(350, 120, [CH#sub[2]])
  ln((380, 120), (420, 120), stroke: st(ink, 1.1pt))
  grp(440, 120, [NH#sub[3]])
  txt(453, 108, [+], size: 7pt)
  // 虚线/点线到 S
  for i in range(5) { circle_dot(462 + i * 9, 120) }
  grp(510, 120, [S])
  ln((522, 120), (545, 120), stroke: st(ink, 1.1pt))
  grp(568, 120, [CH#sub[2]])
  for i in range(5) { circle_dot(595 + i * 8, 120) }
  // 引线：从盐桥标签指向 NH3+ 与 S 之间
  ln((418, 75), (440, 103), stroke: st(ink, 0.9pt))
  ln((435, 75), (448, 103), stroke: st(ink, 0.9pt))

  // ---------------- 氢键（右侧中部） ----------------
  txt(640, 188, [氢\键], size: 10pt, style: "italic", weight: "bold")
  grp(520, 265, [CH#sub[2]])
  ln((546, 265), (578, 265), stroke: st(ink, 1.1pt))
  grp(600, 265, [NH#sub[3]])
  txt(613, 253, [+], size: 7pt)
  ln((618, 265), (645, 265), stroke: st(ink, 1.1pt))
  grp(660, 265, [O])
  ln((672, 265), (700, 265), stroke: st(ink, 1.1pt))
  grp(710, 265, [C])
  // C=O
  ln((710 - 6, 225), (710 - 6, 252), stroke: st(ink, 1.1pt))
  ln((710 + 6, 225), (710 + 6, 252), stroke: st(ink, 1.1pt))
  grp(710, 212, [O])
  ln((722, 265), (750, 265), stroke: st(ink, 1.1pt))
  grp(762, 265, [CH#sub[2]])
  ln((785, 265), (810, 265), stroke: st(ink, 1.1pt))
  grp(828, 265, [H#sub[2]C])
  // N-H 与 O 之间的氢键虚线（三角形示意）
  ln((610, 250), (660, 248), stroke: st(ink, 0.9pt, dash: (2pt, 1.5pt)))
  ln((610, 250), (608, 230), stroke: st(ink, 0.9pt))
  ln((660, 248), (608, 230), stroke: st(ink, 0.9pt))

  // ---------------- 疏水相互作用（右下方） ----------------
  txt(682, 328, [疏水的\相互作用], size: 10pt, style: "italic", fill: ggray)
  grp(580, 430, [CH#sub[2]])
  ln((605, 430), (635, 430), stroke: st(ink, 1.1pt))
  grp(650, 430, [CH#sub[2]])
  ln((675, 430), (695, 430), stroke: st(ink, 1.1pt))
  grp(708, 430, [C])
  // 中央碳上下两个 CH3
  ln((708, 420), (708, 398), stroke: st(ink, 1.1pt))
  grp(708, 385, [CH#sub[3]])
  ln((708, 440), (708, 462), stroke: st(ink, 1.1pt))
  grp(708, 476, [CH#sub[3]])
  // 右侧臂
  ln((720, 430), (745, 430), stroke: st(ink, 1.1pt))
  grp(760, 430, [CH#sub[2]])
  ln((782, 430), (805, 430), stroke: st(ink, 1.1pt))
  grp(820, 430, [CH#sub[3]])
  // 左侧 H3C
  grp(585, 468, [H#sub[3]C])
  ln((605, 455), (620, 445), stroke: st(ink, 1.1pt))
  // 疏水虚线（灰色）
  for i in range(4) {
    ln((690, 402 + i * 14), (690, 410 + i * 14), stroke: st(ggray, 0.8pt))
  }

  // ---------------- 二硫键（左下） ----------------
  txt(450, 385, [二硫键], size: 10pt, style: "italic", weight: "bold")
  ln((430, 420), (350, 448), stroke: st(ink, 0.9pt))
  ln((440, 420), (358, 452), stroke: st(ink, 0.9pt))
  grp(295, 465, [CH#sub[2]])
  ln((320, 465), (340, 465), stroke: st(ink, 1.1pt))
  grp(352, 465, [S])
  ln((364, 465), (392, 465), stroke: st(ink, 1.1pt))
  grp(404, 465, [S])
  ln((416, 465), (440, 465), stroke: st(ink, 1.1pt))
  grp(462, 465, [CH#sub[2]])
  // 与主链的连线
  ln((268, 468), (255, 490), stroke: st(ink, 1.1pt))
  ln((492, 462), (510, 442), stroke: st(ink, 1.1pt))
})
