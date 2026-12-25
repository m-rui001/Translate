// =====================================================================
// 图 3.5 —— 系统功能 g(x) ≤ 0 与三个目标（可接受性、努力、可用性）的关系
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-05.png（409×385 px）
// 画面：一个灰色实心三角形表示“系统的功能 g(x) ≤ 0”，
//       顶点上方标注可接受性 F3，左下角标注努力 F1，右下角标注可用性 F2，
//       三个方向各有一个空心粗箭头（上、下、上）。
// 全部为 CeTZ 纯矢量绘制，坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 9 / 409                    // 1 px 对应的 cm 数（画布宽 9 cm）
#set page(width: 9cm, height: 385 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 颜色（取自原图）
#let c-ink   = rgb("#1a1a1a")        // 文字与轮廓黑
#let c-gray  = rgb("#d9d9d9")        // 三角形填充灰
#let c-line  = rgb("#3a3a3a")        // 轮廓/箭头线深灰

// 空心粗箭头：dir = "up" 朝上，"down" 朝下；x 为中心，y0..y1 为箭身总范围
#let hollow-arrow(x, y0, y1, dir) = {
  // 箭身半宽 6 px，箭头半宽 14 px，箭头长 16 px
  let sw = 6
  let hw = 14
  let hl = 16
  if dir == "up" {
    // 尖端朝上：y0 为尖端，y1 为底端
    let pts = (
      (x, y0),
      (x + hw, y0 + hl),
      (x + sw, y0 + hl),
      (x + sw, y1),
      (x - sw, y1),
      (x - sw, y0 + hl),
      (x - hw, y0 + hl),
    )
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, stroke: 1.1pt + c-line, fill: white)
  } else {
    // 尖端朝下：y1 为尖端，y0 为顶端
    let pts = (
      (x, y1),
      (x + hw, y1 - hl),
      (x + sw, y1 - hl),
      (x + sw, y0),
      (x - sw, y0),
      (x - sw, y1 - hl),
      (x - hw, y1 - hl),
    )
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, stroke: 1.1pt + c-line, fill: white)
  }
}

#canvas({
  // 白色满幅底板，固定 bbox 为原图范围
  draw.rect(P(0, 0), P(409, 385), fill: white, stroke: none)

  // --- 1. 灰色三角形（系统的功能可行域）---
  draw.line(
    P(188, 90), P(63, 315), P(313, 315),
    close: true,
    fill: c-gray,
    stroke: 1.4pt + c-line,
  )

  // --- 2. 三个方向的空心箭头 ---
  hollow-arrow(188, 50, 84, "up")       // 顶部：朝上（可接受性方向）
  hollow-arrow(62, 352, 380, "down")    // 左下：朝下（努力方向）
  hollow-arrow(313, 350, 380, "up")     // 右下：朝上（可用性方向）

  // --- 3. 文字标注 ---
  draw.content(P(188, 28), text(size: 13pt, fill: c-ink)[可接受性 = F3], anchor: "center")
  draw.content(P(188, 198), text(size: 13pt, fill: c-ink)[系统的], anchor: "center")
  draw.content(P(190, 232), text(size: 12pt, fill: c-ink)[功能], anchor: "center")
  // 数学式 g(x) ≤ 0：g 与 x 斜体，≤ 用数学符号
  draw.content(P(188, 273), text(size: 13pt, fill: c-ink)[$g(x) <= 0$], anchor: "center")
  draw.content(P(62, 337), text(size: 13pt, fill: c-ink)[努力 = F1], anchor: "center")
  draw.content(P(313, 337), text(size: 13pt, fill: c-ink)[可用性 = F2], anchor: "center")
})
