// =====================================================================
// 图 B1.2 —— 水箱系统自整定 ADRC 的 Simulink 框图
// 原图：figures/figB1.2.png（1413×326）
// TuningSignal（Ref / autotune）→ ADRC Control（Controller）→ 开关 →
// Water-Tank System → Scope；stepRef 与 Open-loop config. 构成开环整定配置。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1413
#let kit = kit(1413, 326, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 326 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cbox = rgb("#f4f4f0")
#let blk(x0, y0, x1, y1, fill: cbox, r: 2pt) = draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: st(caxis, 1.0pt), radius: r)
#let ndot(x, y) = draw.circle(P(x, y), radius: 3 * u, fill: ink, stroke: none)
#let wire(a, b) = ln(a, b, stroke: st(caxis, 1.1pt))
#let arrow(a, b) = arr(a, b, col: caxis, t: 1.1pt, scale: 0.5)

#context canvas({
  draw.rect(P(0, 0), P(W, 326), fill: white, stroke: none)

  // ---------- TuningSignal 模块 ----------
  blk(18, 35, 212, 125, fill: white)
  txt(105, 52, [TuningSignal], size: 9.6pt)
  // 小图标（台阶波形窗口）
  draw.rect(P(26, 78), P(70, 115), fill: rgb("#e8e8e8"), stroke: st(caxis, 0.7pt))
  pl(((30, 110), (40, 110), (40, 95), (50, 95), (50, 85), (64, 85)), stroke: st(caxis, 1.0pt))
  txt(150, 52, [参考], size: 8.6pt)
  txt(150, 108, [自动整定], size: 8.6pt)
  // Ref 输出
  arrow((212, 68), (362, 68))
  txt(236, 52, [参考], size: 9.2pt)
  arrow((212, 110), (250, 110))
  // autotune 终端小方块
  draw.rect(P(250, 100), P(270, 120), fill: white, stroke: st(caxis, 1.0pt))
  draw.line(P(250, 110), P(270, 100), stroke: st(caxis, 0.8pt))

  // ---------- ADRC Control 模块 ----------
  draw.rect(P(362, 25), P(650, 172), fill: rgb("#e6e6e6"), stroke: st(caxis, 1.1pt))
  txt(490, 44, [ADRC 控制], size: 10.5pt)
  txt(382, 68, [参考], size: 9.0pt, anchor: "west")
  txt(392, 138, [输出], size: 9.0pt, anchor: "west")
  txt(600, 120, [电压], size: 9.0pt)
  // 内部小框图
  draw.rect(P(440, 86), P(560, 128), fill: none, stroke: st(caxis, 0.7pt))
  txt(500, 104, [ADRC 控制], size: 6.0pt)
  draw.rect(P(448, 112), P(505, 125), fill: rgb("#f8d8f0"), stroke: st(rgb("#c060a8"), 0.6pt))
  txt(476, 118, [PID 控制], size: 4.6pt)
  pl(((448, 74), (448, 66), (560, 66), (560, 74)), stroke: st(caxis, 0.8pt))
  pl(((490, 66), (490, 80), (520, 80), (520, 66)), stroke: st(caxis, 0.8pt))
  arrow((448, 72), (448, 80))
  arrow((560, 72), (560, 80))
  // 控制器标题
  txt(505, 190, [控制器], size: 10.5pt)

  // ---------- 电压输出至终端 ----------
  pl(((650, 112), (742, 112), (742, 78)))
  arrow((742, 105), (790, 78))
  draw.circle(P(802, 78), radius: 5 * u, fill: white, stroke: st(caxis, 1.0pt))

  // ---------- 开关与 stepRef ----------
  // stepRef 阶跃块
  draw.rect(P(662, 222), P(700, 262), fill: white, stroke: st(caxis, 1.0pt))
  pl(((668, 252), (680, 252), (680, 232), (694, 232)), stroke: st(caxis, 1.0pt))
  pl(((700, 240), (776, 240), (776, 122), (812, 122)))
  arrow((812, 122), (826, 118))
  txt(800, 178, [stepRef], size: 9.6pt)
  txt(800, 268, [开环配置], size: 10pt)
  // 开关：上方虚接点（电压支路）
  draw.line(P(742, 72), P(742, 84), stroke: st(caxis, 1.1pt))
  // 开关圆点与拨杆
  draw.circle(P(836, 112), radius: 5 * u, fill: white, stroke: st(caxis, 1.0pt))
  draw.line(P(840, 110), P(868, 78), stroke: st(caxis, 1.1pt))
  draw.circle(P(812, 124), radius: 4 * u, fill: white, stroke: st(caxis, 1.0pt))
  draw.circle(P(812, 80), radius: 4 * u, fill: white, stroke: st(caxis, 1.0pt))
  // 开关输出
  arrow((842, 112), (908, 112))

  // ---------- Water-Tank System ----------
  blk(910, 55, 1072, 150, fill: rgb("#eeeeee"))
  txt(990, 170, [水箱系统], size: 10.5pt)
  txt(925, 112, [1], size: 9.6pt)
  txt(1058, 112, [1], size: 9.6pt)

  // ---------- 输出与示波器 ----------
  wire((1072, 112), (1340, 112))
  ndot(1182, 112)
  txt(1225, 114, [输出], size: 9.6pt)
  arrow((1330, 112), (1340, 112))
  // Scope
  draw.rect(P(1340, 80), P(1382, 126), fill: rgb("#e8e8e8"), stroke: st(caxis, 1.1pt), radius: 3 * u)
  draw.rect(P(1348, 88), P(1374, 112), fill: white, stroke: st(caxis, 0.8pt), radius: 2)

  // ---------- 反馈回路 ----------
  pl(((1182, 112), (1182, 302), (305, 302), (305, 130)))
  arrow((330, 130), (362, 130))
})
