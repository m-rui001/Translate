// ============================================================
//  第 1 章插图
// ============================================================
#import "common.typ": *

// ---------- 图 1.1 生产时间对比 ----------
#let fig-1-1() = canvas(length: 0.78cm, {
  let c_cad = rgb("#7b2c8f")
  let c_mould = rgb("#f08aa8")
  let c_mouldmfg = rgb("#e23b2e")
  let c_prep = rgb("#c9c5ea")
  let c_mfg = rgb("#f5dc3a")
  let c_post = rgb("#66c7b8")
  let x0 = 3.5
  let seg(y, xs, cols) = {
    let x = x0
    for (w, c) in xs.zip(cols) {
      draw.rect((x, y - 0.3), (x + w, y + 0.3), fill: c, stroke: none)
      x += w
    }
  }
  let rowname(y, s) = draw.content((0.05, y), text(size: 7.6pt, fill: ink, s), anchor: "west")
  rowname(4.45, [CNC 铣削])
  rowname(2.65, [注塑成型])
  rowname(0.85, [增材制造])
  seg(4.45, (1.1, 0.95, 3.15, 0.42), (c_cad, c_prep, c_mfg, c_post))
  seg(2.65, (1.1, 0.95, 2.9, 0.95, 1.5, 0.42), (c_cad, c_mould, c_mouldmfg, c_prep, c_mfg, c_post))
  seg(0.85, (1.1, 1.05, 0.42), (c_cad, c_mfg, c_post))
  // 模具制造一栏中的断口与“数周”
  let bx = x0 + 1.1 + 0.95 + 0.95
  draw.rect((bx, 2.35), (bx + 0.28, 2.95), fill: white, stroke: none)
  lin((bx + 0.04, 2.32), (bx + 0.14, 2.98), stroke: 0.7pt + ink)
  lin((bx + 0.2, 2.32), (bx + 0.3, 2.98), stroke: 0.7pt + ink)
  lbl(bx + 0.15, 3.35, [数周], size: 6.8pt)
  // 折线括号
  lin((bx + 0.15, 3.2), (bx + 0.15, 3.08), stroke: 0.5pt + ink)
  lin((bx - 0.35, 3.08), (bx + 0.65, 3.08), stroke: 0.5pt + ink)
  lin((bx - 0.35, 3.08), (bx - 0.35, 2.98), stroke: 0.5pt + ink)
  lin((bx + 0.65, 3.08), (bx + 0.65, 2.98), stroke: 0.5pt + ink)
  // 图例（两行三列）
  let items = (
    (c_cad, [3D CAD 零件建模]),
    (c_mould, [3D CAD 模具建模]),
    (c_mouldmfg, [模具制造]),
    (c_prep, [制造前准备]),
    (c_mfg, [制造]),
    (c_post, [后处理]),
  )
  for (i, (c, t)) in items.enumerate() {
    let col = calc.rem(i, 3)
    let row = calc.floor(i / 3)
    let x = 0.25 + col * 4.3
    let y = -0.55 - row * 0.7
    draw.rect((x, y - 0.13), (x + 0.26, y + 0.13), fill: c, stroke: none)
    draw.content((x + 0.36, y), text(size: 7pt, fill: ink, t), anchor: "west")
  }
})

// ---------- 图 1.2 采用增材制造的合理性 ----------
#let fig-1-2() = canvas(length: 0.82cm, {
  // 最佳应用区间（黄色阴影）
  draw.rect((9.0, 0.8), (13.0, 9.0), fill: rgb("#f8ec9f"), stroke: none)
  axes2d(1.2, 0.8, 13.2, 9.0, [产品复杂程度], [生产成本与生产精度], size: 7.4pt)
  // 精度曲线（上方两条）
  draw.bezier((1.2, 8.35), (12.8, 8.05), (4.6, 8.5), (9.5, 8.4), stroke: 1.1pt + bred)
  draw.bezier((1.2, 7.35), (12.8, 6.62), (5.0, 7.4), (9.5, 7.25), stroke: 1.1pt + rgb("#3f6fb5"))
  // 成本曲线（下方两条）
  draw.bezier((1.2, 0.95), (11.9, 8.55), (7.2, 1.0), (10.5, 1.85), stroke: 1.1pt + bred)
  draw.bezier((1.2, 1.15), (12.8, 3.05), (5.5, 1.35), (9.5, 2.2), stroke: 1.1pt + rgb("#3f6fb5"))
  lbl(1.85, 8.62, [精度], size: 7.4pt)
  lbl(1.85, 1.62, [成本], size: 7.4pt)
  lbl(4.0, 6.75, [增材制造], size: 7.8pt, fill: rgb("#2f5fa8"))
  lbl(4.0, 5.85, [传统工艺], size: 7.8pt, fill: bred)
  draw.content((11.0, 2.35), text(size: 7.4pt, fill: ink)[增材制造的最佳\ 应用区间], anchor: "center")
})

