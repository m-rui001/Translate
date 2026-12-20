// CeTZ 重绘的关键示意图（中文标注、中文注释；与原图对照后定稿）
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#1f2a44")
#let red = rgb("#c0392b")
#let blue = rgb("#1f5fa8")
#let grey = luma(140)
#let gridc = rgb("#4a5568")

// ---------- 图 2.1：二维极坐标与笛卡尔坐标 ----------
// 原点 O、点 (3,4)，灰圆 r=5；红色极坐标向量与夹角 φ；蓝色虚线为 x、y 投影。
#let cetz_2_1() = canvas(length: 0.80cm, {
  import draw: *
  // 坐标轴
  line((-1.2, 0), (5.6, 0), stroke: 0.7pt + ink, mark: (end: "stealth", scale: 0.7))
  line((0, -1.2), (0, 5.4), stroke: 0.7pt + ink, mark: (end: "stealth", scale: 0.7))
  // 半径 5 的圆（灰色）
  line(..range(0, 360, step: 4).map(a => (5 * calc.cos(a * 1deg), 5 * calc.sin(a * 1deg))), close: true, stroke: 0.8pt + grey)
  // 蓝色虚线：x=3、y=4 投影
  line((3, 0), (3, 4), stroke: (paint: blue, thickness: 0.8pt, dash: "dashed"))
  line((0, 4), (3, 4), stroke: (paint: blue, thickness: 0.8pt, dash: "dashed"))
  // 红色极坐标向量
  line((0, 0), (3, 4), stroke: 1.4pt + red, mark: (end: "stealth", scale: 0.7))
  // 夹角弧 φ
  line(..range(0, 54, step: 3).map(a => (1.15 * calc.cos(a * 1deg), 1.15 * calc.sin(a * 1deg))), stroke: 1.1pt + red)
  // 点与标注
  circle((3, 4), radius: 0.10, fill: red, stroke: none)
  content((2.0, 3.05), text(size: 8.5pt, fill: red, weight: "bold")[r])
  content((1.55, 0.38), text(size: 8.5pt, fill: red, weight: "bold")[$phi$])
  content((3.25, -0.38), text(size: 8.5pt, fill: blue, weight: "bold")[x])
  content((-0.38, 4.05), text(size: 8.5pt, fill: blue, weight: "bold")[y])
  content((3.55, 4.25), text(size: 7.6pt, fill: ink)[(3, 4)])
  // 原点标记
  content((-0.32, -0.36), text(size: 7.5pt, fill: ink)[O])
})

// ---------- 图 2.3：椭圆上的大地纬度与地心纬度 ----------
// 红：从椭圆中心出发的地心纬度 ψ；蓝：垂直于椭圆切线的大地纬度 φ。
#let cetz_2_3() = canvas(length: 0.82cm, {
  import draw: *
  let a = 4.0
  let b = 3.0
  let t = 62deg
  let px = a * calc.cos(t)
  let py = b * calc.sin(t)
  // 坐标轴
  line((-4.8, 0), (4.9, 0), stroke: 0.7pt + ink, mark: (end: "stealth", scale: 0.7))
  line((0, -3.8), (0, 4.0), stroke: 0.7pt + ink, mark: (end: "stealth", scale: 0.7))
  // 椭圆
  line(..range(0, 360, step: 4).map(k => (a * calc.cos(k * 1deg), b * calc.sin(k * 1deg))), close: true, stroke: 1.1pt + grey)
  // 切线与法线（法线与 x 轴交于点 (xn, 0)）
  let nx = calc.cos(t) / a
  let ny = calc.sin(t) / b
  let s = -py / ny
  let x0 = px + nx * s
  // 红色地心纬度向量
  line((0, 0), (px, py), stroke: 1.3pt + red, mark: (end: "stealth", scale: 0.7))
  // 蓝色大地法线方向（从 x 轴交点到目标点）
  line((x0, 0), (px, py), stroke: 1.3pt + blue, mark: (end: "stealth", scale: 0.7))
  // 切线（灰色，较短）
  let tx = -a * calc.sin(t)
  let ty = b * calc.cos(t)
  let norm = calc.sqrt(tx * tx + ty * ty)
  let ux = tx / norm
  let uy = ty / norm
  line((px - 1.3 * ux, py - 1.3 * uy), (px + 1.3 * ux, py + 1.3 * uy), stroke: (paint: grey, thickness: 0.8pt, dash: "dashed"))
  // 角度弧
  line(..range(0, 63, step: 3).map(k => (1.25 * calc.cos(k * 1deg), 1.25 * calc.sin(k * 1deg))), stroke: 1.0pt + red)
  line(..range(0, 75, step: 3).map(k => (1.85 * calc.cos(k * 1deg), 1.85 * calc.sin(k * 1deg))), stroke: 1.0pt + blue)
  // 点与标注
  circle((px, py), radius: 0.10, fill: ink, stroke: none)
  content((0.72, 0.48), text(size: 8.5pt, fill: red, weight: "bold")[$psi$])
  content((2.25, 0.36), text(size: 8.5pt, fill: blue, weight: "bold")[$phi$])
  content((4.0, 3.45), text(size: 7.6pt, fill: ink)[椭圆])
})

