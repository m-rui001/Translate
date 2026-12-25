// ============================================================
// 图 11.7 多元元分析的双变量效应量及置信区域图
// 原图：ch11_ch11-0111_0_forest_metasem.png（960×960）
// 15 项研究的点估计与虚线置信椭圆，粗蓝椭圆为合并效应置信区域，
// 灰色小椭圆与红色菱形为合并效应估计。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 960
#let H = 960
#let k = kit(W, H, wcm: 10.5)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot

#set page(width: 10.5cm, height: 10.5cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 数据映射：x 0→289，223px/单位；y 0→655，230px/单位
#let px(x) = 289 + x * 223
#let py(y) = 655 - y * 230

// 椭圆折线（屏幕坐标）：中心数据坐标 (cx,cy)、半长轴 a、半短轴 b、倾角 ang（数据单位）
#let ellipse-pts(cx, cy, a, b, ang) = {
  let n = 90
  range(n + 1).map(i => {
    let t = i / n * 360deg
    let dx = a * calc.cos(t) * calc.cos(ang) - b * calc.sin(t) * calc.sin(ang)
    let dy = a * calc.cos(t) * calc.sin(ang) + b * calc.sin(t) * calc.cos(ang)
    (px(cx + dx), py(cy + dy))
  })
}

// (x, y, 半长轴 a, 半短轴 b, 倾角)
#let studies = (
  (0.10, 0.16, 0.32, 0.13, 38deg), (0.25, 0.18, 0.33, 0.13, 36deg),
  (0.35, 0.30, 0.30, 0.12, 34deg), (0.25, 0.27, 0.30, 0.12, 36deg),
  (0.28, 0.60, 0.36, 0.14, 38deg), (0.38, 0.56, 0.40, 0.15, 36deg),
  (0.52, 0.61, 0.45, 0.16, 35deg), (0.48, 0.13, 0.34, 0.13, 34deg),
  (0.61, 0.20, 0.35, 0.14, 34deg), (0.67, 0.01, 0.34, 0.14, 33deg),
  (0.64, 0.48, 0.42, 0.15, 35deg), (0.83, 1.08, 0.60, 0.18, 33deg),
  (1.28, 1.10, 0.64, 0.18, 34deg), (1.51, 1.12, 0.58, 0.17, 35deg),
  (1.78, 0.89, 0.56, 0.17, 37deg),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(518, 84, [效应量及其置信椭圆], size: 14pt, weight: "bold")

  // ---- 绘图框 ----
  draw.rect(P(157, 156), P(878, 762), fill: none, stroke: st(ink, 1.2pt))

  // ---- 参考虚线 ----
  for x in (-0.1, 0.15, 0.58, 1.08) {
    draw.line(P(px(x), 156), P(px(x), 762), stroke: st(rgb("#bdbdbd"), 0.9pt), dash: (2pt, 3pt))
  }
  for y in (0.26, 0.42, 0.68, 1.21, 1.62) {
    draw.line(P(157, py(y)), P(878, py(y)), stroke: st(rgb("#bdbdbd"), 0.9pt), dash: (2pt, 3pt))
  }

  // ---- 各研究虚线置信椭圆 ----
  for s in studies {
    let (cx, cy, a, b, ang) = s
    let pts = ellipse-pts(cx, cy, a, b, ang)
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: st(ink, 0.9pt), dash: (7pt, 5pt))
  }
  // ---- 研究点 ----
  for s in studies {
    dot(px(s.at(0)), py(s.at(1)), 5.6, fill: ink)
  }

  // ---- 合并效应大蓝椭圆 ----
  let big = ellipse-pts(0.60, 0.38, 0.62, 0.27, 33deg)
  draw.line(..big.map(q => P(q.at(0), q.at(1))), stroke: st(rgb("#1f5f7a"), 2.6pt))
  // ---- 灰色小椭圆 ----
  let sm = ellipse-pts(0.55, 0.36, 0.25, 0.09, 33deg)
  draw.line(..sm.map(q => P(q.at(0), q.at(1))), stroke: st(rgb("#6b6b6b"), 2.0pt))
  // ---- 红色菱形（合并点估计） ----
  let dx = 0.60
  let dy = 0.38
  draw.line(P(px(dx), py(dy - 0.075)), P(px(dx + 0.075), py(dy)), P(px(dx), py(dy + 0.075)),
    P(px(dx - 0.075), py(dy)), close: true, fill: rgb("#d01020"), stroke: st(rgb("#a00810"), 1.0pt))

  // ---- 边缘箭头与菱形（坐标范围标识） ----
  ln((184, 425), (184, 601), stroke: st(rgb("#555555"), 2.0pt), mark: (start: "stealth", end: "stealth", scale: 0.55, fill: rgb("#555555")))
  draw.line(P(174, 512), P(184, 498), P(194, 512), P(184, 526), close: true, fill: rgb("#555555"), stroke: none)
  ln((289, 744), (512, 744), stroke: st(rgb("#555555"), 2.0pt), mark: (start: "stealth", end: "stealth", scale: 0.55, fill: rgb("#555555")))
  draw.line(P(400, 734), P(414, 744), P(400, 754), P(386, 744), close: true, fill: rgb("#555555"), stroke: none)

  // ---- 坐标刻度 ----
  for (x, lab) in ((-0.5, "-0.5"), (0.0, "0.0"), (0.5, "0.5"), (1.0, "1.0"), (1.5, "1.5"), (2.0, "2.0"), (2.5, "2.5")) {
    ln((px(x), 762), (px(x), 778), stroke: st(ink, 1.1pt))
    txt(px(x), 816, lab, size: 14pt)
  }
  for (y, lab) in ((-0.5, "-0.5"), (0.0, "0.0"), (0.5, "0.5"), (1.0, "1.0"), (1.5, "1.5"), (2.0, "2.0")) {
    ln((140, py(y)), (157, py(y)), stroke: st(ink, 1.1pt))
    txt(124, py(y), lab, size: 14pt, angle: -90deg)
  }
  txt(30, 455, [焦虑], size: 14pt, angle: -90deg)
  txt(516, 902, [感知压力], size: 14pt)
})
