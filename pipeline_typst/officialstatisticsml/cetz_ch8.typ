// ============================================================
//  第 8 章 CeTZ 重绘：云原生数据科学平台相关示意图
//  图 8.1、8.2、8.4、8.8、8.9、8.10、8.11（中文标注）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let _ink = luma(25)
#let _font = ("Noto Sans SC", "Microsoft YaHei")
#let _st = (paint: _ink, thickness: 0.7pt)
#let _arr = (paint: _ink, thickness: 0.7pt)
#let _mark = (end: "stealth", scale: 0.55, fill: _ink)

#let _box(x, y, w, h, label, fill: white, size: 7.6pt, radius: 0.08, stroke: _st) = {
  draw.rect((x - w/2, y - h/2), (x + w/2, y + h/2), fill: fill, stroke: stroke, radius: radius)
  draw.content((x, y), text(font: _font, size: size, fill: _ink, label), anchor: "center")
}
#let _ar(x1, y1, x2, y2, dashed: false) = {
  draw.line((x1, y1), (x2, y2), stroke: (paint: _ink, thickness: 0.7pt, dash: if dashed { "dashed" } else { none }), mark: _mark)
}

// ---------- 图 8.1 同一数据集的按行与按列表示 ----------
#let fig_8_1() = canvas({
  import draw: *
  let cg = rgb("#d8ead3"); let cb = rgb("#cfe2f3"); let co = rgb("#fce5cd")
  // 左：原始表格
  let x0 = 0.2; let y0 = 5.6; let cw = 1.05; let rh = 0.56
  let heads = ("var1", "var2", "var3")
  let cols = (cg, cb, co)
  for j in range(3) {
    draw.rect((x0 + j*cw, y0), (x0 + (j+1)*cw, y0 + rh), fill: cols.at(j).darken(12%), stroke: _st)
    draw.content((x0 + (j+0.5)*cw, y0 + rh/2), text(font: ("Times New Roman", "Noto Serif SC"), size: 7.2pt, weight: "bold")[#heads.at(j)], anchor: "center")
  }
  let rows = (("a", "1", "2024-01-01"), ("b", "2", "2024-01-02"), ("c", "3", "2024-01-03"))
  for i in range(3) {
    for j in range(3) {
      let yy = y0 - (i+1)*rh
      draw.rect((x0 + j*cw, yy), (x0 + (j+1)*cw, yy + rh), fill: cols.at(j).lighten(55%), stroke: _st)
      draw.content((x0 + (j+0.5)*cw, yy + rh/2), text(size: 7.0pt, rows.at(i).at(j)), anchor: "center")
    }
  }
  // 右：按行存储
  draw.content((7.8, 6.35), text(font: _font, size: 7.8pt)[按行存储], anchor: "center")
  let seq = (
    ("a", cg), ("1", cb), ("2024-01-01", co),
    ("b", cg), ("2", cb), ("2024-01-02", co),
    ("c", cg), ("3", cb), ("2024-01-03", co),
  )
  let cr = 1.08; let xs = 4.25; let ys = 5.45
  for (k, item) in seq.enumerate() {
    let w = if calc.rem(k, 3) == 2 { 1.55 } else { 0.55 }
    draw.rect((xs, ys), (xs + w, ys + 0.48), fill: item.at(1).lighten(25%), stroke: _st)
    draw.content((xs + w/2, ys + 0.24), text(size: 6.2pt, item.at(0)), anchor: "center")
    xs += w
  }
  // 右：按列存储
  draw.content((7.8, 4.55), text(font: _font, size: 7.8pt)[按列存储], anchor: "center")
  let xs2 = 4.25; let ys2 = 3.65
  for (k, item) in (
    ("a", cg), ("b", cg), ("c", cg),
    ("1", cb), ("2", cb), ("3", cb),
    ("2024-01-01", co), ("2024-01-02", co), ("2024-01-03", co),
  ).enumerate() {
    let w = if calc.rem(k, 3) == 0 and k >= 6 { 1.55 } else { 0.55 }
    draw.rect((xs2, ys2), (xs2 + w, ys2 + 0.48), fill: item.at(1).lighten(25%), stroke: _st)
    draw.content((xs2 + w/2, ys2 + 0.24), text(size: 6.2pt, item.at(0)), anchor: "center")
    xs2 += w
  }
}, padding: 0.2)

