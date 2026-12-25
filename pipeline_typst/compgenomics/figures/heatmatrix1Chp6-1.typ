// TSS 周围（-500..500 bp）信号热图：大量行按信号强度排列，蓝→黄→红色标 0..1.1e+02。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let rnd(i, k) = calc.abs(calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453))
// 颜色：0 深蓝 -> 青 -> 黄 -> 红（约 110）
#let cmap(v) = {
  let t = calc.max(0, calc.min(1, v / 110))
  let pal = (rgb("#000060"), rgb("#0020a0"), rgb("#0050d0"), rgb("#0090e0"), rgb("#20c0c0"), rgb("#b0e020"), rgb("#f0e000"), rgb("#ff8000"), rgb("#e02000"), rgb("#a00000"))
  let idx = int(calc.floor(t * 9 + 0.5))
  pal.at(calc.max(0, calc.min(9, idx)))
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  // 热图区域：x 200..800，y 70..800（每行约 7px，共 104 行）
  let hx0 = 200
  let hx1 = 800
  let hy0 = 70
  let hy1 = 800
  let nrow = 104
  let ncol = 130
  for r in range(nrow) {
    // 行强度：上半部 0..1 逐渐增强（靠近顶部越强），下半部接近 0
    let strength = if r < 52 { calc.pow(1 - r / 52, 0.8) } else { 0.02 }
    for c in range(ncol) {
      let x = -500 + 1000 * c / ncol
      // TSS（0 附近）之后信号增强
      let pos = if x > 0 { calc.exp(-calc.pow((x - 120) / 300, 2)) } else { calc.exp(-calc.pow((x + 120) / 450, 2)) }
      let v = strength * pos * 105 * (0.35 + 0.65 * rnd(r * 7 + c * 3, 1)) + strength * 15 * rnd(r * 5 + c, 2)
      // 上半部再加“条纹噪声”，下半部纯深蓝
      if r >= 52 { v = 0.5 + 1.5 * rnd(r + c, 2) }
      draw.rect(P(hx0 + (hx1 - hx0) * c / ncol, hy0 + (hy1 - hy0) * r / nrow), P(hx0 + (hx1 - hx0) * (c + 1) / ncol, hy0 + (hy1 - hy0) * (r + 1) / nrow), fill: cmap(v), stroke: none)
    }
  }
  draw.rect(P(hx0, hy0), P(hx1, hy1), fill: none, stroke: 1.8pt + black)
  // 坐标轴
  for (v, x) in ((-500, 206), (-250, 412), (0, 618), (250, 824)) {
    draw.line(P(x, 802), P(x, 824), stroke: 2pt + black)
  }
  draw.content(P(216, 846), text(size: 9.9pt)[-500], anchor: "center")
  draw.content(P(410, 846), text(size: 9.9pt)[-250], anchor: "center")
  draw.content(P(618, 846), text(size: 9.9pt)[0], anchor: "center")
  draw.content(P(836, 846), text(size: 9.9pt)[250], anchor: "center")
  draw.content(P(900, 490), text(size: 8.5pt, rot(-90deg, reflow: true)[顺序]), anchor: "center")
  draw.content(P(520, 916), text(size: 10.6pt)[TSS 周围碱基], anchor: "center")
  // 右侧色标
  let cx = 824
  let cy0 = 300
  let cy1 = 690
  let nseg = 30
  for k in range(30) {
    let v = 110 * (1 - k / 30)
    draw.rect(P(cx, cy0 + k * (cy1 - cy0) / 30), P(cx + 34, cy0 + (k + 1) * (cy1 - cy0) / 30), fill: cmap(v), stroke: none)
  }
  draw.rect(P(cx, cy0), P(cx + 34, cy1), fill: none, stroke: 1.8pt + black)
  for (v, lab) in ((0, "0"), (27, "27"), (53, "53"), (80, "80"), (110, "1.1e+02")) {
    let yy = cy1 - v / 110 * (cy1 - cy0)
    draw.content(P(cx + 44, yy), text(size: 7.8pt, rot(-90deg, reflow: true)[#lab]), anchor: "center")
  }
})
