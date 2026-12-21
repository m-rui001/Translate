#import "@preview/cetz:0.5.3": canvas
#let accent = rgb("#16283f")
#let accent2 = rgb("#2f5d86")
#let fig51 = {
  canvas({
    import "@preview/cetz:0.5.3": draw
    import draw: *
    let c = accent
    let g = luma(110)
    content((0, 1.85), text(size: 9pt, fill: c)[B（熵反转处的边界条件）], stroke: none)
    // 中央边界
    line((0, 0.45), (0, 1.25), stroke: c + 1.1pt)
    // 左右熵增箭头
    line((0, 0.85), (-4.2, 0.85), stroke: (paint: c, thickness: 0.9pt), dash: "dashed", mark: (end: ">", fill: c, scale: 0.65))
    line((0, 0.85), (4.2, 0.85), stroke: (paint: c, thickness: 0.9pt), dash: "dashed", mark: (end: ">", fill: c, scale: 0.65))
    content((-2.8, 1.18), text(size: 8.4pt, fill: c)[熵增], stroke: none)
    content((2.8, 1.18), text(size: 8.4pt, fill: c)[熵增], stroke: none)
    // 事件序列 x2 x1 | y1 y2
    content((-2.1, -0.35), text(size: 9.2pt, fill: c)[…], stroke: none)
    content((-1.45, -0.35), text(size: 9.2pt, fill: c)[$x_2$], stroke: none)
    content((-0.65, -0.35), text(size: 9.2pt, fill: c)[$x_1$], stroke: none)
    content((0.05, -0.35), text(size: 9.2pt, fill: g)[|], stroke: none)
    content((0.75, -0.35), text(size: 9.2pt, fill: c)[$y_1$], stroke: none)
    content((1.55, -0.35), text(size: 9.2pt, fill: c)[$y_2$], stroke: none)
    content((2.2, -0.35), text(size: 9.2pt, fill: c)[…], stroke: none)
    // 宇宙标签
    content((-1.6, -1.12), text(size: 9pt, fill: c)[U1], stroke: none)
    content((1.5, -1.12), text(size: 9pt, fill: c)[U2], stroke: none)
    line((-2.2, -0.95), (-0.25, -0.95), stroke: g + 0.5pt)
    line((0.25, -0.95), (2.2, -0.95), stroke: g + 0.5pt)
    content((0, -1.75), text(size: 7.6pt, fill: g)[B 处熵达到极小值；远离 B 的两个方向上熵都增加], stroke: none)
  })
}