// ---------- 图 8.2 容器化环境架构 ----------
#let fig_8_2() = canvas({
  import draw: *
  let orange = rgb("#fdf0e3"); let ob = rgb("#f3b26d")
  // 两个容器
  for cx in (2.9, 9.3) {
    draw.rect((cx - 2.55, 4.25), (cx + 2.55, 8.9), stroke: _st, radius: 0.35)
    _box(cx, 8.15, 3.7, 0.78, [应用], fill: orange, radius: 0.12, stroke: ob)
    _box(cx, 6.95, 3.7, 0.78, [软件包], fill: orange, radius: 0.12, stroke: ob)
    _box(cx, 5.75, 3.7, 0.78, [系统库], fill: orange, radius: 0.12, stroke: ob)
    // 小容器图标（三个竖条）
    for k in range(3) {
      draw.rect((cx - 0.75 + k*0.52, 4.25), (cx - 0.42 + k*0.52, 4.85), fill: white, stroke: _st, radius: 0.04)
    }
    draw.line((cx - 1.1, 4.98), (cx + 1.1, 4.98), stroke: (paint: _ink, thickness: 1.2pt))
  }
  // 运行时 / 宿主操作系统 / 基础设施
  _box(6.1, 3.75, 4.4, 0.62, [容器运行时], fill: rgb("#dbe5f1"), stroke: rgb("#8faadc"))
  _box(6.1, 2.85, 10.9, 0.68, [宿主操作系统], fill: rgb("#e2efd9"), stroke: rgb("#a9d08e"))
  _box(6.1, 1.75, 10.9, 0.78, [基础设施], fill: rgb("#f8cecc"), stroke: rgb("#d99694"))
  // 连接
  draw.line((2.9, 4.15), (2.9, 3.95), stroke: _st)
  draw.line((9.3, 4.15), (9.3, 3.95), stroke: _st)
  draw.line((6.1, 3.44), (6.1, 3.19), stroke: _st)
  draw.line((6.1, 2.51), (6.1, 2.14), stroke: _st)
}, padding: 0.2)

// ---------- 图 8.4 Onyxia：云原生模块组件之间的技术粘合层 ----------
#let fig_8_4() = canvas({
  import draw: *
  let c1 = rgb("#eef2f7")
  let pos = (
    (2.6, 5.8, [服务与工具\ 目录], rgb("#c0392b")),
    (7.4, 5.8, [帮助、培训\ 与文档], rgb("#c0392b")),
    (1.0, 3.1, [云计算\ （Kubernetes）], luma(50)),
    (9.0, 3.1, [安全\ （OIDC, Vault）], luma(50)),
    (2.6, 0.4, [数据存储\ S3\ （MinIO 等）], luma(50)),
    (7.4, 0.4, [数据探索\ （DuckDB, Wasm）], luma(50)),
  )
  for (x, y, lab, col) in pos {
    _box(x, y, 2.75, 1.35, text(fill: col, lab), fill: c1, radius: 0.25, size: 7.4pt)
  }
  // 中央 Onyxia UX
  _box(5.0, 3.1, 2.3, 1.9, [], fill: white, radius: 0.25, stroke: (paint: luma(120), thickness: 0.6pt))
  // 中央 logo 菱形
  for (dx, dy) in ((-0.28, 0.25), (0.28, 0.25), (-0.28, -0.25), (0.28, -0.25)) {
    draw.rect((5.0 + dx - 0.2, 3.55 + dy - 0.2), (5.0 + dx + 0.2, 3.55 + dy + 0.2), fill: rgb("#c0392b"), stroke: none)
  }
  draw.content((5.0, 3.0), text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, weight: "bold", fill: luma(45))[Onyxia], anchor: "center")
  draw.content((5.0, 2.55), text(font: _font, size: 7.6pt, fill: rgb("#c0392b"))[UX], anchor: "center")
}, padding: 0.2)

