// 用 CeTZ 重绘的关键示意图（中文标注、中文注释）
#import "@preview/cetz:0.5.0": canvas, draw

// ---------- 第 4 章 图 4：Schwarzschild 黑洞—恒星系统与光子轨迹 ----------
#let cetz-fig4() = canvas(length: 0.72cm, {
  import draw: *
  let ink = rgb("#222222")
  let gray = rgb("#777777")
  let yel = rgb("#d4a017")
  let pur = rgb("#7b3fa0")
  let red = rgb("#b22222")
  let grn = rgb("#2e7d32")
  let blu = rgb("#1f6fb2")
  let lab = body => text(size: 7.2pt, body)

  for (k, offset) in ((0, 0.0), (1, 10.6)) {
    let ox = offset
    // 黑洞（事件视界内部）与光子球
    let cx = ox + 4.3
    circle((cx, 2.45), radius: 1.05, fill: ink)
    circle((cx, 2.45), radius: 1.85, stroke: (paint: yel, thickness: 0.8pt, dash: "dashed"))
    circle((cx, 2.45), radius: 2.25, stroke: (paint: pur, thickness: 0.7pt, dash: "dashed"))
    // 坐标轴/观察者
    line((ox + 0.3, 2.45), (ox + 9.8, 2.45), stroke: 0.5pt + gray)
    content((ox + 9.75, 1.8), lab[观察者])
    // 恒星
    let sx = ox + 1.0
    let sy = if k == 0 { 2.45 } else { 5.25 }
    circle((sx, sy), radius: 0.23, fill: rgb("#e0a020"))
    content((sx + 0.05, sy + 0.55), lab[恒星])
    // 直接光线（蓝）
    if k == 0 {
      // 沿 x 轴被黑洞遮挡，画上下两条偏折直接线
      catmull((sx + 0.25, sy + 0.16), (cx - 2.4, 3.55), (cx, 4.30), (cx + 2.4, 3.55), (ox + 9.5, 2.70), stroke: 1.1pt + blu)
      catmull((sx + 0.25, sy - 0.16), (cx - 2.4, 1.35), (cx, 0.60), (cx + 2.4, 1.35), (ox + 9.5, 2.20), stroke: 1.1pt + blu)
    } else {
      catmull((sx + 0.25, sy - 0.15), (cx - 2.6, 3.60), (cx - 1.6, 3.05), (cx + 1.4, 3.20), (ox + 9.5, 2.70), stroke: 1.1pt + blu)
      catmull((sx + 0.25, sy - 0.25), (cx - 2.3, 1.25), (cx - 1.2, 1.85), (cx + 1.6, 1.60), (ox + 9.5, 2.20), stroke: 1.1pt + blu)
    }
    // 绕一圈（红）与绕两圈（绿）的示意
    catmull((cx - 1.55, 2.45), (cx - 1.2, 3.25), (cx, 3.60), (cx + 1.2, 3.25), (cx + 1.55, 2.45), (cx + 1.15, 1.70), (cx - 0.2, 1.55), (cx - 1.25, 1.95), stroke: 1.0pt + red)
    catmull((cx - 1.55, 2.45), (cx - 1.55, 1.55), (cx - 0.6, 1.20), (cx + 0.65, 1.40), (cx + 1.55, 2.45), (cx + 1.35, 3.30), (cx + 0.4, 3.70), (cx - 0.65, 3.55), (cx - 1.45, 3.05), stroke: 1.0pt + grn)
    let panel-title = if k == 0 { [(a) 恒星位于黑洞后方] } else { [(b) 恒星位于上方] }
    content((ox + 4.3, 6.5), lab(panel-title))
  }
  // 图例
  content((5.3, -0.3), lab[蓝：直接（0 圈）　红：绕行 1 圈　绿：绕行 2 圈　黄虚线：光子球　紫虚线：临界碰撞参数])
})

