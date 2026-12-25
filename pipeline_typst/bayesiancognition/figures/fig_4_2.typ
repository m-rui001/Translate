// 图 4.2 —— 贝叶斯视觉的三种基本推断类型（原图 400×312）
// (a) 由三维线框物体生成二维线画；(b) 估计物体 S1 与视点 S2；
// (c) 阴影位移 L1 与立体视差 L2 融合为相对深度 S；(d) 目标与遮挡物的解释消去。
#import "_kit.typ": *
#let W = 400
#let H = 312
#let K = kit(W, H, wcm: 11.5)
#let (rect, txt, ln, arr, circle, pl) = (K.rect, K.txt, K.ln, K.arr, K.circle, K.pl)
#set page(width: 11.5cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.2pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let green = rgb("#3f9a5a"); let black = ink
    let ball(x, y, col, r: 8) = circle(x, y, r, fill: col, stroke: st(rgb("#333333"), 0.8pt))
    let guarantee(y) = { ball(84, y, green); txt(130, y, [Need 至估计 accurately], size: 6pt, anchor: "west") }
    // ---- (a) ----
    txt(8, 18, [(一只)], size: 8.5pt)
    txt(58, 45, [3D wire 物体], size: 7.5pt)
    ball(58, 60, green)
    ln((58, 74), (58, 110), stroke: st(ink, 1.0pt))
    pl(((55, 104), (58, 112), (61, 104)), stroke: st(ink, 1.0pt))
    ball(58, 132, black)
    txt(58, 158, [2D line drawing], size: 7.5pt)
    // 三维线框柱体
    for i in range(3) {
      let cx = 300 + i * 33
      (K.pl)(((cx - 16, 55), (cx + 10, 50), (cx + 16, 95), (cx - 10, 100)), stroke: st(ink, 0.8pt), close: true)
      (K.pl)(((cx - 6, 78), (cx + 16, 62), (cx + 4, 102)), stroke: st(ink, 0.8pt))
      (K.pl)(((cx - 16, 55), (cx - 6, 78), (cx + 4, 102), (cx - 10, 100)), stroke: st(ink, 0.8pt))
    }
    ln((300, 105), (300, 145), stroke: st(ink, 0.9pt)); txt(294, 96, [z], size: 7pt)
    ln((300, 145), (322, 156), stroke: st(ink, 0.9pt)); txt(326, 154, [x], size: 7pt)
    ln((300, 105), (280, 130), stroke: st(ink, 0.9pt)); txt(274, 128, [y], size: 7pt)
    txt(130, 182, [Basic 贝叶斯], size: 7.5pt, weight: "bold")
    // ---- (b) ----
    txt(206, 18, [(b)], size: 8.5pt)
    txt(235, 42, [$S_1$], size: 7pt); txt(235, 52, [Bicycle], size: 7pt)
    ball(228, 66, green, r: 7)
    txt(292, 42, [$S_2$], size: 7pt); txt(292, 52, [View], size: 7pt)
    ball(290, 66, rgb("#e06a3a"), r: 7)
    arr((232, 78), (260, 108), col: ink, t: 0.8pt, scale: 0.4)
    arr((288, 78), (264, 108), col: ink, t: 0.8pt, scale: 0.4)
    ball(262, 116, black, r: 8)
    txt(264, 138, [图像测量], size: 7pt)
    txt(264, 152, [$I$], size: 7pt)
    // 自行车照片示意
    rect(310, 60, 398, 104, fill: rgb("#cfcfcf"), stroke: st(ink, 0.6pt))
    circle(330, 90, 9, stroke: st(ink, 1.2pt)); circle(372, 90, 9, stroke: st(ink, 1.2pt))
    (K.pl)(((330, 90), (346, 76), (372, 90), (350, 90), (330, 90)), stroke: st(ink, 0.9pt))
    rect(306, 96, 398, 132, fill: rgb("#b8b8b8"), stroke: st(ink, 0.6pt))
    circle(330, 116, 10, stroke: st(ink, 1.2pt)); circle(376, 116, 10, stroke: st(ink, 1.2pt))
    (K.pl)(((330, 116), (348, 100), (376, 116), (352, 116), (330, 116)), stroke: st(ink, 0.9pt))
    txt(264, 190, [折扣], size: 7.5pt, weight: "bold")
    // ---- (c) ----
    txt(8, 196, [(c)], size: 8.5pt)
    txt(76, 222, [$S$], size: 7pt); txt(76, 232, [Relative 深度], size: 7pt)
    ball(76, 246, green, r: 7)
    arr((68, 258), (46, 286), col: ink, t: 0.8pt, scale: 0.4)
    arr((84, 258), (106, 286), col: ink, t: 0.8pt, scale: 0.4)
    txt(46, 300, [$L_1$], size: 7pt); txt(46, 310, [$I_1$], size: 4.8pt)
    txt(106, 300, [$L_2$], size: 7pt); txt(106, 310, [$I_2$], size: 4.8pt)
    txt(176, 254, [线索 integration], size: 7.5pt, weight: "bold")
    // 绿色方块与蓝斑纹理示意
    for (cx, lab) in ((176, "RE"), (230, "LE")) {
      txt(cx, 222, lab, size: 6.5pt)
      for r in range(3) { for c in range(3) {
        let col = if calc.rem(r + c, 2) == 0 { rgb("#b9b9e8") } else { rgb("#8f8fc8") }
        rect(cx - 22 + c * 15, 232 + r * 14, cx - 22 + (c + 1) * 15, 232 + (r + 1) * 14, fill: col, stroke: st(white, 0.4pt))
      }}
      rect(cx - 11, 240, cx + 11, 268, fill: rgb("#3f8f46"), stroke: st(rgb("#2a5a30"), 0.6pt))
    }
    // ---- (d) ----
    txt(198, 196, [(d)], size: 8.5pt)
    // 红色虚线菱形 / 白色菱形
    (K.pl)(((206, 212), (216, 202), (226, 212), (216, 222)), stroke: (paint: rgb("#e06040"), thickness: 0.8pt, dash: (2pt, 2pt)), close: true)
    txt(238, 212, [或], size: 6.5pt)
    (K.pl)(((250, 224), (260, 212), (270, 224), (260, 236)), stroke: st(rgb("#e06040"), 1.2pt), close: true)
    txt(226, 244, [目标物体(s)], size: 6.5pt)
    ball(242, 258, green, r: 7)
    // 遮挡物三条黑条
    for i in range(3) { rect(304 + i * 10, 204, 310 + i * 10, 232, fill: ink, stroke: none) }
    txt(326, 244, [Occlusion 物体(s)], size: 6.5pt)
    txt(360, 218, [或不], size: 6.5pt)
    ball(314, 262, rgb("#e03030"), r: 7); txt(314, 262, [?], size: 7pt)
    arr((240, 266), (254, 286), col: ink, t: 0.8pt, scale: 0.4)
    arr((314, 272), (282, 288), col: ink, t: 0.8pt, scale: 0.4)
    ball(270, 294, black, r: 7); txt(270, 312, [图像测量], size: 6.5pt)
    arr((314, 272), (340, 286), col: ink, t: 0.8pt, scale: 0.4)
    ball(340, 294, rgb("#f0d020"), r: 7); txt(340, 312, [Auxiliary 图像测量], size: 6.5pt)
    // 黑色遮挡示意块与蓝色条纹
    rect(260, 330, 316, 386, fill: ink, stroke: none)
    (K.pl)(((278, 344), (288, 354), (298, 344), (288, 334)), stroke: st(rgb("#e06040"), 0.7pt), close: true)
    (K.pl)(((278, 362), (288, 372), (298, 362), (288, 352)), stroke: st(rgb("#e06040"), 0.7pt), close: true)
    for i in range(4) { rect(350 + i * 16, 330, 358 + i * 16, 386, fill: rgb("#1f6fb0"), stroke: none) }
    txt(330, 402, [知觉 "解释消除"], size: 7.5pt, weight: "bold")
  })
}
