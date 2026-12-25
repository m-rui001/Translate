// =====================================================================
// 图 31.1 —— 部门能源消费结构：2017 与 2000 饼图对比
// 原图：fig_31_31_1.png（879×368 px）
// 扇区（顺时针自 12 点）：Agriculture、Residential、Other、Transport、
// Construction、Industry；灰阶填充，带引线标签框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 879
#let H0 = 368
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

// 灰阶配色
#let c-agri = rgb("#555555")
#let c-res = rgb("#666666")
#let c-other = rgb("#404040")
#let c-trans = rgb("#1A1A1A")
#let c-cons = rgb("#595959")
#let c-ind = rgb("#4D4D4D")

#let slices = (
  ("农业", c-agri), ("住宅", c-res), ("其他", c-other),
  ("交通", c-trans), ("建筑业", c-cons), ("工业", c-ind),
)

// 扇形
#let wedge(cx, cy, r, a0, a1, fill) = {
  let n = calc.max(2, calc.ceil((a1 - a0) / 2))
  let pts = ((cx, cy),)
  for i in range(n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push((cx + r * calc.cos(a), cy - r * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: (paint: white, thickness: 1.2pt))
}

// 带引线的标签框
#let label-box(x, y, w, h, text1, text2, tx, ty) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: white, stroke: (paint: rgb("#B0B0B0"), thickness: 0.7pt), radius: 0.04)
  txt(x + w / 2, y + 13, text1, size: 8.5pt)
  txt(x + w / 2, y + 29, text2, size: 8.5pt)
}

// 画一个饼面板
#let pie-panel(cx, cy, r, vals, year, labels) = {
  // 外框
  draw.rect(P(cx - 218, 8), P(cx + 218, 358), fill: none, stroke: (paint: rgb("#D0D0D0"), thickness: 0.8pt))
  txt(cx + 95, 28, year, size: 15pt)
  // 顺时针从 90° 开始
  let start = 90.0
  for (i, (name, col)) in slices.enumerate() {
    let span = 360 * vals.at(i) / 100
    wedge(cx, cy, r, start - span, start, col)
    start -= span
  }
  // 标签
  for (i, (name, col)) in slices.enumerate() {
    let (bx, by, bw, bh, px, py) = labels.at(i)
    label-box(bx, by, bw, bh, name, str(vals.at(i)) + "%", px, py)
  }
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 2017 数据与标签框
  let vals17 = (2, 13, 8, 9, 2, 66)
  let lab17 = (
    (150, 28, 118, 40, 210, 62),   // Agriculture
    (30, 48, 108, 40, 118, 86),    // Residential
    (20, 108, 82, 40, 96, 140),    // Other
    (18, 212, 94, 40, 96, 228),    // Transport
    (38, 300, 136, 40, 140, 286),  // Construction
    (300, 292, 130, 40, 296, 278), // Industry
  )
  pie-panel(220, 186, 150, vals17, "2017", lab17)

  // 2000 数据与标签框
  let vals00 = (3, 11, 6, 8, 2, 70)
  let lab00 = (
    (638, 28, 118, 40, 706, 62),
    (538, 46, 100, 40, 618, 82),
    (504, 102, 82, 40, 574, 132),
    (452, 158, 88, 40, 534, 180),
    (492, 284, 136, 40, 600, 274),
    (736, 288, 126, 40, 730, 280),
  )
  pie-panel(660, 186, 152, vals00, "2000", lab00)
})