// ---------- 第 5 章 图 1：Kerr 双星 CRTBP 构型 ----------
#let cetz-fig5-1() = canvas(length: 0.85cm, {
  import draw: *
  let ink = rgb("#222222")
  let gray = rgb("#666666")
  let lab = body => text(size: 7.6pt, body)
  let acc = rgb("#1f4e79")
  // 坐标轴
  line((-4.8, 0), (5.0, 0), stroke: 0.7pt + gray, mark: (end: (symbol: ">", fill: gray)))
  line((0, -2.3), (0, 3.0), stroke: 0.7pt + gray, mark: (end: (symbol: ">", fill: gray)))
  content((5.0, -0.35), lab[$x$])
  content((0.25, 3.0), lab[$y$])
  // 旋转方向
  arc((0, 0), radius: 1.0, start: -20deg, stop: 55deg, stroke: 0.7pt + acc, mark: (end: (symbol: ">", fill: acc)))
  content((1.25, 1.0), lab[$ω_0$])
  // 质心 O
  circle((0, 0), radius: 0.07, fill: ink)
  content((-0.28, -0.35), lab[$O$])
  // 主天体 M1, M2
  circle((-1.8, 0), radius: 0.38, fill: ink)
  content((-1.8, 0), text(size: 6.4pt, fill: white)[$M_1$])
  content((-1.8, -0.95), lab[$X_1 = (x_1, 0)$])
  circle((2.2, 0), radius: 0.28, fill: ink)
  content((2.2, 0), text(size: 6.2pt, fill: white)[$M_2$])
  content((2.25, -0.9), lab[$X_2 = (x_2, 0)$])
  // 测试粒子 P
  circle((0.9, 1.55), radius: 0.16, fill: acc)
  content((0.75, 1.95), lab[$P$])
  line((-1.8, 0), (0.9, 1.55), stroke: (paint: gray, thickness: 0.5pt, dash: "dotted"))
  line((2.2, 0), (0.9, 1.55), stroke: (paint: gray, thickness: 0.5pt, dash: "dotted"))
  content((0.4, 2.55), lab[共同质心系以 $ω_0$ 绕 $z$ 轴旋转；$P$ 为赤道面内无穷小质量测试粒子])
})

// ---------- 第 9 章 图 1：互交与成环 ----------
#let cetz-fig9-1() = canvas(length: 0.82cm, {
  import draw: *
  let ink = rgb("#222222")
  let red = rgb("#c0392b")
  let blu = rgb("#2471a3")
  let lab(body, sz: 7.6pt, weight: "regular") = text(size: sz, weight: weight, body)

  // ---------- (a) 互交：碰撞前 / 碰撞后重新连接 ----------
  content((1.95, 5.08), lab([(a) 互交], sz: 8.0pt, weight: "bold"))
  line((0.25, 4.15), (1.45, 2.95), stroke: 1.6pt + blu)
  line((0.25, 2.95), (1.45, 4.15), stroke: 1.6pt + red)
  line((2.50, 4.15), (3.70, 2.95), stroke: 1.6pt + red)
  line((2.50, 2.95), (3.70, 4.15), stroke: 1.6pt + blu)
  line((1.68, 3.55), (2.28, 3.55), stroke: (paint: ink, thickness: 0.9pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  content((1.98, 3.88), lab([碰撞]))
  content((1.98, 3.16), lab([重新连接]))

  // ---------- (b) 弯曲弦碰撞 ----------
  content((5.92, 5.08), lab([(b) 弯曲弦碰撞], sz: 8.0pt, weight: "bold"))
  catmull((4.35, 3.05), (4.85, 3.85), (5.35, 4.18), (5.85, 4.18), (6.45, 3.95), (7.35, 3.15), stroke: 1.5pt + blu)
  catmull((4.35, 4.12), (4.90, 3.62), (5.45, 3.25), (5.95, 3.18), (6.55, 3.42), (7.35, 4.05), stroke: 1.5pt + red)
  circle((5.88, 3.62), radius: 0.40, stroke: 1.25pt + ink)

  // ---------- (c) 自交成环 ----------
  content((1.55, 2.35), lab([(c) 自交成环], sz: 8.0pt, weight: "bold"))
  catmull((0.35, 1.92), (0.78, 1.68), (1.12, 1.38), (1.48, 1.02), stroke: 1.6pt + red)
  catmull((1.48, 1.02), (1.85, 0.68), (1.72, 0.28), (1.27, 0.20), (0.88, 0.42), (0.98, 0.78), (1.48, 1.02), stroke: 1.6pt + red)
  catmull((1.48, 1.02), (1.88, 1.18), (2.28, 1.40), (2.75, 1.52), stroke: 1.6pt + red)
  circle((1.48, 1.02), radius: 0.055, fill: red, stroke: none)
})

