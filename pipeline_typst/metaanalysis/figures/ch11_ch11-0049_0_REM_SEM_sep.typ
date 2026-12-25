// ============================================================
// 图 11.6 随机效应元分析结构方程模型示意图
// 原图：ch11_ch11-0049_0_REM_SEM_sep.png（1398×1366）
// Level 2：常数 1 → θ_k（方差 τ²）与 ε_k（方差 ν_k）；Level 1：θ̂_k = θ_k + ε_k。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1398
#let H = 1366
#let k = kit(W, H, wcm: 12.0, font: "Times New Roman")
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let arr = k.arr
#let dot = k.dot

#set page(width: 12.0cm, height: 12.0cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 左侧自环（围绕圆 x=320，y=715，开口向右）
#let loop-left() = {
  draw.catmull(P(332, 690), P(280, 672), P(238, 700), P(242, 738), P(278, 768), P(332, 746),
    stroke: st(ink, 1.6pt))
  ln((318, 682), (334, 692), stroke: st(ink, 1.6pt))
  ln((326, 698), (334, 692), stroke: st(ink, 1.6pt))
  ln((318, 752), (334, 744), stroke: st(ink, 1.6pt))
  ln((326, 738), (334, 744), stroke: st(ink, 1.6pt))
}
#let loop-right() = {
  draw.catmull(P(1178, 690), P(1228, 672), P(1268, 700), P(1264, 738), P(1228, 768), P(1178, 746),
    stroke: st(ink, 1.6pt))
  ln((1192, 682), (1176, 692), stroke: st(ink, 1.6pt))
  ln((1184, 698), (1176, 692), stroke: st(ink, 1.6pt))
  ln((1192, 752), (1176, 744), stroke: st(ink, 1.6pt))
  ln((1184, 738), (1176, 744), stroke: st(ink, 1.6pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 三角形常数 1 ----
  draw.line(P(448, 110), P(305, 335), P(592, 335), close: true, fill: white, stroke: st(ink, 2.4pt))
  txt(450, 290, [1], size: 24pt)

  // ---- 观测变量方框 ----
  draw.rect(P(601, 1005), P(901, 1205), fill: rgb("#d0d0d0"), stroke: st(ink, 2.4pt))
  txt(750, 1100, [$hat(theta)_k$], size: 34pt)

  // ---- 圆形潜变量 ----
  dot(450, 700, 130, fill: white, stroke: st(ink, 2.4pt))
  txt(450, 700, [$theta_k$], size: 34pt)
  dot(1050, 710, 128, fill: white, stroke: st(ink, 2.4pt))
  txt(1050, 710, [$epsilon_k$], size: 34pt)

  // ---- 路径箭头 ----
  arr((450, 335), (450, 566), t: 2.0pt, scale: 0.55)
  txt(418, 478, [$mu$], size: 28pt)
  arr((540, 795), (740, 1002), t: 2.0pt, scale: 0.55)
  txt(604, 922, [1], size: 24pt)
  arr((972, 805), (766, 1002), t: 2.0pt, scale: 0.55)
  txt(900, 928, [1], size: 24pt)

  // ---- 残差方差自环 ----
  loop-left()
  txt(215, 716, [$tau^2$], size: 28pt)
  loop-right()
  txt(1318, 716, [$nu_k$], size: 28pt)

  // ---- 层级标签 ----
  txt(70, 490, [Level 2], size: 24pt, weight: "bold", anchor: "west")
  txt(1055, 1015, [Level 1], size: 24pt, weight: "bold", anchor: "west")
})