// ---------- 图 1.3 增材制造分类 ----------
#let fig-1-3() = canvas(length: 0.8cm, {
  let cgreen = rgb("#6cc070")
  let cyellow = rgb("#f4e27a")
  let cpurple = rgb("#a77fd0")
  let cgrey = rgb("#cfcfcf")
  let box(x, y, w, h, body, fill, size: 6.8pt) = {
    draw.rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), fill: fill, stroke: none, radius: 0.04)
    draw.content((x, y), text(size: size, fill: ink, body), anchor: "center")
  }
  // 顶层
  box(7.0, 7.35, 3.6, 0.95, [增材制造工艺], cgreen, size: 7.2pt)
  // 第二层
  box(2.4, 5.75, 2.2, 0.78, [液体基], cyellow)
  box(7.0, 5.75, 2.2, 0.78, [固体基], cpurple)
  box(11.3, 5.75, 2.2, 0.78, [粉末基], cgrey)
  // 第三层
  box(1.0, 4.35, 2.0, 0.74, [熔融], cyellow)
  box(4.0, 4.35, 2.0, 0.74, [可聚合], cyellow)
  box(7.0, 4.35, 2.0, 0.74, [粘结物体], cpurple)
  box(10.0, 4.35, 2.0, 0.74, [熔化], cgrey)
  box(13.0, 4.35, 2.0, 0.74, [粘结], cgrey)
  // 第四层（工艺类别）
  let leaves = (
    ([材料挤出], cgreen), ([槽式光聚合], cyellow), ([材料喷射], cyellow), ([薄材叠层], cpurple),
    ([粉末床熔融], cgrey), ([定向能量沉积], cgrey), ([粘结剂喷射], cgrey),
  )
  for (i, (t, c)) in leaves.enumerate() {
    let x = 1.0 + i * 2.0
    box(x, 2.92, 1.86, 0.82, t, c, size: 6.5pt)
    lbl(x, 2.15, [#(i + 1)], size: 6.8pt)
  }
  // 连线
  let st = 0.6pt + rgb("#555555")
  lin((7.0, 6.87), (7.0, 6.55), stroke: st)
  lin((2.4, 6.55), (11.3, 6.55), stroke: st)
  lin((2.4, 6.55), (2.4, 6.14), stroke: st)
  lin((7.0, 6.55), (7.0, 6.14), stroke: st)
  lin((11.3, 6.55), (11.3, 6.14), stroke: st)
  lin((2.4, 5.36), (2.4, 5.05), stroke: st)
  lin((1.0, 5.05), (4.0, 5.05), stroke: st)
  lin((1.0, 5.05), (1.0, 4.72), stroke: st)
  lin((4.0, 5.05), (4.0, 4.72), stroke: st)
  lin((7.0, 5.36), (7.0, 4.72), stroke: st)
  lin((11.3, 5.36), (11.3, 5.05), stroke: st)
  lin((10.0, 5.05), (13.0, 5.05), stroke: st)
  lin((10.0, 5.05), (10.0, 4.72), stroke: st)
  lin((13.0, 5.05), (13.0, 4.72), stroke: st)
  // 第三层到第四层
  lin((1.0, 3.98), (1.0, 3.33), stroke: st)
  lin((4.0, 3.98), (4.0, 3.65), stroke: st)
  lin((3.0, 3.65), (5.0, 3.65), stroke: st)
  lin((3.0, 3.65), (3.0, 3.33), stroke: st)
  lin((5.0, 3.65), (5.0, 3.33), stroke: st)
  lin((7.0, 3.98), (7.0, 3.33), stroke: st)
  lin((10.0, 3.98), (10.0, 3.65), stroke: st)
  lin((9.0, 3.65), (11.0, 3.65), stroke: st)
  lin((9.0, 3.65), (9.0, 3.33), stroke: st)
  lin((11.0, 3.65), (11.0, 3.33), stroke: st)
  lin((13.0, 3.98), (13.0, 3.33), stroke: st)
})