// ---------- 第 9 章 图 4：不同种类超弦碰撞形成束缚态 ----------
#let cetz-fig9-4() = canvas(length: 0.78cm, {
  import draw: *
  let red = rgb("#c0392b")
  let teal = rgb("#168a8a")
  let ink = rgb("#222222")
  let lab = body => text(size: 7.4pt, body)
  // 碰撞前
  catmull((0.2, 2.4), (1.3, 2.1), (2.2, 1.4), (2.8, 0.6), stroke: 1.6pt + red)
  catmull((0.2, 0.6), (1.5, 1.0), (2.2, 1.7), (2.8, 2.5), stroke: 1.6pt + teal)
  content((3.0, 1.55), lab[碰撞])
  // 碰撞后：Y 型结与中间束缚段
  catmull((3.7, 2.4), (4.4, 2.2), (5.0, 2.1), (5.3, 1.55), stroke: 1.6pt + red)
  catmull((3.7, 0.6), (4.4, 0.8), (5.0, 0.9), (5.3, 1.55), stroke: 1.6pt + teal)
  line((5.3, 1.55), (6.4, 1.55), stroke: 2.2pt + ink)
  catmull((6.4, 1.55), (6.9, 2.0), (7.5, 2.2), (8.2, 2.4), stroke: 1.6pt + red)
  catmull((6.4, 1.55), (6.9, 1.1), (7.5, 0.9), (8.2, 0.6), stroke: 1.6pt + teal)
  content((5.95, 2.05), lab[$k$ 束缚段])
  content((7.4, 1.75), lab[Y 型结])
})

// ---------- 第 10 章 图 1：世界面与靶空间中的路径积分 ----------
#let cetz-fig10-1() = canvas(length: 0.76cm, {
  import draw: *
  let ink = rgb("#222222")
  let gray = rgb("#666666")
  let blu = rgb("#1f6fb2")
  let red = rgb("#c0392b")
  let lab = body => text(size: 7.4pt, body)
  let plane(ox, oy) = {
    line((ox, oy + 0.8), (ox + 2.9, oy + 1.1), (ox + 3.8, oy + 0.35), (ox + 0.9, oy + 0.05),
      close: true, fill: luma(238), stroke: 0.8pt + ink)
    // 世界面上的割线
    line((ox + 1.55, oy + 0.82), (ox + 2.55, oy + 0.60), stroke: 1.6pt + red)
    line((ox + 1.15, oy + 0.62), (ox + 1.55, oy + 0.82), stroke: 1.4pt + blu)
    line((ox + 2.55, oy + 0.60), (ox + 2.95, oy + 0.36), stroke: 1.4pt + blu)
    // 坐标箭头
    line((ox + 0.2, oy + 0.38), (ox + 0.8, oy + 0.38), stroke: 0.5pt + gray, mark: (end: (symbol: ">", fill: gray)))
    content((ox + 0.85, oy + 0.35), lab[$x$])
    line((ox + 0.2, oy + 0.40), (ox + 0.2, oy + 0.92), stroke: 0.5pt + gray, mark: (end: (symbol: ">", fill: gray)))
    content((ox - 0.15, oy + 0.95), lab[$t_E$])
  }
  content((2.3, 5.05), lab[(a) 世界面视角：路径积分])
  plane(0.55, 3.0)
  plane(0.55, 0.25)
  // 上、下副本之间的粘合
  catmull((2.45, 3.60), (2.75, 2.75), (2.75, 1.75), (2.45, 0.75), stroke: 1.3pt + blu)
  catmull((2.95, 3.45), (3.55, 2.85), (3.55, 1.45), (2.95, 0.45), stroke: 1.3pt + blu)
  content((0.75, 3.65), lab[副本 1])
  content((0.75, 0.95), lab[副本 2])
  content((3.9, 2.05), lab[粘合])
  // 靶空间视角
  content((7.75, 5.05), lab[(b) 靶空间：扭曲场])
  line((7.75, 4.35), (10.15, 2.35), (7.75, 0.35), (5.35, 2.35), close: true,
    fill: luma(245), stroke: 1.0pt + ink)
  line((5.35, 2.35), (10.15, 2.35), stroke: (paint: gray, thickness: 0.6pt, dash: "dashed"))
  line((7.75, 4.35), (7.75, 0.35), stroke: (paint: gray, thickness: 0.6pt, dash: "dashed"))
  line((6.05, 3.25), (9.45, 1.45), stroke: 1.5pt + red)
  line((6.05, 1.45), (9.45, 3.25), stroke: 1.5pt + red)
  circle((6.05, 3.25), radius: 0.10, fill: red)
  circle((9.45, 1.45), radius: 0.10, fill: red)
  content((7.75, 2.05), lab[$Z(n)$])
  content((7.75, 4.62), lab[边界上的扭曲场])
})