// ---------- 图 3.1：主要简单要素几何类型 ----------
// 2×4 面板：点、多点、线串、多线串、多边形、多边形多部件、几何集合。
// 每个面板把源坐标按包围盒线性映射到面板内部，避免图形溢出。
#let cetz_3_1() = canvas(length: 0.58cm, {
  import draw: *
  let pw = 4.0
  let ph = 3.5
  let tr(pts, bbox, x0, y0) = {
    let (bx0, by0, bx1, by1) = bbox
    let sx = (pw - 0.7) / (bx1 - bx0)
    let sy = (ph - 0.7) / (by1 - by0)
    pts.map(q => (x0 + 0.35 + (q.at(0) - bx0) * sx, y0 + 0.35 + (q.at(1) - by0) * sy))
  }
  let panel(col, row, title, body) = {
    let x0 = col * 4.5
    let y0 = 0.25 + (1 - row) * 4.55
    rect((x0, y0), (x0 + pw, y0 + ph), fill: rgb("#fbfcfd"), stroke: 0.55pt + luma(185))
    content((x0 + pw / 2, y0 + ph + 0.42), text(size: 7.4pt, fill: ink, weight: "bold")[#title])
    body(x0, y0)
  }
  // 面板 1：点
  panel(0, 0, "点", (x0, y0) => {
    circle((x0 + 2.0, y0 + 1.75), radius: 0.12, fill: red, stroke: none)
  })
  // 面板 2：多点
  panel(1, 0, "多点", (x0, y0) => {
    let pts = tr(((1, 1), (2, 2), (4, 1), (2, 3), (1, 4)), (0, 0, 5, 5), x0, y0)
    for p in pts { circle(p, radius: 0.11, fill: red, stroke: none) }
  })
  // 面板 3：线串
  panel(2, 0, "线串", (x0, y0) => {
    let pts = tr(((1, 1), (5, 5), (5, 6), (4, 6), (3, 4), (2, 3)), (0, 0, 6, 7), x0, y0)
    line(..pts, stroke: 1.2pt + blue)
  })
  // 面板 4：多线串
  panel(3, 0, "多线串", (x0, y0) => {
    let pts1 = tr(((1, 1), (5, 5), (5, 6), (4, 6), (3, 4), (2, 3)), (0, 0, 6, 7), x0, y0)
    let pts2 = tr(((3, 0), (4, 1), (2, 1)), (0, 0, 6, 7), x0, y0)
    line(..pts1, stroke: 1.2pt + blue)
    line(..pts2, stroke: 1.2pt + blue)
  })
  // 面板 5：多边形（带孔洞）
  panel(0, 1, "多边形", (x0, y0) => {
    let outer = tr(((2, 1), (3, 1), (5, 2), (6, 3), (5, 3), (4, 4), (3, 4), (1, 3), (2, 1)), (0, 0, 7, 5), x0, y0)
    let hole = tr(((2, 2), (3, 3), (4, 3), (4, 2), (2, 2)), (0, 0, 7, 5), x0, y0)
    line(..outer, fill: rgb("#ffd6d6"), stroke: 1.05pt + red, close: true)
    line(..hole, fill: rgb("#fbfcfd"), stroke: 0.95pt + red, close: true)
  })
  // 面板 6：多边形多部件
  panel(1, 1, "多边形多部件", (x0, y0) => {
    let outer = tr(((2, 1), (3, 1), (5, 2), (6, 3), (5, 3), (4, 4), (3, 4), (1, 3), (2, 1)), (0, 0, 7, 10), x0, y0)
    let hole = tr(((2, 2), (3, 3), (4, 3), (4, 2), (2, 2)), (0, 0, 7, 10), x0, y0)
    let second = tr(((3, 7), (4, 7), (5, 8), (3, 9), (2, 8), (3, 7)), (0, 0, 7, 10), x0, y0)
    line(..outer, fill: rgb("#ffd6d6"), stroke: 1.05pt + red, close: true)
    line(..hole, fill: rgb("#fbfcfd"), stroke: 0.95pt + red, close: true)
    line(..second, fill: rgb("#ffd6d6"), stroke: 1.05pt + red, close: true)
  })
  // 面板 7：几何集合
  panel(2, 1, "几何集合", (x0, y0) => {
    let bb = (0, 0, 7, 12)
    let outer = tr(((2, 1), (3, 1), (5, 2), (6, 3), (5, 3), (4, 4), (3, 4), (1, 3), (2, 1)), bb, x0, y0)
    let hole = tr(((2, 2), (3, 3), (4, 3), (4, 2), (2, 2)), bb, x0, y0)
    let ln = tr(((1, 6), (5, 10), (5, 11), (4, 11), (3, 9), (2, 8)), bb, x0, y0)
    let p1 = tr(((2, 5),), bb, x0, y0).first()
    let p2 = tr(((5, 4),), bb, x0, y0).first()
    line(..outer, fill: rgb("#ffe0e0"), stroke: 1.0pt + red, close: true)
    line(..hole, fill: rgb("#fbfcfd"), stroke: 0.9pt + red, close: true)
    line(..ln, stroke: 1.05pt + blue)
    circle(p1, radius: 0.10, fill: red, stroke: none)
    circle(p2, radius: 0.10, fill: red, stroke: none)
  })
})