// ---------- 图 1.4 聚合过程 ----------
#let fig-1-4() = canvas(length: 0.78cm, {
  let cmono = rgb("#6a8fd0")
  let coligo = rgb("#455a9a")
  let cinit = rgb("#f08a4b")
  let c2 = rgb("#b9c0d4")
  let c3 = rgb("#7f88a8")
  // 图例
  dot(0.35, 7.45, r: 0.2, fill: cmono)
  draw.content((0.75, 7.45), text(size: 8pt, fill: ink)[单体], anchor: "west")
  dot(0.35, 6.55, r: 0.2, fill: cmono)
  lin((0.35, 6.55), (1.25, 6.55), stroke: 1.1pt + coligo)
  dot(1.25, 6.55, r: 0.2, fill: cmono)
  draw.content((1.75, 6.55), text(size: 8pt, fill: ink)[低聚物], anchor: "west")
  dot(0.55, 5.65, r: 0.19, fill: cinit)
  dot(0.95, 5.65, r: 0.19, fill: cinit)
  draw.content((1.75, 5.65), text(size: 8pt, fill: ink)[光引发剂], anchor: "west")
  // 面板框
  rct(7.9, 4.2, 11.9, 7.5, fill: rgb("#fbfbfb"), stroke: 0.6pt + luma(180), radius: 0.02)
  rct(4.2, 0.2, 8.2, 3.6, fill: rgb("#fbfbfb"), stroke: 0.6pt + luma(180), radius: 0.02)
  rct(9.1, 0.2, 13.1, 3.6, fill: rgb("#fbfbfb"), stroke: 0.6pt + luma(180), radius: 0.02)
  lbl(9.9, 7.95, [未固化树脂], size: 10pt)
  lbl(11.1, 4.0, [固化树脂], size: 10pt)
  lbl(9.9, -0.2, [a)], size: 9pt)
  lbl(6.2, -0.2, [b)], size: 9pt)
  lbl(11.1, -0.2, [c)], size: 9pt)
  // a) 未固化：分散的单体、低聚物与光引发剂
  let pts_a = ((8.4, 6.9), (9.4, 7.1), (10.9, 7.0), (8.6, 5.9), (10.2, 6.1), (11.4, 5.9), (8.5, 4.8), (9.6, 4.7), (11.0, 4.7), (10.1, 5.2), (8.9, 6.5), (11.3, 6.5))
  for (i, p) in pts_a.enumerate() {
    dot(p.at(0), p.at(1), r: 0.17, fill: if calc.rem(i, 2) == 0 { cmono } else { c2 })
  }
  // 低聚物连接
  lin((8.4, 6.9), (9.4, 7.1), stroke: 0.9pt + coligo)
  lin((10.2, 6.1), (11.4, 5.9), stroke: 0.9pt + coligo)
  lin((8.5, 4.8), (9.6, 4.7), stroke: 0.9pt + coligo)
  // 光引发剂对
  for p in ((8.8, 7.2), (10.5, 6.7), (9.2, 5.4), (11.1, 5.2), (9.8, 4.35)) {
    dot(p.at(0) - 0.12, p.at(1), r: 0.16, fill: cinit)
    dot(p.at(0) + 0.12, p.at(1), r: 0.16, fill: cinit)
  }
  // b) 光照：光箭头 + 未固化状态
  for x in (5.0, 5.9, 6.8, 7.7) {
    arr((x, 4.75), (x, 3.65), stroke: 1.0pt + rgb("#d98a1c"), scale: 0.42)
  }
  lbl(8.75, 4.35, [光], size: 9pt)
  let pts_b = ((4.7, 3.0), (5.7, 3.2), (7.2, 3.1), (4.9, 1.9), (6.4, 2.1), (7.6, 1.9), (4.8, 0.8), (5.9, 0.7), (7.3, 0.7), (6.4, 1.2), (5.2, 2.5), (7.5, 2.5))
  for (i, p) in pts_b.enumerate() {
    dot(p.at(0), p.at(1), r: 0.17, fill: if calc.rem(i, 2) == 0 { c2 } else { cmono })
  }
  lin((4.7, 3.0), (5.7, 3.2), stroke: 0.9pt + c3)
  lin((6.4, 2.1), (7.6, 1.9), stroke: 0.9pt + c3)
  lin((4.8, 0.8), (5.9, 0.7), stroke: 0.9pt + c3)
  for p in ((5.1, 3.2), (6.8, 2.75), (5.5, 1.4), (7.4, 1.2), (6.1, 0.35)) {
    dot(p.at(0) - 0.12, p.at(1), r: 0.16, fill: cinit)
    dot(p.at(0) + 0.12, p.at(1), r: 0.16, fill: cinit)
  }
  // c) 固化：网络结构
  let nodes = ((9.7, 3.05), (10.6, 3.25), (11.9, 3.15), (12.7, 2.75), (9.5, 2.25), (10.4, 2.4), (11.3, 2.15), (12.2, 2.05), (9.8, 1.45), (10.8, 1.55), (11.8, 1.35), (12.6, 1.2), (9.6, 0.65), (10.6, 0.7), (11.5, 0.55), (12.4, 0.6))
  let edges = ((0, 1), (1, 2), (2, 3), (0, 4), (1, 5), (2, 6), (3, 7), (4, 5), (5, 6), (6, 7), (4, 8), (5, 9), (6, 10), (7, 11), (8, 9), (9, 10), (10, 11), (8, 12), (9, 13), (10, 14), (11, 15), (12, 13), (13, 14), (14, 15), (1, 6), (5, 10))
  for e in edges {
    let a = nodes.at(e.at(0))
    let b = nodes.at(e.at(1))
    lin(a, b, stroke: 0.9pt + coligo)
  }
  for (i, p) in nodes.enumerate() {
    dot(p.at(0), p.at(1), r: 0.17, fill: if calc.rem(i, 3) == 0 { cmono } else { c2 })
  }
  for p in ((10.15, 2.75), (11.65, 2.65), (10.2, 1.0), (11.85, 0.9)) {
    dot(p.at(0) - 0.12, p.at(1), r: 0.15, fill: cinit)
    dot(p.at(0) + 0.12, p.at(1), r: 0.15, fill: cinit)
  }
})


