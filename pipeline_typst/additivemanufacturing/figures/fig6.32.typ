// =====================================================================
// 图 6.32 —— 随形冷却水道——设计建议
// 原图：figures/fig6.32.jpg（510×511）
// 结构：左侧带孔的竖直冷却水道（青色），右侧棕黄色型腔表面；粉红色
//       横向水道沿型面轮廓布置。标注 a（水道到型面距离）、b（相邻水道
//       间距）、c（水道到型腔底部距离）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 511
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let cyan = rgb("#a8dfe8")
#let pink = rgb("#f08a86")
#let pink2 = rgb("#c85a58")
#let tan = rgb("#b0a878")
#let tan2 = rgb("#8a8250")

// 轴测圆管（水平横放，带圆形截面与侧壁）
#let pipe(cx, cy, r, len, dir: 1) = {
  // 侧面
  draw.rect(P(cx - len, cy - r), P(cx, cy + r), fill: pink, stroke: 0.5pt + pink2)
  // 右端截面
  circle(cx, cy, r, fill: pink, stroke: 0.7pt + pink2)
  circle(cx, cy, r * 0.72, fill: rgb("#e8b0ac"), stroke: 0.4pt + pink2)
  // 左端截面（被遮挡，画窄椭圆示意）
  draw.rect(P(cx - len - 4, cy - r), P(cx - len, cy + r), fill: pink2, stroke: none)
  // 十字中心线
  ln((cx - r - 6, cy), (cx + r + 6, cy), stroke: st(rgb("#333333"), 0.6pt))
  ln((cx, cy - r - 6), (cx, cy + r + 6), stroke: st(rgb("#333333"), 0.6pt))
}

// 尺寸双向箭头
#let dim(a, b, label, off: (0, -14)) = {
  ln(a, b, stroke: st(rgb("#222222"), 1.0pt), mark: (start: "stealth", end: "stealth", scale: 0.45))
  txt((a.at(0) + b.at(0)) / 2 + off.at(0), (a.at(1) + b.at(1)) / 2 + off.at(1), label, size: 10pt, fill: black, weight: "bold")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外框
  rect(6, 8, 504, 504, fill: white, stroke: 0.9pt + rgb("#9ab8b8"))
  // 左侧冷却水腔（青色背景斜向渐变用浅色近似）
  pl(((6, 8), (210, 8), (210, 504), (6, 504)), close: true, fill: rgb("#cfeef0"), stroke: none)
  // 竖直冷却水道（青色半透明圆柱，贯穿上下）
  draw.rect(P(80, 8), P(140, 504), fill: cyan, stroke: 0.5pt + rgb("#7ab0b8"))
  // 水道内隔板（青色圆柱的内孔）
  draw.rect(P(92, 8), P(128, 504), fill: rgb("#e0f4f6"), stroke: 0.4pt + rgb("#9ac8ce"))

  // ---- 右上方：棕黄色型腔表面（大块圆弧轮廓）----
  // 型腔实体（右侧+上方）
  pl(((196, 8), (504, 8), (504, 400), (430, 420), (390, 300), (360, 200), (300, 110), (240, 40), (200, 14)), close: true, fill: tan, stroke: 0.8pt + tan2)
  // 型腔下方阴影面（更深的棕黄）
  pl(((360, 200), (390, 300), (430, 420), (504, 400), (504, 470), (430, 460), (390, 360), (340, 250)), close: true, fill: tan2, stroke: 0.6pt + rgb("#5a5228"))
  // 型腔圆角（靠左的亮弧）
  pl(((216, 10), (240, 40), (280, 100), (340, 170), (360, 200), (352, 236), (300, 180), (250, 110), (210, 60)), close: true, fill: rgb("#c8c090"), stroke: 0.5pt + tan2)

  // ---- 4 根水平冷却水道（粉色）----
  pipe(116, 106, 16, 74, dir: 1)
  pipe(130, 230, 17, 74, dir: 1)
  pipe(228, 322, 17, 74, dir: 1)
  pipe(290, 412, 17, 86, dir: 1)
  // 最右下小截面圆（第 5 根）：
  circle(410, 420, 16, fill: pink, stroke: 0.7pt + pink2)
  circle(410, 420, 11.5, fill: rgb("#e8b0ac"), stroke: 0.4pt + pink2)
  ln((388, 420), (432, 420), stroke: st(rgb("#333333"), 0.6pt))
  ln((410, 398), (410, 442), stroke: st(rgb("#333333"), 0.6pt))
  // 第 4 根向右延伸的长管
  draw.rect(P(306, 395), P(504, 429), fill: pink, stroke: 0.5pt + pink2)

  // ---- 尺寸标注 a / b / c ----
  // a：第一根水道到型面的距离（斜向）
  dim((102, 62), (164, 122), [a], off: (-22, 8))
  // b：相邻水道间距（两处）
  dim((162, 286), (210, 360), [b], off: (-10, 16))
  dim((206, 472), (292, 444), [b], off: (4, 26))
  // c：水道到型腔底部距离
  dim((462, 340), (462, 388), [c], off: (18, 0))
})
