// =====================================================================
// 图 9.7 -- DNA 复制起始的三种模型(Models for Initiation of Replication)
// 原图:figures/fig_9.7.png(994×643)
// 用彩色碱基块与磷酸骨架示意复制起点处双链解旋:
// 绿色 = 复制起点(OR)序列,箭头示聚合酶延伸方向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 994
#let H = 643
#let U = 0.03 * 1cm
#let P(x, y) = (x * U, -y * U)

// 双链 DNA 示意:每条链由圆点骨架 + 彩色配对碱基块组成
#let base-col(i) = {
  // 四种碱基颜色循环
  let cols = (rgb("#6fd66f"), rgb("#f5b06a"), rgb("#7f9fe8"), rgb("#c07fe0"))
  cols.at(calc.rem(i, 4))
}

// 画一段水平双链:y 为上方链位置,链长 n 个碱基
#let duplex(x0, y, n, sep: 26, dx: 22, label: none) = {
  for i in range(n) {
    let x = x0 + i * dx
    let c = base-col(i)
    // 上下碱基块
    draw.rect(P(x, y - 8), (14 * U, -16 * U), radius: 2pt, fill: c, stroke: (paint: rgb("#666666"), thickness: 0.8pt))
    draw.rect(P(x, y + sep), (14 * U, -16 * U), radius: 2pt, fill: base-col(i + 2), stroke: (paint: rgb("#666666"), thickness: 0.8pt))
    // 链间氢键小点
    draw.line(P(x + 7, y + 8), P(x + 7, y + sep - 8), stroke: (paint: rgb("#999999"), thickness: 0.8pt))
    // 骨架圆点
    draw.circle(P(x - 10, y - 12), radius: 2.5pt, fill: rgb("#444444"), stroke: none)
    draw.circle(P(x - 10, y + sep + 12), radius: 2.5pt, fill: rgb("#444444"), stroke: none)
  }
}

// 复制泡:上下链向外鼓起成泡,内部带新合成链(橙色)
#let bubble(cx, half, y, h, sep: 26, dx: 22) = {
  // 用上下两条曲线绘制复制泡
  for side in (0, 1) {
    let sgn = if side == 0 { -1 } else { 1 }
    let pts = range(31).map(i => {
      let t = i / 30
      let x = cx - half + 2 * half * t
      let yy = y + (sep / 2) + sgn * (sep / 2 + h * calc.sin(calc.pi * t))
      (x, yy)
    })
    for i in range(30) {
      draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)),
        stroke: (paint: rgb("#333333"), thickness: 1.8pt))
    }
    // 曲线上的碱基小块
    for i in range(1, 30, step: 2) {
      let p = pts.at(i)
      draw.rect(P(p.at(0) - 5, p.at(1) - 5), (10 * U, -10 * U), radius: 2pt,
        fill: base-col(i + side * 2), stroke: none)
    }
  }
}

#canvas({
  draw.rect((0, 0), (W * U, -H * U), fill: white, stroke: none)

  // 顶部说明
  draw.content(P(15, 18), anchor: "north-west", text(size: 20pt, weight: "bold")[
    DNA replication initiates at specific sites called origins of replication (OR).
  ])
  draw.content(P(15, 46), anchor: "north-west", text(size: 20pt, weight: "bold")[
    Models: (1) single-strand nick; (2) double-strand opening; (3) rolling circle.
  ])

  // --- 模型 A:平末端起始(左) ---
  draw.content(P(20, 105), anchor: "west", text(size: 18pt, weight: "bold")[A. 平端起始])
  // 左侧双链
  duplex(60, 150, 10)
  // 复制泡(左)
  bubble(360, 70, 150, 22)
  duplex(430, 150, 3)
  // 复制泡(右)
  bubble(700, 70, 150, 22)
  duplex(770, 150, 4)

  // --- 模型 B:复制叉起始(中) ---
  draw.content(P(20, 270), anchor: "west", text(size: 18pt, weight: "bold")[B. 复制叉])
  duplex(60, 315, 8)
  bubble(340, 80, 315, 26)
  duplex(420, 315, 5)
  bubble(720, 80, 315, 26)
  duplex(800, 315, 3)

  // --- 划掉/对照示意(下) ---
  draw.content(P(20, 440), anchor: "west", text(size: 18pt, weight: "bold")[C. 滚动环模型])
  // 圆环(滚环)
  draw.circle(P(300, 530), radius: 55pt, stroke: (paint: rgb("#333333"), thickness: 2pt))
  // 环上彩色碱基
  for i in range(24) {
    let a = i * 15deg
    draw.rect(P(300 + 55 * calc.cos(a) - 5, 530 + 55 * calc.sin(a) - 5), (10 * U, -10 * U),
      radius: 2pt, fill: base-col(i), stroke: none)
  }
  // 切线尾巴
  draw.line(P(355, 530), P(700, 530), stroke: (paint: rgb("#333333"), thickness: 2pt))
  draw.line(P(355, 560), P(700, 560), stroke: (paint: rgb("#333333"), thickness: 2pt))
  for i in range(16) {
    let x = 400 + i * 18
    draw.rect(P(x, 537), (10 * U, -10 * U), radius: 2pt, fill: base-col(i + 3), stroke: none)
    draw.rect(P(x, 567), (10 * U, -10 * U), radius: 2pt, fill: base-col(i + 1), stroke: none)
  }
  // 箭头
  draw.line(P(430, 490), P(600, 490), stroke: (paint: rgb("#333333"), thickness: 2pt),
    mark: (end: "straight", scale: 0.7))
})
