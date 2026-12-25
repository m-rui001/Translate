// =====================================================================
// 图 6.25 —— 希萨尔遗址各期骨骼病理出现频率（分组柱状图）
// 原图：figures/fig_6.25.jpg（730×382）
// 说明：坐标按原图像素量取（左上原点），y 轴翻转绘制。
// 数据：Hissar I / II / III 三个系列，7 类病理指标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 730
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

// 系列配色：Hissar I 深紫、II 中紫、III 浅紫
#let c1 = rgb("#4b3b5e")
#let c2 = rgb("#8d72a9")
#let c3 = rgb("#bca9cc")
#let axcol = rgb("#555555")

// 7 类指标及其三期数据（百分比）
#let data = (
  (label: ("Cribra", "Orbitalia"), v: (33, 79, 56)),
  (label: ("Porotic", "Hyperostosis"), v: (67, 84, 89)),
  (label: ("Vitamin C", "缺失"), v: (0.5, 0.5, 1.2)),
  (label: ("Vitamin D", "缺失"), v: (48, 61, 67)),
  (label: ("残留", "Rickets"), v: (43, 50, 39)),
  (label: ("Osteoporosis",), v: (27, 33, 43)),
  (label: ("Metabolic", "Diseases"), v: (48, 70, 74)),
)

// 绘图区几何
#let x0 = 68
#let x1 = 718
#let ybase = 316
#let ytop = 14
#let y(v) = ybase - v * (ybase - ytop) / 100

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(x0, ytop - 4), P(x0, ybase), P(x1, ybase), stroke: (paint: axcol, thickness: 0.6pt))
  for k in range(0, 101, step: 10) {
    let yy = y(k)
    draw.line(P(x0 - 4, yy), P(x0 + 3, yy), stroke: (paint: axcol, thickness: 0.6pt))
    draw.content(P(x0 - 8, yy), text(size: 7.6pt)[#k], anchor: "east")
  }
  // 纵轴标题（旋转 90°）
  draw.content(P(13, 160), text(size: 8.6pt, rotate(-90deg)[频率 (%)]), anchor: "center")

  // ---------------- 柱状数据 ----------------
  // 每组中心与柱宽
  let centers = (111, 205, 299, 388, 479, 570, 662)
  let bw = 12.5
  let gap = 1
  for (gi, d) in data.enumerate() {
    let cx = centers.at(gi)
    for (si, v) in d.v.enumerate() {
      let bx = cx - (3 * bw + 2 * gap) / 2 + si * (bw + gap)
      let top = y(v)
      let col = (c1, c2, c3).at(si)
      if si < 2 {
        draw.rect(P(bx, top), P(bx + bw, ybase), fill: col, stroke: none)
      } else {
        // Hissar III 为浅紫填充、虚线边框
        draw.rect(P(bx, top), P(bx + bw, ybase), fill: col,
          stroke: (paint: rgb("#3f3b44"), thickness: 0.8pt, dash: (2pt, 1.6pt)))
      }
    }
    // 类别标签（必要时两行）
    for (li, line) in d.label.enumerate() {
      draw.content(P(cx, ybase + 18 + li * 14), text(size: 8.4pt)[#line], anchor: "center")
    }
  }

  // ---------------- 图例（右上角） ----------------
  let lx = 588
  for (i, name) in ("希萨尔 I", "希萨尔 II", "希萨尔 III").enumerate() {
    let ly = 12 + i * 20
    let col = (c1, c2, c3).at(i)
    if i < 2 {
      draw.rect(P(lx, ly), P(lx + 10, ly + 10), fill: col, stroke: none)
    } else {
      draw.rect(P(lx, ly), P(lx + 10, ly + 10), fill: col,
        stroke: (paint: rgb("#3f3b44"), thickness: 0.8pt, dash: (2pt, 1.6pt)))
    }
    draw.content(P(lx + 15, ly + 5), text(size: 7.8pt)[#name], anchor: "west")
  }
})
