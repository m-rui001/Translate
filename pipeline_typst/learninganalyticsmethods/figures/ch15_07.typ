// 图 15.07：用 igraph 绘制的复杂网络示例（大规模有向网络，力导向布局）
// 原图 698×693：大量带编号的橙色顶点与灰色连边，中央高密、外围稀疏，右侧有若干外弧。
#set page(width: 14.0cm, height: 14.0cm * 693 / 698, margin: 0pt, fill: white)
#set text(font: "Arial", size: 3pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 698.0
#let H = 693.0
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)
#let orange = rgb("#f0a03c")
#let gcol = rgb("#8f8f8f")
#let N = 230

// 确定性准随机节点坐标（与原图一致的中央密集椭圆团 + 若干外围离群点）
#let pts = {
  let arr = ()
  for i in range(N) {
    let r1 = calc.rem(i * 173 + 37, 997) / 997.0
    let r2 = calc.rem(i * 311 + 71, 991) / 991.0
    let r3 = calc.rem(i * 431 + 19, 983) / 983.0
    let th = 2 * calc.pi * r1
    let rad = 35 + 160 * calc.pow(r2, 0.62)
    // 核心区域略呈竖向椭圆；叠加小抖动形成自然的力导向团簇
    let x = 368 + rad * calc.cos(th) * 0.78 + (r3 - 0.5) * 28
    let y = 330 + rad * calc.sin(th) * 1.30 + (r1 - 0.5) * 28
    x = calc.clamp(x, 120, 610)
    y = calc.clamp(y, 80, 590)
    let lab = 1 + calc.rem(i * 257 + 13, 430)
    arr.push((x, y, lab))
  }
  arr
}

// 外围离群节点（按原图位置）
#let outliers = (
  (18, 393, 34), (123, 28, 80), (60, 560, 28), (128, 671, 342), (681, 560, 407),
  (298, 488, 162), (400, 578, 360), (132, 468, 327), (578, 348, 36), (590, 242, 44),
  (168, 248, 241), (150, 368, 461), (259, 178, 473), (252, 112, 517),
)

#context canvas({
  draw.rect(P(0, 0), P(0, 0), fill: white, stroke: none)
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 连边：按确定性偏移连接，使中心高密、外围稀疏
  for i in range(N) {
    let (x1, y1, _) = pts.at(i)
    for d in (1, 2, 3, 4, 5, 7, 11, 17, 23) {
      let j = calc.rem(i * d + 37 * d * d + 3, N)
      if j != i {
        let (x2, y2, _) = pts.at(j)
        let dist = calc.sqrt((x2 - x1) * (x2 - x1) + (y2 - y1) * (y2 - y1))
        if dist < 150 {
          draw.line((x1 * u, -y1 * u), (x2 * u, -y2 * u), stroke: 0.22pt + gcol)
        }
      }
    }
  }
  // 右侧与外围的长弧线
  for i in range(28) {
    let (x1, y1, _) = pts.at(calc.rem(i * 29 + 5, N))
    let (x2, y2, _) = pts.at(calc.rem(i * 43 + 11, N))
    if x1 > 430 or x2 > 430 {
      let mx = (x1 + x2) / 2 + 45
      let my = (y1 + y2) / 2
      draw.bezier((x1 * u, -y1 * u), (x2 * u, -y2 * u), (mx * u, -my * u), stroke: 0.22pt + gcol)
    }
  }
  // 离群点到主体的细长连线
  for (ox, oy, _) in outliers {
    let j = calc.rem(ox * 7 + oy * 3, N)
    let (x2, y2, _) = pts.at(j)
    draw.line((ox * u, -oy * u), (x2 * u, -y2 * u), stroke: 0.22pt + gcol)
  }
  // 顶点与编号
  for (x, y, lab) in pts {
    draw.circle((x * u, -y * u), radius: 6.4 * u, fill: orange, stroke: 0.35pt + rgb("#333333"))
    if calc.rem(lab, 3) != 0 {
      draw.content((x * u, -y * u), anchor: "center", text(size: 2.6pt, fill: rgb("#1c1c1c"), str(lab)))
    }
  }
  for (x, y, lab) in outliers {
    draw.circle((x * u, -y * u), radius: 6.8 * u, fill: orange, stroke: 0.4pt + rgb("#333333"))
    draw.content((x * u, -y * u), anchor: "center", text(size: 2.8pt, fill: rgb("#1c1c1c"), str(lab)))
  }
})
