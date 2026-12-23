// =====================================================================
// 图 5.68 —— 四个目标函数 J(u1, u2) 的三维响应面（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_68.png（970×798 px）
//
// 四个子图 (a)–(d) 的结构完全相同：
//   * 一个三维盒（立方体）线框：底面 + 两个背面用浅灰网格线表示；
//   * 曲面由参数 (u1, u2) ∈ [0,1]² 上的高度函数 J(u1,u2) 生成，
//     按 parula 色图（深蓝 → 青 → 绿 → 黄）着色，并用多边形网格绘制；
//   * 三条黑色坐标轴（J 竖直、u1 向右上、u2 向左上）带短刻度；
//   * 各子图曲面上有一个彩色圆点（对应实验设计点），左上角为圆圈序号。
//
// 投影方式：仿照原图的斜轴测投影，以底面左前角 F 为原点，
//   屏幕 = F + u1·E1 + u2·E2 + z·EZ
// 其中 E1、E2 为底面的两条边向量，EZ 为竖直向量。所有数值均以原图像素为单位，
// 经 P(x,y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 970×798，宽 22 cm
#let u = 22 / 970
#set page(width: 22cm, height: 798 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 像素坐标 → 画布坐标
#let P(x, y) = (x * u, -y * u)

// 调色板 / 线型
#let c-axis = rgb("#1A1A1A")  // 三条坐标轴与刻度
#let c-grid = rgb("#C4C4C4")  // 盒体网格线
#let c-dot-a = rgb("#C8371A") // 子图 (a) 的设计点（红褐色）
#let c-dot-b = rgb("#C8371A") // 子图 (b) 的设计点（红褐色）
#let c-dot-c = rgb("#1F1F1F") // 子图 (c) 的设计点（黑色）
#let c-dot-d = rgb("#78AE3C") // 子图 (d) 的设计点（绿色）

// parula 色图控制点（位置 0~1 与 RGB），按原图取色
#let cmap = (
  (0.00, 13, 57, 136),
  (0.22, 24, 104, 190),
  (0.42, 6, 164, 202),
  (0.58, 61, 189, 156),
  (0.72, 143, 193, 110),
  (0.84, 214, 190, 90),
  (0.94, 245, 215, 75),
  (1.00, 246, 235, 73),
)

// 在色图上取色
#let cmap-color(t) = {
  let tt = calc.max(0.0, calc.min(1.0, t))
  for i in range(cmap.len() - 1) {
    let (t0, r0, g0, b0) = cmap.at(i)
    let (t1, r1, g1, b1) = cmap.at(i + 1)
    if tt <= t1 {
      let w = (tt - t0) / (t1 - t0)
      return rgb(
        int(calc.round(r0 + (r1 - r0) * w)),
        int(calc.round(g0 + (g1 - g0) * w)),
        int(calc.round(b0 + (b1 - b0) * w)),
      )
    }
  }
  rgb(246, 235, 73)
}

// 单位正方形上的高度函数 J(u1,u2)（由原图曲面形状拟合得到的解析近似）
#let surf-a(a, b) = {
  // (a) 峰值偏右后，左缘为蓝青色低谷
  let v = 0.12 + 0.90 - 1.50 * (a - 0.68) * (a - 0.68) - 0.75 * (b - 0.50) * (b - 0.50)
  calc.max(0.0, calc.min(1.0, v))
}
#let surf-b(a, b) = {
  // (b) 中心对称穹顶，左右两端（u1=0,1）均为蓝色低谷
  let v = 0.02 + 0.98 - 2.00 * (a - 0.50) * (a - 0.50) - 1.10 * (b - 0.45) * (b - 0.45)
  calc.max(0.0, calc.min(1.0, v))
}
#let surf-c(a, b) = {
  // (c) 峰偏左上，右前角（u1=1,u2=0）为蓝色低谷
  let v = 0.10 + 0.90 - 1.55 * (a - 0.35) * (a - 0.35) - 0.90 * (b - 0.40) * (b - 0.40)
  calc.max(0.0, calc.min(1.0, v))
}
#let surf-d(a, b) = {
  // (d) 峰偏左后，右前角迅速下降为深蓝低谷
  let v = 0.05 + 0.95 - 1.50 * (a - 0.28) * (a - 0.28) - 1.30 * (b - 0.62) * (b - 0.62)
  calc.max(0.0, calc.min(1.0, v))
}

// 投影基向量（像素）
#let E1 = (240.0, -68.0)   // u1 方向（向右上）
#let E2 = (-185.0, -83.0)  // u2 方向（向左上）
#let EZ = (0.0, -183.0)    // 高度 z 方向（竖直向上）

