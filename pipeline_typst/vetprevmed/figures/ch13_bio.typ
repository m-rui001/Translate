// =====================================================================
// 图 ch13_bio —— 生物排除（上：疾病挡在外面）与生物围堵（下：疾病存在后管理）
// 原图：ch13_bio.png（792 × 1000 px）
// 两幅扁平化兽医诊所建筑插画 + 中文字标题/副标题
// =====================================================================
#set page(width: 10cm, height: 1000 / 792 * 10cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 10 / 792
#let P(x, y) = (x * u, -y * u)

// 配色
#let dome-col = rgb("#d6ebf5")
#let wall = rgb("#c7ccd0")
#let wall-dark = rgb("#b5bbc0")
#let roof-col = rgb("#d8dde0")
#let maroon = rgb("#8a2438")
#let maroon-dark = rgb("#6f1a2c")
#let glass = rgb("#cfe2ea")
#let glass-hi = rgb("#e4f0f5")
#let lot = rgb("#8fa6b0")
#let lot-dark = rgb("#7f97a2")
#let yellow = rgb("#f5c518")
#let gold-line = rgb("#e0b800")
#let leaf-y = rgb("#f0c43a")
#let leaf-p = rgb("#c45a8a")
#let pink = rgb("#c4506a")
#let white = rgb("#ffffff")
#let grey-txt = rgb("#777777")
#let ground = rgb("#7d7d7d")

// 爪印 + 十字 logo：cx,cy 中心，cross 十字颜色
#let paw-logo(cx, cy, cross) = {
  // 掌垫
  draw.catmull(P(cx - 14, cy + 4), P(cx - 10, cy + 14), P(cx, cy + 18), P(cx + 10, cy + 14), P(cx + 14, cy + 4), P(cx + 8, cy - 2), P(cx - 8, cy - 2), close: true, fill: pink, stroke: none)
  // 四个趾垫
  for (dx, dy) in ((-16, -8), (-7, -16), (7, -16), (16, -8)) {
    draw.circle(P(cx + dx, cy + dy), radius: 6.5 * u, fill: pink, stroke: none)
  }
  // 白色十字
  draw.rect(P(cx - 4.5, cy - 3), P(cx + 4.5, cy + 11), fill: cross, stroke: none)
  draw.rect(P(cx - 9.5, cy + 1.5), P(cx + 9.5, cy + 7.5), fill: cross, stroke: none)
}

// 树：x 树干中心，ground 地面 y，h 树高，leaf-cols 叶色数组
#let tree(x, ground-y, h, leaf-cols) = {
  let gy = ground-y
  // 树干
  draw.catmull(P(x - 9, gy), P(x - 6, gy - h * 0.45), P(x - 4, gy - h * 0.75), P(x + 4, gy - h * 0.75), P(x + 6, gy - h * 0.45), P(x + 9, gy), close: true, fill: maroon, stroke: none)
  // 枝干
  draw.line(P(x - 2, gy - h * 0.5), P(x - 36, gy - h * 0.74), stroke: (paint: maroon, thickness: 2.6pt))
  draw.line(P(x + 2, gy - h * 0.56), P(x + 32, gy - h * 0.78), stroke: (paint: maroon, thickness: 2.6pt))
  draw.line(P(x, gy - h * 0.68), P(x - 8, gy - h * 0.95), stroke: (paint: maroon, thickness: 2.4pt))
  // 叶子（椭圆点阵）
  let pts = ((-52, 0.80), (-42, 0.88), (-28, 0.92), (-14, 0.98), (0, 0.94), (14, 0.88), (28, 0.84), (42, 0.76), (-34, 0.72), (-18, 0.80), (18, 0.74), (34, 0.66), (-48, 0.68), (48, 0.64), (-4, 0.82), (10, 0.76), (-24, 0.62), (24, 0.60))
  for (i, (dx, hy)) in pts.enumerate() {
    let col = leaf-cols.at(calc.rem(i, leaf-cols.len()))
    draw.catmull(
      P(x + dx - 6, gy - h * hy), P(x + dx, gy - h * hy - 7), P(x + dx + 6, gy - h * hy), P(x + dx, gy - h * hy + 7),
      close: true, fill: col, stroke: none,
    )
  }
}