// ---------- 图 1.5 立体光刻（SLA） ----------
#let fig-1-5() = canvas(length: 0.72cm, {
  // 槽体与液面
  poly(((1.6, 4.85), (2.9, 5.75), (11.0, 5.75), (9.7, 4.85)), fill: rgb("#e8edf5"), stroke: 0.7pt + rgb("#607d8b"))
  draw.rect((1.6, 1.0), (9.7, 4.85), fill: rgb("#eef1f6"), stroke: 0.7pt + rgb("#607d8b"))
  poly(((1.6, 4.05), (2.9, 4.85), (11.0, 4.85), (9.7, 4.05)), fill: rgb("#b8c9e8"), stroke: none)
  draw.rect((1.6, 1.0), (9.7, 4.05), fill: rgb("#c7d4ec"), stroke: none)
  // 成形平台与升降机构
  draw.rect((3.0, 3.15), (8.6, 3.4), fill: rgb("#7d8bb5"), stroke: 0.6pt + ink)
  draw.rect((5.55, 3.4), (5.85, 5.3), fill: rgb("#7d8bb5"), stroke: 0.6pt + ink)
  // 产品（阶梯块）
  poly(((4.2, 3.4), (7.6, 3.4), (7.6, 3.95), (7.0, 3.95), (7.0, 4.45), (4.2, 4.45)), fill: rgb("#f5e08a"), stroke: 0.6pt + ink)
  // 支撑结构
  for x in (4.5, 5.4, 6.4, 7.3) {
    draw.rect((x, 2.95), (x + 0.18, 3.15), fill: rgb("#d7c7a8"), stroke: 0.4pt + ink)
  }
  // 刮平器
  draw.rect((2.2, 5.55), (8.2, 5.85), fill: rgb("#3fae6a"), stroke: 0.6pt + ink, radius: 0.06)
  biarr((3.2, 6.25), (7.2, 6.25), stroke: 0.7pt + ink)
  // 激光器与扫描镜、光束
  draw.rect((0.3, 8.35), (2.0, 8.85), fill: rgb("#6b74c9"), stroke: 0.6pt + ink, radius: 0.05)
  draw.rect((6.4, 8.0), (7.8, 8.5), fill: rgb("#6b74c9"), stroke: 0.6pt + ink, radius: 0.05)
  lin((2.0, 8.62), (6.4, 8.25), stroke: 0.35pt + rgb("#444444"))
  lin((7.1, 8.0), (7.1, 4.3), stroke: 0.35pt + rgb("#444444"))
  // 坐标轴
  axes3d(0.55, 2.0, s: 0.55, labels: ("x", "y", "z"), size: 6.6pt)
  // 标注与指引
  lbl(1.15, 9.25, [激光器], size: 7.6pt)
  lbl(7.1, 8.95, [x–y 扫描镜], size: 7.6pt)
  ptr((7.1, 8.72), (7.1, 8.52))
  lbl(7.0, 6.55, [刮平器], size: 7.6pt)
  ptr((6.6, 6.65), (5.9, 5.9))
  lbl(9.1, 4.4, [液态光敏聚合物], size: 7.6pt)
  draw.content((3.0, 1.55), text(size: 7.6pt, fill: ink)[成形平台], anchor: "west")
  ptr((3.85, 1.72), (3.9, 3.12))
  lbl(2.0, 3.35, [支承板], size: 7.4pt)
  lbl(8.65, 4.2, [产品], size: 7.6pt)
  ptr((8.3, 4.1), (7.35, 4.05))
  lbl(10.05, 3.05, [支撑结构], size: 7.6pt)
  ptr((9.55, 3.05), (7.45, 3.05))
  lbl(0.95, 1.25, [槽], size: 7.6pt)
  ptr((1.3, 1.35), (1.6, 1.75))
})

