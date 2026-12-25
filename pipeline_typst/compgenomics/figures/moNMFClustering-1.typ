// NMF 因子聚类结果热图：nmf.cluster 两行（1/2）对应 cms.subtype（CMS1 青、CMS3 粉）。原图 960×576。
#set page(width: 12cm, height: 7.2cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let rnd(i, k) = calc.abs(calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453))
// 颜色：0 蓝 -> 白 -> 1 红
#let cmap(v) = {
  let t = calc.max(0, calc.min(1, v))
  let pal = (rgb("#3a55a0"), rgb("#4a6fb8"), rgb("#8fa8d8"), rgb("#d0dcf0"), rgb("#ffffff"), rgb("#fff0c0"), rgb("#ffe080"), rgb("#ff6a60"), rgb("#d01010"))
  pal.at(calc.max(0, calc.min(8, int(calc.floor(t * 8 + 0.5)))))
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 576), fill: white, stroke: none)
  // 顶部注释条：cms.subtype（CMS3 粉红 / CMS1 青）
  draw.content(P(200, 66), text(size: 10.6pt, weight: "bold")[NMF 因子与聚类], anchor: "center")
  draw.content(P(200, 104), text(size: 10.6pt, weight: "bold")[及分子亚型], anchor: "center")
  let hx0 = 130
  let hx1 = 700
  let ncol = 50
  let cw = (hx1 - hx0) / ncol
  // 顶部条（约：左半 CMS3 粉，中部 CMS1 青，右端粉）
  for c in range(ncol) {
    let t = c / ncol
    let col = if t < 0.28 or t > 0.86 { rgb("#f08080") } else { rgb("#40d0e0") }
    draw.rect(P(hx0 + c * cw, 128), P(hx0 + (c + 1) * cw, 148), fill: col, stroke: none)
  }
  // 两行热图（nmf.cluster 1 与 2）
  let hy0 = 160
  let rh = 150
  for r in range(2) {
    for c in range(ncol) {
      let t = c / ncol
      // 由分子亚型与 NMF 聚类共同决定的模式
      let block = if r == 0 {
        if t > 0.08 and t < 0.5 { 0.8 } else { 0.15 }
      } else {
        if t > 0.55 and t < 0.95 { 0.75 } else { 0.2 }
      }
      let v = block + (rnd(r * 100 + c, 3) - 0.5) * 0.25
      draw.rect(P(hx0 + c * cw, hy0 + r * rh), P(hx0 + (c + 1) * cw, hy0 + (r + 1) * rh), fill: cmap(v), stroke: rgb("#ffffff").transparentize(60%))
    }
    draw.content(P(hx0 - 14, hy0 + (r + 0.5) * rh), text(size: 9.2pt)[#(r + 1)], anchor: "east")
  }
  draw.rect(P(hx0, hy0), P(hx1, hy0 + 2 * rh), fill: none, stroke: 2pt + black)
  // 左侧竖排标签
  draw.content(P(80, hy0 + rh), text(size: 9.2pt, rot(-90deg, reflow: true)[nmf.cluster]), anchor: "center")
  // 右侧色标
  let cx = 760
  let cy0 = 160
  let cy1 = 440
  for k in range(24) {
    let v = 1 - k / 24
    draw.rect(P(cx, cy0 + k * (cy1 - cy0) / 24), P(cx + 34, cy0 + (k + 1) * (cy1 - cy0) / 24), fill: cmap(v), stroke: none)
  }
  for (v, s) in ((1, "1"), (0.8, "0.8"), (0.6, "0.6"), (0.4, "0.4"), (0.2, "0.2"), (0, "0")) {
    let yy = cy0 + (1 - v) * (cy1 - cy0)
    draw.content(P(cx + 46, yy), text(size: 8.5pt)[#s], anchor: "west")
  }
  // 图例 cms
  draw.content(P(850, 180), text(size: 9.2pt, weight: "bold")[cms], anchor: "west")
  draw.rect(P(850, 210), P(888, 244), fill: rgb("#40d0e0"))
  draw.content(P(898, 216), text(size: 8.5pt)[CMS1], anchor: "west")
  draw.rect(P(850, 258), P(888, 292), fill: rgb("#f08080"))
  draw.content(P(898, 264), text(size: 8.5pt)[CMS3], anchor: "west")
})
