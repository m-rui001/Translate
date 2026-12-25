// =====================================================================
// 图 11.8 —— 多酚类化合物（Polyphenols）的生物活性与抗氧化/抗辐射特性
// 原图：fig_11.8.png（1248×563 px）
// 纯 CeTZ：中心圆与 7 个放射标签、紫色 “Cytoprotective against
// radiation” 胶囊、右侧 ANTIOXIDANT 竖排标题、两大属性框与要点列表。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 563
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 6.5pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let purple = rgb("#5a2d8a")

// 胶囊标签（矩形近似圆角）
#let tag(cx, cy, w, h, label, fs: 11pt, fill: white, stroke: rgb("#6a4a7a"), shift: 0) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: fill, stroke: (paint: stroke, thickness: 1.2pt), radius: 0.08)
  T(cx, cy + shift, label, size: fs)
}
// 弧箭头（简化）
#let arcline(p1, p2, p3, color: rgb("#6a4a8a")) = {
  draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: (paint: color, thickness: 1.4pt))
  draw.line(P(p2.at(0), p2.at(1)), P(p3.at(0), p3.at(1)), stroke: (paint: color, thickness: 1.4pt))
  draw.line(P(p3.at(0), p3.at(1)), P(p3.at(0) - 10, p3.at(1) - 2), stroke: (paint: color, thickness: 1.4pt))
  draw.line(P(p3.at(0), p3.at(1)), P(p3.at(0) - 8, p3.at(1) + 7), stroke: (paint: color, thickness: 1.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 中心圆 =================
  let cx = 310
  let cy = 285
  // 用弧段画圆（留出右侧开口）
  for i in range(0, 32) {
    let a0 = (i * 11) * 1deg
    let a1 = (i * 11 + 11) * 1deg
    // 留出右侧 0±20 度开口
    if i < 2 or i > 29 {
      continue
    }
    draw.line(P(cx + 165 * calc.cos(a0), cy + 165 * calc.sin(a0)), P(cx + 165 * calc.cos(a1), cy + 165 * calc.sin(a1)), stroke: (paint: black, thickness: 1.8pt))
  }
  T(cx, cy - 20, [多酚类], size: 10.4pt, weight: "bold")
  // 紫红渐变线
  for i in range(0, 40) {
    let t = i / 39
    let col = rgb(int(200 + 30 * t), int(30 + 30 * t), int(120 - 30 * t))
    draw.line(P(cx - 95 + t * 190, cy - 4), P(cx - 95 + (t + 0.02) * 190, cy - 4), stroke: (paint: col, thickness: 2pt))
  }
  T(cx, cy + 32, [生物活性], size: 9.75pt, weight: "bold")

  // ================= 7 个功能标签 =================
  tag(270, 80, 270, 64, [神经保护], fs: 11pt, shift: -15)
  T(270, 95, [心血管保护], size: 7.15pt)
  tag(130, 170, 200, 64, [抗增殖], fs: 11pt, shift: -15)
  T(130, 185, [抗肿瘤], size: 7.15pt)
  tag(110, 285, 150, 40, [抗衰老], fs: 11pt)
  tag(260, 470, 210, 64, [抗微生物], fs: 11pt, shift: -15)
  T(260, 485, [抗病毒], size: 7.15pt)
  tag(455, 475, 160, 40, [抗糖尿病], fs: 11pt)
  tag(490, 150, 200, 40, [抗炎], fs: 11pt)

  // 图标（简化灰色团/人形）
  draw.circle(P(110, 285), radius: 18 * u, fill: rgb("#e0e0e0"), stroke: none)
  draw.circle(P(95, 240), radius: 26 * u, fill: rgb("#e0e0e0"), stroke: none)
  draw.circle(P(520, 215), radius: 28 * u, fill: rgb("#e0e0e0"), stroke: none)
  draw.circle(P(250, 40), radius: 22 * u, fill: rgb("#e0e0e0"), stroke: none)
  draw.circle(P(490, 490), radius: 28 * u, fill: rgb("#e0e0e0"), stroke: none)
  draw.circle(P(190, 420), radius: 20 * u, fill: rgb("#e0e0e0"), stroke: none)

  // 放射箭头（从圆到标签）
  arcline((300, 125), (300, 100), (300, 96))
  arcline((160, 200), (170, 190), (175, 185))
  arcline((190, 290), (180, 290), (175, 290))
  arcline((290, 420), (285, 450), (280, 455))
  arcline((420, 430), (440, 455), (445, 458))
  arcline((420, 165), (440, 155), (445, 150))
  arcline((335, 90), (360, 80), (365, 78))

  // 右侧紫色胶囊 Cytoprotective against radiation
  draw.rect(P(480, 245), P(720, 305), fill: purple, stroke: none, radius: 0.12)
  T(600, 265, [对辐射的], size: 8.45pt, fill: white)
  T(600, 287, [细胞保护作用], size: 8.45pt, fill: white)
  // 弧线连接到中心圆
  draw.line(P(455, 310), P(480, 290), stroke: (paint: purple, thickness: 1.8pt))
  draw.line(P(480, 290), P(474, 300), stroke: (paint: purple, thickness: 1.8pt))
  draw.line(P(480, 290), P(470, 291), stroke: (paint: purple, thickness: 1.8pt))

  // ================= 右侧 ANTIOXIDANT 标题 =================
  draw.rect(P(745, 145), P(785, 490), fill: white, stroke: (paint: purple, thickness: 1.4pt))
  draw.content(P(765, 317), text(size: 9.1pt, fill: purple, weight: "bold", rotate(-90deg, reflow: true)[抗氧化特性]), anchor: "center")

  // ================= 两个属性框 =================
  draw.rect(P(800, 35), P(855, 255), fill: white, stroke: (paint: purple, thickness: 1.2pt))
  draw.content(P(827, 145), text(size: 6.5pt, fill: purple, weight: "bold", rotate(-90deg, reflow: true)[增强自由基清除]), anchor: "center")
  draw.rect(P(800, 300), P(855, 520), fill: white, stroke: (paint: purple, thickness: 1.2pt))
  draw.content(P(827, 410), text(size: 5.85pt, fill: purple, weight: "bold", rotate(-90deg, reflow: true)[减少/抑制自由基生成]), anchor: "center")

  // ================= 右侧要点列表 =================
  let listA = (
    "• 激活抗氧化酶以应对",
    "   脂质、蛋白质与 DNA",
    "   的氧化损伤",
    "• 减轻一氧化氮（NO•）",
    "   诱导的氧化应激",
    "• 增强低分子抗氧化剂的",
    "   抗氧化活性",
    "• 高效清除或解毒",
    "   过量 ROS",
  )
  for i in range(listA.len()) {
    T(880, 50 + i * 23, listA.at(i), size: 5.85pt, anchor: "west")
  }
  let listB = (
    "• 抑制促氧化酶",
    "• 螯合过渡金属",
    "   （限制活性羟自由基（HO•）",
    "   生成）",
    "• 抑制促氧化酶",
  )
  for i in range(listB.len()) {
    T(880, 315 + i * 27, listB.at(i), size: 5.85pt, anchor: "west")
  }
  // 左侧弧括号
  draw.line(P(868, 40), P(862, 130), P(868, 215), stroke: (paint: rgb("#aaa"), thickness: 1.4pt))
  draw.line(P(868, 305), P(862, 405), P(868, 505), stroke: (paint: rgb("#aaa"), thickness: 1.4pt))
})