// ---------- 图 1.7 数字光处理（DLP） ----------
#let fig-1-7() = canvas(length: 0.72cm, {
  // 机身
  draw.rect((0.9, 0.5), (6.3, 6.3), fill: rgb("#5b6fc4"), stroke: 0.7pt + rgb("#3949ab"), radius: 0.08)
  draw.rect((1.4, 0.9), (5.8, 4.2), fill: rgb("#3f51a8"), stroke: none)
  // 光锥
  poly(((2.5, 1.75), (4.3, 1.75), (5.3, 3.95), (1.9, 3.95)), fill: rgb("#f4e07a"), stroke: none)
  // 投影仪
  draw.rect((2.1, 1.0), (4.7, 1.75), fill: rgb("#c9b458"), stroke: 0.6pt + ink, radius: 0.04)
  draw.rect((3.0, 1.55), (3.8, 1.8), fill: rgb("#e6dca0"), stroke: 0.5pt + ink)
  // 树脂槽
  draw.rect((1.6, 3.95), (5.6, 4.35), fill: rgb("#b0b3bd"), stroke: 0.6pt + ink)
  draw.rect((2.05, 4.35), (5.15, 4.52), fill: rgb("#a9c8e8"), stroke: 0.4pt + ink)
  // 产品、支撑、成形平台
  draw.rect((2.55, 4.52), (4.65, 5.55), fill: rgb("#e57373"), stroke: 0.6pt + ink)
  for x in (2.9, 4.15) {
    draw.rect((x, 5.55), (x + 0.2, 6.05), fill: rgb("#d7c7a8"), stroke: 0.5pt + ink)
  }
  draw.rect((2.15, 6.05), (5.05, 6.45), fill: rgb("#4a4a52"), stroke: 0.6pt + ink)
  draw.rect((5.05, 6.15), (6.15, 6.35), fill: rgb("#4a4a52"), stroke: 0.5pt + ink)
  draw.rect((6.15, 0.5), (6.75, 9.0), fill: rgb("#3f51a8"), stroke: 0.5pt + ink)
  // z 轴
  arr((5.75, 7.6), (5.75, 9.35), stroke: 1.6pt + rgb("#7b2c8f"), scale: 0.5)
  lbl(5.75, 9.65, [z 轴], size: 7.6pt, fill: rgb("#7b2c8f"))
  // 标注
  lbl(0.2, 5.15, [成形平台], size: 7.6pt, anchor: "west")
  ptr((1.25, 5.55), (2.45, 6.1))
  lbl(0.2, 4.78, [支撑结构], size: 7.6pt, anchor: "west")
  ptr((1.25, 4.85), (2.75, 5.72))
  lbl(0.2, 4.0, [产品], size: 7.6pt, anchor: "west")
  ptr((0.85, 4.12), (2.5, 4.85))
  lbl(7.55, 4.95, [光敏聚合物], size: 7.6pt, anchor: "west")
  ptr((7.45, 4.95), (5.15, 4.45))
  lbl(7.4, 3.9, [树脂槽], size: 7.6pt, anchor: "west")
  ptr((7.3, 3.95), (5.55, 4.15))
  lbl(7.35, 1.55, [投影仪], size: 7.6pt, anchor: "west")
  ptr((7.25, 1.65), (4.75, 1.45))
  axes3d(0.35, 0.45, s: 0.5, labels: ("x", "y", "z"), size: 6.4pt)
})

