// 图 14.9　按段落切分（深灰）与按页切分（浅灰）的 Jaccard 相似度与成本箱线图
// 左：Jaccard similarity（0–50%）；右：Costs in USD（0–0.12）。
#set page(width: 15cm, height: 15cm * 735 / 1184, margin: 0pt)
#set text(font: ("Calibri", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1184
#let H = 735
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

// 箱线图：box(x, ylo, q1, med, q3, yhi, fill)
#let boxplot(cx, ylo, q1, med, q3, yhi, fill) = {
  let bw = 55
  draw.line(P(cx, ylo), P(cx, yhi), stroke: 1.2pt + luma(15))
  draw.line(P(cx - 25, ylo), P(cx + 25, ylo), stroke: 1.2pt + luma(15))
  draw.line(P(cx - 25, yhi), P(cx + 25, yhi), stroke: 1.2pt + luma(15))
  draw.rect(P(cx - bw, q3), P(cx + bw, q1), fill: fill, stroke: 1.2pt + luma(15))
  draw.line(P(cx - bw, med), P(cx + bw, med), stroke: 1.4pt + luma(15))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 图例
  draw.rect(P(330, 18), P(380, 38), fill: luma(45), stroke: none)
  draw.content(P(388, 28), anchor: "west", text(size: 8.4pt, fill: luma(15))[Split by Paragraph])
  draw.rect(P(560, 18), P(610, 38), fill: luma(130), stroke: none)
  draw.content(P(618, 28), anchor: "west", text(size: 8.4pt, fill: luma(15))[Split by Page])

  // ---------- 左图：Jaccard ----------
  let lx0 = 80
  let lx1 = 660
  let y0 = 75
  let y1 = 660
  let YJ(v) = y1 - v / 0.55 * (y1 - y0)
  draw.rect(P(lx0, y0), P(lx1, y1), fill: white, stroke: 1.0pt + luma(25))
  for (v, lab) in ((0.0, "0%"), (0.1, "10%"), (0.2, "20%"), (0.3, "30%"), (0.4, "40%"), (0.5, "50%")) {
    draw.line(P(lx0, YJ(v)), P(lx1, YJ(v)), stroke: 0.4pt + luma(215))
    draw.content(P(lx0 - 10, YJ(v)), anchor: "east", text(size: 8.0pt, fill: luma(20), lab))
  }
  draw.content(P(30, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 9.6pt, fill: luma(15))[Jaccard similarity]))
  boxplot(370, YJ(0.0), YJ(0.09), YJ(0.18), YJ(0.29), YJ(0.54), luma(45))
  boxplot(480, YJ(0.0), YJ(0.09), YJ(0.175), YJ(0.30), YJ(0.54), luma(130))

  // ---------- 右图：Costs ----------
  let rx0 = 730
  let rx1 = 1140
  let YC(v) = y1 - v / 0.14 * (y1 - y0)
  draw.rect(P(rx0, y0), P(rx1, y1), fill: white, stroke: 1.0pt + luma(25))
  for (v, lab) in ((0.0, "0.00"), (0.02, "0.02"), (0.04, "0.04"), (0.06, "0.06"), (0.08, "0.08"), (0.10, "0.10"), (0.12, "0.12")) {
    draw.line(P(rx0, YC(v)), P(rx1, YC(v)), stroke: 0.4pt + luma(215))
    draw.content(P(rx0 - 10, YC(v)), anchor: "east", text(size: 8.0pt, fill: luma(20), lab))
  }
  draw.content(P(690, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 9.6pt, fill: luma(15))[Costs in USD]))
  boxplot(890, YC(0.0), YC(0.046), YC(0.061), YC(0.080), YC(0.131), luma(45))
  boxplot(990, YC(0.0), YC(0.030), YC(0.044), YC(0.052), YC(0.079), luma(130))
  // 右上角小图标（原图小方块）
  draw.rect(P(rx1 - 22, y0 + 8), P(rx1 - 6, y0 + 20), fill: white, stroke: 0.6pt + luma(100))
})
