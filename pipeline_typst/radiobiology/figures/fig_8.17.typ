// =====================================================================
// 图 8.17 —— 照射后淋巴细胞减少动力学与损伤严重程度（Normal/Moderate/
// Severe/Critical/Lethal）
// 原图：fig_8.17.png（615×815 px）
// 纯 CeTZ 手绘：坐标轴（Lymphocytes per μl 100–3000、Time days 0–2）、
// 四条随天数下降的曲线（浅蓝/深蓝/橙/红）、左侧淋巴细胞团示意、
// 右侧大括号与分级标签、最右 INJURY 灰条。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 615
#let H = 815
#let wcm = 12
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 曲线（折线）
#let curve(pts, color, thick: 2.6pt) = {
  for i in range(pts.len() - 1) {
    let (x1, y1) = pts.at(i)
    let (x2, y2) = pts.at(i + 1)
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: color, thickness: thick))
  }
}

// 右侧大括号
#let brace(y1, y2, x, w: 22) = {
  let mid = (y1 + y2) / 2
  draw.line(P(x, y1), P(x + w, y1), P(x + w, mid - 8), stroke: (paint: black, thickness: 1.8pt))
  draw.line(P(x + w, mid - 8), P(x + w + w, mid), P(x + w, mid + 8), stroke: (paint: black, thickness: 1.8pt))
  draw.line(P(x + w, mid + 8), P(x + w, y2), P(x, y2), stroke: (paint: black, thickness: 1.8pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(118, 720), P(118, 20), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(118, 720), P(500, 720), stroke: (paint: black, thickness: 1.6pt))
  // y 主刻度
  for (lab, yy) in (("3000", 20), ("2000", 220), ("1000", 456), ("500", 568), ("100", 692)) {
    draw.line(P(110, yy), P(118, yy), stroke: 1.4pt)
    T(100, yy, lab, size: 11pt, anchor: "east")
    draw.line(P(118, yy), P(500, yy), stroke: (paint: rgb("#cccccc"), thickness: 0.8pt))
  }
  draw.content(P(40, 360), text(size: 14pt, fill: rgb("#5a2a5a"), weight: "bold", rotate(-90deg, reflow: true)[淋巴细胞数（/μl）]), anchor: "center")
  // 白细胞插图
  for (dx, dy, r) in ((0, 0, 13), (18, -14, 11), (-14, 16, 12), (20, 20, 10), (-22, -18, 10), (6, 42, 11)) {
    draw.circle(P(88 + dx, 360 + dy), radius: r * u, fill: rgb("#d8c8e2"), stroke: rgb("#8a6a9a"))
    draw.circle(P(88 + dx, 360 + dy), radius: r * 0.55 * u, fill: rgb("#6a3a7a"), stroke: none)
  }
  // x 轴刻度
  for (lab, xx) in (("0", 128), ("1", 266), ("2", 404)) {
    draw.line(P(xx, 720), P(xx, 728), stroke: 1.4pt)
    T(xx, 748, lab, size: 11pt, fill: rgb("#5a2a5a"))
  }
  T(290, 782, [时间（天）], size: 14pt, fill: rgb("#5a2a5a"))

  // 四条曲线（0–2 天）
  let shift = 118
  // 浅蓝
  curve(((128, 130), (160, 176), (200, 226), (250, 284), (300, 322), (360, 360), (430, 394), (500, 414)), rgb("#8fc4e8"))
  // 深蓝
  curve(((128, 192), (160, 240), (200, 292), (250, 348), (300, 398), (360, 436), (430, 470), (500, 496)), rgb("#1f3a8a"))
  // 橙
  curve(((128, 222), (160, 286), (200, 348), (250, 408), (300, 456), (360, 498), (430, 530), (500, 552)), rgb("#e8a02a"))
  // 红
  curve(((128, 262), (160, 330), (190, 400), (220, 462), (260, 532), (300, 588), (340, 630), (380, 660), (420, 686), (460, 700)), rgb("#c02a2a"))

  // 右侧大括号
  brace(20, 360, 500, w: 15)
  brace(360, 548, 500, w: 15)
  brace(548, 628, 500, w: 15)
  brace(628, 720, 500, w: 15)
  T(556, 186, [正常], size: 11pt, anchor: "west")
  T(556, 452, [中度], size: 11pt, fill: rgb("#1f4a9a"), anchor: "west")
  T(556, 586, [重度], size: 11pt, fill: rgb("#e8a02a"), anchor: "west")
  T(556, 672, [危重], size: 11pt, fill: rgb("#c02a2a"), anchor: "west")

  // Lethal 区域（底部淡紫）
  draw.rect(P(118, 688), P(500, 720), fill: rgb("#e8d8ec"), stroke: none)
  T(396, 704, [致死], size: 14pt)

  // 最右 INJURY 渐变竖条
  for k in range(24) {
    let t = k / 23
    draw.rect(P(596, 260 + (1 - t) * 320), P(612, 260 + (1 - t) * 320 + 14), fill: rgb("#c8c8c8").lighten(t * 60%), stroke: none)
  }
  draw.content(P(605, 420), text(size: 12pt, weight: "bold", rotate(-90deg, reflow: true)[损伤]), anchor: "center")
})