// ---------- 图 8.8 MLOps 的持续改进生命周期（∞ 形） ----------
#let fig_8_8() = canvas({
  import draw: *
  let orange = rgb("#c0501e")
  let blue = rgb("#2e5fa3")
  let thick = 5.2pt
  // 左右两个环（近似 ∞ 形）
  draw.circle((3.2, 2.4), radius: (2.3, 1.45), stroke: (paint: luma(15), thickness: thick))
  draw.circle((7.6, 2.4), radius: (2.3, 1.45), stroke: (paint: luma(15), thickness: thick))
  // 擦除中间交叠部分，形成 ∞ 交叉感
  draw.rect((4.55, 1.35), (6.25, 3.45), fill: white, stroke: none)
  // 重新画中央交叉的两段弧线（用两条线模拟）
  draw.bezier((4.4, 3.55), (6.4, 1.25), (5.2, 3.55), (5.6, 1.25), stroke: (paint: luma(15), thickness: thick))
  draw.bezier((4.4, 1.25), (6.4, 3.55), (5.2, 1.25), (5.6, 3.55), stroke: (paint: luma(15), thickness: thick))
  // 阶段标签与编号（按原图位置）
  let badge(x, y, n, col) = {
    draw.rect((x - 0.22, y - 0.22), (x + 0.22, y + 0.22), fill: col.lighten(75%), stroke: (paint: col, thickness: 0.8pt), radius: 0.05)
    draw.content((x, y), text(size: 8pt, weight: "bold", fill: col)[#n], anchor: "center")
  }
  draw.content((2.3, 3.45), text(font: _font, size: 10pt, fill: orange)[实验], anchor: "center")
  draw.content((8.5, 3.45), text(font: _font, size: 10pt, fill: blue)[生产], anchor: "center")
  // 实验阶段：1 数据准备（底部），2 数据分析（左侧），3 模型训练（顶部）
  badge(2.2, 0.6, [1], orange)
  draw.content((2.2, 0.18), text(font: _font, size: 7.0pt, fill: orange)[数据准备], anchor: "center")
  badge(0.32, 2.55, [2], orange)
  draw.content((0.32, 2.13), text(font: _font, size: 7.0pt, fill: orange)[数据分析], anchor: "center")
  badge(2.2, 4.3, [3], orange)
  draw.content((2.2, 4.72), text(font: _font, size: 7.0pt, fill: orange)[模型训练], anchor: "center")
  // 生产阶段：4 模型实现（底部），5 部署（右侧），6 监控（顶部）
  badge(7.4, 0.6, [4], blue)
  draw.content((7.4, 0.18), text(font: _font, size: 7.0pt, fill: blue)[模型实现], anchor: "center")
  badge(9.25, 2.55, [5], blue)
  draw.content((9.25, 2.13), text(font: _font, size: 7.0pt, fill: blue)[部署], anchor: "center")
  badge(7.4, 4.3, [6], blue)
  draw.content((7.4, 4.72), text(font: _font, size: 7.0pt, fill: blue)[监控], anchor: "center")
}, padding: 0.2)