// ---------- 图 1.9 PolyJet ----------
#let fig-1-9() = canvas(length: 0.72cm, {
  // 成形平台（平板）
  draw.rect((0.9, 0.55), (10.8, 1.1), fill: rgb("#45454d"), stroke: 0.6pt + ink)
  poly(((0.9, 1.1), (1.8, 1.65), (11.7, 1.65), (10.8, 1.1)), fill: rgb("#6b6b76"), stroke: 0.5pt + ink)
  // 产品与支撑
  draw.rect((4.3, 1.65), (6.5, 2.5), fill: rgb("#4f7cc4"), stroke: 0.5pt + ink)
  draw.rect((6.5, 1.65), (7.5, 2.22), fill: rgb("#f0d25a"), stroke: 0.5pt + ink)
  draw.rect((3.75, 1.65), (4.3, 1.95), fill: rgb("#c7b9d8"), stroke: 0.4pt + ink)
  draw.rect((4.6, 2.5), (6.2, 2.68), fill: rgb("#4f7cc4"), stroke: 0.4pt + ink)
  // 导轨（x 轴、y 轴）
  lin((0.4, 6.15), (9.3, 7.0), stroke: 2.0pt + rgb("#9aa0b5"))
  lin((4.0, 6.75), (10.3, 6.05), stroke: 2.0pt + rgb("#9aa0b5"))
  // 滑车与打印头
  draw.rect((4.6, 5.05), (7.0, 6.35), fill: rgb("#4a4a52"), stroke: 0.6pt + ink, radius: 0.04)
  draw.rect((5.45, 4.25), (6.15, 5.05), fill: rgb("#d9c15a"), stroke: 0.5pt + ink)
  draw.rect((4.35, 4.55), (5.2, 5.25), fill: rgb("#f3e06b"), stroke: 0.5pt + ink)
  draw.rect((6.45, 4.55), (7.3, 5.25), fill: rgb("#f3e06b"), stroke: 0.5pt + ink)
  // 坐标轴箭头
  biarr((3.0, 7.15), (5.0, 6.95), stroke: 1.0pt + ink)
  lbl(3.0, 7.5, [x 轴], size: 7pt)
  biarr((8.9, 6.85), (10.2, 6.45), stroke: 1.0pt + ink)
  lbl(10.15, 6.95, [y 轴], size: 7pt)
  arr((9.9, 2.55), (9.9, 0.85), stroke: 1.6pt + rgb("#7b2c8f"), scale: 0.5)
  lbl(10.45, 1.55, [z 轴], size: 7.4pt, fill: rgb("#7b2c8f"))
  // 标注
  lbl(3.05, 5.85, [UV 灯], size: 7.4pt)
  ptr((3.65, 5.68), (4.45, 5.0))
  lbl(3.55, 6.55, [打印头], size: 7.4pt)
  ptr((4.3, 6.42), (4.75, 5.9))
  lbl(8.05, 4.8, [UV 灯], size: 7.4pt)
  ptr((8.0, 5.0), (7.25, 4.95))
  lbl(9.7, 4.3, [喷射头], size: 7.4pt)
  ptr((9.45, 4.45), (6.15, 4.85))
  lbl(2.1, 2.15, [产品], size: 7.4pt)
  ptr((2.65, 2.12), (4.35, 2.05))
  lbl(3.2, 0.95, [支撑结构], size: 7.4pt)
  ptr((4.0, 1.15), (4.05, 1.75))
  lbl(8.35, 2.55, [成形平台], size: 7.4pt)
  ptr((8.3, 2.35), (8.6, 1.6))
  axes3d(0.35, 0.9, s: 0.5, labels: ("x", "y", "z"), size: 6.4pt)
})