// 建筑：ground 地面 y，logo-cross 十字颜色
#let clinic(ground, logo-cross) = {
  // 主体墙面
  draw.rect(P(200, ground - 148), P(590, ground), fill: wall, stroke: none)
  // 中央山墙（略高）
  draw.line(P(272, ground - 148), P(272, ground - 196), P(396, ground - 232), P(520, ground - 196), P(520, ground - 148), close: true, fill: roof-col, stroke: none)
  // 两侧屋檐阴影
  draw.rect(P(200, ground - 148), P(272, ground - 140), fill: wall-dark, stroke: none)
  draw.rect(P(520, ground - 148), P(590, ground - 140), fill: wall-dark, stroke: none)
  // 中央门框（酒红）+ 双扇玻璃门
  draw.rect(P(318, ground - 152), P(474, ground), fill: maroon, stroke: none)
  draw.rect(P(330, ground - 140), P(390, ground), fill: glass, stroke: none)
  draw.rect(P(402, ground - 140), P(462, ground), fill: glass, stroke: none)
  // 门玻璃反光斜线
  for (x1, x2) in ((342, 360), (356, 374), (414, 432), (428, 446)) {
    draw.line(P(x1, ground - 70), P(x2, ground - 116), stroke: (paint: glass-hi, thickness: 3.0pt))
  }
  // 左右窗（酒红框 + 四格玻璃）
  for (x1, x2) in ((232, 312), (478, 558)) {
    draw.rect(P(x1, ground - 142), P(x2, ground - 76), fill: maroon, stroke: none)
    let w = (x2 - x1 - 16) / 2
    draw.rect(P(x1 + 6, ground - 136), P(x1 + 6 + w, ground - 82), fill: glass, stroke: none)
    draw.rect(P(x1 + 10 + w, ground - 136), P(x2 - 6, ground - 82), fill: glass, stroke: none)
    draw.line(P(x1, ground - 109), P(x2, ground - 109), stroke: (paint: maroon, thickness: 4.0pt))
    draw.line(P((x1 + x2) / 2, ground - 142), P((x1 + x2) / 2, ground - 76), stroke: (paint: maroon, thickness: 4.0pt))
    // 玻璃反光
    draw.line(P(x1 + 16, ground - 126), P(x1 + 30, ground - 94), stroke: (paint: glass-hi, thickness: 2.4pt))
    draw.line(P(x1 + 30 + w, ground - 126), P(x1 + 44 + w, ground - 94), stroke: (paint: glass-hi, thickness: 2.4pt))
  }
  // 爪印 logo
  paw-logo(396, ground - 208, logo-cross)
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(792, 1000), fill: white, stroke: none)

  // ================= 上半：生物排除 =================
  // 淡蓝半圆穹顶（底边 y=400）
  let pts = (P(64, 400),)
  for i in range(41) {
    let a = (180 - 180 * i / 40) * 1deg
    pts.push(P(396 + 332 * calc.cos(a), 400 - 330 * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: dome-col, stroke: none)

  // 停车场（蓝灰梯形 + 黄色标线）
  draw.line(P(130, 300), P(660, 300), P(690, 390), P(75, 390), close: true, fill: lot, stroke: none)
  for (x1, x2) in ((224, 196), (300, 282), (376, 372), (452, 462), (528, 548)) {
    draw.line(P(x1, 312), P(x2, 378), stroke: (paint: gold-line, thickness: 2.6pt))
  }
  // 左右树
  tree(203, 300, 152, (leaf-y, leaf-y))
  tree(592, 300, 136, (leaf-y, leaf-p, leaf-y, leaf-y, leaf-p))
  // 诊所建筑（白十字 logo）
  clinic(300, white)

  // 标题与副标题
  draw.content(P(396, 426), anchor: "center", text(size: 16pt, weight: "bold", fill: maroon)[生物排除])
  draw.content(P(396, 468), anchor: "center", text(size: 9.6pt, fill: grey-txt)[(首先将疾病挡在外面)])

  // ================= 下半：生物围堵 =================
  // 地面灰色横带
  draw.rect(P(100, 744), P(700, 786), fill: ground, stroke: none)
  // 左右树
  tree(190, 760, 160, (leaf-y, leaf-y))
  tree(610, 760, 152, (leaf-y, leaf-p, leaf-y, leaf-y, leaf-p))
  // 建筑（黄十字 logo）
  clinic(762, yellow)

  // 门口左右斜杆（酒红）
  draw.line(P(150, 790), P(215, 745), stroke: (paint: maroon, thickness: 5.0pt))
  draw.line(P(620, 786), P(560, 745), stroke: (paint: maroon, thickness: 5.0pt))

  // 黄色警示带 + 立柱
  draw.rect(P(84, 800), P(150, 870), fill: rgb("#9a9a9a"), stroke: none)
  draw.rect(P(120, 778), P(760, 812), fill: yellow, stroke: none)
  for x in (210, 300, 412, 520, 628) {
    draw.content(P(x, 795), anchor: "center", text(size: 9pt, weight: "bold", fill: rgb("#2a2a2a"))[注意])
  }

  // 标题与副标题
  draw.content(P(396, 872), anchor: "center", text(size: 16pt, weight: "bold", fill: maroon)[生物围堵])
  draw.content(P(396, 914), anchor: "center", text(size: 9.6pt, fill: grey-txt)[(疾病存在后加以管理)])
})
