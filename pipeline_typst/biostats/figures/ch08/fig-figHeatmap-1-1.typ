// 差异表达基因聚类热图（30 基因 × 7 样本；单元格颜色按原图逐格取样，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10.67cm, height: 16cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.67 / 640
// 30 个基因名（自上而下）
#let genes = ("FBgn0002526","FBgn0004167","FBgn0040813","FBgn0001114","FBgn0000556","FBgn0026372","FBgn0001942","FBgn0024939","FBgn0039857","FBgn0014026","FBgn0004413","FBgn0004922","FBgn0039757","FBgn0011828","FBgn0039713","FBgn0003279","FBgn0003517","FBgn0011284","FBgn0010412","FBgn0002622","FBgn0010198","FBgn0000559","FBgn0004867","FBgn0064225","FBgn0027571","FBgn0000299","FBgn0000042","FBgn0003884","FBgn0001219","FBgn0001233")
// 7 列样本名（自左而右）
#let samples = ("treated1","untreated2","untreated1","untreated3","untreated4","treated2","treated3")
// 热图矩阵：由原图每个单元格中心取色得到
#let mat = (
(rgb("#FFFEB6"), rgb("#FFEB9B"), rgb("#FFFFC0"), rgb("#FFD286"), rgb("#93C1DF"), rgb("#FF945D"), rgb("#98C7E3")),
(rgb("#EFF2EE"), rgb("#FFC07A"), rgb("#EDFDF5"), rgb("#FC7C50"), rgb("#EFF2EE"), rgb("#FFF1A3"), rgb("#93C1DF")),
(rgb("#FFFEC7"), rgb("#FC7C50"), rgb("#FFF1A3"), rgb("#FFFEC7"), rgb("#FFD789"), rgb("#A8D2E9"), rgb("#93C1DF")),
(rgb("#6C9DCC"), rgb("#FFB673"), rgb("#FFF9AF"), rgb("#FFCD83"), rgb("#FFD286"), rgb("#DAF2FB"), rgb("#E3F8FF")),
(rgb("#4B7DBC"), rgb("#FFF1A3"), rgb("#FFEB9B"), rgb("#FFF1A3"), rgb("#FFA568"), rgb("#FFFEC7"), rgb("#FFFFBC")),
(rgb("#4B7DBC"), rgb("#FFF9AF"), rgb("#FFFEC7"), rgb("#FFC87F"), rgb("#FFAE6E"), rgb("#FFF9AF"), rgb("#FFFFCF")),
(rgb("#598AC3"), rgb("#EFF3C6"), rgb("#FFF9AF"), rgb("#FFE593"), rgb("#FC7C50"), rgb("#FFFEC7"), rgb("#FEF8B8")),
(rgb("#5F90C5"), rgb("#F5FFE7"), rgb("#FFF6A9"), rgb("#FFDC8E"), rgb("#FE8254"), rgb("#FFFFC0"), rgb("#FBFFDA")),
(rgb("#77A6D2"), rgb("#FFD789"), rgb("#D3EEF8"), rgb("#FFF6A9"), rgb("#FC7C50"), rgb("#FFFEC7"), rgb("#FFFFBC")),
(rgb("#81B0D9"), rgb("#FFFEC7"), rgb("#B9DCEF"), rgb("#FFF1A3"), rgb("#F66D48"), rgb("#FEF8B8"), rgb("#FFEB9B")),
(rgb("#6394C8"), rgb("#FBFFDA"), rgb("#E3F8FF"), rgb("#FFF1A3"), rgb("#FC7C50"), rgb("#FFEB9B"), rgb("#FFF6A9")),
(rgb("#5F90C5"), rgb("#F5FFE7"), rgb("#FBFFDA"), rgb("#FFF1A3"), rgb("#FC7C50"), rgb("#FFF9AF"), rgb("#FFF1A3")),
(rgb("#598AC3"), rgb("#EFF3C6"), rgb("#FBFFDA"), rgb("#FFF6A9"), rgb("#FC7C50"), rgb("#FFF6A9"), rgb("#FFEB9B")),
(rgb("#6C9DCC"), rgb("#CAE7F6"), rgb("#FFF1A3"), rgb("#FFEB9B"), rgb("#FFF6A9"), rgb("#FF8F5A"), rgb("#FFFFBC")),
(rgb("#5F90C5"), rgb("#D3EEF8"), rgb("#FEF8B8"), rgb("#FFF1A3"), rgb("#FF8F5A"), rgb("#FFEB9B"), rgb("#FFF1A3")),
(rgb("#598AC3"), rgb("#E5E8E5"), rgb("#FBFFDA"), rgb("#FFCD83"), rgb("#FFA568"), rgb("#FFEB9B"), rgb("#FFF9AF")),
(rgb("#6C9DCC"), rgb("#CAE7F6"), rgb("#FBFFDA"), rgb("#FFF9AF"), rgb("#FFB673"), rgb("#FFC07A"), rgb("#FFE593")),
(rgb("#598AC3"), rgb("#E3F8FF"), rgb("#FFFEC7"), rgb("#FFF9AF"), rgb("#FF9A60"), rgb("#FFF1A3"), rgb("#FFD286")),
(rgb("#5F90C5"), rgb("#F5FFE7"), rgb("#F0FEF0"), rgb("#FFF6A9"), rgb("#FF8857"), rgb("#FFEB9B"), rgb("#FFE593")),
(rgb("#72A2D0"), rgb("#E3F8FF"), rgb("#EDFDF5"), rgb("#FEF8B8"), rgb("#FF8857"), rgb("#FFEB9B"), rgb("#FFD789")),
(rgb("#B1D7EC"), rgb("#B9DCEF"), rgb("#D3EEF8"), rgb("#FFF1A3"), rgb("#FC7C50"), rgb("#FEF8B8"), rgb("#FFC07A")),
(rgb("#93C1DF"), rgb("#89B8DC"), rgb("#FEF8B8"), rgb("#FFFFBC"), rgb("#FFB673"), rgb("#FFDC8E"), rgb("#FFC87F")),
(rgb("#77A6D2"), rgb("#A8D2E9"), rgb("#FFFFC0"), rgb("#FEF8B8"), rgb("#FFB673"), rgb("#FFD286"), rgb("#FFD789")),
(rgb("#FFE593"), rgb("#6C9DCC"), rgb("#FF9A60"), rgb("#EFF2EE"), rgb("#FFC07A"), rgb("#FBFFDA"), rgb("#EFF2EE")),
(rgb("#FFF6A9"), rgb("#98C7E3"), rgb("#FFFFCF"), rgb("#FEF8B8"), rgb("#A1CCE7"), rgb("#EE593D"), rgb("#FFE593")),
(rgb("#FFEB9B"), rgb("#CAE7F6"), rgb("#A8D2E9"), rgb("#FFFFCF"), rgb("#D3EEF8"), rgb("#F66D48"), rgb("#FFC87F")),
(rgb("#FBFFDA"), rgb("#A8D2E9"), rgb("#FFEB9B"), rgb("#CAE7F6"), rgb("#CAE7F6"), rgb("#FFA568"), rgb("#FF9A60")),
(rgb("#FFFEC7"), rgb("#72A2D0"), rgb("#FEF8B8"), rgb("#EFF2EE"), rgb("#F5FFE7"), rgb("#FFA568"), rgb("#FF9A60")),
(rgb("#A1CCE7"), rgb("#C0E1F2"), rgb("#FFFEC7"), rgb("#EFF2EE"), rgb("#FFF1A3"), rgb("#FFAE6E"), rgb("#FF8F5A")),
(rgb("#FFFEC7"), rgb("#6C9DCC"), rgb("#EDFDF5"), rgb("#F5FFE7"), rgb("#FFEB9B"), rgb("#FF8F5A"), rgb("#FFD286")),
)
// 叶子中心坐标
#let lx(c) = 123 + c * 23.4 + 10.8
#let ly(r) = 181 + r * 21.8 + 9.5
// 左侧行聚类树：用 (合并 x 像素, 子叶范围) 描述，逐段画横/竖线
#let left-tree = (
  (108, 0, 1), (104, 0, 2),
  (106, 3, 4), (100, 3, 5),
  (95, 0, 5),
  (107, 6, 7), (104, 8, 9), (98, 6, 9), (104, 10, 11), (100, 10, 11), (96, 6, 11), (88, 0, 11),
  (106, 12, 13), (102, 12, 13), (107, 15, 16), (101, 15, 16), (96, 12, 16), (84, 0, 16),
  (107, 17, 18), (103, 17, 18), (107, 19, 20), (103, 19, 20), (97, 17, 20), (90, 17, 20), (78, 0, 20),
  (106, 21, 22), (100, 21, 22), (107, 23, 24), (103, 23, 24), (98, 21, 24), (90, 21, 24), (72, 0, 24),
  (96, 25, 26), (106, 27, 28), (102, 27, 28), (100, 25, 28), (85, 25, 29), (60, 0, 29),
  (40, 0, 24), (22, 0, 29), (8, 0, 29),
)
#context canvas({
  bg(u, 640, 960)
  // 矩阵单元格
  for r in range(30) {
    for c in range(7) {
      let x = 123 + c * 23.4; let y = 181 + r * 21.8
      draw.rect(P(u, x, y), P(u, x + 21.6, y + 20.6), fill: mat.at(r).at(c), stroke: 0.35pt + rgb("#F2F2F2"))
    }
  }
  // 顶部两行注释条
  let type-col = (rgb("#1FD4D9"), rgb("#1FD4D9"), rgb("#1FD4D9"), rgb("#DF9EFA"), rgb("#DF9EFA"), rgb("#DF9EFA"), rgb("#DF9EFA"))
  let cond-col = (rgb("#FF978E"), rgb("#9BD100"), rgb("#9BD100"), rgb("#9BD100"), rgb("#9BD100"), rgb("#FF978E"), rgb("#FF978E"))
  for c in range(7) {
    let x = 123 + c * 23.4
    draw.rect(P(u, x, 127), P(u, x + 21.6, 147), fill: type-col.at(c), stroke: 0.35pt + rgb("#F2F2F2"))
    draw.rect(P(u, x, 153), P(u, x + 21.6, 173), fill: cond-col.at(c), stroke: 0.35pt + rgb("#F2F2F2"))
  }
  txt(u, 286, 137, "type", size: 12pt, anchor: "west")
  txt(u, 286, 163, "condition", size: 12pt, anchor: "west")
  // 基因名（右侧）
  for r in range(30) { txt(u, 288, ly(r), genes.at(r), size: 11pt, anchor: "west") }
  // 样本名（底部旋转 90°）
  for c in range(7) { txtr(u, lx(c), 838, samples.at(c), size: 11pt, ang: 90deg) }
  // 左侧行聚类树（从叶子向根逐级合并）
  for (mx, a, b) in left-tree {
    let ya = ly(a); let yb = ly(b)
    ln(u, mx, ya, 122, ya, stroke: 1.0pt + black)
    ln(u, mx, yb, 122, yb, stroke: 1.0pt + black)
    ln(u, mx, ya, mx, yb, stroke: 1.0pt + black)
  }
  // 顶部列聚类树
  let top-tree = (
    (68, 0, 0, 1, 1),   // 合并列 0-1，高度 y=68（列间竖线位置由两列中心确定）
    (96, 2, 3, 2, 3),
    (110, 4, 5, 4, 5),
    (72, 4, 5, 6, 6),
    (52, 2, 3, 4, 6),
    (26, 0, 1, 2, 6),
  )
  for (yy, a0, a1, b0, b1) in top-tree {
    let xa = (lx(a0) + lx(a1)) / 2
    let xb = (lx(b0) + lx(b1)) / 2
    let fa = if a0 == a1 { 118 } else { 0 }
    let fb = if b0 == b1 { 118 } else { 0 }
    // 若子节点本身是合并节点，用其合并高度接续
    let ya = if a0 == a1 { 118 } else { if a0 == 0 { 68 } else if a0 == 2 { 96 } else if a0 == 4 { 72 } else if a0 == 2 { 96 } else { 118 } }
    let yb = if b0 == b1 { 118 } else { if b0 == 0 { 68 } else if b0 == 4 { 72 } else { 118 } }
    // 竖直边（叶子/子树到本合并高度）
    ln(u, xa, ya, xa, yy, stroke: 1.0pt + black)
    ln(u, xb, yb, xb, yy, stroke: 1.0pt + black)
    ln(u, xa, yy, xb, yy, stroke: 1.0pt + black)
  }
  // 色条（蓝→黄→红）
  let stops = ((69, 117, 180, 0), (168, 210, 233, 0.25), (255, 255, 191, 0.5), (255, 182, 115, 0.75), (230, 75, 53, 1))
  for k in range(0, 100) {
    let t = k / 99
    let idx = calc.min(3, int(t * 4))
    let t0 = idx / 4; let t1 = (idx + 1) / 4
    let f = (t - t0) / (t1 - t0)
    let c0 = stops.at(idx); let c1 = stops.at(idx + 1)
    let cc = rgb(int(c0.at(0) + (c1.at(0) - c0.at(0)) * f), int(c0.at(1) + (c1.at(1) - c0.at(1)) * f), int(c0.at(2) + (c1.at(2) - c0.at(2)) * f))
    draw.rect(P(u, 432, 100 + k * 3.9), P(u, 458, 103.9 + k * 3.9), fill: cc, stroke: none)
  }
  for (yy, lab) in ((104, "2"), (170, "1"), (290, "0"), (405, "-1"), (494, "-2")) {
    txt(u, 463, yy, lab, size: 11pt, anchor: "west")
  }
  // 图例：type
  txt(u, 502, 134, "type", size: 12pt, anchor: "west")
  draw.rect(P(u, 502, 150), P(u, 524, 170), fill: rgb("#1FD4D9"), stroke: none)
  txt(u, 532, 160, "single", size: 11pt, anchor: "west")
  draw.rect(P(u, 502, 174), P(u, 524, 194), fill: rgb("#DF9EFA"), stroke: none)
  txt(u, 532, 184, "paired", size: 11pt, anchor: "west")
  // 图例：condition
  txt(u, 502, 244, "condition", size: 12pt, anchor: "west")
  draw.rect(P(u, 502, 260), P(u, 524, 280), fill: rgb("#9BD100"), stroke: none)
  txt(u, 532, 270, "对照组", size: 11pt, anchor: "west")
  draw.rect(P(u, 502, 284), P(u, 524, 304), fill: rgb("#FF978E"), stroke: none)
  txt(u, 532, 294, "处理组", size: 11pt, anchor: "west")
})
