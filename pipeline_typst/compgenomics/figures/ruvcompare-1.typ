// 三面板 PCA 对比：raw counts（无 RUV）、RUVg、RUVs 校正后的 PC1 vs PC2 散点（CASE/CTRL 样本）。原图 2304×960。
#set page(width: 16cm, height: 6.667cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 16.0 / 2304
#let P(x, y) = (x * u, -y * u)
#let rnd(i, k) = calc.abs(calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453))

// 生成一组模拟样本点（5 例 CASE、5 例 CTRL），并加入不同强度的扰动以模拟三种处理
#let make-pts(seed, spread) = {
  let pts = ()
  for i in range(10) {
    let is-case = i < 5
    let cx = if is-case { -1.0 } else { 1.0 }
    let cy = if is-case { 0.7 } else { -0.6 }
    let x = cx + (rnd(i + seed * 11, 1) - 0.5) * spread * (0.6 + 0.8 * rnd(i + seed, 2))
    let y = cy + (rnd(i + seed * 7, 3) - 0.5) * spread * (0.6 + 0.8 * rnd(i + seed, 4))
    pts.push((x, y, if is-case { "CASE" } else { "CTRL" }))
  }
  pts
}
#let cases = make-pts(1, 0.9)
#let ruvg = make-pts(2, 1.1)
#let ruvs = make-pts(3, 0.75)
// 对 RUVs 面板加入一个明显离群点（原图中 RUVs 左上角有一个离群样本）
#let ruvs = ruvs.slice(0, 9) + ((-1.9, 1.9, "CTRL"),)

#let panel(cx, title, sub, pts, seed) = {
  let hw = 290
  let hh = 265
  let xa = cx - hw
  let xb = cx + hw
  let ya = 120
  let yb = 700
  let px(v) = xa + (v + 2.2) / 4.4 * (xb - xa)
  let py(v) = yb - (v + 2.2) / 4.4 * (yb - ya)
  draw.content(P(cx, 46), text(size: 5.9pt, weight: "bold")[#title], anchor: "center")
  draw.content(P(cx, 88), text(size: 4.5pt)[#sub], anchor: "center")
  draw.line(P(xa, ya), P(xb, ya), P(xb, yb), P(xa, yb), P(xa, ya), stroke: 1.6pt + black)
  for v in (-2, -1, 0, 1, 2) {
    draw.line(P(px(v), ya), P(px(v), ya - 12), stroke: 1.4pt + black)
    draw.line(P(xa, py(v)), P(xa - 12, py(v)), stroke: 1.4pt + black)
  }
  // 点与标签（CASE 黑色，CTRL 红色）
  for (i, (x, y, g)) in pts.enumerate() {
    let col = if g == "CASE" { black } else { rgb("#c03030") }
    draw.circle(P(px(x), py(y)), radius: 5.2 * u, fill: col, stroke: none)
    let lab = g + "_" + str(calc.rem(i, 5) + 1)
    draw.content(P(px(x) + 8, py(y) - 8), text(size: 3.0pt)[#lab], anchor: "west")
  }
  // 面板右下角图例
  draw.circle(P(xb - 90, 640), radius: 5 * u, fill: black)
  draw.content(P(xb - 80, 632), text(size: 3.1pt)[CASE], anchor: "west")
  draw.circle(P(xb - 90, 665), radius: 5 * u, fill: rgb("#c03030"))
  draw.content(P(xb - 80, 657), text(size: 3.1pt)[CTRL], anchor: "west")
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(2304, 960), fill: white, stroke: none)
  panel(380, "无 RUV", "原始计数（PC1：27.3%，PC2：14.38%）", cases, 1)
  panel(1152, "使用 RUVg", "（PC1：25.96%，PC2：13.42%）", ruvg, 2)
  panel(1924, "使用 RUVs", "（PC1：21.99%，PC2：10.04%）", ruvs, 3)
  draw.content(P(380, 900), text(size: 5.9pt)[PC1], anchor: "center")
  draw.content(P(1152, 900), text(size: 5.9pt)[PC1], anchor: "center")
  draw.content(P(1924, 900), text(size: 5.9pt)[PC1], anchor: "center")
  draw.content(P(60, 410), text(size: 5.9pt, rot(-90deg, reflow: true)[PC2]), anchor: "center")
  draw.content(P(832, 410), text(size: 5.9pt, rot(-90deg, reflow: true)[PC2]), anchor: "center")
  draw.content(P(1604, 410), text(size: 5.9pt, rot(-90deg, reflow: true)[PC2]), anchor: "center")
})
