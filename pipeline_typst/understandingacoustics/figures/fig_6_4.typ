// =====================================================================
// 图 6.4 —— 五组柱状对比图（斜线柱/交叉线柱）及包络曲线
// 原图：pipeline_typst/understandingacoustics/figures/fig_6_4.png（477×346 px）
// 数据按原图柱高逐组量取，未标数值；y 轴仅画刻度线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 477
#let Hp = 346
#let Wc = 10.5
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")

#let ink = luma(20)
#let x0 = 14
#let y0 = 312       // 横轴基线
#let ytop = 22
#let maxv = 432.0   // 绘图区对应的满量程

// 柱内斜线填充
#let hatch-bar(xa, ya, xb, yb, cross: false, step: 7) = {
  draw.rect(P(xa, ya), P(xb, yb), stroke: 0.8pt + ink, fill: white)
  let h = yb - ya
  let w = xb - xa
  // 左下到右上的斜线
  let b = xa - h + step
  while b < xb {
    let x1 = calc.max(b, xa)
    let y1 = yb - (x1 - b)
    let x2 = calc.min(b + h, xb)
    let y2 = yb - (x2 - b)
    draw.line(P(x1, y1), P(x2, y2), stroke: 0.4pt + ink)
    b += step
  }
  if cross {
    // 左上到右下的反斜线
    let b = xa + step
    while b < xb + h {
      let x1 = calc.max(b - h, xa)
      let y1 = ya + (x1 - (b - h))
      let x2 = calc.min(b, xb)
      let y2 = ya + (x2 - (b - h))
      draw.line(P(x1, y1), P(x2, y2), stroke: 0.4pt + ink)
      b += step
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(x0, ytop - 8), P(x0, y0 + 4), stroke: 0.6pt + luma(160))
  draw.line(P(x0, y0), P(Wp - 4, y0), stroke: 0.6pt + luma(160))
  // y 轴刻度（无数字）
  for i in range(0, 10) {
    let y = y0 - i / 9 * (y0 - ytop)
    draw.line(P(x0 - 5, y), P(x0 + 5, y), stroke: 0.5pt + luma(160))
  }
  // x 轴分组刻度
  let groups = (
    // (柱1值, 柱2值)
    (14, 17),
    (88, 84),
    (172, 176),
    (268, 292),
    (420, 396),
  )
  let gw = 44
  let barw = 17
  let xs = ()
  for (gi, (v1, v2)) in groups.enumerate() {
    let gx = 40 + gi * 88
    let h1 = v1 / maxv * (y0 - ytop)
    let h2 = v2 / maxv * (y0 - ytop)
    hatch-bar(gx, y0 - h1, gx + barw, y0, cross: false)
    hatch-bar(gx + barw + 2, y0 - h2, gx + 2 * barw + 2, y0, cross: true)
    // 顶部中心点（用于连线）
    xs.push((gx + barw / 2, y0 - h1 - 4))
    xs.push((gx + barw + 2, y0 - h2 - 4))
    // 组下方刻度
    draw.line(P(gx + barw, y0), P(gx + barw, y0 + 5), stroke: 0.5pt + luma(160))
  }
  // 包络曲线（粗折线，穿过各组柱顶中点）
  let pts = (
    (34, 306), (58, 296), (88, 268), (116, 246), (140, 226), (166, 204), (196, 180),
    (226, 160), (260, 136), (292, 116), (326, 90), (356, 60), (384, 38), (410, 24),
    (436, 26), (452, 34), (466, 38),
  )
  for i in range(0, pts.len() - 1) {
    draw.line(P(..pts.at(i)), P(..pts.at(i + 1)), stroke: 2.2pt + ink)
  }
})
