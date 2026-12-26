// 图 19.3 真核细胞周期研究第一步：³H-胸苷脉冲标记与放射自显影
// 布局：左侧培养细胞 → 标记、铺片 → 右侧四张倾斜玻片（铺片/涂乳胶/显影/对齐）→ 底部结论
#import "_kit.typ": *

// 培养细胞：间期细胞（白底 + 橙色核），有丝分裂细胞（浅橙底 + 纺锤丝 + 橙色染色体）
#let cell(P, x, y, r, mitotic: false) = {
  if mitotic {
    circ(P(x, y), r, fill: rgb(255, 240, 225), stroke: (paint: rgb(90, 90, 90), thickness: 1.1pt))
    // 纺锤丝
    seg(P(x - r * 0.55, y - r * 0.35), P(x + r * 0.55, y + r * 0.35), lw: 0.9pt, color: rgb(150, 120, 100))
    seg(P(x - r * 0.55, y + r * 0.35), P(x + r * 0.55, y - r * 0.35), lw: 0.9pt, color: rgb(150, 120, 100))
    // 两条浓缩染色体
    seg(P(x - r * 0.35, y - r * 0.3), P(x + r * 0.1, y + r * 0.35), lw: 1.8pt, color: rgb(235, 120, 20))
    seg(P(x - r * 0.05, y - r * 0.4), P(x + r * 0.35, y + r * 0.2), lw: 1.8pt, color: rgb(235, 120, 20))
  } else {
    circ(P(x, y), r, fill: white, stroke: (paint: rgb(80, 80, 80), thickness: 1.1pt))
    oval(P(x, y), r * 0.38, r * 0.42, fill: rgb(245, 145, 35), color: rgb(190, 100, 20), lw: 0.8pt)
  }
}

// 倾斜玻片：yb 为下边缘 y，xl/xr 为下边缘左右端，dx 为向右错位量，h 为高度
#let slab(P, yb, fill: rgb(226, 226, 226), color: black, lw: 2.6pt, xl: 460, xr: 892, dx: 132, h: 112) = {
  poly((P(xl, yb), P(xr, yb), P(xr + dx, yb - h), P(xl + dx, yb - h)), close: true, fill: fill, color: color, lw: lw)
}
// 玻片内坐标 (s, t) → 像素坐标；s 沿长度方向，t 沿倾斜高度方向（0 底部，1 顶部）
#let slab_pt(xl, xr, dx, h, yb, s, t) = (xl + s * (xr - xl) + t * dx, yb - t * h)

// 间期/有丝分裂细胞在玻片上的网格位置（3 行 × 8 列），s、t 为玻片内归一化坐标
#let grid_cells = {
  let out = ()
  for r in range(3) {
    for c in range(8) {
      out.push((s: 0.12 + c * 0.105, t: 0.20 + r * 0.29))
    }
  }
  out
}
// 有丝分裂细胞的下标（约 2/24，对应约 7%）
#let mitotic_idx = (8, 21)

