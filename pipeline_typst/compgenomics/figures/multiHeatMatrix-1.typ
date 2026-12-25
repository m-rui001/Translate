// 多组热图矩阵：H3K4me3 与 DNAse 两个热图并列，左侧 3 行分组色条（红/绿/蓝），各自色标。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let rnd(i, k) = calc.abs(calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453))
#let cmap(v, mx) = {
  let t = calc.max(0, calc.min(1, v / mx))
  let pal = (rgb("#000060"), rgb("#0020a0"), rgb("#0050d0"), rgb("#0090e0"), rgb("#20c0c0"), rgb("#b0e020"), rgb("#f0e000"), rgb("#ff8000"), rgb("#e02000"))
  let idx = int(calc.floor(t * 8 + 0.5))
  pal.at(calc.max(0, calc.min(8, idx)))
}
// 行分组强度：第 1 组弱、第 2 组强、第 3 组中等且偏左
#let group-signal(g, x) = {
  if g == 0 { 0.15 + 0.5 * rnd(g * 100 + x, 1) * 0.25 }
  else if g == 1 { 0.4 + 0.9 * calc.exp(-calc.pow((x - 180) / 140, 2)) * (0.6 + 0.4 * rnd(g * 100 + x, 2)) }
  else { 0.3 + 0.75 * calc.exp(-calc.pow((x + 120) / 220, 2)) * (0.5 + 0.5 * rnd(g * 100 + x, 3)) }
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  // 分组色条（左侧）
  let gx0 = 140
  let gx1 = 186
  let gy0 = 70
  let gh = 540 / 3
  for (g, col) in (rgb("#f00000"), rgb("#00d000"), rgb("#0000e0")).enumerate() {
    draw.rect(P(gx0, gy0 + g * gh), P(gx1, gy0 + (g + 1) * gh), fill: col, stroke: none)
    draw.content(P(104, gy0 + (g + 0.5) * gh), text(size: 9.9pt)[#(g + 1)], anchor: "center")
  }
  // 两个热图：每图 x 宽 310，y 高 540
  let draw-heat(hx0, title, mx) = {
    draw.content(P(hx0 + 155, 46), text(size: 9.2pt)[#title], anchor: "center")
    let hy0 = 70
    let hy1 = 610
    let nrow = 90
    let ncol = 60
    for r in range(nrow) {
      let g = calc.floor(r / 30)
      for c in range(ncol) {
        let xpos = -500 + 1000 * c / ncol
        let v = group-signal(g, xpos) * mx * (0.3 + 0.7 * rnd(r * 13 + c * 5, 7))
        draw.rect(P(hx0 + (c / ncol) * 310, hy0 + (r / nrow) * (hy1 - hy0)), P(hx0 + ((c + 1) / ncol) * 310, hy0 + ((r + 1) / nrow) * (hy1 - hy0)), fill: cmap(v, mx), stroke: none)
      }
    }
    draw.rect(P(hx0, hy0), P(hx0 + 310, hy1), fill: none, stroke: 1.8pt + black)
    // x 刻度
    for (v, off) in ((-500, 0), (-250, 77.5), (0, 155), (250, 232.5), (500, 310)) {
      draw.line(P(hx0 + off, hy1), P(hx0 + off, hy1 + 12), stroke: 1.8pt + black)
      draw.content(P(hx0 + off, hy1 + 34), text(size: 6.7pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
    }
    draw.content(P(hx0 + 155, hy1 + 104), text(size: 7.8pt)[TSS 周围碱基], anchor: "center")
    // 底部色标
    let cx0 = hx0 + 40
    let cx1 = hx0 + 270
    let cy0 = 740
    let cy1 = 772
    for k in range(40) {
      let v = mx * k / 40
      draw.rect(P(cx0 + k * (cx1 - cx0) / 40, cy0), P(cx0 + (k + 1) * (cx1 - cx0) / 40, cy1), fill: cmap(v, mx), stroke: none)
    }
    draw.rect(P(cx0, cy0), P(cx1, cy1), fill: none, stroke: 1.8pt + black)
    for (v, lab) in ((0, "0"), (mx / 3, str(calc.round(mx / 3))), (2 * mx / 3, str(calc.round(2 * mx / 3))), (mx, str(calc.round(mx)))) {
      let xx = cx0 + v / mx * (cx1 - cx0)
      draw.line(P(xx, cy1), P(xx, cy1 + 8), stroke: 1.6pt + black)
      draw.content(P(xx, cy1 + 30), text(size: 7.1pt)[#lab], anchor: "center")
    }
  }
  draw-heat(212, "H3K4me3", 60)
  draw-heat(570, "DNAse", 30)
})