// ---------- 图 8.9 使用 REST API 服务机器学习模型的云原生方案 ----------
#let fig_8_9() = canvas({
  import draw: *
  // 外框：Onyxia - SSP Cloud Datalab
  draw.rect((0.2, 5.1), (9.8, 10.0), stroke: _st, radius: 0.25)
  draw.content((5.0, 9.55), text(font: _font, size: 8.4pt, weight: "bold")[Onyxia – SSP Cloud Datalab], anchor: "center")
  // kubernetes 区域
  draw.rect((0.7, 5.4), (9.3, 9.1), stroke: _st, radius: 0.12)
  draw.content((1.7, 8.65), text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, weight: "bold")[kubernetes], anchor: "center")
  // 训练数据圆柱与存储桶
  let cyl(x, y, w, h, lab) = {
    draw.rect((x - w/2, y - h/2), (x + w/2, y + h/2), fill: rgb("#fdf0e3"), stroke: rgb("#e69138"), radius: 0.05)
    draw.circle((x, y + h/2), radius: (w/2, 0.18), fill: rgb("#fce5cd"), stroke: rgb("#e69138"))
    draw.content((x, y - 0.05), text(font: _font, size: 6.8pt, lab), anchor: "center")
  }
  cyl(3.55, 8.35, 1.25, 1.05, [训练数据])
  // 存储桶
  draw.rect((6.35, 8.45), (6.95, 8.85), fill: rgb("#c0392b"), stroke: rgb("#922b21"), radius: 0.06)
  draw.content((6.65, 8.08), text(font: _font, size: 6.6pt)[存储桶], anchor: "center")
  // MLflow 框与三个模型
  draw.rect((2.15, 5.85), (6.05, 7.45), stroke: _st, radius: 0.15)
  draw.content((4.1, 6.05), text(font: ("Times New Roman", "Noto Serif SC"), size: 7.2pt, weight: "bold")[MLflow], anchor: "center")
  _box(2.85, 6.92, 0.92, 0.62, [模型\ 生产], fill: rgb("#fdf0e3"), size: 6.0pt, stroke: rgb("#e69138"))
  _box(4.1, 6.92, 0.92, 0.62, [模型\ 暂存], fill: rgb("#fdf0e3"), size: 6.0pt, stroke: rgb("#e69138"))
  _box(5.35, 6.92, 0.92, 0.62, [模型\ 开发], fill: rgb("#fdf0e3"), size: 6.0pt, stroke: rgb("#e69138"))
  draw.content((4.1, 6.44), text(font: _font, size: 5.6pt)[记录与版本管理], anchor: "center")
  // 数据到模型箭头（训练）
  _ar(3.55, 7.80, 3.55, 7.46)
  draw.content((3.72, 7.63), text(font: _font, size: 6.2pt)[训练], anchor: "west")
  // API REST
  draw.rect((3.35, 4.15), (5.95, 5.05), stroke: _st, radius: 0.15)
  _box(4.65, 4.6, 1.55, 0.55, [API REST], fill: rgb("#dbe5f1"), size: 6.8pt, stroke: rgb("#8faadc"))
  _ar(3.75, 5.85, 4.4, 5.06)
  draw.content((3.35, 5.45), text(font: _font, size: 6.0pt, fill: luma(60))[预测], anchor: "center")
}, padding: 0.2)

