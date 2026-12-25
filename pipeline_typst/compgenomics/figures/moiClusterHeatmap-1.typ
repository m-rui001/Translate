// iCluster 因子聚类结果热图：两行 cluster（1/2）与 cms.subtype（CMS1 青、CMS3 粉），色标 -4..6。原图 960×576。
#set page(width: 12cm, height: 7.2cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let rnd(i, k) = calc.abs(calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453))
#let cmap(v) = {
  let t = calc.max(0, calc.min(1, (v + 4) / 10))
  let pal = (rgb("#202070"), rgb("#203a90"), rgb("#4a70c0"), rgb("#8fb0e0"), rgb("#c8e0f0"), rgb("#e8f0d8"), rgb("#f8f4a8"), rgb("#ffe060"), rgb("#ff9020"), rgb("#e84010"))
  pal.at(calc.max(0, calc.min(9, int(calc.floor(t * 9 + 0.5)))))
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 576), fill: white, stroke: none)
  draw.content(P(220, 60), text(size: 10.6pt, weight: "bold")[iCluster 因子与聚类], anchor: "center")
  draw.content(P(220, 98), text(size: 10.6pt, weight: "bold")[及分子亚型], anchor: "center")
  let hx0 = 130
  let hx1 = 700
  let ncol = 50
  let cw = (hx1 - hx0) / ncol
  // 顶部注释条：cms.subtype
  for c in range(ncol) {
    let t = c / ncol
    let col = if t < 0.25 or t > 0.88 { rgb("#f08080") } else { rgb("#40d0e0") }
    draw.rect(P(hx0 + c * cw, 126), P(hx0 + (c + 1) * cw, 146), fill: col, stroke: none)
  }
  // 两行热图
  let hy0 = 158
  let rh = 150
  for r in range(2) {
    for c in range(ncol) {
      let t = c / ncol
      let block = if r == 0 {
        if t > 0.12 and t < 0.55 { 4.5 } else { -1.5 }
      } else {
        if t > 0.6 and t < 0.92 { 4.8 } else { -1.2 }
      }
      let v = block + (rnd(r * 100 + c, 5) - 0.5) * 4
      draw.rect(P(hx0 + c * cw, hy0 + r * rh), P(hx0 + (c + 1) * cw, hy0 + (r + 1) * rh), fill: cmap(v), stroke: rgb("#ffffff").transparentize(60%))
    }
    draw.content(P(hx0 - 14, hy0 + (r + 0.5) * rh), text(size: 9.2pt)[#(r + 1)], anchor: "east")
  }
  draw.rect(P(hx0, hy0), P(hx1, hy0 + 2 * rh), fill: none, stroke: 2pt + black)
  draw.content(P(80, hy0 + rh), text(size: 9.2pt, rot(-90deg, reflow: true)[cluster]), anchor: "center")
  // 右侧色标
  let cx = 760
  let cy0 = 158
  let cy1 = 440
  for k in range(25) {
    let v = 6 - 10 * k / 25
    draw.rect(P(cx, cy0 + k * (cy1 - cy0) / 25), P(cx + 34, cy0 + (k + 1) * (cy1 - cy0) / 25), fill: cmap(v), stroke: none)
  }
  for (v, s) in ((6, "6"), (4, "4"), (2, "2"), (0, "0"), (-2, "-2"), (-4, "-4")) {
    let yy = cy0 + (6 - v) / 10 * (cy1 - cy0)
    draw.content(P(cx + 46, yy), text(size: 8.5pt)[#s], anchor: "west")
  }
  // 图例 cms
  draw.content(P(850, 180), text(size: 9.2pt, weight: "bold")[cms], anchor: "west")
  draw.rect(P(850, 210), P(888, 244), fill: rgb("#40d0e0"))
  draw.content(P(898, 216), text(size: 8.5pt)[CMS1], anchor: "west")
  draw.rect(P(850, 258), P(888, 292), fill: rgb("#f08080"))
  draw.content(P(898, 264), text(size: 8.5pt)[CMS3], anchor: "west")
})
