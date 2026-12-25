// ============================================================
// 图 6.1 森林图的关键要素（结构说明图）
// 原图：ch06_ch06-0009_0_forest_sep.png（1060×485）
// 8 项研究的效应量/置信区间/权重 + 合并效应菱形，周围标注各要素。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1060
#let H = 485
#let k = kit(W, H, wcm: 12.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 12.0cm, height: 12.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 每项研究：效应量、CI 下限、CI 上限、权重(%)
#let rows = (
  (0.18, -0.05, 0.41, 22.1),
  (0.28, -0.05, 0.61, 13.8),
  (0.35, -0.03, 0.74, 10.9),
  (0.42, 0.14, 0.71, 17.1),
  (0.53, 0.12, 0.94, 9.7),
  (0.63, 0.25, 1.01, 10.9),
  (0.71, 0.20, 1.22, 6.8),
  (0.72, 0.28, 1.17, 8.7),
)
#let x0 = 425
#let xscale = 135
#let xp(v) = x0 + v * xscale

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 行与置信区间 ----
  for i in range(8) {
    let (est, lo, hi, wt) = rows.at(i)
    let y = 148 + i * 24
    txt(280, y, [研究 #(i + 1)], size: 7.6pt, anchor: "east")
    ln((xp(lo), y), (xp(hi), y), stroke: st(ink, 1.1pt))
    let side = 5 + calc.sqrt(wt) * 1.9
    draw.rect(P(xp(est) - side, y - side), P(xp(est) + side, y + side),
      fill: rgb("#8c8c8c"), stroke: st(rgb("#555555"), 0.5pt))
    txt(630, y, [#est [−#lo; #hi]], size: 7.2pt, anchor: "west", font: "Arial")
    txt(995, y, [#wt%], size: 7.2pt, anchor: "east")
  }
  // 权重列表头
  txt(690, 107, [95% CI], size: 8pt, weight: "bold")
  txt(985, 107, [权重], size: 8pt, weight: "bold")

  // ---- 合并效应菱形 ----
  let yp = 352
  draw.line(P(xp(0.28), yp), P(xp(0.42), yp - 11), P(xp(0.56), yp), P(xp(0.42), yp + 11), close: true,
    fill: rgb("#bdbdbd"), stroke: st(rgb("#555555"), 0.8pt))
  txt(630, yp, [0.42 [0.28; 0.56]], size: 7.2pt, anchor: "west")
  txt(995, yp, [100.0%], size: 7.2pt, anchor: "east")
  txt(280, yp, [合并效应], size: 8pt, weight: "bold", anchor: "east")

  // ---- 坐标轴 ----
  ln((x0, 152), (x0, 365), stroke: st(ink, 1.0pt))
  ln((x0, 365), (565, 365), stroke: st(ink, 1.0pt))
  ln((xp(0.42), 150), (xp(0.42), 365), stroke: st(ink, 0.7pt, dash: (2pt, 2pt)))
  for (v, lab) in ((0, "0"), (0.5, "0.5"), (1, "1")) {
    ln((xp(v), 365), (xp(v), 372), stroke: st(ink, 0.8pt))
    txt(xp(v), 386, lab, size: 9pt)
  }

  // ---- 说明标注与引线 ----
  txt(140, 130, [研究名称], size: 8pt, style: "italic", anchor: "east")
  ln((150, 142), (230, 155), stroke: st(rgb("#555555"), 0.7pt))

  txt(320, 38, [观测研究效应量], size: 8pt, style: "italic")
  ln((415, 74), (460, 140), stroke: st(rgb("#555555"), 0.7pt))

  txt(530, 62, [研究权重（方块）], size: 8pt, style: "italic")
  ln((495, 46), (459, 136), stroke: st(rgb("#555555"), 0.7pt))

  txt(790, 38, [研究置信区间（横线）], size: 8pt, style: "italic")
  ln((700, 80), (487, 196), stroke: st(rgb("#555555"), 0.7pt))

  txt(955, 132, [效应量数据], size: 8pt, style: "italic")
  ln((890, 145), (925, 142), stroke: st(rgb("#555555"), 0.7pt))

  txt(470, 470, [合并效应（菱形）], size: 8pt, style: "italic")
  ln((505, 448), (485, 362), stroke: st(rgb("#555555"), 0.7pt))
})
