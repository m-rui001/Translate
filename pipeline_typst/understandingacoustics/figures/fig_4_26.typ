// =====================================================================
// 图 4.26 —— 共振峰的幅频响应曲线（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_26.png（700×400 px）
//
// 尖锐的对称共振峰：中心处幅值达 10，两侧按 1/(1+x²) 规律衰减至 0。
// 纵轴刻度 0、2、4、6、8、10，横轴为归一化频率（共振点标 0）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 700
#let H = 400
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let thin = stroke(paint: ink, thickness: 1.2pt)
#let curve = stroke(paint: ink, thickness: 3.0pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(5, 390), P(695, 390), stroke: thin)
  draw.line(P(348, 5), P(348, 390), stroke: thin)
  // y 轴刻度与数值
  for (v, y) in ((10, 14), (8, 89), (6, 164), (4, 239), (2, 314), (0, 389)) {
    draw.line(P(338, y), P(358, y), stroke: thin)
    let s = str(v)
    draw.content(P(316, y), text(size: 12pt, fill: ink, font: "Arial", s), anchor: "center")
  }
  // x 轴刻度
  for x in (120, 237, 353, 470, 587) {
    draw.line(P(x, 384), P(x, 396), stroke: thin)
  }

  // ---------- 共振峰曲线 ----------
  // 半宽参数：y = 390 - 340 / (1 + (|dx|/9)^1.35)
  let pts-left = ()
  let pts-right = ()
  for i in range(0, 101) {
    let t = i / 100
    // 右半：dx 从 0 到 345
    let dx = 345 * t
    let amp = 340 / (1 + calc.pow(dx / 7.5, 1.35))
    let y = 390 - amp
    pts-right.push(P(348 + dx, y))
    pts-left.push(P(348 - dx, y))
  }
  draw.line(..pts-left.rev(), stroke: curve)
  draw.line(..pts-right, stroke: curve)

  // 共振点横轴上的 0 标注
  draw.content(P(302, 380), text(size: 12pt, fill: ink, font: "Arial", "0"), anchor: "center")
})
