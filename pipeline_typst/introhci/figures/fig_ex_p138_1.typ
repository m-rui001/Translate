// ============================================================
// 练习题图（p138 第 1 题）—— 美学评分（Rating）与两种条件/理想程度的关系
// 三类 X：High-Aesthetics / Mid-Aesthetics / Low-Aesthetics
// 四组序列：灰虚线+灰方格、黑虚线+黑菱形、黑实线+灰方格、黑实线+黑菱形
// 右侧图例被原书裁切，仅露出每行首字母（H/H/H/I/H/H/H/I），按原样保留
// 原图：figures/fig_ex_p138_1.png（1040×798 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1040
#let H = 798
#let wcm = 15
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#231f20")
#let gry = rgb("#7f8184")
#let sqfill = rgb("#9d9d9d")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 13pt)

// 灰色方格标记
#let sq(cx, cy, half: 13) = {
  draw.rect(P(cx - half, cy - half), P(cx + half, cy + half),
    fill: sqfill, stroke: (paint: ink, thickness: 1.0pt))
}
// 黑色菱形标记
#let dia(cx, cy, half: 13) = {
  draw.line(P(cx, cy - half), P(cx + half, cy), P(cx, cy + half), P(cx - half, cy),
    fill: ink, stroke: none, close: true)
}
// 折线
#let pline(pts, paint, thick: 2.0pt, dash: none) = {
  let st = if dash == none { (paint: paint, thickness: thick) } else { (paint: paint, thickness: thick, dash: dash) }
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: st)
}
// 灰虚线样式
#let gray-dash = (5.7pt, 4.1pt)
#let blk-dash = (4.9pt, 4.9pt)

#context canvas({
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标框 ----------
  let fst = (paint: ink, thickness: 1.2pt)
  draw.rect(P(132, 24), P(878, 734), stroke: fst)

  // 纵轴刻度（每 0.5 一格，向左伸出）
  let ys = (94.5, 165.5, 234.5, 306.5, 378.5, 450.5, 521.5, 590.5, 661.5)
  for y in ys {
    draw.line(P(117, y), P(132, y), stroke: (paint: ink, thickness: 1.1pt))
  }
  // 纵轴数值标签
  for (y, s) in ((22.5, "8"), (94.5, "7.5"), (165.5, "7"), (234.5, "6.5"),
                 (306.5, "6"), (378.5, "5.5"), (450.5, "5"), (521.5, "4.5"),
                 (590.5, "4"), (661.5, "3.5"), (732.5, "3")) {
    draw.content(P(112, y), anchor: "east", text(size: 13pt, fill: ink, s))
  }
  // 纵轴标题（旋转 -90°，自下而上）
  draw.content(P(33, 378), anchor: "center",
    text(size: 13pt, fill: ink, rotate(-90deg, reflow: true)[Rating]))

  // 横轴分组刻度（组间分界，向下）
  for x in (381, 630) {
    draw.line(P(x, 734), P(x, 743), stroke: (paint: ink, thickness: 1.1pt))
  }
  // 横轴类别标签
  for (x, s) in ((251.5, "High-Aesthetics"), (502, "Mid-Aesthetics"), (752.5, "Low-Aesthetics")) {
    draw.content(P(x, 766), anchor: "center", text(size: 13pt, fill: ink, s))
  }

  // ---------- 四条数据折线 ----------
  // S2：灰虚线（灰方格）  High(256.5,97) → Mid(505,338.5) → Low(753,470)
  pline(((256.5, 97), (505, 338.5), (753, 470)), gry, thick: 2.0pt, dash: gray-dash)
  // S4：黑虚线（黑菱形）  High(256.5,97.5) → Mid(505,488.5) → Low(753,572.5)
  pline(((256.5, 97.5), (505, 488.5), (753, 572.5)), ink, thick: 2.0pt, dash: blk-dash)
  // S1：黑实线（灰方格）  High(256.5,132.5) → Mid(505,315) → Low(753,419)
  pline(((256.5, 132.5), (505, 315), (753, 419)), ink, thick: 2.0pt)
  // S3：黑实线（黑菱形）  High(256.5,137) → Mid(505,451) → Low(753,557)
  pline(((256.5, 137), (505, 451), (753, 557)), ink, thick: 2.0pt)

  // ---------- 数据点标记 ----------
  // 灰方格（先画，菱形压在顶层）
  for c in ((256.5, 97), (505, 338.5), (753, 470), (256.5, 132.5), (505, 315), (753, 419)) {
    sq(c.at(0), c.at(1))
  }
  // 黑菱形
  for c in ((256.5, 97.5), (505, 488.5), (753, 572.5), (256.5, 137), (505, 451), (753, 557)) {
    dia(c.at(0), c.at(1))
  }

  // ---------- 右侧被裁切的图例（仅露出每行首字母） ----------
  let lx0 = 911
  let lx1 = 1014
  // 条目 1：灰虚线 + 灰方格
  pline(((lx0, 235), (lx1, 235)), gry, thick: 2.0pt, dash: gray-dash)
  sq(961.5, 235)
  // 条目 2：黑虚线 + 黑菱形
  pline(((lx0, 321), (lx1, 321)), ink, thick: 2.0pt, dash: blk-dash)
  dia(961.5, 321)
  // 条目 3：黑实线压灰方格
  sq(961.5, 405)
  pline(((lx0, 405), (lx1, 405)), ink, thick: 2.0pt)
  // 条目 4：黑实线压黑菱形
  dia(961.5, 493)
  pline(((lx0, 493), (lx1, 493)), ink, thick: 2.0pt)

  // 行首字母片段（正文在页面右缘被裁切）
  for (y, ch) in ((231, "H"), (271, "H"), (316, "H"), (356, "I"),
                  (401, "H"), (441, "H"), (488, "H"), (528, "I")) {
    draw.content(P(1031, y), anchor: "west", text(size: 13pt, fill: ink, ch))
  }
}, length: 1cm)
