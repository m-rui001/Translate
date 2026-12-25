// =====================================================================
// 图 6.79 —— 两件增材制造管状零件（矢量示意）
// 原图：figures/fig6.79.jpg（778×380）。左：黑色薄壁圆管，底端开口
// 露出内腔与金属基座环；右：银灰色细长圆柱套筒，顶部开有 U 形槽
// 与两个小孔。照片以灰阶矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 380
#let kit = kit(W, H, wcm: 13.5)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 13.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let bg = rgb("#eeeeee")
#let dark = rgb("#2c2c2c")
#let d2 = rgb("#444444")
#let g1 = rgb("#8e8e8e")
#let g2 = rgb("#b0b0b0")
#let g3 = rgb("#d0d0d0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: bg, stroke: none)
  // 两幅照片的浅灰底板
  rect(0, 0, 380, 380, fill: rgb("#f2f2f2"), stroke: none)
  rect(386, 0, 778, 380, fill: rgb("#f2f2f2"), stroke: none)

  // ================= 左：黑色薄壁管 =================
  // 管体侧壁（略带锥度）
  pl(((138, 36), (168, 28), (300, 30), (330, 42), (320, 280), (306, 320), (160, 320), (144, 278)), close: true, fill: rgb("#3a3a3a"), stroke: st(rgb("#1e1e1e"), 0.9pt))
  // 左缘高光
  pl(((146, 44), (162, 40), (168, 276), (152, 272)), close: true, fill: rgb("#5a5a5a"), stroke: none)
  // 右缘暗面
  pl(((300, 42), (326, 48), (316, 276), (302, 282)), close: true, fill: rgb("#222222"), stroke: none)
  // 底端椭圆截面（金属基座环）
  ell(238, 286, 110, 60, fill: rgb("#8a8a8a"), stroke: st(rgb("#555555"), 0.9pt))
  // 内腔（黑色椭圆）
  ell(236, 262, 96, 42, fill: rgb("#0e0e0e"), stroke: st(rgb("#333333"), 0.8pt))
  // 内腔下缘反光（棕灰）
  ell(236, 300, 80, 26, fill: rgb("#5a4a44"), stroke: none)
  // 底部亮边
  ell(238, 312, 96, 34, fill: none, stroke: st(rgb("#c8c8c8"), 1.6pt))

  // ================= 右：银灰圆柱套筒 =================
  // 筒体
  pl(((548, 34), (566, 30), (592, 30), (610, 36), (606, 330), (596, 344), (568, 344), (554, 330)), close: true, fill: g2, stroke: st(rgb("#555555"), 0.9pt))
  // 左侧亮面
  pl(((552, 40), (566, 36), (566, 328), (554, 324)), close: true, fill: g3, stroke: none)
  // 右侧暗面
  pl(((594, 36), (606, 42), (602, 328), (592, 336)), close: true, fill: g1, stroke: none)
  // 顶部 U 形槽（背景色挖空）
  pl(((584, 30), (604, 30), (604, 96), (592, 104), (584, 96)), close: true, fill: bg, stroke: st(rgb("#555555"), 0.8pt))
  // 槽边高光
  ln((586, 36), (586, 94), stroke: st(white, 1.2pt))
  // 顶部两侧小孔
  ell(570, 44, 4, 7, fill: rgb("#3a3a3a"), stroke: none)
  ell(592, 50, 3, 7, fill: rgb("#3a3a3a"), stroke: none)
  // 筒身中下部深色带
  pl(((560, 86), (590, 86), (590, 250), (560, 250)), close: true, fill: rgb("#6e6e6e"), stroke: none)
  // 纵向细高光
  ln((572, 40), (572, 336), stroke: st(rgb("#e4e4e4"), 1.0pt))
})