// ---------- 第 10 章 图 5：ζ、w、z 几何的共形映射 ----------
#let cetz-fig10-5() = canvas(length: 0.88cm, {
  import draw: *
  let ink = rgb("#222222")
  let red = rgb("#c0392b")
  let grn = rgb("#2e7d32")
  let blu = rgb("#2471a3")
  let lab = body => text(size: 7.2pt, body)
  // a) ζ 平面
  content((2.9, 4.72), lab[a) $ζ$ 平面])
  line((0.45, 2.35), (5.35, 2.35), (5.35, 4.10), (0.45, 4.10), close: true,
    fill: luma(238), stroke: 0.9pt + ink)
  line((0.45, 4.10), (1.85, 4.10), stroke: 2.2pt + grn)
  line((2.05, 4.10), (3.65, 4.10), stroke: 2.2pt + red)
  line((3.85, 4.10), (5.35, 4.10), stroke: 2.2pt + grn)
  line((0.45, 4.10), (5.35, 4.10), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed"))
  content((1.95, 3.82), lab[$ε$])
  content((2.85, 3.82), lab[$L - ε$])
  catmull((2.1, 3.25), (2.6, 3.05), (3.0, 3.2), (3.25, 3.55), stroke: 1.0pt + grn,
    mark: (end: (symbol: ">", fill: grn)))
  content((2.55, 2.85), lab[$τ$])
  line((1.3, 2.9), (1.3, 3.45), stroke: 0.7pt + blu, mark: (end: (symbol: ">", fill: blu)))
  line((4.35, 2.9), (4.35, 3.45), stroke: 0.7pt + blu, mark: (end: (symbol: ">", fill: blu)))
  // b) w 平面
  content((9.1, 4.78), lab[b) $w$ 平面])
  line((6.55, 2.35), (11.65, 2.35), stroke: 0.9pt + ink)
  arc((9.1, 2.35), radius: 2.05, start: 0deg, stop: 180deg, stroke: 0.9pt + ink, fill: luma(242))
  line((6.55, 2.35), (8.0, 2.35), stroke: 2.2pt + grn)
  line((8.2, 2.35), (9.95, 2.35), stroke: 2.2pt + red)
  line((10.15, 2.35), (11.65, 2.35), stroke: 2.2pt + grn)
  circle((8.8, 2.35), radius: 0.13, fill: white, stroke: 0.8pt + ink)
  catmull((7.5, 1.55), (8.5, 1.05), (9.7, 1.15), (10.4, 1.65), stroke: 1.0pt + grn,
    mark: (end: (symbol: ">", fill: grn)))
  content((8.75, 0.85), lab[$τ$])
  // c) z 平面
  content((3.2, 2.52), lab[c) $z$ 平面（对数条带）])
  line((0.45, 0.25), (6.15, 0.25), (6.15, 1.90), (0.45, 1.90), close: true,
    fill: luma(238), stroke: 0.9pt + ink)
  line((0.45, 1.90), (6.15, 1.90), stroke: 2.2pt + red)
  line((0.45, 0.25), (6.15, 0.25), stroke: 2.2pt + grn)
  line((0.45, 1.90), (6.15, 1.90), stroke: (paint: ink, thickness: 0.6pt, dash: "dashed"))
  line((0.45, 0.25), (6.15, 0.25), stroke: (paint: ink, thickness: 0.6pt, dash: "dashed"))
  line((3.3, 0.65), (3.3, 1.5), stroke: 1.2pt + grn, mark: (end: (symbol: ">", fill: grn)))
  content((3.55, 1.05), lab[$"Im" z = τ$])
  line((0.85, 0.75), (0.85, 1.4), stroke: 0.7pt + blu, mark: (end: (symbol: ">", fill: blu)))
  line((5.55, 0.75), (5.55, 1.4), stroke: 0.7pt + blu, mark: (end: (symbol: ">", fill: blu)))
  content((2.9, 2.02), lab[$-(i π) \/ κ$])
  // 等价弯曲片
  content((9.1, 2.75), lab[或：等价弯曲片])
  catmull((7.1, 0.30), (8.6, 0.12), (10.2, 0.35), (11.4, 1.05), stroke: 1.0pt + ink)
  catmull((7.1, 1.55), (8.6, 1.35), (10.2, 1.55), (11.4, 2.15), stroke: 1.0pt + ink)
  line((7.1, 1.55), (11.4, 2.15), stroke: 2.0pt + red)
  line((7.1, 0.30), (11.4, 1.05), stroke: 2.0pt + grn)
  catmull((7.1, 0.30), (6.6, 0.1), (6.3, -0.15), stroke: 0.8pt + ink)
  catmull((7.1, 1.55), (6.6, 1.35), (6.3, 1.1), stroke: 0.8pt + ink)
  content((6.25, -0.25), lab[$τ$])
})

