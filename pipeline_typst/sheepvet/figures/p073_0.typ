// =====================================================================
// p073_0 —— 胴体重与脂肪深度对应的等级/折扣表
// 原图：p073_0.jpg（979×226）
// 结构：顶部黄底标题 "Carcass weight (kg)"；左侧行表头 "Fat depth (mm)"
//       （0-5、6-10、11-15、16-20、>20 五行）；
//       11 个胴体重列（14.1-16.0 … 32.1-34、>34）；
//       单元格为浅绿底数值表（每格一位小数）。
// 说明：网格列边界按原图像素量取（x = 15 + 79k，共 12 列），
//       行边界 y = 37、84、108.8、133.6、158.4、183.2、208。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 979
#let H = 226
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

// 配色
#let head-yellow = rgb("#fbe878")
#let sub-yellow = rgb("#fdf2a6")
#let cell-green = rgb("#dff2d6")
#let grid-col = rgb("#a9c59c")
#let dark-line = rgb("#3a3a3a")

// 列：0 为行表头列，1..11 为 11 个胴体重区间
#let col-x(k) = 15 + k * 79
// 行 y 边界
#let row-y = (0, 37, 84, 108.8, 133.6, 158.4, 183.2, 208)

// 胴体重区间列标题
#let col-head = (
  "14.1-16.0", "16.1-18", "18.1-20", "20.1-22", "22.1-24", "24.1-26",
  "26.1-28", "28.1-30", "30.1-32", "32.1-34", ">34",
)

// 行标签与数据（每行 11 个值）
#let row-label = ("0-5", "6-10", "11-15", "16-20", ">20")
#let rows = (
  ("1.50", "3.50", "4.50", "4.50", "4.50", "4.50", "4.50", "4.50", "4.50", "4.50", "4.00"),
  ("1.80", "3.80", "4.80", "4.80", "4.80", "4.80", "4.80", "4.80", "4.80", "4.80", "4.30"),
  ("1.80", "3.80", "4.80", "4.80", "4.80", "4.80", "4.80", "4.80", "4.80", "4.80", "4.30"),
  ("1.80", "3.80", "4.80", "4.80", "4.80", "4.80", "4.80", "4.80", "4.80", "4.80", "4.30"),
  ("1.80", "3.60", "4.50", "4.50", "4.50", "4.50", "4.50", "4.50", "4.80", "4.80", "4.30"),
)

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 底色：顶部标题黄带、列表头黄带、数据区浅绿 ----------------
  rect(15, 0, 963, 37, fill: head-yellow, stroke: none)
  rect(15, 37, 963, 84, fill: sub-yellow, stroke: none)
  rect(15, 84, 963, 208, fill: cell-green, stroke: none)

  // ---------------- 顶部大标题 ----------------
  txt(490, 20, [胴体重（kg）], size: 9.5pt)

  // ---------------- 左上行表头 "Fat depth (mm)"（两行） ----------------
  txt(55, 50, [脂肪厚度], size: 8.5pt, weight: "bold")
  txt(55, 72, [（mm）], size: 8.5pt, weight: "bold")

  // ---------------- 列标题 ----------------
  for k in range(0, 11) {
    let cx = (col-x(k + 1) + col-x(k + 2)) / 2
    txt(cx, 60, col-head.at(k), size: 7.4pt)
  }

  // ---------------- 网格线（浅绿细线） ----------------
  for k in range(1, 12) {
    draw.line(P(col-x(k), 37), P(col-x(k), 208), stroke: st(grid-col, 0.5pt))
  }
  for i in range(1, 6) {
    draw.line(P(15, row-y.at(i + 1)), P(963, row-y.at(i + 1)), stroke: st(grid-col, 0.5pt))
  }
  // 深色主边框与顶部分隔线
  draw.line(P(15, 0), P(963, 0), stroke: st(dark-line, 0.8pt))
  draw.line(P(15, 37), P(963, 37), stroke: st(dark-line, 0.8pt))
  draw.line(P(15, 84), P(963, 84), stroke: st(dark-line, 0.8pt))
  draw.line(P(15, 208), P(963, 208), stroke: st(dark-line, 0.8pt))
  draw.line(P(15, 0), P(15, 208), stroke: st(dark-line, 0.8pt))
  draw.line(P(963, 0), P(963, 208), stroke: st(dark-line, 0.8pt))

  // ---------------- 行标签与单元格数值 ----------------
  for r in range(0, 5) {
    let cy = (row-y.at(r + 2) + row-y.at(r + 3)) / 2
    txt(55, cy, row-label.at(r), size: 8.5pt)
    for k in range(0, 11) {
      let cx = (col-x(k + 1) + col-x(k + 2)) / 2
      txt(cx, cy, rows.at(r).at(k), size: 8.5pt)
    }
  }
})
