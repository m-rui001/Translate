// =====================================================================
// 图 7.11 —— 协议层标准文档互相引用数量矩阵（6×6）
// 原图：figures/7.11.png（749×738 px）
// 行：待文档化（被引用方）；列：来自文档（引用方）。
// 每个单元格的颜色与数值取自原图（热力着色：数值越大越偏向绿/蓝/紫）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 749
#set page(width: W*1cm, height: 738 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")

// (中心 x, 中心 y, 填充色, 数值)
#let cells = (
  (221,77,"#00D165","420"),
  (311,77,"#98D700","140"),
  (400,77,"#C4CA00","39"),
  (490,77,"#D3DA00","14"),
  (579,77,"#D59A00","0"),
  (669,77,"#E5A500","0"),
  (221,167,"#53D300","177"),
  (311,167,"#B800A5","1004"),
  (400,167,"#4BC000","194"),
  (490,167,"#52D100","176"),
  (579,167,"#82B800","90"),
  (669,167,"#BCC200","16"),
  (221,257,"#93D000","111"),
  (311,257,"#B4BA00","57"),
  (400,257,"#14A100","285"),
  (490,257,"#B0B600","70"),
  (579,257,"#BDC300","3"),
  (669,257,"#D79B00","0"),
  (221,346,"#F4B000","1"),
  (311,346,"#C0C600","15"),
  (400,346,"#7EB300","108"),
  (490,346,"#2D00D2","814"),
  (579,346,"#ACB200","14"),
  (669,346,"#C8CF00","6"),
  (221,436,"#FBB500","1"),
  (311,436,"#B5BB00","32"),
  (400,436,"#B3B900","25"),
  (490,436,"#18C400","233"),
  (579,436,"#008BD0","579"),
  (669,436,"#9ADA00","91"),
  (221,526,"#E6A600","0"),
  (311,526,"#DDA000","0"),
  (400,526,"#C9D000","3"),
  (490,526,"#C0C600","63"),
  (579,526,"#CAD100","37"),
  (669,526,"#004BD0","672"),
)
#let names = ("RTG", "INT", "TSV", "RAI", "APP", "W3C")
#let x0 = 177; #let cw = 89.5; #let y0 = 33; #let ch = 89.67

#context canvas({
  draw.rect(P(0, 0), P(749, 738), fill: white, stroke: none)
  // 单元格色块
  for (cx, cy, col, val) in cells {
    draw.rect(P(cx - cw / 2, cy - ch / 2), P(cx + cw / 2, cy + ch / 2), fill: rgb(col), stroke: 0.9pt + K)
    draw.content(P(cx, cy), text(size: 10.5pt)[#val], anchor: "center")
  }
  // 外框
  draw.rect(P(177, 33), P(714, 571), fill: none, stroke: 1.1pt + K)
  // 列标签（45° 旋转）与行标签
  for c in range(6) {
    let cx = x0 + (c + 0.5) * cw
    draw.content(P(cx, 610), text(size: 9.5pt, rotate(-45deg, reflow: true)[#names.at(c)]), anchor: "center")
    let cy = y0 + (c + 0.5) * ch
    draw.content(P(158, cy), text(size: 9.5pt)[#names.at(c)], anchor: "east")
  }
  // 上、右两侧刻度
  for c in range(7) { draw.line(P(x0 + c * cw, 27), P(x0 + c * cw, 33), stroke: 1pt + K) }
  for r in range(7) { draw.line(P(714, y0 + r * ch), P(720, y0 + r * ch), stroke: 1pt + K) }
  draw.content(P(446, 690), text(size: 10.5pt)[来自文档], anchor: "center")
  draw.content(P(36, 300), text(size: 10.5pt, rotate(-90deg, reflow: true)[待文档化]), anchor: "center")
})
