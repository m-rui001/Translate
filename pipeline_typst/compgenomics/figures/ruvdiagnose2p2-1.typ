// RUV 诊断图 2（步骤 2）：归一化箱线图与 PC1(74.79%)/PC2(10.73%) 样本人群。原图 1536×960。
#set page(width: 16cm, height: 10cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 16.0 / 1536
#let P(x, y) = (x * u, -y * u)

#let boxplot(cx, width, q1, med, q3, lo, hi) = {
  draw.line(P(cx, lo), P(cx, hi), stroke: 1.6pt + black)
  draw.line(P(cx - width * 0.3, lo), P(cx + width * 0.3, lo), stroke: 1.6pt + black)
  draw.line(P(cx - width * 0.3, hi), P(cx + width * 0.3, hi), stroke: 1.6pt + black)
  draw.rect(P(cx - width / 2, q1), P(cx + width / 2, q3), fill: black, stroke: 2.4pt + black)
  draw.line(P(cx - width / 2, med), P(cx + width / 2, med), stroke: 3.6pt + black)
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1536, 960), fill: white, stroke: none)
  // 左：归一化后的箱线图
  let lx0 = 150
  let lx1 = 700
  let ly0 = 640
  let ly1 = 105
  let lpy(v) = ly0 - v / 9 * (ly0 - ly1)
  draw.line(P(lx0, ly0), P(lx1, ly0), P(lx1, ly1), P(lx0, ly1), P(lx0, ly0), stroke: 1.8pt + black)
  for v in (-4, -2, 0, 2, 4) {
    draw.line(P(lx0, lpy(v)), P(lx0 - 12, lpy(v)), stroke: 1.6pt + black)
    draw.content(P(lx0 - 34, lpy(v)), text(size: 7.7pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  let meds = (-0.02, 0.02, 0.0, 0.01, 0.0, 0.0, 0.01, -0.02, 0.01, 0.0)
  let slot = (lx1 - lx0) / 10
  for (i, mv) in meds.enumerate() {
    let h = 0.07 + 0.03 * if calc.rem(i, 3) == 0 { 1 } else { 0.5 }
    boxplot(lx0 + slot * (i + 0.5), 38, mv - h, mv, mv + h, mv - 0.22, mv + 0.20)
    if i in (0, 4, 9) {
      let lab = if i == 0 { "CASE_1" } else if i == 4 { "CASE_5" } else { "CTRL_4" }
      draw.content(P(lx0 + slot * (i + 0.5), ly0 + 34), text(size: 7.7pt)[#lab], anchor: "center")
    }
  }
  // 右：PC 散点（PC1 74.79%, PC2 10.73%）
  let rx0 = 840
  let rx1 = 1420
  let ry0 = 660
  let ry1 = 105
  let rpx(v) = rx0 + (v + 0.55) / 1.1 * (rx1 - rx0)
  let rpy(v) = ry0 - (v + 0.35) / 1.4 * (ry0 - ry1)
  draw.line(P(rx0, ry0), P(rx1, ry0), P(rx1, ry1), P(rx0, ry1), P(rx0, ry0), stroke: 1.8pt + black)
  for v in (-0.4, -0.2, 0.0, 0.2, 0.4) {
    draw.line(P(rpx(v), ry0), P(rpx(v), ry0 + 14), stroke: 1.6pt + black)
    draw.content(P(rpx(v), ry0 + 40), text(size: 7.1pt)[#v], anchor: "center")
  }
  for v in (-0.2, 0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(rx0, rpy(v)), P(rx0 - 14, rpy(v)), stroke: 1.6pt + black)
    draw.content(P(rx0 - 26, rpy(v)), text(size: 7.1pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  let blacklabs = ((-0.37, 0.12, "CASE_1"), (-0.37, 0.04, "CASE_4"), (0.10, 0.88, "CASE_5"))
  for (x, y, s) in blacklabs {
    draw.content(P(rpx(x), rpy(y)), text(size: 7.4pt, fill: black)[#s], anchor: "center")
  }
  // 重叠的 CASE_2/CASE_3 及 CTRL 标签（原图重叠，用同样位置近似）
  draw.content(P(rpx(-0.32), rpy(-0.13)), text(size: 7.4pt, fill: black)[CASE_3], anchor: "center")
  draw.content(P(rpx(-0.30), rpy(-0.11)), text(size: 7.4pt, fill: black)[CASE_2], anchor: "center")
  draw.content(P(rpx(0.24), rpy(-0.25)), text(size: 7.4pt, fill: rgb("#c03030"))[CTRL_5], anchor: "center")
  draw.content(P(rpx(0.24), rpy(-0.30)), text(size: 7.4pt, fill: rgb("#c03030"))[CTRL_1], anchor: "center")
  draw.content(P(rpx(0.24), rpy(-0.33)), text(size: 7.4pt, fill: rgb("#c03030"))[CTRL_3], anchor: "center")
  draw.content(P(rpx(0.24), rpy(-0.36)), text(size: 7.4pt, fill: rgb("#c03030"))[CTRL_2], anchor: "center")
  draw.content(P(rpx(0.24), rpy(-0.39)), text(size: 7.4pt, fill: rgb("#c03030"))[CTRL_4], anchor: "center")
  draw.content(P((rx0 + rx1) / 2, 900), text(size: 8.3pt)[PC 1 (74.79%)], anchor: "center")
  draw.content(P(780, (ry0 + ry1) / 2), text(size: 8.3pt, rot(-90deg, reflow: true)[PC 2 (10.73%)]), anchor: "center")
})
