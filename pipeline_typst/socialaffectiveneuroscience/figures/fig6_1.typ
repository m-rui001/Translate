// =====================================================================
// 图 6.1 —— 等色电压地形图（N170 的头皮分布：MEN / WOMEN）
// 原图：fig6_1.png（597×665 px）
// 上下两栏：MEN 与 WOMEN，各含左右侧视头部地形图（蓝色负电位梯度、
// 黄色电极点）；WOMEN 栏中央为 ±2.50 µV 颜色标尺；时间窗 0.150–0.170 s。
// 头部与地形为矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PW = 597
#let PH = 665
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8.6pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

// 电极点（黄色带灰边）
#let elec(pts) = {
  for (x, y) in pts {
    draw.circle(P(x, y), radius: 4.2 * u, fill: rgb("#e9e23a"), stroke: (paint: rgb("#6a6a3a"), thickness: 0.6pt))
  }
}

// 侧视头部 + 头皮等色图（facing: -1 朝左，1 朝右）
#let headmap(cx, cy, facing, blobs) = {
  // 头部灰色轮廓（侧面）
  let s = facing
  let pts = (
    (cx - 120 * s, cy - 10), (cx - 118 * s, cy - 60), (cx - 82 * s, cy - 108), (cx - 20 * s, cy - 122),
    (cx + 45 * s, cy - 112), (cx + 92 * s, cy - 78), (cx + 108 * s, cy - 30), (cx + 108 * s, cy + 30),
    (cx + 94 * s, cy + 66), (cx + 60 * s, cy + 90), (cx + 40 * s, cy + 116), (cx - 10 * s, cy + 120),
    (cx - 58 * s, cy + 108), (cx - 88 * s, cy + 80), (cx - 108 * s, cy + 46), (cx - 110 * s, cy + 14),
    (cx - 126 * s, cy + 6), (cx - 120 * s, cy - 10),
  )
  let path = ()
  for p in pts { path.push(P(p.at(0), p.at(1))) }
  draw.line(..path, close: true, fill: rgb("#c4c4c4"), stroke: (paint: rgb("#a0a0a0"), thickness: 1.2pt))
  // 头皮等色区域（椭圆裁剪到头部上方）
  let ex = if s < 0 { cx + 6 } else { cx - 6 }
  draw.circle(P(ex, cy - 52), radius: (104 * u, 66 * u), fill: rgb("#e2e6f2"), stroke: none)
  for (dx, dy, rx, ry, col) in blobs {
    // 相对于朝向的身体位置
    draw.circle(P(ex + dx * s, cy - 52 + dy), radius: (rx * u, ry * u), fill: col, stroke: none)
  }
  // 头皮底部边缘线（示意切面）
  draw.line(P(cx - 108 * s, cy + 46), P(cx + 96 * s, cy + 4), stroke: (paint: rgb("#9a9a9a"), thickness: 1.2pt))
  // 耳
  draw.circle(P(cx + 10 * s, cy + 28), radius: (12 * u, 18 * u), fill: rgb("#bcbcbc"), stroke: (paint: rgb("#8a8a8a"), thickness: 1.2pt))
  // 电极网格（按原图大致排布）
  let ep = ()
  for row in range(0, 6) {
    for col in range(0, 7) {
      let px = cx - 78 + col * 26 + row * 7 - 8
      let py = cy - 96 + row * 23
      // 限制在头皮椭圆内
      let dx = (px - ex) / 100.0
      let dy = (py - (cy - 52)) / 62.0
      if dx * dx + dy * dy <= 0.94 { ep.push((px, py)) }
    }
  }
  elec(ep)
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 分栏横线 ----------
  draw.line(P(8, 318), P(590, 318), stroke: (paint: black, thickness: 1.4pt))
  draw.content(P(248, 24), text(size: 13pt, weight: "bold")[男性], anchor: "center")
  draw.content(P(268, 348), text(size: 13pt, weight: "bold")[女性], anchor: "center")

  // ---------- MEN：左右两个侧视头 ----------
  let blobs-left = (
    (16, 58, 88, 54, rgb("#c3cbe6")),
    (32, 50, 64, 44, rgb("#9fadd8")),
    (44, 44, 42, 34, rgb("#8294ca")),
    (52, 40, 24, 22, rgb("#6c80c0")),
  )
  headmap(145, 165, -1, blobs-left)
  let blobs-right = (
    (-6, 52, 62, 46, rgb("#c3cbe6")),
    (-18, 46, 42, 36, rgb("#9fadd8")),
    (-26, 40, 26, 26, rgb("#8294ca")),
    (-30, 36, 12, 15, rgb("#6c80c0")),
  )
  headmap(450, 165, 1, blobs-right)
  draw.content(P(270, 304), text(size: 8pt)[0.150 - 0.170], anchor: "center")

  // ---------- WOMEN：左右两个侧视头 ----------
  let wblobs-left = (
    (16, 56, 88, 54, rgb("#c3cbe6")),
    (32, 48, 64, 44, rgb("#9fadd8")),
    (44, 42, 42, 34, rgb("#8294ca")),
    (54, 38, 24, 22, rgb("#6c80c0")),
    (62, 42, 7, 12, rgb("#d05050")),
  )
  headmap(145, 490, -1, wblobs-left)
  let wblobs-right = (
    (-6, 52, 62, 46, rgb("#c3cbe6")),
    (-18, 46, 42, 36, rgb("#9fadd8")),
    (-26, 40, 26, 26, rgb("#8294ca")),
    (-30, 36, 12, 15, rgb("#6c80c0")),
  )
  headmap(450, 490, 1, wblobs-right)
  draw.content(P(270, 632), text(size: 8pt)[0.150 - 0.170], anchor: "center")

  // ---------- WOMEN 栏中央颜色标尺 ----------
  let cols = (rgb("#e03030"), rgb("#e88080"), rgb("#f2c0c0"), white, rgb("#c0cdf0"), rgb("#8a9ed8"), rgb("#4a62b8"))
  for i in range(0, 7) {
    draw.rect(P(292, 420 + i * 11), P(308, 420 + (i + 1) * 11), fill: cols.at(i), stroke: none)
  }
  draw.rect(P(292, 420), P(308, 497), fill: none, stroke: (paint: rgb("#666666"), thickness: 0.8pt))
  draw.content(P(312, 418), text(size: 8pt)[2.50], anchor: "west")
  draw.content(P(312, 493), text(size: 8pt)[-2.50], anchor: "west")
  draw.content(P(312, 512), text(size: 8pt)[紫外], anchor: "west")
})
