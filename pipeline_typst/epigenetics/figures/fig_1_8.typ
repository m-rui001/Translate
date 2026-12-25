// 图 1.8：DNA 甲基化维持与被动去甲基化（DNMT1 功能受损）示意图
// 说明：坐标沿用原图像素（左上原点、y 向下），P(x,y) 换算为 CeTZ 坐标。
#set page(width: 12cm, height: (12 * 915 / 1510) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1510
#let H = 915
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)

// 颜色常量
#let dark-b = rgb("#2e5a88")   // 深蓝链（带甲基的亲代链）
#let light-b = rgb("#2e86c4")  // 浅蓝链
#let me-red = rgb("#e8231d")   // 甲基圆点
#let dnm-blue = rgb("#2f7ac4") // DNMT1 椭圆

// 甲基圆点：中心 (x,y)，r=22，带一条指向链的短竖线（dy = 链方向偏移）
#let me-mark(x, y, stem-dy: 22) = {
  draw.line(P(x, y + if stem-dy > 0 { 20 } else { -20 }), P(x, y + stem-dy), stroke: 1.6pt + black)
  draw.circle(P(x, y), radius: 23 * u, fill: me-red, stroke: 1.4pt + black)
  draw.content(P(x, y), text(size: 6pt, fill: white, "Me"))
}

// 一条 DNA 单链：从 x 起，依次为 3 段横条（宽约 68/78/76）+ 2 个 "CG" 位点（间隔 68）
// 链总长 356 px，横条厚 10 px
#let strand(x, y, col) = {
  let segs = ((0, 66), (134, 78), (280, 76))
  for (dx, w) in segs {
    draw.rect(P(x + dx, y - 5), P(x + dx + w, y + 5), fill: col, stroke: none)
  }
  for dx in (87, 235) {
    draw.content(P(x + dx, y), text(size: 7pt, fill: black, "CG"), anchor: "center")
  }
}

// DNA 双链：上链 y，下链 y+39，上下两链的 CG 位点对齐
#let duplex(x, y, top-col, bot-col) = {
  strand(x, y, top-col)
  strand(x, y + 39, bot-col)
}

// 粗箭头（水平或斜向）
#let harrow(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 3.6pt), mark: (end: "stealth", scale: 1.0, fill: black))
}

// DNMT1 椭圆（可加红色叉号表示失活）：中心 (x,y)，rx=88, ry=48
#let dnm(x, y, crossed: false) = {
  draw.circle(P(x, y), radius: (88 * u, 48 * u), fill: dnm-blue, stroke: 1.6pt + black)
  draw.content(P(x, y), text(size: 9.5pt, fill: white, "DNMT1"))
  if crossed {
    draw.line(P(x - 62, y - 38), P(x + 62, y + 38), stroke: (paint: me-red, thickness: 4.6pt))
    draw.line(P(x - 62, y + 38), P(x + 62, y - 38), stroke: (paint: me-red, thickness: 4.6pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 左上：亲代双链（两条链均甲基化） =====
  duplex(124, 200, dark-b, dark-b)
  // 上链甲基、下链甲基
  me-mark(222, 131, stem-dy: 30)
  me-mark(231, 284, stem-dy: -28)

  // 复制分叉的斜箭头
  harrow(490, 203, 565, 170)
  harrow(490, 236, 565, 272)

  // ===== 中上：复制后的半甲基化双链（亲代链带 Me） =====
  duplex(588, 100, dark-b, light-b)
  me-mark(674, 30, stem-dy: 32)

  // ===== 中下：另一条半甲基化子链 =====
  duplex(588, 300, light-b, dark-b)
  me-mark(701, 402, stem-dy: -33)

  // ===== 右上：DNMT1 维持甲基化后的完全甲基化双链 =====
  duplex(1100, 100, dark-b, light-b)
  me-mark(1184, 30, stem-dy: 32)
  me-mark(1194, 199, stem-dy: 30)
  me-mark(1186, 247, stem-dy: -28)

  // ===== 右下：第二条完全甲基化双链 =====
  duplex(1100, 300, light-b, dark-b)
  me-mark(1206, 400, stem-dy: -30)

  // 水平复制/维持箭头
  harrow(975, 122, 1078, 122)
  harrow(975, 325, 1078, 325)
  dnm(992, 218)

  // 文字说明（上部）
  draw.content(P(750, 464), text(size: 7pt, "DNA 复制"), anchor: "center")
  draw.content(P(750, 503), text(size: 7pt, "半甲基化 DNA"), anchor: "center")
  draw.content(P(1295, 463), text(size: 7pt, "DNA 甲基化维持"), anchor: "center")
  draw.content(P(1295, 504), text(size: 7pt, "甲基化 DNA"), anchor: "center")

  // ===== 下部：DNMT1 失活导致被动去甲基化 =====
  draw.content(P(575, 585), text(size: 7pt, "DNA 甲基化"), anchor: "center")
  draw.content(P(575, 616), text(size: 7pt, "受损"), anchor: "center")
  harrow(735, 560, 735, 652)

  dnm(848, 605, crossed: true)
  dnm(1025, 661, crossed: true)

  // 底部半甲基化双链（仅下链带 Me）
  duplex(606, 725, light-b, dark-b)
  me-mark(723, 813, stem-dy: -28)
  draw.content(P(750, 860), text(size: 7pt, "半甲基化 DNA"), anchor: "center")

  // 第二轮复制箭头 → 右侧完全去甲基化双链
  harrow(995, 746, 1098, 746)
  duplex(1110, 725, light-b, light-b)
  draw.content(P(1270, 822), text(size: 7pt, "第二轮 DNA 复制"), anchor: "center")
  draw.content(P(1275, 860), text(size: 7pt, "⇒ 被动 DNA 去甲基化"), anchor: "center")
})