// 单幅子图的全部绘制；lx, ly 为竖直轴底端（左下角）的像素坐标
#let surface-panel(lx, ly, fn, dot, dot-color) = {
  let F = (lx + 185.0, ly + 83.0) // 底面前角
  // 三维点 (u1, u2, z) → 像素坐标
  let Q(a, b, z) = (
    F.at(0) + a * E1.at(0) + b * E2.at(0) + z * EZ.at(0),
    F.at(1) + a * E1.at(1) + b * E2.at(1) + z * EZ.at(1),
  )
  // 网格分格数
  let n = 26
  let zmin = 0.10
  let zmax = 0.92

  // ---------- 1) 盒体：底面与两个背面的浅灰网格 ----------
  let gs = stroke(paint: c-grid, thickness: 0.7pt)
  // 网格分度（0, 0.25, 0.5, 0.75, 1）
  let divs = (0.0, 0.25, 0.5, 0.75, 1.0)
  // 底面 z=0：两个方向的网格线
  for t in divs {
    draw.line(P(..Q(t, 0, 0)), P(..Q(t, 1, 0)), stroke: gs)
    draw.line(P(..Q(0, t, 0)), P(..Q(1, t, 0)), stroke: gs)
  }
  // 背面 u1=1（右侧墙）：竖直网格 + 水平网格
  for t in divs {
    draw.line(P(..Q(1, t, 0)), P(..Q(1, t, 1)), stroke: gs)
    draw.line(P(..Q(1, 0, t)), P(..Q(1, 1, t)), stroke: gs)
  }
  // 背面 u2=1（左侧墙）
  for t in divs {
    draw.line(P(..Q(t, 1, 0)), P(..Q(t, 1, 1)), stroke: gs)
    draw.line(P(..Q(0, 1, t)), P(..Q(1, 1, t)), stroke: gs)
  }

  // ---------- 2) 曲面网格（由后向前绘制：u1、u2 均从大到小） ----------
  // 预先计算格点高度
  let J = ()
  for i in range(n + 1) {
    let row = ()
    for j in range(n + 1) {
      row.push(fn(i / n, j / n))
    }
    J.push(row)
  }
  for i in range(n - 1, -1, step: -1) {
    for j in range(n - 1, -1, step: -1) {
      let j00 = J.at(i).at(j)
      let j10 = J.at(i + 1).at(j)
      let j11 = J.at(i + 1).at(j + 1)
      let j01 = J.at(i).at(j + 1)
      let jm = (j00 + j10 + j11 + j01) / 4
      let col = cmap-color(jm)
      let a0 = i / n
      let a1 = (i + 1) / n
      let b0 = j / n
      let b1 = (j + 1) / n
      let z00 = zmin + (zmax - zmin) * j00
      let z10 = zmin + (zmax - zmin) * j10
      let z11 = zmin + (zmax - zmin) * j11
      let z01 = zmin + (zmax - zmin) * j01
      draw.line(
        P(..Q(a0, b0, z00)),
        P(..Q(a1, b0, z10)),
        P(..Q(a1, b1, z11)),
        P(..Q(a0, b1, z01)),
        close: true,
        fill: col,
        stroke: stroke(paint: col, thickness: 0.18pt),
      )
    }
  }

  // ---------- 3) 三条黑色坐标轴与刻度 ----------
  let axs = stroke(paint: c-axis, thickness: 1.35pt)
  draw.line(P(lx, ly), P(..F), stroke: axs)                      // u2 轴（左下边）
  draw.line(P(..F), P(..Q(1, 0, 0)), stroke: axs)                // u1 轴（右下边）
  draw.line(P(lx, ly), P(lx, ly - 183), stroke: axs)             // J 轴（竖直）
  // J 轴刻度（向左的短横线）
  for t in (0.2, 0.4, 0.6, 0.8) {
    let y = ly - 183 * t
    draw.line(P(lx, y), P(lx - 6, y), stroke: stroke(paint: c-axis, thickness: 1pt))
  }
  // u2 轴刻度：垂直于轴的短线段
  for t in (0.2, 0.4, 0.6, 0.8) {
    let p = Q(0, t, 0)
    draw.line(P(p.at(0), p.at(1)), P(p.at(0) + 3, p.at(1) + 5), stroke: stroke(paint: c-axis, thickness: 0.9pt))
  }
  // u1 轴刻度
  for t in (0.2, 0.4, 0.6, 0.8) {
    let p = Q(t, 0, 0)
    draw.line(P(p.at(0), p.at(1)), P(p.at(0) + 4, p.at(1) + 5), stroke: stroke(paint: c-axis, thickness: 0.9pt))
  }

  // ---------- 4) 曲面上的实验设计点 ----------
  draw.circle(P(..dot), radius: 4.0 * u, fill: dot-color, stroke: stroke(paint: rgb("#3A2A10"), thickness: 0.5pt))
}

// 子图序号：圆圈 + 斜体字母
#let panel-mark(cx, cy, body) = {
  draw.circle(P(cx, cy), radius: 15.5 * u, fill: white, stroke: stroke(paint: c-axis, thickness: 1.2pt))
  draw.content(P(cx, cy), text(size: 11pt, style: "italic", weight: "bold", fill: c-axis, body), anchor: "center")
}

// 子图坐标轴文字（u2、u1 与 J）
#let axis-labels(ox, oy) = {
  // J 竖排
  draw.content(P(42 + ox, 224 + oy), text(size: 11.5pt, fill: c-axis)[J], anchor: "center", angle: 90deg)
  // u2 / u1 位于轴线下方
  draw.content(P(126 + ox, 368 + oy), text(size: 11pt, fill: c-axis)[u#sub[2]], anchor: "center")
  draw.content(P(360 + ox, 380 + oy), text(size: 11pt, fill: c-axis)[u#sub[1]], anchor: "center")
}

// =====================================================================
// 绘制四个子图
// =====================================================================
#canvas({
  // 白色底板，固定画布边界为原图 970×798 px
  draw.rect(P(0, 0), P(970, 798), fill: white, stroke: none)

  // (a) 左上：基准面
  surface-panel(53, 317, surf-a, (322, 163), c-dot-a)
  axis-labels(0, 0)
  panel-mark(36.5, 63.5, [a])

  // (b) 右上：对称穹顶
  surface-panel(501, 316, surf-b, (702, 184), c-dot-b)
  axis-labels(448, 0)
  panel-mark(528, 63.5, [b])

  // (c) 左下
  surface-panel(52, 698, surf-c, (262, 543), c-dot-c)
  axis-labels(0, 381)
  panel-mark(37.5, 466.5, [c])

  // (d) 右下
  surface-panel(500, 698, surf-d, (712, 537), c-dot-d)
  axis-labels(448, 381)
  panel-mark(533.5, 463.5, [d])
})