// ---------- 第 10 章 图 8：Minkowski、Schwarzschild 与 BTZ 的 Penrose 图 ----------
#let cetz-fig10-8() = canvas(length: 0.74cm, {
  import draw: *
  let ink = rgb("#222222")
  let gray = rgb("#666666")
  let blu = rgb("#2471a3")
  let bluefill = rgb("#d6e8f5")
  let lab = body => text(size: 7.2pt, body)
  // a) Minkowski
  content((2.4, 4.95), lab[a) Minkowski])
  line((2.4, 4.15), (4.45, 2.35), (2.4, 0.55), (0.35, 2.35), close: true,
    fill: luma(248), stroke: 0.9pt + ink)
  line((2.4, 2.35), (4.45, 2.35), (2.4, 0.55), close: true, fill: bluefill, stroke: none)
  line((2.4, 4.15), (2.4, 0.55), stroke: (paint: gray, thickness: 0.6pt, dash: "dashed"))
  line((0.35, 2.35), (4.45, 2.35), stroke: (paint: gray, thickness: 0.6pt, dash: "dashed"))
  line((0.35, 2.35), (4.45, 2.35), stroke: 1.5pt + blu)
  content((3.25, 1.55), lab[Rindler 楔])
  // 上方 Euclidean 制备小圆盘
  circle((4.4, 4.85), radius: 0.30, fill: luma(240), stroke: 0.7pt + ink)
  arc((4.4, 4.85), radius: 0.22, start: 20deg, stop: 160deg, stroke: 1.0pt + blu)
  content((4.85, 4.85), lab[$τ$])
  // b) Schwarzschild
  content((8.3, 4.95), lab[b) 扩展 Schwarzschild])
  line((8.3, 4.15), (10.35, 2.35), (8.3, 0.55), (6.25, 2.35), close: true,
    fill: luma(248), stroke: 0.9pt + ink)
  line((8.3, 2.35), (10.35, 2.35), (8.3, 0.55), close: true, fill: bluefill, stroke: none)
  // 奇点锯齿
  line((6.9, 3.45), (7.0, 3.25), (7.1, 3.45), (7.2, 3.25), (7.3, 3.45), stroke: 1.0pt + ink)
  line((9.3, 1.25), (9.4, 1.45), (9.5, 1.25), (9.6, 1.45), (9.7, 1.25), stroke: 1.0pt + ink)
  line((8.3, 4.15), (8.3, 0.55), stroke: (paint: gray, thickness: 0.6pt, dash: "dashed"))
  line((6.25, 2.35), (10.35, 2.35), stroke: (paint: gray, thickness: 0.6pt, dash: "dashed"))
  line((6.25, 2.35), (10.35, 2.35), stroke: 1.5pt + blu)
  content((9.15, 1.55), lab[单侧 Kruskal])
  // c) BTZ / AdS-Schwarzschild
  content((14.1, 4.95), lab[c) 扩展 BTZ])
  circle((14.1, 2.35), radius: 1.25, fill: luma(242), stroke: 1.0pt + ink)
  line((13.25, 1.55), (14.95, 3.15), stroke: 0.6pt + gray, mark: (end: (symbol: ">", fill: gray)))
  line((14.95, 1.55), (13.25, 3.15), stroke: 0.6pt + gray, mark: (end: (symbol: ">", fill: gray)))
  line((12.85, 2.35), (15.35, 2.35), stroke: 1.5pt + blu)
  content((14.55, 2.65), lab[视界])
  content((14.55, 1.35), lab[BTZ 楔])
})

