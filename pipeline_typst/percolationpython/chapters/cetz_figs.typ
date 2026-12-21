// CeTZ 重绘的关键示意图函数
// 说明：所有坐标单位为 1 cm；Fig 内文字使用中文注释与数学标签。
#import "@preview/cetz:0.5.3": canvas, draw

// 图 9.1：渗流网络中的流动与单连通键/骨架/悬空端；右侧为相邻格点电位与电流
#let fig91() = canvas(length: 0.86cm, {
  import draw: *
  set-style(stroke: (thickness: 0.8pt, paint: luma(95)))
  let blue = rgb("#2f6fb0")
  let red = rgb("#c92a2a")
  let gray = luma(150)
  let xs = (0.8, 2.0, 3.2, 4.4, 5.6, 6.8)
  let ys = (1.0, 2.2, 3.4, 4.6)
  let edge(a, b, col, w: 1.4pt) = line(a, b, stroke: (thickness: w, paint: col))
  // 蓝色骨架：从左边界到右边界的连通路径
  let bb = (
    ((0.8, 3.4), (2.0, 3.4)),
    ((2.0, 3.4), (2.0, 2.2)),
    ((2.0, 2.2), (3.2, 2.2)),
    ((3.2, 2.2), (4.4, 2.2)),
    ((4.4, 2.2), (4.4, 3.4)),
    ((4.4, 3.4), (5.6, 3.4)),
    ((5.6, 3.4), (6.8, 3.4)),
  )
  for (idx, e) in bb.enumerate() {
    // 首尾两条为单连通键（红色），其余为骨架（蓝色）
    let col = if idx == 0 or idx == bb.len() - 1 { red } else { blue }
    edge(e.at(0), e.at(1), col)
  }
  // 悬空端：只连到骨架一个方向的支路（灰色）
  let de = (
    ((2.0, 3.4), (2.0, 4.6)),
    ((2.0, 2.2), (2.0, 1.0)),
    ((3.2, 2.2), (3.2, 1.0)),
    ((4.4, 2.2), (4.4, 1.0)),
    ((4.4, 3.4), (4.4, 4.6)),
    ((4.4, 4.6), (5.6, 4.6)),
    ((5.6, 3.4), (5.6, 2.2)),
    ((5.6, 2.2), (6.8, 2.2)),
    ((2.0, 3.4), (3.2, 3.4)),
    ((3.2, 3.4), (3.2, 4.6)),
  )
  for e in de { edge(e.at(0), e.at(1), gray, w: 1.1pt) }
  // 节点
  for x in xs {
    for y in ys {
      circle((x, y), radius: 0.085, fill: luma(110), stroke: none)
    }
  }
  // 左右电极板与外加电压
  line((0.45, 1.05), (0.45, 5.0), stroke: (thickness: 2.0pt, paint: luma(85)))
  line((7.15, 1.05), (7.15, 5.0), stroke: (thickness: 2.0pt, paint: luma(85)))
  line((0.45, 0.55), (7.15, 0.55), stroke: (thickness: 0.8pt, paint: luma(90)), mark: (start: "stealth", end: "stealth"))
  content((3.8, 0.85), text(size: 7.5pt)[$V$])
  content((0.8, 5.25), text(size: 7.5pt)[左边界])
  content((6.8, 5.25), text(size: 7.5pt)[右边界])
  content((3.8, 5.42), text(size: 7.5pt, fill: luma(70))[(a) 网络流动])
  // 图例
  line((0.8, 0.25), (1.5, 0.25), stroke: (thickness: 1.4pt, paint: red))
  content((1.7, 0.25), align(left, text(size: 7pt)[单连通键]))
  line((3.2, 0.25), (3.9, 0.25), stroke: (thickness: 1.4pt, paint: blue))
  content((4.1, 0.25), align(left, text(size: 7pt)[骨架]))
  line((5.4, 0.25), (6.1, 0.25), stroke: (thickness: 1.1pt, paint: gray))
  content((6.3, 0.25), align(left, text(size: 7pt)[悬空端]))

  // 右图：两个相邻格点 i、j 的电位与电流
  let xi = 8.5
  let xj = 10.7
  let y0 = 3.1
  circle((xi, y0), radius: 0.16, fill: rgb("#dbe8f5"), stroke: (paint: blue, thickness: 0.8pt))
  circle((xj, y0), radius: 0.16, fill: rgb("#dbe8f5"), stroke: (paint: blue, thickness: 0.8pt))
  content((xi, y0), text(size: 7.5pt)[$i$])
  content((xj, y0), text(size: 7.5pt)[$j$])
  line((xi + 0.16, y0), (xj - 0.16, y0), stroke: (thickness: 1.2pt, paint: luma(80)))
  content((xi, y0 + 0.55), text(size: 7.5pt)[$V_i$])
  content((xj, y0 + 0.55), text(size: 7.5pt)[$V_j$])
  line((xi + 0.35, y0 - 0.55), (xj - 0.35, y0 - 0.55), stroke: (thickness: 0.9pt, paint: blue), mark: (end: "stealth"))
  content(((xi + xj) / 2, y0 - 0.95), text(size: 7.5pt)[$I_(i,j)$])
  content(((xi + xj) / 2, 5.35), text(size: 7.5pt, fill: luma(70))[(b) 局部电位与电流])
})

