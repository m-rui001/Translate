// =====================================================================
// 图 7.62 —— 增材制造测试试件的 X 光检测与实物对照（矢量示意）
// 原图：figures/fig7.62.jpg（677×515）。上排 3 幅 X 光透视图（暗底
// 亮纹：蝴蝶结/缺口/圆孔阵列/光栅条纹）；下排 3 幅对应的打印件
// 实物照片（灰底），手写小字 “SW 18/10/N”、“0.54”、“3W”。以灰阶
// 矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 677
#let H = 515
#let kit = kit(W, H, wcm: 12.5)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// X 光透视面板（暗底）里的亮色特征
#let xraybox(x0, y0, x1, y1) = {
  rect(x0, y0, x1, y1, fill: rgb("#1c1c1c"), stroke: st(rgb("#4a4a4a"), 0.6pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f4f4f4"), stroke: none)

  // ================= 上排：X 光透视图 =================
  // ---- 左 ----
  xraybox(20, 18, 236, 168)
  // 左侧亮条（蝴蝶结/夹持区）
  pl(((50, 44), (84, 60), (84, 128), (50, 142)), close: true, fill: rgb("#c8c8c8"), stroke: none)
  pl(((112, 60), (146, 46), (146, 142), (112, 128)), close: true, fill: rgb("#c8c8c8"), stroke: none)
  // 中央光栅条纹
  for k in range(12) {
    ln((86, 68 + k * 6), (112, 68 + k * 6), stroke: st(rgb("#dcdcdc"), 1.2pt))
  }
  // 右侧小圆孔阵列
  for r in range(4) {
    for c in range(4) {
      circle(164 + c * 14, 68 + r * 16, 4.5, fill: rgb("#d8d8d8"), stroke: none)
    }
  }
  // 细竖线

  // ---- 中 ----
  xraybox(250, 20, 458, 170)
  // 两个对称的缺口块
  pl(((274, 40), (336, 52), (336, 142), (274, 154)), close: true, fill: rgb("#b8b8b8"), stroke: none)
  pl(((360, 52), (424, 40), (424, 154), (360, 142)), close: true, fill: rgb("#b8b8b8"), stroke: none)
  // 中间连接窄桥
  rect(334, 72, 362, 120, fill: rgb("#9a9a9a"), stroke: none)
  // 孔阵列
  for k in range(3) {
    circle(298, 76 + k * 20, 5, fill: rgb("#2a2a2a"), stroke: none)
    circle(400, 76 + k * 20, 5, fill: rgb("#2a2a2a"), stroke: none)
  }

  // ---- 右 ----
  xraybox(472, 16, 662, 164)
  // 左侧同心圆（阶梯孔）
  ell(520, 88, 38, 62, fill: rgb("#9a9a9a"), stroke: st(rgb("#c8c8c8"), 0.8pt))
  ell(520, 88, 24, 42, fill: rgb("#5a5a5a"), stroke: st(rgb("#c8c8c8"), 0.6pt))
  ell(520, 88, 10, 18, fill: rgb("#c8c8c8"), stroke: none)
  // 右侧两个圆孔
  circle(596, 66, 16, fill: rgb("#c8c8c8"), stroke: none)
  circle(596, 66, 8, fill: rgb("#2a2a2a"), stroke: none)
  circle(628, 112, 14, fill: rgb("#c8c8c8"), stroke: none)
  circle(628, 112, 7, fill: rgb("#2a2a2a"), stroke: none)
  // 小颗粒/标记
  for k in range(10) {
    circle(566 + calc.rem(k * 13, 70), 130 + calc.rem(k * 7, 20), 2.2, fill: rgb("#e0e0e0"), stroke: none)
  }

  // 手写小字
  txt(28, 190, [SW 18/10/N], size: 6.0pt, fill: rgb("#2a2a2a"), anchor: "west", style: "italic")

  // ================= 下排：实物照片（斜视块体） =================
  // ---- 左 ----
  pl(((26, 252), (196, 232), (226, 286), (58, 316)), close: true, fill: rgb("#c8c8c8"), stroke: st(rgb("#8a8a8a"), 0.8pt))
  pl(((26, 252), (58, 316), (56, 372), (26, 308)), close: true, fill: rgb("#a0a0a0"), stroke: st(rgb("#7a7a7a"), 0.7pt))
  pl(((58, 316), (226, 286), (222, 340), (56, 372)), close: true, fill: rgb("#b4b4b4"), stroke: st(rgb("#7a7a7a"), 0.7pt))
  // 顶面缺口
  pl(((86, 268), (108, 256), (128, 276), (110, 294)), close: true, fill: rgb("#8a8a8a"), stroke: none)
  // 侧面光栅纹
  for k in range(7) {
    ln((70 + k * 20, 320 - k * 3), (70 + k * 20, 348 - k * 3), stroke: st(rgb("#8a8a8a"), 0.8pt))
  }

  // ---- 中 ----
  pl(((258, 262), (430, 240), (462, 292), (292, 322)), close: true, fill: rgb("#d0d0d0"), stroke: st(rgb("#8a8a8a"), 0.8pt))
  pl(((258, 262), (292, 322), (290, 380), (258, 318)), close: true, fill: rgb("#a8a8a8"), stroke: st(rgb("#7a7a7a"), 0.7pt))
  pl(((292, 322), (462, 292), (458, 346), (290, 380)), close: true, fill: rgb("#bcbcbc"), stroke: st(rgb("#7a7a7a"), 0.7pt))
  // 顶面圆孔
  for k in range(3) {
    ell(320 + k * 36, 282 - k * 5, 6, 3.5, fill: rgb("#5a5a5a"), stroke: none)
  }

  // ---- 右 ----
  pl(((494, 254), (648, 232), (672, 280), (520, 312)), close: true, fill: rgb("#c4c4c4"), stroke: st(rgb("#8a8a8a"), 0.8pt))
  pl(((494, 254), (520, 312), (518, 366), (494, 306)), close: true, fill: rgb("#9e9e9e"), stroke: st(rgb("#7a7a7a"), 0.7pt))
  pl(((520, 312), (672, 280), (668, 332), (518, 366)), close: true, fill: rgb("#b0b0b0"), stroke: st(rgb("#7a7a7a"), 0.7pt))
  // 顶面凹槽/孔
  ell(556, 274, 12, 6, fill: rgb("#7a7a7a"), stroke: none)
  ell(624, 264, 14, 7, fill: rgb("#5a5a5a"), stroke: none)
  ell(624, 264, 7, 3.5, fill: rgb("#c8c8c8"), stroke: none)

  // 底部手写小字
  txt(30, 414, [0.54], size: 6.0pt, fill: rgb("#2a2a2a"), anchor: "west", style: "italic")
  txt(600, 414, [3W], size: 6.0pt, fill: rgb("#2a2a2a"), anchor: "east", style: "italic")
  // 底部空白阴影
  ell(340, 420, 250, 16, fill: rgb("#e4e4e4"), stroke: none)
})