// ---------- 图 8.10 项目实现的 CI/CD 流水线 ----------
#let fig_8_10() = canvas({
  import draw: *
  let cb = rgb("#dbe5f1"); let sb = rgb("#8faadc")
  // CI 区域
  draw.rect((0.2, 1.4), (6.4, 5.2), stroke: (paint: rgb("#2e75b6"), thickness: 0.8pt, dash: "dashed"), radius: 0.2)
  draw.content((1.4, 4.8), text(font: _font, size: 8pt, fill: rgb("#2e75b6"))[持续集成（CI）], anchor: "center")
  // 笔记本
  draw.rect((0.55, 2.4), (1.45, 2.95), stroke: _st, radius: 0.06)
  draw.rect((0.4, 2.3), (1.6, 2.45), stroke: _st, radius: 0.05)
  _box(2.75, 2.85, 1.55, 0.7, [应用仓库], fill: cb, stroke: sb, size: 7pt)
  _box(4.9, 2.85, 1.55, 0.7, [构建流水线], fill: cb, stroke: sb, size: 7pt)
  _box(5.4, 4.0, 1.55, 0.7, [容器登记库], fill: cb, stroke: sb, size: 7pt)
  _ar(1.62, 2.85, 1.95, 2.85)
  _ar(3.55, 2.85, 4.1, 2.85)
  draw.line((4.9, 3.2), (4.9, 4.0), stroke: _arr)
  _ar(4.9, 4.0, 4.6, 4.0)
  // CD 区域
  draw.rect((6.85, 1.4), (13.2, 5.2), stroke: (paint: rgb("#2e75b6"), thickness: 0.8pt, dash: "dashed"), radius: 0.2)
  draw.content((8.6, 4.8), text(font: _font, size: 8pt, fill: rgb("#2e75b6"))[持续部署（CD）], anchor: "center")
  _box(11.7, 4.0, 1.75, 0.7, [编排器], fill: cb, stroke: sb, size: 7pt)
  _box(11.7, 2.85, 1.75, 0.7, [操作器], fill: cb, stroke: sb, size: 7pt)
  _box(9.1, 2.85, 1.7, 0.7, [GitOps\ 仓库], fill: cb, stroke: sb, size: 7pt)
  _ar(6.2, 4.0, 10.8, 4.0, dashed: true)
  _ar(11.7, 3.55, 11.7, 3.25)
  _ar(10.75, 2.85, 9.98, 2.85)
}, padding: 0.2)