// 图 8.3：贯穿簇的层级团块模型：粗线骨架、蓝色团块、红色单连通键、灰色悬空端
#let fig83() = canvas(length: 0.98cm, {
  import draw: *
  let blue = rgb("#2f6fb0")
  let red = rgb("#c92a2a")
  let gray = luma(155)
  // 骨架主路径（粗线）
  let pts = ((0.7, 3.0), (2.0, 3.0), (3.5, 3.15), (5.2, 2.9), (7.0, 3.1), (8.8, 2.95), (10.5, 3.05), (11.5, 3.0))
  for k in range(pts.len() - 1) {
    line(pts.at(k), pts.at(k + 1), stroke: (thickness: 3.0pt, paint: luma(70)))
  }
  // 骨架上的团块（蓝色圆）
  let blobs = ((1.7, 3.0, 0.55), (4.0, 3.05, 0.72), (6.4, 3.0, 0.58), (9.0, 3.0, 0.68))
  for (cx, cy, r) in blobs {
    circle((cx, cy), radius: r, fill: rgb("#dce9f6"), stroke: (thickness: 1.0pt, paint: blue))
  }
  // 团块之间的单连通键（红色）
  let sc = (((2.25, 3.0), (3.28, 3.03)), ((4.72, 3.02), (5.82, 3.0)), ((6.98, 3.0), (8.32, 3.0)), ((9.68, 3.0), (10.75, 3.02)))
  for (a, b) in sc {
    line(a, b, stroke: (thickness: 2.0pt, paint: red))
  }
  // 悬空端（灰色细线，从团块或骨架伸出）
  let de = (
    ((1.7, 3.55), (1.55, 4.55), (2.3, 4.75)),
    ((4.0, 3.77), (4.25, 4.55), (5.0, 4.6)),
    ((6.4, 2.42), (6.25, 1.45)),
    ((9.0, 3.68), (9.35, 4.55), (10.1, 4.65)),
    ((4.0, 2.35), (4.35, 1.55)),
    ((9.0, 2.32), (8.6, 1.5)),
  )
  for seg in de {
    for k in range(seg.len() - 1) {
      line(seg.at(k), seg.at(k + 1), stroke: (thickness: 1.1pt, paint: gray))
    }
  }
  // 标签
  content((1.7, 3.0), text(size: 7.5pt, fill: blue)[团块])
  content((4.0, 3.05), text(size: 7.5pt, fill: blue)[团块])
  content((6.4, 3.0), text(size: 7.5pt, fill: blue)[团块])
  content((9.0, 3.0), text(size: 7.5pt, fill: blue)[团块])
  content((10.15, 3.55), align(left, text(size: 7pt, fill: red)[单连通键]))
  content((2.55, 4.85), align(left, text(size: 7pt, fill: luma(110))[悬空端]))
  content((0.7, 0.55), align(left, text(size: 7pt, fill: luma(80))[粗线：骨架]))
})

