// =====================================================================
// 图 5.6 —— 照射剂量与细胞存活分数/肿瘤细胞数/重量/倍增次数/分次的关系
// 原图：fig_5.6.png（933×540 px）
// 纯 CeTZ 手绘：左侧细胞杀伤圆、右侧半对数散点图（Dose 0–60 Gy）、
// 1 kg/1 g/1 mg/1 µg 与 40/30/20/10 doublings 水平虚线、Cure? 阴影带、
// 常规分次数 #0–#30 刻度与图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 540
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

#let purple = rgb("#6a4aa0")

// 虚线水平线
#let dashline(x1, y, x2, color) = {
  let n = int((x2 - x1) / 14)
  for i in range(n) {
    draw.line(P(x1 + i * 14, y), P(x1 + i * 14 + 8, y), stroke: (paint: color, thickness: 1.3pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧：Cell kill 圆 =================
  draw.circle(P(38, 160), radius: 44 * u, fill: white, stroke: (paint: rgb("#444444"), thickness: 1.4pt))
  // 圆内淡紫细胞群
  for (dx, dy, r) in ((-18, -14, 12), (8, -18, 11), (20, -4, 12), (-8, 2, 12), (6, 16, 11), (-22, 12, 10), (0, -2, 9), (16, 14, 8), (-6, 22, 7)) {
    draw.circle(P(38 + dx, 160 + dy), radius: r * u, fill: rgb("#d9c5e8"), stroke: rgb("#b9a0d0"))
    draw.circle(P(38 + dx - 2, 160 + dy - 2), radius: r * 0.35 * u, fill: rgb("#b199cc"), stroke: none)
  }
  T(60, 232, [细胞杀伤], size: 9pt)
  // 指向左圆的虚线箭头（90%、99%）
  for (yy, lab, ly) in ((128, "90%", 118), (154, "99%", 162)) {
    for i in range(6) {
      draw.line(P(236 - i * 14, yy), P(236 - i * 14 - 8, yy), stroke: (paint: black, thickness: 1.2pt))
    }
    // 箭头指向圆
    draw.line(P(92, yy), P(74, yy), stroke: (paint: black, thickness: 1.2pt))
    draw.line(P(74, yy), P(82, yy - 5), stroke: 1.2pt)
    draw.line(P(74, yy), P(82, yy + 5), stroke: 1.2pt)
    T(170, ly, lab, size: 9pt)
  }

  // ================= 坐标轴 =================
  let ax = 212
  let ay0 = 52
  let ay1 = 432
  draw.line(P(ax, ay1), P(ax, ay0), stroke: (paint: black, thickness: 2pt))
  draw.line(P(ax, ay0), P(ax - 8, ay0 + 14), stroke: 2pt)
  draw.line(P(ax, ay0), P(ax + 8, ay0 + 14), stroke: 2pt)
  draw.line(P(ax, ay1), P(618, ay1), stroke: (paint: black, thickness: 2pt))
  draw.line(P(618, ay1), P(604, ay1 - 8), stroke: 2pt)
  draw.line(P(618, ay1), P(604, ay1 + 8), stroke: 2pt)
  T(ax, 38, [重量], size: 9pt)
  T(430, 38, [倍增次数], size: 9pt)
  T(618, 38, [细胞数], size: 9pt)
  T(430, 458, [剂量 (Gy)], size: 9pt)

  // y 轴刻度
  for (yy, lab) in ((77, "12 10 10"), (128, "10 10 10"), (162, "9 10 10"), (230, "6 10 10"), (338, "3 10 10")) {
    draw.line(P(ax - 6, yy), P(ax, yy), stroke: 1pt)
    T(ax - 8, yy, lab, size: 6.5pt, anchor: "east")
  }
  T(ax - 8, 420, [0], size: 8pt, anchor: "east")

  // x 轴刻度
  for d in range(0, 61, step: 10) {
    let x = 291 + d * 5.12
    draw.line(P(x, ay1), P(x, ay1 - 7), stroke: 1pt)
    T(x, ay1 + 16, str(d), size: 8pt)
  }

  // 水平虚线
  dashline(272, 78, 640, rgb("#333333"))
  dashline(272, 148, 640, rgb("#8e3a96"))
  dashline(272, 230, 640, rgb("#2a7ab5"))
  dashline(272, 338, 640, rgb("#8e3a96"))
  // 右侧对应重量标签
  for (yy, lab) in ((78, "1 Kg"), (148, "1 g"), (230, "1 mg"), (338, "1 µg")) {
    T(625, yy, lab, size: 8.5pt, anchor: "west")
  }
  // Doublings 数值
  for (yy, lab) in ((76, "40"), (148, "30"), (230, "20"), (338, "10")) {
    T(430, yy, lab, size: 9pt)
  }

  // Cure? 蓝色阴影区
  draw.rect(P(306, 358), P(574, 420), fill: rgb("#e8f0fa"), stroke: none)
  T(440, 392, [治愈？], size: 9pt, weight: "bold")

  // 紫色散点
  for i in range(15) {
    let d = 4 + i * 4
    let logc = 9.6 - i * 0.5
    let x = 291 + d * 5.12
    let y = 78 + (12 - logc) * 28.9
    draw.circle(P(x, y), radius: 4.6 * u, fill: purple, stroke: none)
  }

  // 底部常规分次刻度（#0–#30）
  for i in range(0, 7) {
    let x = 309 + i * 44
    draw.line(P(x, 492), P(x, 506), stroke: (paint: black, thickness: 1pt))
    T(x, 520, "#" + str(i * 5), size: 8pt)
  }
  // 中间小刻度
  for i in range(0, 31) {
    let x = 309 + i * 8.8
    if calc.rem(i, 5) != 0 {
      draw.line(P(x, 496), P(x, 502), stroke: (paint: black, thickness: 0.6pt))
    }
  }

  // 图例
  draw.circle(P(664, 40), radius: 4.6 * u, fill: purple, stroke: none)
  T(674, 42, [具克隆形成能力的细胞], size: 8.5pt, anchor: "west")
  T(662, 68, "#", size: 9pt)
  T(674, 70, [常规治疗分次数], size: 8.5pt, anchor: "west")
})
