// =====================================================================
// 图 2.11 —— 铀系（²³⁸U）放射性衰变链：Z–N 图上的 α/β 衰变路径
// 原图：fig_2.11.png（933×753 px）
// 纯 CeTZ：坐标网格、各核素位置与标签、绿色 α 箭头与红色 β 箭头、图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 753
#let wcm = 13
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let green = rgb("#7aa83c")
#let red = rgb("#e0672e")
#let gray = rgb("#b0b0b0")

// 坐标映射：Z 80..92，n 122..148
#let x0 = 115
#let x1 = 900
#let y0 = 700
#let y1 = 80
#let px(Z) = x0 + (Z - 80) / 12 * (x1 - x0)
#let py(n) = y0 - (n - 122) / 26 * (y0 - y1)

// 箭头（屏幕坐标）
#let arrow(x1, y1, x2, y2, color) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: color, thickness: 2.4pt))
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x2, y2), P(x2 - ux * 12 - uy * 6, y2 - uy * 12 + ux * 6), stroke: (paint: color, thickness: 2.4pt))
  draw.line(P(x2, y2), P(x2 - ux * 12 + uy * 6, y2 - uy * 12 - ux * 6), stroke: (paint: color, thickness: 2.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 网格
  for Z in range(80, 93) {
    draw.line(P(px(Z), py(148)), P(px(Z), py(122)), stroke: (paint: gray, thickness: 0.7pt))
  }
  for n in range(122, 149, step: 2) {
    draw.line(P(px(80), py(n)), P(px(92), py(n)), stroke: (paint: gray, thickness: 0.7pt))
  }
  // 轴
  draw.line(P(x0, y0), P(x1 + 20, y0), stroke: 1.4pt)
  draw.line(P(x0 + 8, y0), P(x0 + 8, y1), stroke: 1.4pt)
  // 箭头轴端
  draw.line(P(x0 + 8, y1), P(x0 + 2, y1 + 12), stroke: 1.4pt)
  draw.line(P(x0 + 8, y1), P(x0 + 14, y1 + 12), stroke: 1.4pt)
  draw.line(P(x1 + 20, y0), P(x1 + 8, y0 - 6), stroke: 1.4pt)
  draw.line(P(x1 + 20, y0), P(x1 + 8, y0 + 6), stroke: 1.4pt)

  // 刻度与标签
  for Z in range(80, 93) {
    draw.line(P(px(Z), y0), P(px(Z), y0 + 8), stroke: 1pt)
    T(px(Z), y0 + 26, str(Z), size: 10pt)
  }
  for n in range(122, 149, step: 2) {
    draw.line(P(x0, py(n)), P(x0 + 8, py(n)), stroke: 1pt)
    T(x0 - 12, py(n), str(n), size: 10pt)
  }
  T((x0 + x1) / 2, y0 + 62, [原子序数 (Z)], size: 12pt, weight: "bold")
  draw.content(P(45, 390), text(size: 12pt, weight: "bold", rotate(-90deg, reflow: true)[中子数 (n)]), anchor: "center")

  // 核素：名称、Z、n
  // (label, Z, n, dx, dy 偏移像素)
  let nucs = (
    ("²³⁸U", 92, 146, 0, -18), ("²³⁴Th", 90, 144, -10, -12), ("²³⁴Pa", 91, 143, 14, 18),
    ("²³⁴U", 92, 142, 4, 16), ("²³⁰Th", 90, 140, 4, 16), ("²²⁶Ra", 88, 138, 0, -14),
    ("²²²Rn", 86, 136, 14, 14), ("²¹⁸Po", 84, 134, 14, 14), ("²¹⁴Pb", 82, 132, -6, -12),
    ("²¹⁴Bi", 83, 131, 12, 16), ("²¹⁴Po", 84, 130, 18, 16), ("²¹⁰Pb", 82, 128, -4, -14),
    ("²¹⁰Bi", 83, 127, 12, 14), ("²¹⁰Po", 84, 126, 18, 14), ("²⁰⁶Pb", 82, 124, 0, 14),
  )
  // 先画所有箭头，再画文字
  // α 衰变：Z-2, n-2
  for (Z, n) in ((92, 146), (90, 144), (92, 142), (90, 140), (88, 138), (86, 136), (84, 134), (84, 130), (82, 128), (84, 126)) {
    // 箭头从 (Z,n) 指向 (Z-2,n-2)，略微缩短以留出文字
    let sx = px(Z) - 14
    let sy = py(n) + 10
    let ex = px(Z - 2) + 14
    let ey = py(n - 2) - 10
    arrow(ex, ey, sx, sy, green)
  }
  // β 衰变：Z+1, n-1（同质量数，n 减 1）
  for (Z, n) in ((90, 144), (91, 143), (82, 132), (83, 131), (82, 128), (83, 127)) {
    let sx = px(Z) + 18
    let sy = py(n) - 2
    let ex = px(Z + 1) - 18
    let ey = py(n - 1) - 2
    arrow(ex, ey, sx, sy, red)
  }

  for (lab, Z, n, dx, dy) in nucs {
    T(px(Z) + dx, py(n) + dy, lab, size: 11pt)
  }

  // 图例（右下）
  // α decay
  draw.line(P(700, 542), P(758, 520), stroke: (paint: green, thickness: 2.4pt))
  draw.line(P(700, 542), P(718, 548), stroke: (paint: green, thickness: 2.4pt))
  draw.line(P(700, 542), P(714, 530), stroke: (paint: green, thickness: 2.4pt))
  T(775, 530, [α 衰变], size: 12pt, anchor: "west")
  // β decay
  draw.line(P(700, 590), P(758, 582), stroke: (paint: red, thickness: 2.4pt))
  draw.line(P(700, 590), P(716, 600), stroke: (paint: red, thickness: 2.4pt))
  draw.line(P(700, 590), P(718, 584), stroke: (paint: red, thickness: 2.4pt))
  T(775, 586, [β 衰变], size: 12pt, anchor: "west")
})
