// =====================================================================
// brick_incline —— 斜面上砖块的接触力锥示意（手绘风格矢量重绘）
// 原图：pipeline_typst/manipulation/figures/brick_incline.jpg（1437×1000 px）
// 斜面、橙色砖块、C1/C2 两接触点处的摩擦锥（蓝箭头+斜线）、红/绿力矢量、
// 重力 mg；手绘笔触以平滑折线近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 1437
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 1000 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 22pt, lang: "en")

#let green = rgb("#2ca02c")
#let dgreen = rgb("#1f7a4d")
#let blue = rgb("#2e75d6")
#let red = rgb("#d62728")
#let orange = rgb("#e69138")

// 手绘箭头（两翼）
#let hand-arrow(x1, y1, x2, y2, col, th: 2.4pt, len: 34, w: 16) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: col, thickness: th))
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x2, y2), P(x2 - len * ux + w * uy, y2 - len * uy - w * ux), stroke: (paint: col, thickness: th))
  draw.line(P(x2, y2), P(x2 - len * ux - w * uy, y2 - len * uy + w * ux), stroke: (paint: col, thickness: th))
}

#context canvas({
  draw.rect(P(0, 0), P(1437, 1000), fill: white, stroke: none)

  // 斜面
  draw.line(P(0, 200), P(1385, 965), stroke: 3pt)

  // 橙色砖块（四角按原图量取）
  let brick = ((610, 5), (1265, 360), (1035, 758), (390, 405))
  draw.line(..brick.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#fbe5d0").transparentize(55%), stroke: (paint: orange, thickness: 2.6pt))
  draw.line(P(390, 405), P(610, 5), stroke: (paint: orange, thickness: 2.6pt))
  // 砖块内部橙色斜向阴影线
  for k in range(9) {
    let t = k / 8
    let ax = 430 + 420 * t
    let ay = 400 - 250 * t
    let bx = ax + 420
    let by = ay - 235
    draw.line(P(ax, ay), P(bx, by), stroke: (paint: orange, thickness: 2pt))
  }

  // 斜面下侧的短草图线（表示斜面实体）
  for (x, y) in ((40, 315), (220, 420), (400, 530), (560, 630), (730, 700), (930, 830), (980, 880)) {
    draw.line(P(x, y), P(x + 55, y - 22), stroke: (paint: black, thickness: 2pt))
  }

  // ---- 接触点 C1 ----
  let c1 = (395, 405)
  // 摩擦锥边线（绿色长线）
  draw.line(P(c1.at(0), c1.at(1)), P(345, 100), stroke: (paint: green, thickness: 2.4pt))
  draw.line(P(c1.at(0), c1.at(1)), P(412, 208), stroke: (paint: green, thickness: 2.4pt))
  draw.line(P(c1.at(0), c1.at(1)), P(695, 300), stroke: (paint: green, thickness: 2.4pt))
  // 内部深绿线
  draw.line(P(c1.at(0), c1.at(1)), P(435, 125), stroke: (paint: dgreen, thickness: 2.2pt))
  draw.line(P(c1.at(0), c1.at(1)), P(460, 245), stroke: (paint: dgreen, thickness: 2.2pt))
  draw.line(P(c1.at(0), c1.at(1)), P(590, 235), stroke: (paint: dgreen, thickness: 2.2pt))
  // 蓝色法向箭头 + 摩擦锥斜线
  hand-arrow(395, 405, 495, 215, blue, th: 3pt, len: 30, w: 14)
  for k in range(4) {
    let t = 0.25 + 0.2 * k
    let x = 395 + 100 * t
    let y = 405 - 190 * t
    draw.line(P(x - 16, y + 12), P(x + 22, y + 28), stroke: (paint: blue, thickness: 1.6pt))
  }
  // 红色切向力（沿斜面）
  hand-arrow(398, 405, 585, 520, red, th: 3.2pt, len: 36, w: 17)

  // ---- 接触点 C2 ----
  let c2 = (1035, 755)
  draw.line(P(c2.at(0), c2.at(1)), P(975, 480), stroke: (paint: green, thickness: 2.4pt))
  draw.line(P(c2.at(0), c2.at(1)), P(1000, 610), stroke: (paint: green, thickness: 2.4pt))
  draw.line(P(c2.at(0), c2.at(1)), P(1360, 680), stroke: (paint: green, thickness: 2.4pt))
  draw.line(P(c2.at(0), c2.at(1)), P(1010, 590), stroke: (paint: dgreen, thickness: 2.2pt))
  draw.line(P(c2.at(0), c2.at(1)), P(1080, 520), stroke: (paint: dgreen, thickness: 2.2pt))
  // 蓝色法向箭头 + 斜线
  hand-arrow(1035, 755, 1155, 585, blue, th: 3pt, len: 30, w: 14)
  for k in range(4) {
    let t = 0.3 + 0.2 * k
    let x = 1035 + 120 * t
    let y = 755 - 170 * t
    draw.line(P(x - 18, y + 14), P(x + 20, y + 30), stroke: (paint: blue, thickness: 1.6pt))
  }
  // 红色切向力
  hand-arrow(1035, 765, 1205, 875, red, th: 3.2pt, len: 36, w: 17)

  // ---- 重力 mg ----
  hand-arrow(805, 395, 805, 885, black, th: 2.8pt, len: 34, w: 18)
  draw.content(P(600, 880), text(size: 28pt, style: "italic")[m g], anchor: "center")

  // ---- 标注 ----
  draw.content(P(230, 520), $C_1$, anchor: "center")
  draw.content(P(1240, 815), $C_2$, anchor: "center")
  draw.content(P(1125, 930), $r$, anchor: "center")
})
