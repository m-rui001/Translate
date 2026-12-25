// =====================================================================
// 图 6.28 —— OER 与 RBE 随 LET 的变化，以及光子（photons）与碳离子（12C）
// 在能量、LET、RBE、OER、细胞周期依赖、分次依赖上的对比
// 原图：fig_6.28.png（1248×598 px）
// 纯 CeTZ 手绘：左侧 V 形 OER 曲线与峰状 RBE 曲线；右侧两列渐变楔形。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 598
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 11pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 渐变楔形：左端（或右端）为深品红，向另一端渐变为白色
// dir = "right" 表示品红在左；"left" 表示品红在右
#let wedge(x1, y, x2, h, dir: "right") = {
  for k in range(0, 30) {
    let t0 = k / 30
    let t1 = (k + 1) / 30
    let xa = x1 + (x2 - x1) * t0
    let xb = x1 + (x2 - x1) * t1
    let ha = h * (0.08 + 0.92 * t0)
    let hb = h * (0.08 + 0.92 * t1)
    let a = if dir == "right" { 0.25 + 0.75 * (1 - t0) } else { 0.25 + 0.75 * t0 }
    let col = rgb("#e0185a").transparentize(100% - a * 100%)
    draw.line(P(xa, y - ha * 0.5), P(xa, y + ha * 0.5), stroke: (paint: col, thickness: (xb - xa) * u * 1cm + 0.2pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：坐标图 =================
  T(400, 26, [光子与碳离子照射的比较总结], size: 13pt, weight: "bold")
  // 坐标轴（带箭头）
  draw.line(P(70, 526), P(70, 74), stroke: (paint: black, thickness: 3.4pt))
  draw.line(P(70, 74), P(56, 106), stroke: 3.4pt)
  draw.line(P(70, 74), P(84, 106), stroke: 3.4pt)
  draw.line(P(70, 526), P(600, 526), stroke: (paint: black, thickness: 3.4pt))
  draw.line(P(600, 526), P(568, 512), stroke: 3.4pt)
  draw.line(P(600, 526), P(568, 540), stroke: 3.4pt)
  draw.content(P(24, 300), text(size: 13pt, rotate(-90deg, reflow: true)[RBE]), anchor: "center")
  T(340, 568, [LET], size: 12pt)

  // OER 曲线（从高处水平下降）
  let oer = ()
  for i in range(0, 101) {
    let t = i / 100
    let x = 130 + t * 382
    // 使用多段平滑：先平台后下降
    let v = 0.78 / (1 + calc.exp(11 * (t - 0.55))) + 0.16
    oer.push(P(x, 200 + (0.88 - v) * 430))
  }
  // 简化：用控制点折线
  let op = ((130, 202), (220, 214), (310, 246), (358, 302), (388, 372), (420, 436), (480, 490), (510, 502))
  for i in range(op.len() - 1) {
    let (x1, y1) = op.at(i)
    let (x2, y2) = op.at(i + 1)
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 3.4pt))
  }
  T(150, 180, [OER], size: 11pt)
  // RBE 曲线（缓慢上升后尖峰再下降）
  let rp = ((124, 480), (220, 468), (310, 444), (368, 408), (398, 354), (418, 258), (432, 218), (442, 216), (452, 228), (458, 280), (462, 380), (464, 424))
  for i in range(rp.len() - 1) {
    let (x1, y1) = rp.at(i)
    let (x2, y2) = rp.at(i + 1)
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 3.4pt))
  }
  T(152, 446, [RBE], size: 11pt)

  // ================= 右：对比楔形表 =================
  T(1096, 70, [光子], size: 13pt)
  T(1222, 70, [12C], size: 13pt)
  let rows = (
    (166, "Energy", "right"),
    (220, "LET", "left"),
    (290, "RBE", "right"),
    (360, "OER", "left"),
    (454, "Cell cycle", "left"),
    (514, "dependence", "left"),
    (560, "Fractionation", "right"),
    (584, "dependence", "right"),
  )
  // 左侧文字（两行条目按行距分开）
  for (yy, lab) in ((120, "能量"), (176, "LET"), (232, "RBE"), (288, "OER")) {
    T(682, yy, lab, size: 11.5pt, anchor: "west")
  }
  T(682, 370, [细胞周期], size: 11.5pt, anchor: "west")
  T(682, 404, [依赖性], size: 11.5pt, anchor: "west")
  T(682, 470, [分次], size: 11.5pt, anchor: "west")
  T(682, 504, [依赖性], size: 11.5pt, anchor: "west")
  // 楔形：深色端表示该性质更强（左=光子，右=12C）
  wedge(1000, 120, 1235, 44, dir: "right")
  wedge(1000, 176, 1235, 44, dir: "left")
  wedge(1000, 232, 1235, 44, dir: "right")
  wedge(1000, 288, 1235, 44, dir: "left")
  wedge(1000, 388, 1235, 48, dir: "right")
  wedge(1000, 488, 1235, 50, dir: "left")
})