// 图 10.1：初始（灰色虚线）与变形后（实线）的键晶格；青色箭头为位移
#let fig101() = canvas(length: 1.0cm, {
  import draw: *
  let cyan = rgb("#00a3b4")
  let ink = luma(65)
  let gray = luma(150)
  // 初始规则晶格（灰色虚线）节点
  let init = (
    (1.0, 1.0), (3.0, 1.0), (5.0, 1.0),
    (1.0, 3.0), (3.0, 3.0), (5.0, 3.0),
    (1.0, 5.0), (3.0, 5.0), (5.0, 5.0),
  )
  // 初始网格连线
  for i in range(3) {
    for j in range(3) {
      let p = init.at(i * 3 + j)
      if j < 2 { line(p, init.at(i * 3 + j + 1), stroke: (paint: gray, thickness: 0.7pt, dash: "dashed")) }
      if i < 2 { line(p, init.at((i + 1) * 3 + j), stroke: (paint: gray, thickness: 0.7pt, dash: "dashed")) }
    }
  }
  // 变形后的节点位置（仅作小幅扰动，突出节点 i、j 的位移）
  let def = (
    (1.02, 1.02), (2.94, 1.10), (5.02, 0.96),
    (0.96, 3.04), (2.75, 3.20), (5.08, 3.02),
    (1.04, 4.96), (3.25, 4.74), (4.96, 5.04),
  )
  // 变形后的网格连线
  for i in range(3) {
    for j in range(3) {
      let p = def.at(i * 3 + j)
      if j < 2 { line(p, def.at(i * 3 + j + 1), stroke: (paint: ink, thickness: 1.0pt)) }
      if i < 2 { line(p, def.at((i + 1) * 3 + j), stroke: (paint: ink, thickness: 1.0pt)) }
    }
  }
  // 节点与位移矢量：取中间节点 i 与上方节点 j
  for k in range(def.len()) {
    circle(def.at(k), radius: 0.075, fill: luma(85), stroke: none)
  }
  // 位移 u_i：初始 (3,3) -> 变形 (2.75,3.20)
  line((3.0, 3.0), (2.75, 3.20), stroke: (thickness: 1.1pt, paint: cyan), mark: (end: "stealth"))
  content((2.28, 3.38), text(size: 7.5pt, fill: rgb("#007a88"))[$bold(u)_i$])
  // 位移 u_j：初始 (3,5) -> 变形 (3.25,4.74)
  line((3.0, 5.0), (3.25, 4.74), stroke: (thickness: 1.1pt, paint: cyan), mark: (end: "stealth"))
  content((3.58, 5.08), text(size: 7.5pt, fill: rgb("#007a88"))[$bold(u)_j$])
  // 节点标签 i, j, k
  content((2.40, 3.02), text(size: 8pt)[$i$])
  content((2.95, 4.88), text(size: 8pt)[$j$])
  content((5.32, 3.10), text(size: 8pt)[$k$])
  // 夹角 φ_ijk：在节点 i 处，边 i->j 与 i->k 之间
  arc((2.75, 3.20), start: 0deg, stop: 75deg, radius: 0.52, stroke: (thickness: 0.8pt, paint: luma(70)))
  content((3.22, 3.48), text(size: 7.5pt)[$phi_(i j k)$])
  // 说明
  content((0.9, 0.35), align(left, text(size: 7pt, fill: luma(95))[虚线：初始晶格　实线：变形后晶格　青色箭头：位移]))
})