// ---------- 第 10 章 图 11：AdS₂ 黑洞—浴设置与岛 ----------
#let cetz-fig10-11() = canvas(length: 0.80cm, {
  import draw: *
  let ink = rgb("#222222")
  let gray = rgb("#666666")
  let blu = rgb("#2471a3")
  let bluefill = rgb("#bcd4e6")
  let grn = rgb("#2e7d32")
  let greenfill = rgb("#a8d08d")
  let red = rgb("#c0392b")
  let lab = body => text(size: 7.2pt, body)
  // 左：AdS₂ 黑洞与浴
  content((4.0, 4.75), lab[左：黑洞与浴区域])
  line((1.75, 1.15), (0.25, 2.20), (1.75, 3.25), close: true, fill: greenfill, stroke: 0.8pt + ink)
  line((4.35, 1.15), (6.05, 2.20), (4.35, 3.25), close: true, fill: greenfill, stroke: 0.8pt + ink)
  line((1.75, 1.15), (4.35, 1.15), (4.35, 3.25), (1.75, 3.25), close: true,
    fill: bluefill, stroke: 0.9pt + ink)
  line((1.75, 3.25), (2.2, 3.35), (2.65, 3.20), (3.1, 3.35), (3.55, 3.20), (4.0, 3.35), (4.35, 3.25), stroke: 0.9pt + ink)
  line((1.75, 1.15), (2.2, 1.05), (2.65, 1.20), (3.1, 1.05), (3.55, 1.20), (4.0, 1.05), (4.35, 1.15), stroke: 0.9pt + ink)
  line((1.75, 1.15), (4.35, 3.25), stroke: 0.8pt + ink)
  line((1.75, 3.25), (4.35, 1.15), stroke: 0.8pt + ink)
  content((3.05, 2.72), lab[$"AdS"_2$ 黑洞])
  content((0.65, 2.20), lab[浴])
  content((5.55, 2.20), lab[浴])
  line((0.4, 2.55), (1.55, 2.55), stroke: 0.7pt + gray, mark: (end: (symbol: ">", fill: gray)))
  line((4.6, 2.55), (5.85, 2.55), stroke: 0.7pt + gray, mark: (end: (symbol: ">", fill: gray)))
  content((0.9, 2.80), lab[$x_z$])
  content((5.2, 2.80), lab[$x_z$])
  // 右：辐射区域与岛
  content((12.2, 4.75), lab[右：辐射区域 $R$ 与岛 $I$])
  line((12.1, 4.0), (15.7, 2.15), (12.1, 0.30), (8.5, 2.15), close: true,
    fill: luma(248), stroke: 1.0pt + ink)
  line((12.1, 4.0), (12.1, 0.30), stroke: (paint: gray, thickness: 0.6pt, dash: "dashed"))
  line((8.5, 2.15), (15.7, 2.15), stroke: (paint: gray, thickness: 0.6pt, dash: "dashed"))
  line((8.5, 2.15), (15.7, 2.15), stroke: 0.8pt + ink)
  // R 区域红色弧
  catmull((8.5, 2.15), (9.1, 2.85), (10.0, 3.25), (10.9, 3.35), stroke: 2.0pt + red)
  catmull((15.7, 2.15), (15.1, 2.85), (14.2, 3.25), (13.3, 3.35), stroke: 2.0pt + red)
  content((9.25, 2.65), lab[$R$])
  content((14.45, 2.65), lab[$R$])
  // I 蓝色弧
  catmull((10.7, 3.30), (11.5, 3.62), (12.7, 3.62), (13.5, 3.30), stroke: 1.8pt + blu)
  circle((10.7, 3.30), radius: 0.11, fill: red)
  circle((13.5, 3.30), radius: 0.11, fill: red)
  content((12.1, 3.45), lab[$I$])
})

