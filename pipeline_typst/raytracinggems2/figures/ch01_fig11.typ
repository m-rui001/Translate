// ============================================================
// 图 1-11：镜头畸变类型对比
// 四个 9×9 的畸变网格：(a) 无畸变 Rectilinear
// (b) 桶形 Barrel (c) 枕形 Pincushion (d) 胡子 Mustache
// 坐标沿用原图 850×296 像素（1pt = 1px）。
// ============================================================
#set page(width: 850pt, height: 296pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

// 径向畸变映射：输入归一化坐标 (u,v)∈[-1,1]，返回畸变后坐标
// 桶形：向外鼓；枕形：向内收；胡子：中边内收、四角外鼓。
#let warp(u, v, mode) = {
  let r2 = u * u + v * v
  if mode == "barrel" {
    let f = 1 + 0.075 * r2
    (u * f, v * f)
  } else if mode == "pincushion" {
    let f = 1 - 0.075 * r2
    (u * f, v * f)
  } else if mode == "mustache" {
    let f = 1 - 0.20 * r2 + 0.16 * r2 * r2
    (u * f, v * f)
  } else {
    (u, v)
  }
}

// 在中心 (cx, cy)、半径 half 的区域内画一个畸变网格
#let grid-panel(cx, cy, half, mode) = {
  let n = 8
  // 竖直网格线
  for i in range(n + 1) {
    let u = -1 + 2 * i / n
    let pts = ()
    for j in range(2 * n + 1) {
      let v = -1 + 2 * j / (2 * n)
      let (x, y) = warp(u, v, mode)
      pts += (P(cx + x * half, cy + y * half),)
    }
    draw.line(..pts, stroke: 1.4pt + black)
  }
  // 水平网格线
  for j in range(n + 1) {
    let v = -1 + 2 * j / n
    let pts = ()
    for i in range(2 * n + 1) {
      let u = -1 + 2 * i / (2 * n)
      let (x, y) = warp(u, v, mode)
      pts += (P(cx + x * half, cy + y * half),)
    }
    draw.line(..pts, stroke: 1.4pt + black)
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(850, 296), fill: white, stroke: none)
  let cy = 95
  let half = 72
  let items = (
    (110, "", "rectilinear"),
    (325, "桶形", "barrel"),
    (540, "枕形", "pincushion"),
    (755, "胡子形", "mustache"),
  )
  let labels = (
    "（a）直线投影",
    "（b）桶形",
    "（c）枕形",
    "（d）胡子形",
  )
  for k in range(4) {
    let (cx, _, mode) = items.at(k)
    grid-panel(cx, cy, half, mode)
    draw.content(P(cx, 204), anchor: "center", text(size: 16pt, style: "italic")[#labels.at(k)])
  }
  // 底部深绿色分隔线
  draw.line(P(14, 280), P(836, 280), stroke: 4pt + rgb(0, 71, 49))
})
