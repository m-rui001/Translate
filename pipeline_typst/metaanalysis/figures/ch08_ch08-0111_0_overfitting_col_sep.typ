// ============================================================
// 图 8.7 过度拟合模型与稳健拟合模型的预测
// 原图：ch08_ch08-0111_0_overfitting_col_sep.png（1060×495）
// 蓝点为观测点，红线为穿过每个点的过度拟合曲线，绿线为稳健线性拟合。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1060
#let H = 495
#let k = kit(W, H, wcm: 11.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let arr = k.arr
#let dot = k.dot

#set page(width: 11.0cm, height: 11.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 数据点（原图像素坐标）
#let pts = (
  (284, 428), (296, 328), (368, 327), (381, 201), (446, 239), (457, 153),
  (504, 238), (517, 178), (560, 136), (592, 152), (636, 142), (682, 58), (749, 113),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  arr((242, 470), (242, 20), t: 1.4pt, scale: 0.5)
  arr((242, 470), (822, 470), t: 1.4pt, scale: 0.5)
  txt(242, 38, [$y$], size: 13pt)
  txt(828, 470, [$x$], size: 13pt)

  // ---- 稳健线性拟合 ----
  ln((242, 470), (748, 68), stroke: st(rgb("#4a8a2a"), 2.0pt))
  // ---- 过度拟合曲线（穿过各点） ----
  draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#c80000"), 2.0pt))
  // ---- 数据点 ----
  for p in pts { dot(p.at(0), p.at(1), 6.2, fill: rgb("#3a6ac8")) }

  // ---- 图例 ----
  ln((672, 376), (690, 376), stroke: st(rgb("#c80000"), 2.2pt))
  txt(700, 376, [Overfitted], size: 10pt, anchor: "west")
  ln((672, 410), (690, 410), stroke: st(rgb("#4a8a2a"), 2.2pt))
  txt(700, 410, [Robust fit], size: 10pt, anchor: "west")
})
