// 图 6.2 锈蚀钢绞线中的应力变化（沿梁长分段单元示意）
#set page(width: 15.5cm, height: 4.5cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.2pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15.5, 4.5)

  // ---------- 左：分段单元受力 ----------
  let xs = (2.3, 4.4, 6.5, 8.6, 10.7, 12.8)
  let y0 = 2.4
  let y1 = 3.4
  // 梁/钢绞线条带（斜线填充区）
  rect((0.8, y0), (14.5, y1), fill: rgb("#ececec"), stroke: 0.6pt + ink)
  for i in range(24) {
    line((0.9 + i * 0.58, y0), (1.15 + i * 0.58, y1), stroke: 0.35pt + lgray)
  }
  // 单元分段竖线
  for x in xs {
    line((x, y0), (x, y0 + 0.32), stroke: 0.8pt + ink)
    line((x, y1), (x, y1 - 0.32), stroke: 0.8pt + ink)
  }
  // 各单元内力箭头（向右 f_p）
  for (i, x) in xs.enumerate() {
    arrow((x - 0.6, y0 + 0.5), (x - 0.1, y0 + 0.5), th: 0.7pt)
    lbl(x - 0.35, y0 - 0.05, [$f_"p#(i + 1)"$], size: 6.4pt, style: "italic")
  }
  // 单元编号和公式
  let segs = ((1.35, "单元 1"), (3.35, "单元 2"), (5.45, "单元 i"), (10.0, "单元 n"))
  for (sx, txt) in segs {
    lbl(sx + 0.6, y1 + 0.32, txt, size: 6.8pt)
  }
  lbl(2.55, y1 + 0.72, [$Δ f_(p 1) = frac(4 τ_1 Δ l, π d_s)$], size: 6.6pt)
  lbl(4.75, y1 + 0.72, [$Δ f_(p 2) = frac(4 τ_2 Δ l, π d_s)$], size: 6.6pt)
  lbl(6.6, y1 + 0.72, [$Δ f_(p i) = frac(4 τ_i Δ l, π d_s)$], size: 6.6pt)
  lbl(10.65, y1 + 0.72, [$Δ f_(p n) = frac(4 τ_n Δ l, π d_s)$], size: 6.6pt)
  // 公式：f_p1 = f_p0 - Δf_p1 ...
  lbl(2.55, y0 - 0.45, [$f_(p 1) = f_(p 0) - Δ f_(p 1)$], size: 6.6pt)
  lbl(4.75, y0 - 0.45, [$f_(p 2) = f_(p 1) - Δ f_(p 2)$], size: 6.6pt)
  lbl(6.75, y0 - 0.45, [$f_(p i) = f_(p i - 1) - Δ f_(p i)$], size: 6.6pt)
  lbl(10.75, y0 - 0.45, [$f_(p n) = f_(p n - 1) - Δ f_(p n)$], size: 6.6pt)
  // 尺寸 Δl
  line((2.3, y0 - 1.05), (4.4, y0 - 1.05), stroke: 0.5pt + ink)
  line((2.3, y0 - 1.12), (2.3, y0 - 0.98), stroke: 0.5pt + ink)
  line((4.4, y0 - 1.12), (4.4, y0 - 0.98), stroke: 0.5pt + ink)
  lbl(3.35, y0 - 1.28, [$Δ l$], size: 7pt, style: "italic")
  // 主筋标注
  line((1.15, y0 + 0.2), (0.55, 1.65), stroke: 0.45pt + ink)
  lbl(0.25, 1.45, [钢绞线], anchor: "west", size: 6.6pt)
  lbl(2.4, 0.62, [钢绞线], size: 6.6pt)

  // ---------- 右：锈蚀段局部 ----------
  rect((13.3, 2.1), (15.2, 3.9), fill: white, stroke: 0.55pt + ink)
  line((13.45, 3.0), (15.05, 3.0), stroke: 1.0pt + ink, dash: "dashed")
  rect((14.0, 2.6), (15.05, 3.4), fill: rgb("#d9d9d9"), stroke: 0.5pt + ink)
  lbl(14.25, 3.75, [锈蚀], size: 5.6pt)
  lbl(14.25, 2.3, [区段], size: 5.6pt)
  lbl(13.85, 4.3, [$f_(p x) = f_(p x - 1) - Δ f_(p x)$], size: 5.2pt)
})