// ---------- 第 10 章 图 12：TFD 态与轨形 ----------
#let cetz-fig10-12() = canvas(length: 0.78cm, {
  import draw: *
  let ink = rgb("#222222")
  let gray = rgb("#777777")
  let blu = rgb("#2471a3")
  let bluefill = rgb("#7fa8c9")
  let grn = rgb("#2e7d32")
  let greenfill = rgb("#8fbf5f")
  let red = rgb("#c0392b")
  let lab = body => text(size: 7.2pt, body)
  // 左：TFD 态（蓝：黑洞；绿：x_z>0 柱面）
  content((3.1, 4.55), lab[左：TFD 态])
  line((0.35, 1.2), (0.35, 2.8), (1.4, 3.2), (3.0, 3.25), (4.8, 2.9), stroke: 0.9pt + ink)
  line((0.35, 1.2), (1.1, 0.55), (2.3, 0.45), (3.4, 0.85), (4.8, 2.9), stroke: 0.9pt + ink)
  // 绿色曲面
  line((0.35, 2.8), (1.4, 3.2), (3.0, 3.25), (4.8, 2.9), (4.2, 2.15), (2.8, 2.55), (1.2, 2.35),
    close: true, fill: greenfill, stroke: 0.8pt + grn)
  // 蓝色半圆盘
  line((0.35, 1.2), (0.35, 2.8), (1.2, 2.35), (2.8, 2.55), (4.2, 2.15), close: true,
    fill: bluefill, stroke: 0.8pt + ink)
  line((0.35, 2.8), (4.8, 2.9), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed"))
  content((2.0, 1.25), lab[黑洞（蓝）])
  content((3.35, 2.95), lab[浴（绿）])
  // 右：轨形柱面
  content((12.2, 4.55), lab[右：轨形上的扭曲场])
  circle((10.1, 2.25), radius: 1.05, fill: luma(242), stroke: 1.0pt + ink)
  circle((14.3, 2.25), radius: 1.05, fill: luma(242), stroke: 1.0pt + ink)
  line((10.1, 3.30), (14.3, 3.30), stroke: 1.0pt + ink)
  line((10.1, 1.20), (14.3, 1.20), stroke: 1.0pt + ink)
  // 红色 R 线
  line((10.1, 3.30), (14.3, 3.30), stroke: 0.5pt + white)
  line((10.15, 2.95), (14.35, 2.95), stroke: 1.8pt + red)
  content((12.2, 3.18), lab[$R$])
  // 蓝色 I 线
  line((9.55, 2.55), (10.65, 2.05), stroke: 2.0pt + blu, mark: (end: (symbol: ">", fill: blu)))
  content((10.25, 2.55), lab[$I$])
  // 扭曲场标记 X
  content((9.55, 2.65), lab[$X$])
  content((10.65, 1.95), lab[$X$])
  content((9.75, 3.15), lab[$X$])
  content((14.0, 2.60), lab[$X$])
  content((12.2, 1.65), lab[在 $∂ R$、$∂ I$ 处的扭曲场])
})
