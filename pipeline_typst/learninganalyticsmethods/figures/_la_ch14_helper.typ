// ch14 过程挖掘图（过程图 / 频率图 / 性能图）公共 CeTZ 助手。
// 所有函数接收像素坐标（左上原点、y 向下）与比例 u（cm/px），
// 由调用方统一 P(x,y) = (x*u, -y*u) 的风格换算，便于与原图逐点对照。
#import "@preview/cetz:0.5.3": canvas, draw

// 频次 → 节点填充色：值越大越深（浅紫灰 → 深蓝），并给出对应文字颜色。
#let node-color(v, vmax) = {
  let t = calc.clamp(v / vmax, 0, 1)
  // 浅色端 #ece7f2，深色端 #0f6b93
  let light = (236, 231, 242)
  let dark = (15, 107, 147)
  let c = range(3).map(i => int(light.at(i) + (dark.at(i) - light.at(i)) * t))
  let fill = rgb(c.at(0), c.at(1), c.at(2))
  let txt = if t > 0.52 { white } else { rgb("#1c1c1c") }
  (fill, txt)
}

// 活动节点：圆角矩形 + 名称 + 频次（可省略）。
#let pnode(u, cx, cy, w, h, label, value: none, fill: rgb("#ece7f2"), txt: rgb("#1c1c1c"), fs: 4.1pt) = {
  draw.rect(
    ((cx - w / 2) * u, -(cy - h / 2) * u),
    ((cx + w / 2) * u, -(cy + h / 2) * u),
    radius: 2.4pt, fill: fill, stroke: none,
  )
  if value != none {
    draw.content((cx * u, -(cy - 5.0) * u), anchor: "center",
      text(size: fs, fill: txt, weight: "bold", label))
    draw.content((cx * u, -(cy + 5.8) * u), anchor: "center",
      text(size: fs * 0.96, fill: txt, weight: "bold", value))
  } else {
    draw.content((cx * u, -cy * u), anchor: "center",
      text(size: fs, fill: txt, weight: "bold", label))
  }
}

// 起止节点：空心圆 + 绿色/红色边线与文字。
#let pendpoint(u, cx, cy, r, label, col: rgb("#6aa84f"), fs: 7pt) = {
  draw.circle((cx * u, -cy * u), radius: r * u, fill: white, stroke: 1.1pt + col)
  draw.content((cx * u, -cy * u), anchor: "center", text(size: fs, fill: col, label))
}

// 有向边（二次贝塞尔近似）：p1 为起点中心、p2 为终点中心；bend 为垂直偏移像素（正/负决定弯向）；
// trim1/trim2 为两端从中心缩进的像素；label 与 lpos 可给标签及标签位置（像素）。
#let pedge(u, p1, p2, bend: 0, col: rgb("#1f6fa0"), lw: 0.8pt, label: none,
  lpos: none, fs: 4.0pt, trim1: 26, trim2: 26, arrow: true) = {
  let (x1, y1) = p1
  let (x2, y2) = p2
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  if len == 0 { len = 1 }
  let nx = -dy / len
  let ny = dx / len
  let mx = (x1 + x2) / 2 + nx * bend
  let my = (y1 + y2) / 2 + ny * bend
  // 从控制点方向计算端点缩进，避免箭头穿入节点
  let d1x = mx - x1
  let d1y = my - y1
  let l1 = calc.sqrt(d1x * d1x + d1y * d1y)
  let d2x = mx - x2
  let d2y = my - y2
  let l2 = calc.sqrt(d2x * d2x + d2y * d2y)
  let s = (x1 + d1x / l1 * trim1, y1 + d1y / l1 * trim1)
  let e = (x2 + d2x / l2 * trim2, y2 + d2y / l2 * trim2)
  let stroke = (paint: col, thickness: lw)
  // 单控制点二次贝塞尔（CeTZ 语法：bezier(start, end, ..ctrl)）
  if arrow {
    draw.bezier(
      (s.at(0) * u, -s.at(1) * u),
      (e.at(0) * u, -e.at(1) * u),
      (mx * u, -my * u),
      stroke: stroke, mark: (end: "stealth", fill: col, scale: 0.62),
    )
  } else {
    draw.bezier(
      (s.at(0) * u, -s.at(1) * u),
      (e.at(0) * u, -e.at(1) * u),
      (mx * u, -my * u),
      stroke: stroke,
    )
  }
  if label != none {
    let (lx, ly) = if lpos == none { ((s.at(0) + e.at(0)) / 2, (s.at(1) + e.at(1)) / 2) } else { lpos }
    draw.content((lx * u, -ly * u), anchor: "center", text(size: fs, fill: col, label))
  }
}

// 自环：节点上方小弧 + 标签。
#let pself(u, cx, cy, w, label, col: rgb("#1f6fa0"), lw: 0.8pt, fs: 4.0pt, ldy: 0, dark: true) = {
  let top = cy - 13
  let x0 = cx - w * 0.18
  let x1 = cx + w * 0.18
  draw.bezier(
    (x0 * u, -top * u),
    (x1 * u, -top * u),
    ((x0 - 4) * u, -(top - 15) * u),
    ((x1 + 4) * u, -(top - 15) * u),
    stroke: (paint: col, thickness: lw), mark: (end: "stealth", fill: col, scale: 0.5),
  )
  draw.content((cx * u, -(cy - 23 + ldy) * u), anchor: "center", text(size: fs, fill: col, label))
}

// 过程图常用节点位置（基准图，936×540 坐标系；各图可整体平移/缩放）。
#let base-pos = (
  start: (379, 190),
  assignment: (447, 198),
  course: (545, 268),
  practicals: (637, 247),
  group: (827, 198),
  instructions: (722, 328),
  end: (911, 300),
)
