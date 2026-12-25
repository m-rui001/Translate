// =====================================================================
// 图 4.26 —— 不同诱导修复参数下多分次照射的存活曲线族（a、b 对比）
// 原图：pipeline_typst/radiobiology/figures/fig_4.26.png（1248×647 px）
// (a) 肩区较宽、曲线呈扇形；（b）低剂量段近似线性、曲线更陡。
// 虚线为高剂量段切线，d 为纵轴截距（外推距离），左下插图为局部放大。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1248
#set page(width: W * 1cm, height: 647 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-purp = rgb(105, 45, 130)

// 单个面板
#let panel(x0, lbl, mode: "a") = {
  let ax = x0 + 40
  let bx = x0 + 560
  let top = 35
  let bot = 540
  // 坐标轴
  draw.line(P(ax, bot), P(ax, top), P(bx, bot), stroke: 1.4pt + black)
  draw.content(P(ax - 20, 300), rotate(-90deg, reflow: true, text(size: 12pt)[存活分数]), anchor: "center")
  draw.content(P((ax + bx) / 2, 605), text(size: 13pt)[剂量], anchor: "center")
  draw.content(P(ax - 14, top + 5), text(size: 13pt, weight: "bold")[#lbl], anchor: "center")

  // 虚线切线
  draw.line(P(ax - 2, top + 10), P(bx, if mode == "a" { 305 } else { 255 }), stroke: (paint: c-purp, thickness: 1.3pt, dash: "dashed"))

  // d 标注（纵轴顶部）
  draw.line(P(ax, top + 32), P(ax + 62, top + 32), stroke: 1pt + black)
  draw.line(P(ax, top + 26), P(ax, top + 38), stroke: 1pt + black)
  draw.line(P(ax + 62, top + 26), P(ax + 62, top + 38), stroke: 1pt + black)
  draw.content(P(ax + 14, top + 56), text(size: 13pt)[d], anchor: "center")

  // 曲线族（5 条）
  let params = if mode == "a" {
    ((0.03, 0.055), (0.03, 0.045), (0.03, 0.036), (0.03, 0.028), (0.03, 0.022))
  } else {
    ((0.05, 0.034), (0.05, 0.028), (0.05, 0.022), (0.05, 0.017), (0.05, 0.013))
  }
  for (a, b) in params {
    let ps = ()
    for i in range(61) {
      let d = i / 60 * 10
      let s = calc.exp(-(a * d + b * d * d))
      if s > 0.003 {
        ps.push(P(ax + d / 10 * (bx - ax), bot - s * (bot - top - 10)))
      }
    }
    draw.line(..ps, stroke: 1.6pt + c-purp)
  }

  // 左下插图（局部放大）
  let ix0 = ax + 65
  let iy0 = bot - 145
  draw.rect(P(ix0, iy0), P(ix0 + 165, bot), fill: white, stroke: rgb(150, 150, 150) + 1pt)
  let ip = ()
  for i in range(21) {
    let t = i / 20
    ip.push(P(ix0 + 8 + t * 150, iy0 + 10 + 125 * t * t * 0.8 + 25 * t))
  }
  draw.line(..ip, stroke: 1.4pt + c-purp)
  let ip2 = ()
  for i in range(21) {
    let t = i / 20
    ip2.push(P(ix0 + 8 + t * 150, iy0 + 8 + 15 * t + 110 * t * t))
  }
  draw.line(..ip2, stroke: 1.4pt + c-purp)
}

#context canvas({
  draw.rect(P(0, 0), P(1248, 647), fill: white, stroke: none)
  panel(0, [a], mode: "a")
  panel(640, [b], mode: "b")
})
