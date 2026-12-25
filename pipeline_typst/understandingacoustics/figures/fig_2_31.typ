// =====================================================================
// 图 2.31 —— 离散弦的九种模态振型（3×3 子图）（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_31.png（1119×962 px）
//
// 每个子图：横轴 0~10 等分节点，黑点为各节点位移，折线连接；上排子图峰值
// 超出原图上缘而被裁切（按原图可见部分绘制）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1119
#let H = 962
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// 子图定义：行 r、列 c、节点起点 x0、步长 dx、横轴高度 axis、11 个节点位移 ys（面板内坐标）
#let panels = (
  (r: 0, c: 0, x0: 22, dx: 28.0, axis: 212, ys: (212, 138, 72, 16, -35, -40, -35, 18, 72, 138, 212)),
  (r: 0, c: 1, x0: 31, dx: 30.2, axis: 121, ys: (121, 28, -30, -30, 28, 121, 216, 272, 272, 216, 121)),
  (r: 0, c: 2, x0: 66, dx: 30.2, axis: 109, ys: (109, 298, -25, 62, 200, 260, 200, 62, -25, 298, 109)),
  (r: 1, c: 0, x0: 22, dx: 28.2, axis: 110, ys: (110, 312, 27, 192, 240, 111, 68, 25, 191, 313, 111)),
  (r: 1, c: 1, x0: 35, dx: 28.4, axis: 127, ys: (127, -35, 127, 315, 127, -35, 127, 315, 127, -35, 127)),
  (r: 1, c: 2, x0: 66, dx: 30.4, axis: 129, ys: (129, -30, 222, 222, -30, 129, 279, 36, 36, 279, 129)),
  (r: 2, c: 0, x0: 20, dx: 27.6, axis: 135, ys: (135, -30, 303, 79, 31, 311, 31, 80, 303, -30, 135)),
  (r: 2, c: 1, x0: 32, dx: 30.3, axis: 147, ys: (147, 51, 300, -30, 241, 147, 51, 300, -30, 240, 147)),
  (r: 2, c: 2, x0: 64, dx: 30.6, axis: 150, ys: (150, 100, 246, 16, 306, -30, 306, 16, 246, 100, 150)),
)

// 绘制一个子图（使用面板内局部坐标，最后加上面板偏移）
#let draw-panel(p) = {
  let r = p.at("r")
  let c = p.at("c")
  let ox = c * 373
  let oy = r * 320
  // 局部坐标 → 画布坐标
  let Q(x, y) = P(ox + x, oy + y)

  let axis = p.at("axis")
  let x0 = p.at("x0")
  let dx = p.at("dx")
  let ys = p.at("ys")

  // 横轴（基线）与刻度
  draw.line(Q(12, axis), Q(373, axis), stroke: stroke(paint: ink, thickness: 0.9pt))
  for k in range(0, 11) {
    let x = x0 + dx * k
    draw.line(Q(x, axis), Q(x, axis + 6), stroke: stroke(paint: ink, thickness: 0.8pt))
    draw.content(Q(x + 1, axis + 20), text(size: 8.5pt, fill: ink, font: ("Arial",), str(k)), anchor: "center")
  }
  // 节点折线：按子图上边界 y=0 裁剪（原图上排与中排峰顶均被面板上缘裁掉）
  for k in range(0, 10) {
    let ax = x0 + dx * k
    let ay = ys.at(k)
    let bx = x0 + dx * (k + 1)
    let by = ys.at(k + 1)
    let seg = if ay < 0 and by < 0 {
      none
    } else if ay < 0 {
      let t = (0 - ay) / (by - ay)
      ((ax + (bx - ax) * t, 0), (bx, by))
    } else if by < 0 {
      let t = (0 - ay) / (by - ay)
      ((ax, ay), (ax + (bx - ax) * t, 0))
    } else {
      ((ax, ay), (bx, by))
    }
    if seg != none {
      draw.line(Q(seg.at(0).at(0), seg.at(0).at(1)), Q(seg.at(1).at(0), seg.at(1).at(1)), stroke: stroke(paint: ink, thickness: 1.4pt))
    }
  }
  // 节点圆点（位于面板内 y>=0 的才画；被上缘裁掉的节点不画）
  for k in range(0, 11) {
    let x = x0 + dx * k
    let y = ys.at(k)
    if y >= 0 and y <= 320 {
      draw.circle(Q(x, y), radius: 6.5 * u, fill: ink, stroke: none)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for p in panels {
    draw-panel(p)
  }
})