#fig(1058, 838, (u, P) => {
  // 标题
  txt(P(529, 26), "计算真核细胞周期", size: 13pt, weight: "bold")
  txt(P(529, 72), "— 步骤 1", size: 11.5pt, weight: "bold")

  // 左侧：培养的细胞
  txt(P(96, 128), "培养的", size: 9.2pt, weight: "bold")
  txt(P(96, 160), "细胞", size: 9.2pt, weight: "bold")
  cell(P, 100, 238, 21)
  cell(P, 141, 230, 21, mitotic: true)
  cell(P, 68, 272, 21)
  cell(P, 123, 280, 21)
  cell(P, 92, 314, 21)
  cell(P, 140, 306, 21)

  // 标记与铺片说明（箭头上方两行）
  txt(P(340, 200), "用 ³H-T 孵育细胞 5 分钟；", size: 8.3pt, weight: "bold")
  txt(P(340, 229), "将细胞铺在载玻片上", size: 8.3pt, weight: "bold")
  arrow(P(186, 272), P(448, 272), lw: 2.2pt, color: black, head: 12)

  // 右上说明：大多数细胞处于间期
  txt(P(790, 122), "大多数细胞处于间期", size: 8.3pt, weight: "bold")
  txt(P(790, 152), "（实际上，只有 7% 处于有丝分裂）", size: 8.1pt, weight: "bold")

  // ---------- 第 1 张玻片：铺展细胞（细胞均在玻片内） ----------
  let yb1 = 330
  slab(P, yb1)
  for i in range(grid_cells.len()) {
    let g = grid_cells.at(i)
    let (x, y) = slab_pt(460, 892, 132, 112, yb1, g.s, g.t)
    cell(P, x, y, 15, mitotic: i in mitotic_idx)
  }

  // ---------- 第 2 张玻片：涂乳胶 / 覆盖胶片 ----------
  let yb2 = 482
  txtl(P(42, 396), ("在载玻片上涂布乳胶", "或覆盖胶片；曝光"), size: 8.3pt, lh: 1.45, weight: "bold", style: "italic", anchor: "left")
  slab(P, yb2)
  // 内层浅色区域示意乳胶层
  poly((P(476, yb2 - 12), P(878, yb2 - 12), P(1004, yb2 - 100), P(604, yb2 - 100)), close: true, fill: rgb(240, 240, 240), color: rgb(150, 150, 150), lw: 1pt)

  // ---------- 第 3 张玻片：显影得到放射自显影黑点 ----------
  let yb3 = 634
  txtl(P(42, 552), ("显影载玻片或胶片", "获得放射自显影图"), size: 8.3pt, lh: 1.45, weight: "bold", style: "italic", anchor: "left")
  slab(P, yb3)
  poly((P(476, yb3 - 12), P(878, yb3 - 12), P(1004, yb3 - 100), P(604, yb3 - 100)), close: true, fill: rgb(240, 240, 240), color: rgb(150, 150, 150), lw: 1pt)
  let spots3 = ((0.20, 0.25), (0.40, 0.22), (0.62, 0.27), (0.30, 0.52), (0.54, 0.56), (0.76, 0.50), (0.22, 0.78), (0.46, 0.76), (0.70, 0.78))
  for (s, t) in spots3 {
    let (x, y) = slab_pt(460, 892, 132, 112, yb3, s, t)
    circ(P(x, y), 8.5, fill: black)
  }

  // ---------- 第 4 张玻片：胶片黑点与载玻片细胞对齐 ----------
  let yb4 = 786
  txtl(P(42, 706), ("将胶片上的黑点与", "载玻片上的细胞对准"), size: 8.3pt, lh: 1.45, weight: "bold", style: "italic", anchor: "left")
  slab(P, yb4)
  // 细胞
  for i in range(grid_cells.len()) {
    let g = grid_cells.at(i)
    let (x, y) = slab_pt(460, 892, 132, 112, yb4, g.s, g.t)
    cell(P, x, y, 15, mitotic: i in mitotic_idx)
  }
  // 胶片上的黑点：覆盖所有间期细胞，有丝分裂细胞无黑点
  for i in range(grid_cells.len()) {
    if i not in mitotic_idx {
      let g = grid_cells.at(i)
      let (x, y) = slab_pt(460, 892, 132, 112, yb4, g.s, g.t)
      circ(P(x + 1, y - 1), 8, fill: black)
    }
  }
  // 覆盖胶片的外轮廓（略偏移，示意两层对齐）
  poly((P(446, yb4 - 8), P(878, yb4 - 8), P(1010, yb4 - 112), P(578, yb4 - 112)), close: true, fill: none, color: rgb(90, 90, 90), lw: 1.1pt)

  // 底部结论
  txt(P(530, 818), "结论：处于有丝分裂的细胞没有放射性！", size: 10.2pt, weight: "bold")
})