// ---------- 图 8.11 完整的 MLOps 架构实现 ----------
#let fig_8_11() = canvas({
  import draw: *
  let cb = rgb("#dbe5f1"); let sb = rgb("#8faadc")
  let cyl(x, y, lab, w: 1.15, h: 0.95) = {
    draw.rect((x - w/2, y - h/2), (x + w/2, y + h/2), fill: rgb("#fdf0e3"), stroke: rgb("#e69138"), radius: 0.04)
    draw.circle((x, y + h/2), radius: (w/2, 0.13), fill: rgb("#fce5cd"), stroke: rgb("#e69138"))
    draw.content((x, y - 0.05), text(font: _font, size: 5.8pt, lab), anchor: "center")
  }
  let cont(x, y) = {
    for k in range(3) {
      draw.rect((x - 0.35 + k*0.22, y), (x - 0.19 + k*0.22, y + 0.26), fill: white, stroke: _ink, radius: 0.02)
    }
    draw.line((x - 0.42, y + 0.30), (x + 0.38, y + 0.30), stroke: (paint: _ink, thickness: 1pt))
  }
  // 外层 Onyxia 与 kubernetes
  draw.rect((0.2, 1.7), (13.8, 7.5), stroke: _st, radius: 0.35)
  draw.content((10.0, 7.15), text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, weight: "bold")[Onyxia – SSP Cloud Datalab], anchor: "center")
  draw.rect((1.5, 3.9), (13.4, 6.9), stroke: _st, radius: 0.15)
  draw.content((2.3, 6.45), text(font: ("Times New Roman", "Noto Serif SC"), size: 7.6pt, weight: "bold")[kubernetes], anchor: "center")
  // 上部数据区域
  draw.rect((3.0, 4.5), (8.8, 6.6), stroke: _st, radius: 0.15)
  cyl(4.1, 5.75, [训练数据])
  // 存储桶
  draw.rect((5.1, 6.05), (5.55, 6.35), fill: rgb("#c0392b"), stroke: rgb("#922b21"), radius: 0.05)
  draw.content((5.32, 5.65), text(font: _font, size: 5.6pt)[存储桶], anchor: "center")
  cyl(6.9, 5.75, [仪表板\ 数据])
  cyl(8.1, 5.75, [测试数据])
  // MLflow
  draw.rect((3.1, 4.55), (5.7, 5.45), stroke: _st, radius: 0.12)
  _box(3.45, 5.1, 0.66, 0.52, [模型\ 生产], fill: rgb("#fdf0e3"), size: 5.0pt, stroke: rgb("#e69138"))
  _box(4.12, 5.1, 0.66, 0.52, [模型\ 暂存], fill: rgb("#fdf0e3"), size: 5.0pt, stroke: rgb("#e69138"))
  _box(4.79, 5.1, 0.66, 0.52, [模型\ 开发], fill: rgb("#fdf0e3"), size: 5.0pt, stroke: rgb("#e69138"))
  draw.content((4.4, 4.7), text(font: _font, size: 5.4pt)[记录与版本管理], anchor: "center")
  draw.content((3.35, 4.55), text(font: ("Times New Roman", "Noto Serif SC"), size: 6.6pt, weight: "bold")[MLflow], anchor: "west")
  // 数据到模型
  _ar(3.95, 5.28, 3.8, 5.35)
  _ar(4.1, 5.28, 4.1, 5.38)
  _ar(4.25, 5.28, 4.45, 5.35)
  draw.content((4.55, 5.38), text(font: _font, size: 5.2pt)[训练], anchor: "center")
  // 底部四个容器组
  draw.rect((0.75, 2.35), (3.45, 3.75), stroke: _st, radius: 0.15)
  _box(2.1, 3.15, 1.35, 0.5, [API REST], fill: cb, stroke: sb, size: 6.4pt)
  cont(1.25, 2.5)
  draw.rect((4.0, 2.35), (6.7, 3.75), stroke: _st, radius: 0.15)
  _box(5.35, 3.15, 1.35, 0.5, [Python], fill: cb, stroke: sb, size: 6.4pt)
  cont(4.5, 2.5)
  draw.rect((7.3, 2.35), (10.0, 3.75), stroke: _st, radius: 0.15)
  draw.content((8.65, 3.62), text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, weight: "bold")[Quarto], anchor: "center")
  _box(8.65, 3.1, 1.35, 0.5, [仪表板], fill: cb, stroke: sb, size: 6.4pt)
  cont(7.85, 2.5)
  draw.rect((10.6, 2.35), (13.3, 3.75), stroke: _st, radius: 0.15)
  draw.content((11.95, 3.62), text(font: ("Times New Roman", "Noto Serif SC"), size: 6.2pt, weight: "bold")[Label Studio], anchor: "center")
  _box(11.95, 3.1, 1.35, 0.5, [标注\ 仪表板], fill: cb, stroke: sb, size: 5.6pt)
  cont(11.15, 2.5)
  // 模型→API（预测）
  _ar(3.45, 5.05, 2.2, 3.45)
  draw.content((2.35, 4.45), text(font: _font, size: 5.2pt, fill: luma(60))[预测], anchor: "center")
  // 数据→仪表板/标注
  _ar(6.6, 5.3, 8.35, 3.3)
  _ar(6.9, 5.3, 8.65, 3.38)
  _ar(8.1, 5.3, 11.6, 3.4)
  _ar(8.1, 5.3, 11.95, 3.4)
  // 客户端与标注员
  _box(5.2, 0.95, 1.6, 0.62, [客户端], fill: rgb("#f8d7d4"), stroke: rgb("#d99694"), size: 7pt)
  _box(10.6, 0.95, 1.9, 0.62, [数据标注员], fill: rgb("#f8d7d4"), stroke: rgb("#d99694"), size: 7pt)
  // 查询 / 响应
  _ar(5.0, 0.75, 1.7, 2.35)
  _ar(1.7, 2.35, 4.7, 0.75)
  draw.content((3.1, 1.45), text(font: _font, size: 5.4pt, fill: luma(60))[查询], anchor: "center")
  draw.content((3.2, 0.75), text(font: _font, size: 5.4pt, fill: luma(60))[响应], anchor: "center")
  _ar(9.4, 1.2, 8.65, 2.35)
  draw.content((8.9, 1.55), text(font: _font, size: 5.4pt, fill: luma(60))[查询], anchor: "center")
  _ar(10.8, 1.25, 11.95, 2.35)
}, padding: 0.2)
