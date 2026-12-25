// =====================================================================
// 图 1.20 —— PBF-LB/P（SLS）成形舱示意图（原图为照片+标注）
// 原图：figures/fig1.20.jpg（677×340）
// 结构：左：SLS 设备正面照片（灰白机柜、开口成形舱、控制柜、粉仓）；
//       中：铺粉辊特写（粉末床与压辊）；右：成形粉饼表面（烧结件
//       区域）。以矢量示意替换照片，文字与箭头一一保留。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 677
#let H = 340
#let kit = kit(W, H, wcm: 12.5)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let red = rgb("#e02a1a")
#let green = rgb("#1aa02a")
#let mlight = rgb("#d0d4d8")
#let mgrey = rgb("#9a9ea2")
#let mdark = rgb("#4a4e52")
#let mblue = rgb("#2a5a9a")
#let ptoffee = rgb("#c8b89a")
#let ptoffee2 = rgb("#a89878")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：SLS 机柜（矢量示意）=================
  // 机柜外框
  draw.rect(P(16, 44), P(196, 286), fill: mlight, stroke: 0.8pt + mdark)
  // 顶部控制屏区（蓝灰）
  draw.rect(P(22, 48), P(190, 78), fill: rgb("#e8ecef"), stroke: 0.6pt + mgrey)
  draw.rect(P(30, 56), P(78, 72), fill: mblue, stroke: none)
  draw.rect(P(86, 56), P(180, 72), fill: rgb("#f8f8f8"), stroke: 0.5pt + mgrey)
  // 中部敞开成形舱（深灰）
  draw.rect(P(34, 96), P(150, 168), fill: rgb("#3a3e42"), stroke: 0.7pt + mdark)
  // 内部成形粉床/烧结区（橙黄高亮）
  draw.rect(P(52, 122), P(134, 150), fill: rgb("#e8c84a"), stroke: 0.5pt + rgb("#a88a1a"))
  // 内部机械结构（灰色横杆）
  for k in range(3) {
    draw.rect(P(40, 102 + k * 12), P(146, 106 + k * 12), fill: rgb("#6a6e72"), stroke: none)
  }
  // 右侧控制柜（蓝白）
  draw.rect(P(156, 96), P(190, 200), fill: rgb("#e0e8f0"), stroke: 0.6pt + mgrey)
  draw.rect(P(160, 102), P(186, 116), fill: mblue, stroke: none)
  for k in range(3) {
    draw.rect(P(160, 124 + k * 20), P(186, 138 + k * 20), fill: rgb("#c8d8e8"), stroke: 0.4pt + mgrey)
  }
  // 下部粉仓（左右两个，开口，灰色）
  draw.rect(P(34, 190), P(120, 282), fill: rgb("#c0c4c8"), stroke: 0.7pt + mdark)
  draw.rect(P(46, 200), P(110, 248), fill: rgb("#e8e8e8"), stroke: 0.5pt + mgrey)
  // 粉仓内粉末（浅灰颗粒）
  for i in range(28) {
    circle(52 + calc.rem(i * 23, 54), 226 + calc.rem(i * 11, 16), 2.4, fill: rgb("#b0b0b0"), stroke: none)
  }
  // 蓝色底座
  draw.rect(P(16, 282), P(196, 300), fill: rgb("#4a6a8a"), stroke: 0.7pt + mdark)
  // 左下一排小按钮
  for k in range(4) {
    draw.rect(P(38 + k * 12, 258), P(46 + k * 12, 266), fill: rgb("#7a8a9a"), stroke: none)
  }

  // ================= 中：铺粉辊区域（矢量示意）=================
  draw.rect(P(196, 70), P(398, 226), fill: rgb("#3a3a3a"), stroke: 0.7pt + rgb("#222222"))
  // 粉末床（浅灰斜面）
  pl(((196, 120), (300, 78), (398, 118), (398, 190), (290, 226), (196, 200)), close: true, fill: rgb("#c8c0b0"), stroke: none)
  // 压辊（浅灰圆柱，水平横跨）
  draw.rect(P(222, 92), P(372, 128), fill: rgb("#e0ddd4"), stroke: 0.7pt + rgb("#888888"))
  ell(222, 110, 12, 18, fill: rgb("#c8c4ba"), stroke: 0.6pt + rgb("#888888"))
  ell(372, 110, 12, 18, fill: rgb("#f0eee6"), stroke: 0.6pt + rgb("#888888"))
  // 辊上高光
  draw.rect(P(232, 98), P(362, 104), fill: rgb("#f8f6f0"), stroke: none)
  // 粉末表面高光
  pl(((210, 140), (292, 110), (382, 140), (300, 170)), close: true, fill: rgb("#ded8c8"), stroke: none)

  // ================= 右：粉饼与烧结件 =================
  draw.rect(P(428, 70), P(668, 226), fill: rgb("#b8b8b8"), stroke: 0.7pt + rgb("#777777"))
  // 粉饼表面（灰白渐变用多层带）
  for k in range(0, 10) {
    let y = 78 + k * 14
    draw.rect(P(434, y), P(662, y + 14), fill: if k < 3 { rgb("#d8d8d8") } else if k < 6 { rgb("#c8c8c8") } else { rgb("#b0b0b0") }, stroke: none)
  }
  // 烧结件区域（中央浅色圆盘/矩形）
  ell(580, 160, 44, 30, fill: rgb("#e8e6e0"), stroke: st(rgb("#9a9890"), 0.7pt))
  draw.rect(P(480, 130), P(530, 186), fill: rgb("#e8e6e0"), stroke: st(rgb("#9a9890"), 0.7pt))
  // 粉饼裂纹/纹理
  for k in range(3) {
    ln((440 + k * 40, 86), (470 + k * 40, 210), stroke: st(rgb("#a0a0a0"), 0.5pt))
  }

  // ================= 文字与箭头 =================
  // 左上：SLS 技术
  txt(6, 14, [SLS 技术], size: 13pt, fill: black, anchor: "west")
  // 控制柜（绿箭头）
  txt(300, 10, [控制], size: 11pt, fill: black)
  txt(300, 26, [柜], size: 11pt, fill: black)
  ln((304, 38), (176, 152), stroke: st(green, 2.2pt))
  pl(((176, 160), (186, 144), (196, 158)), close: true, fill: green, stroke: none)
  // 辊筒（绿箭头）
  txt(196, 8, [辊筒], size: 11pt, fill: black, anchor: "west")
  ln((240, 24), (282, 88), stroke: st(green, 2.2pt))
  pl(((290, 88), (282, 72), (298, 72)), close: true, fill: green, stroke: none)
  // 红色长引线（从 成形室 到 烧结件）
  txt(206, 246, [成形室], size: 13pt, fill: black)
  ln((224, 240), (140, 138), stroke: st(red, 2.2pt))
  pl(((140, 138), (152, 150), (136, 158)), close: true, fill: red, stroke: none)
  ln((140, 136), (632, 110), stroke: st(red, 2.2pt))
  pl(((632, 110), (616, 104), (618, 120)), close: true, fill: red, stroke: none)
  // 烧结件（绿箭头）
  txt(600, 296, [烧结件], size: 14pt, fill: black)
  ln((610, 288), (624, 150), stroke: st(green, 2.2pt))
  pl(((624, 150), (616, 166), (632, 166)), close: true, fill: green, stroke: none)
  // 粉料罐（绿箭头）
  txt(212, 322, [粉料罐], size: 13pt, fill: black)
  ln((218, 314), (128, 264), stroke: st(green, 2.2pt))
  pl(((128, 264), (142, 270), (134, 282)), close: true, fill: green, stroke: none)
})