// ---------- 图 1.14 3D 打印（3DP） ----------
#let fig-1-14() = canvas(length: 0.72cm, {
  // 成形舱外框
  draw.rect((0.9, 0.45), (9.0, 3.25), fill: rgb("#9e9ea6"), stroke: 0.6pt + ink)
  draw.rect((1.35, 0.85), (8.55, 2.95), fill: rgb("#f4f4f2"), stroke: 0.5pt + ink)
  // 粉末层与粉床
  draw.rect((1.35, 1.15), (8.55, 2.15), fill: rgb("#c9c9cc"), stroke: none)
  // 产品
  poly(((3.2, 2.15), (6.6, 2.15), (6.6, 2.5), (5.8, 2.65), (3.2, 2.65)), fill: rgb("#9c27b0"), stroke: 0.5pt + ink)
  // 成形平台
  draw.rect((1.85, 0.88), (7.9, 1.12), fill: rgb("#4a4a52"), stroke: 0.5pt + ink)
  draw.rect((4.6, 0.45), (5.1, 0.88), fill: rgb("#4a4a52"), stroke: 0.5pt + ink)
  // z 轴向下箭头
  arr((8.25, 1.95), (8.25, 0.25), stroke: 1.5pt + rgb("#8e6bb5"), scale: 0.5)
  lbl(8.85, 0.95, [z 轴], size: 7.4pt, fill: rgb("#7b2c8f"))
  // 找平辊与喷墨头
  draw.rect((2.0, 4.35), (4.0, 4.85), fill: rgb("#55b86c"), stroke: 0.6pt + ink, radius: 0.2)
  draw.rect((5.9, 4.55), (8.3, 5.05), fill: rgb("#55b86c"), stroke: 0.6pt + ink, radius: 0.06)
  biarr((6.2, 5.55), (8.0, 5.55), stroke: 0.9pt + ink)
  // 标注
  lbl(3.0, 5.45, [找平辊], size: 7.6pt)
  ptr((3.0, 5.2), (3.0, 4.9))
  lbl(7.1, 6.2, [喷墨头（含粘结剂）], size: 7.6pt)
  ptr((7.1, 5.85), (7.1, 5.1))
  lbl(7.95, 2.72, [产品], size: 7.6pt)
  ptr((7.75, 2.68), (6.55, 2.5))
  lbl(3.0, 1.62, [粉末], size: 7.6pt)
  lbl(2.3, 0.68, [成形平台], size: 7.4pt)
  ptr((2.65, 0.85), (2.55, 1.12))
  axes3d(0.3, 0.55, s: 0.5, labels: ("x", "y", "z"), size: 6.4pt)
})