// ---------- 图 5.3：面积加权插值的示例数据 ----------
// 2×2 网格，红色数值 1、2、4、8；虚线框为目标像元。
#let cetz_5_3() = canvas(length: 1.15cm, {
  import draw: *
  // 四个实线像元
  for i in (0, 1) {
    for j in (0, 1) {
      rect((i, j), (i + 1, j + 1), fill: rgb("#f7fafb"), stroke: 0.8pt + gridc)
    }
  }
  // 虚线目标像元
  rect((0.25, 0.125), (0.625, 0.625), fill: none, stroke: (paint: ink, thickness: 1.1pt, dash: "dashed"))
  // 红色源值
  content((0.28, 0.72), text(size: 9pt, fill: red, weight: "bold")[4])
  content((0.78, 0.72), text(size: 9pt, fill: red, weight: "bold")[8])
  content((0.28, 0.25), text(size: 9pt, fill: red, weight: "bold")[1])
  content((0.78, 0.25), text(size: 9pt, fill: red, weight: "bold")[2])
  // 坐标刻度
  content((0.5, -0.25), text(size: 7pt, fill: luma(90))[0.5])
  content((1.0, -0.25), text(size: 7pt, fill: luma(90))[1])
  content((-0.18, 0.5), text(size: 7pt, fill: luma(90))[0.5])
})

// ---------- 图 7.1：sf 对象的组成部分 ----------
// 外层框为 data.frame 风格的 sf 对象；几何列表列 sfc 的每个元素是一个 sfg 几何。
#let cetz_7_1() = canvas(length: 0.56cm, {
  import draw: *
  // 外层 sf 对象
  rect((0, 0.35), (16.5, 8.2), fill: rgb("#f7fafb"), stroke: 1.0pt + luma(170), radius: 3pt)
  content((8.25, 7.6), text(size: 9pt, weight: "bold", fill: ink)[sf 对象（data.frame 的子类）])
  // 表头
  rect((0.8, 5.5), (6.6, 6.55), fill: rgb("#dcecf1"), stroke: 0.8pt + luma(150))
  content((3.7, 6.02), text(size: 7.8pt, weight: "bold", fill: ink)[几何列表列 `geom`（sfc）])
  rect((6.6, 5.5), (15.7, 6.55), fill: rgb("#e8f0e6"), stroke: 0.8pt + luma(150))
  content((11.15, 6.02), text(size: 7.8pt, weight: "bold", fill: ink)[属性列（如 `AREA`、`BIR74`、`NAME`）])
  // 行
  for k in (0, 1, 2) {
    let y = 4.55 - k * 0.85
    rect((0.8, y), (6.6, y + 0.68), fill: rgb("#eef6f9"), stroke: 0.5pt + luma(180))
    content((3.7, y + 0.34), text(size: 7.0pt, fill: ink)[sfg 几何 #(k + 1)])
    rect((6.6, y), (15.7, y + 0.68), fill: white, stroke: 0.5pt + luma(180))
    content((11.15, y + 0.34), text(size: 7.0pt, fill: luma(80))[第 #(k + 1) 条记录的属性值])
  }
  // 元数据说明（位于表体下方，不遮挡行）
  line((8.25, 2.35), (8.25, 2.1), stroke: 0.5pt + luma(190))
  content((8.25, 1.4), text(size: 7.2pt, fill: luma(70))[元数据：`sf_column`（几何列名）、`agr`（属性—几何关系）])
  content((8.25, 0.8), text(size: 7.2pt, fill: luma(70))[`sfc` 元数据：`crs`、`bbox`、`precision`、`n_empty`])
})