// 图 12.2：侵入渗流：孔喉处的毛细压力与侵入前沿
#let fig122() = canvas(length: 0.98cm, {
  import draw: *
  let blue = rgb("#2f6fb0")
  let red = rgb("#c92a2a")
  let gray = luma(170)
  // (a) 孔喉：两个颗粒之间留下狭窄通道
  circle((1.35, 2.85), radius: 1.05, fill: luma(228), stroke: (paint: luma(130), thickness: 0.8pt))
  circle((4.15, 2.85), radius: 1.05, fill: luma(228), stroke: (paint: luma(130), thickness: 0.8pt))
  content((1.35, 2.85), text(size: 7.5pt, fill: luma(90))[颗粒])
  content((4.15, 2.85), text(size: 7.5pt, fill: luma(90))[颗粒])
  // 孔喉通道与流体界面
  line((2.45, 2.3), (2.75, 2.3), stroke: (thickness: 0.8pt, paint: luma(110)))
  line((2.45, 3.4), (2.75, 3.4), stroke: (thickness: 0.8pt, paint: luma(110)))
  line((2.75, 2.3), (2.75, 3.4), stroke: (thickness: 1.2pt, paint: blue))
  line((2.45, 2.85), (2.75, 2.85), stroke: (thickness: 0.8pt, paint: blue), mark: (start: "stealth", end: "stealth"))
  content((2.15, 3.65), text(size: 7.5pt)[$epsilon$])
  content((2.75, 1.95), text(size: 7.5pt)[$P_c = Gamma \/ epsilon$])
  content((2.75, 4.45), text(size: 7.5pt, fill: luma(70))[(a) 孔喉处的毛细压力])
  // (b) 侵入前沿格点示意
  let xs = (6.5, 7.4, 8.3, 9.2, 10.1, 11.0)
  let ys = (1.5, 2.35, 3.2, 4.05, 4.9)
  // 已侵入区域（左侧相连的格点）示意
  let invaded = (
    (0, 2), (1, 2), (1, 1), (1, 3), (2, 2), (2, 3), (0, 1), (0, 3),
    (3, 2), (3, 3), (2, 1),
  )
  for (ix, iy) in invaded {
    circle((xs.at(ix), ys.at(iy)), radius: 0.13, fill: rgb("#cfe2f3"), stroke: (paint: blue, thickness: 0.9pt))
  }
  // 其他未侵入格点
  for ix in range(xs.len()) {
    for iy in range(ys.len()) {
      if not ((ix, iy) in invaded) {
        circle((xs.at(ix), ys.at(iy)), radius: 0.075, fill: luma(185), stroke: none)
      }
    }
  }
  // 连接已侵入格点的键（蓝色）
  let conn = (
    ((0, 2), (1, 2)), ((1, 2), (1, 1)), ((1, 2), (1, 3)), ((1, 2), (2, 2)),
    ((1, 3), (2, 3)), ((2, 2), (3, 2)), ((2, 3), (3, 3)), ((2, 2), (2, 1)),
    ((0, 1), (1, 1)), ((0, 3), (1, 3)),
  )
  for (a, b) in conn {
    line((xs.at(a.at(0)), ys.at(a.at(1))), (xs.at(b.at(0)), ys.at(b.at(1))), stroke: (thickness: 1.0pt, paint: blue))
  }
  // 前沿上可入侵的新格点用小圆圈标出
  let front = ((2, 4), (3, 2), (3, 3), (2, 0), (1, 0))
  for (ix, iy) in front {
    circle((xs.at(ix), ys.at(iy)), radius: 0.19, stroke: (thickness: 0.9pt, paint: red), fill: none)
  }
  content((6.4, 5.35), align(left, text(size: 7pt, fill: blue)[注入流体 →]))
  content((10.85, 5.35), align(right, text(size: 7pt, fill: luma(100))[被驱替流体]))
  content((8.8, 0.75), text(size: 7.5pt, fill: luma(70))[(b) 侵入前沿（红圈：前沿可侵入格点）])
})