// ---------- 图 1.23 材料挤出增材制造的类型 ----------
#let fig-1-23() = canvas(length: 0.72cm, {
  let layers(cx) = {
    for i in range(4) {
      draw.rect((cx - 0.95, 0.35 + i * 0.3), (cx + 0.95, 0.55 + i * 0.3), fill: rgb("#eceef2"), stroke: 0.5pt + ink)
    }
  }
  let nozzle(cx, y0) = {
    poly(((cx - 0.42, y0 + 0.55), (cx + 0.42, y0 + 0.55), (cx + 0.14, y0 + 0.05), (cx - 0.14, y0 + 0.05)), fill: rgb("#c9ccd4"), stroke: 0.55pt + ink)
  }
  // (a) 柱塞式
  let cx = 2.3
  layers(cx)
  draw.rect((cx - 0.6, 1.95), (cx + 0.6, 3.45), fill: rgb("#d9dbe2"), stroke: 0.6pt + ink)
  draw.rect((cx - 0.6, 3.45), (cx + 0.6, 4.4), fill: rgb("#8a8a94"), stroke: 0.6pt + ink)
  draw.rect((cx - 0.14, 4.4), (cx + 0.14, 5.75), fill: rgb("#6f6f7a"), stroke: 0.6pt + ink)
  nozzle(cx, 1.4)
  lbl(cx, -0.05, [柱塞式], size: 8pt)
  // (b) 丝材式
  cx = 7.6
  layers(cx)
  // 线盘
  dot(9.7, 5.15, r: 0.62, fill: rgb("#b9b9c2"), stroke: 0.6pt + ink)
  dot(9.7, 5.15, r: 0.48, fill: white, stroke: none)
  for (dx, dy) in ((0.42, 0), (-0.42, 0), (0, 0.42), (0, -0.42)) {
    lin((9.7, 5.15), (9.7 + dx, 5.15 + dy), stroke: 0.6pt + ink)
  }
  lin((9.7, 5.77), (8.6, 5.6), (8.0, 4.9), (7.6, 4.6), stroke: 1.1pt + rgb("#3a4a9a"))
  // 驱动轮
  dot(cx - 0.38, 3.95, r: 0.36, fill: rgb("#e6e6ea"), stroke: 0.6pt + ink)
  dot(cx + 0.38, 3.95, r: 0.36, fill: rgb("#e6e6ea"), stroke: 0.6pt + ink)
  dot(cx - 0.38, 3.95, r: 0.1, fill: rgb("#8a8a94"), stroke: none)
  dot(cx + 0.38, 3.95, r: 0.1, fill: rgb("#8a8a94"), stroke: none)
  // 液化器与喷嘴
  draw.rect((cx - 0.55, 2.55), (cx + 0.55, 3.55), fill: rgb("#d9dbe2"), stroke: 0.6pt + ink)
  lin((cx, 4.0), (cx, 1.95), stroke: 1.1pt + rgb("#3a4a9a"))
  nozzle(cx, 1.4)
  lbl(cx, -0.05, [丝材式], size: 8pt)
  // (c) 螺杆式
  cx = 12.9
  layers(cx)
  // 挤出电机
  draw.rect((cx - 0.55, 4.85), (cx + 0.55, 5.75), fill: rgb("#8a8a94"), stroke: 0.6pt + ink, radius: 0.04)
  lin((cx, 4.85), (cx, 4.45), stroke: 0.7pt + ink)
  // 料筒
  draw.rect((cx - 0.62, 2.25), (cx + 0.62, 4.45), fill: rgb("#eceef2"), stroke: 0.65pt + ink)
  // 螺杆
  lin((cx, 2.4), (cx, 4.35), stroke: 1.0pt + ink)
  for i in range(6) {
    let y = 2.55 + i * 0.3
    lin((cx, y), (cx - 0.45, y + 0.14), stroke: 0.8pt + ink)
    lin((cx, y), (cx + 0.45, y + 0.14), stroke: 0.8pt + ink)
  }
  // 加料斗
  poly(((cx - 0.55, 4.45), (cx + 0.55, 4.45), (cx, 4.05)), fill: rgb("#f4e27a"), stroke: 0.5pt + ink)
  nozzle(cx, 1.4)
  lbl(cx, -0.05, [螺杆式], size: 8pt)
})
