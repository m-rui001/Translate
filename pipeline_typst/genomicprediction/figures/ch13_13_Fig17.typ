// 图 13.17：CNN 与深度前馈网络的关系（旧结构中的一个节点变为新结构中的特征图）
#import "../fig_common.typ": *
#let W = 1381
#let H = 1302
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let corn-block(x, y, w, h, d, lab) = {
    // 3D 块 + 玉米
    poly(P, ((x, y), (x + w, y), (x + w + d, y - d), (x + d, y - d)), fill: rgb("#eeeeee"), stroke: black, w: 1.4pt, close: true)
    poly(P, ((x, y), (x + w, y), (x + w, y + h), (x, y + h)), fill: rgb("#f2f2f2"), stroke: black, w: 1.4pt, close: true)
    poly(P, ((x + w, y), (x + w + d, y - d), (x + w + d, y + h - d), (x + w, y + h)), fill: rgb("#dcdcdc"), stroke: black, w: 1.4pt, close: true)
    let cx = x + w / 2
    let cy = y + h / 2
    draw.circle(P(cx, cy + 10), radius: (w * 0.16 * u, h * 0.32 * u), fill: rgb("#e8c020"), stroke: rgb("#b09010"), w: 0.8pt)
    poly(P, ((cx - w * 0.14, cy + h * 0.15), (cx - w * 0.24, cy + h * 0.42), (cx - w * 0.08, cy + h * 0.4), (cx, cy + h * 0.46), (cx + w * 0.08, cy + h * 0.4), (cx + w * 0.24, cy + h * 0.42), (cx + w * 0.14, cy + h * 0.15)), fill: rgb("#6aaa30"), stroke: rgb("#3a7a20"), w: 0.8pt, close: true)
    draw.content(P(cx + w / 2 + 34, cy), text(font: ("Arial",), size: 16pt, "256"), anchor: "west", padding: 0pt)
    draw.content(P(cx, y + h + 24), text(font: ("Arial",), size: 16pt, "256"), anchor: "center", padding: 0pt)
    draw.content(P(x + 12, y + h + 24), text(font: ("Arial",), size: 15pt, "3"), anchor: "center", padding: 0pt)
  }
  corn-block(190, 90, 210, 430, 70, "")
  corn-block(230, 690, 210, 430, 70, "")
  // 旧结构：节点圆簇（红、蓝、省略号、蓝）
  let cx = 800
  draw.circle(P(cx, 110), radius: 62 * u, fill: rgb("#c02020"), stroke: rgb("#7a1010"), w: 1.4pt)
  draw.circle(P(cx, 310), radius: 62 * u, fill: rgb("#2f4fb0"), stroke: rgb("#1a2f70"), w: 1.4pt)
  for dy in (-14, 0, 14) { draw.circle(P(cx, 440 + dy), radius: 4 * u, fill: black, stroke: none) }
  draw.circle(P(cx, 570), radius: 62 * u, fill: rgb("#2f4fb0"), stroke: rgb("#1a2f70"), w: 1.4pt)
  // 蓝色箭头：节点指向图像块，再指向新特征图
  draw.line(P(730, 95), P(410, 95), stroke: (paint: rgb("#3a4fb0"), thickness: 2pt))
  poly(P, ((424, 85), (406, 95), (424, 105)), fill: rgb("#3a4fb0"), stroke: none, close: true)
  draw.line(P(745, 160), P(430, 590), stroke: (paint: rgb("#3a4fb0"), thickness: 2pt))
  poly(P, ((440, 574), (426, 592), (448, 590)), fill: rgb("#3a4fb0"), stroke: none, close: true)
  // 大弧线箭头到右侧特征图
  let bez(t) = {
    let mt = 1 - t
    let (p0, p1, p2, p3) = ((860, 290), (1320, 350), (1360, 700), (1120, 800))
    (mt * mt * mt * p0.at(0) + 3 * mt * mt * t * p1.at(0) + 3 * mt * t * t * p2.at(0) + t * t * t * p3.at(0), mt * mt * mt * p0.at(1) + 3 * mt * mt * t * p1.at(1) + 3 * mt * t * t * p2.at(1) + t * t * t * p3.at(1))
  }
  for i in range(30) {
    let a = bez(i / 30)
    let b = bez((i + 1) / 30)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: rgb("#3a4fb0"), thickness: 24pt))
  }
  poly(P, ((1080, 760), (1135, 815), (1170, 760)), fill: rgb("#3a4fb0"), stroke: none, close: true)
  // 新特征图：蓝灰块 + 红色圆点网格
  let fx = 880
  let fy = 740
  poly(P, ((fx, fy), (fx + 180, fy), (fx + 230, fy - 50), (fx + 50, fy - 50)), fill: rgb("#8fd0e8"), stroke: black, w: 1.4pt, close: true)
  poly(P, ((fx, fy), (fx + 180, fy), (fx + 180, fy + 390), (fx, fy + 390)), fill: rgb("#8a9fc0"), stroke: black, w: 1.4pt, close: true)
  poly(P, ((fx + 180, fy), (fx + 230, fy - 50), (fx + 230, fy + 340), (fx + 180, fy + 390)), fill: rgb("#a8d8e8"), stroke: black, w: 1.4pt, close: true)
  for r in range(6) {
    for c in range(3) {
      let x = fx + 40 + c * 55
      let y = fy + 45 + r * 62
      draw.circle(P(x, y), radius: 17 * u, fill: rgb("#c03020"), stroke: rgb("#7a1810"), w: 0.8pt)
    }
  }
  draw.content(P(1050, 820), text(font: ("Arial",), size: 16pt, "250"), anchor: "west", padding: 0pt)
  draw.content(P(970, 1140), text(font: ("Arial",), size: 16pt, "250"), anchor: "center", padding: 0pt)
  draw.content(P(900, 1140), text(font: ("Arial",), size: 15pt, "1"), anchor: "center", padding: 0pt)
  // 说明文字框
  rect(P, 4, 370, 235, 770, fill: white, stroke: black, w: 1.4pt)
  let lines = ("A node in", "the old", "architecture", "turns into", "an activation", "图", "in the new", "architecture.")
  for (i, s) in lines.enumerate() { draw.content(P(18, 405 + i * 43), text(font: ("Arial",), size: 16pt, s), anchor: "west", padding: 0pt) }
  rect(P, 1090, 1130, 1370, 1290, fill: white, stroke: black, w: 1.4pt)
  for (i, s) in ("More nodes", "but", "less weights").enumerate() {
    draw.content(P(1110, 1180 + i * 43), text(font: ("Arial",), size: 17pt, s), anchor: "west", padding: 0pt)
  }
})
