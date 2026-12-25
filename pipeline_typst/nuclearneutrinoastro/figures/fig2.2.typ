// 图 2.2　s 过程、r 过程和 p 过程元素的丰度分布（相对 Si = 10^6）
// 手写 CeTZ 矢量重绘：横轴原子质量数 A（70–210），纵轴对数丰度（10^-6–10^2）。
// 虚线 = s 过程（空心圆图例），点划线 = r 过程（空心方框图例），实线 = p 过程（实心圆图例）。
#set page(width: 14.5cm, height: 17.8cm, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#1a1a1a")
#let X(m) = 1.30 + (m - 70) / 140 * 12.5
#let Y(l) = 1.05 + (l + 6) / 8 * 14.6

#context canvas({
  draw.rect((0cm, 0cm), (14.5cm, 17.8cm), fill: white, stroke: none)
  // 坐标框与刻度
  draw.rect((X(70), Y(-6)), (X(210), Y(2)), stroke: 1pt + ink)
  for k in range(8) {
    let m = 70 + 20 * k
    if m > 70 {
      draw.line((X(m), Y(-6)), (X(m), Y(-6) + 0.14), stroke: 0.9pt + ink)
      draw.line((X(m), Y(2)), (X(m), Y(2) - 0.14), stroke: 0.9pt + ink)
    }
    draw.content((X(m), Y(-6) - 0.42), text(size: 10pt)[#m])
  }
  draw.content(((X(70) + X(210)) / 2, 0.22), text(size: 11pt, style: "italic")[原子质量 A])
  for l in range(-6, 3) {
    if l > -6 {
      draw.line((X(70), Y(l)), (X(70) + 0.14, Y(l)), stroke: 0.9pt + ink)
      draw.line((X(210), Y(l)), (X(210) - 0.14, Y(l)), stroke: 0.9pt + ink)
    }
    draw.content((X(70) - 0.62, Y(l)), text(size: 10pt)[$10^#l$])
  }
  draw.content((0.25, (Y(-6) + Y(2)) / 2), rotate(-90deg, reflow: true, text(size: 10.5pt, style: "italic")[相对于硅的丰度 = $10^6$]))

  // ---------- 三条丰度曲线（数据点由原图量取） ----------
  // s 过程（虚线）：A≈86 峰、A≈138 峰，并在 A→210 处陡升
  let s-data = (
    (70, 1.02), (74, 0.95), (78, 0.92), (82, 1.05), (85, 1.22), (88, 1.30),
    (90, 1.05), (93, 0.45), (96, -0.15), (100, -0.55), (104, -0.75),
    (108, -0.95), (112, -0.85), (116, -0.55), (119, -0.75), (122, -0.82),
    (126, -0.72), (130, -0.65), (133, -0.45), (136, 0.35), (138, 0.45),
    (140, 0.25), (142, -0.35), (145, -0.7), (148, -1.05), (152, -1.35),
    (156, -1.65), (160, -1.85), (165, -2.05), (170, -2.18), (175, -2.22),
    (180, -2.20), (185, -2.15), (190, -2.18), (195, -2.15), (200, -1.95),
    (204, -1.15), (206, 0.2), (208, 0.6), (210, 0.55),
  )
  // r 过程（点划线）：A≈89 峰、A≈132 峰、A≈142 峰、A≈194 峰
  let r-data = (
    (70, 0.65), (74, 0.72), (80, 0.9), (84, 1.05), (88, 1.25), (89, 1.30),
    (91, 0.75), (94, 0.4), (98, 0.2), (102, -0.15), (106, -0.45),
    (110, -0.35), (112, -0.42), (115, -0.85), (118, -0.82), (122, -0.72),
    (126, -0.55), (129, 0.15), (132, 0.62), (133, 0.66), (135, 0.35),
    (137, 0.25), (139, 0.35), (142, 0.42), (144, 0.2), (148, -0.35),
    (152, -0.9), (156, -1.35), (162, -1.42), (168, -1.50), (175, -1.55),
    (182, -1.50), (188, -1.15), (194, -0.55), (196, -0.68), (200, -1.05),
    (205, -1.35), (210, -1.65),
  )
  // p 过程（实线）：整体低约 3 个量级
  let p-data = (
    (78, -0.10), (82, -0.72), (88, -0.72), (92, -0.52), (96, -0.12),
    (101, -0.60), (105, -1.15), (108, -1.83), (110, -1.75), (112, -1.92),
    (114, -1.52), (116, -1.42), (118, -1.80), (121, -2.16), (125, -2.30),
    (128, -2.35), (132, -2.55), (136, -2.64), (140, -2.52), (144, -2.15),
    (148, -2.52), (150, -2.92), (153, -3.60), (156, -3.66), (160, -3.52),
    (164, -3.49), (170, -3.46), (176, -3.44), (180, -3.52), (184, -3.74),
    (188, -3.82), (192, -3.66), (196, -3.25), (198, -3.18),
  )

  let draw-curve(data, st) = {
    let pts = ()
    for p in data { pts.push((X(p.at(0)), Y(p.at(1)))) }
    for i in range(pts.len() - 1) { draw.line(pts.at(i), pts.at(i + 1), stroke: st) }
  }
  draw-curve(r-data, (paint: ink, thickness: 1.1pt, dash: (array: (4pt, 2pt, 1pt, 2pt))))
  draw-curve(s-data, (paint: ink, thickness: 1.1pt, dash: (array: (4pt, 2.2pt))))
  draw-curve(p-data, 1.2pt + ink)

  // ---------- 特殊点：133La（实心圆）与 130Ta（空心圆） ----------
  draw.circle((X(136.5), Y(-3.26)), radius: 0.075, fill: ink)
  draw.content((X(133), Y(-3.26)), text(size: 10pt)[$""^133 "La"$], anchor: "east")
  draw.circle((X(178.5), Y(-5.72)), radius: 0.075, stroke: 0.9pt + ink, fill: white)
  draw.content((X(175), Y(-5.65)), text(size: 10pt)[$""^130 "Ta"$], anchor: "east")

  // ---------- 图例（绘图区内左下，位于曲线下方） ----------
  let ly0 = -3.0
  draw.circle((X(82), Y(ly0 - 0.05)), radius: 0.075, stroke: 1pt + ink, fill: white)
  draw.line((X(87), Y(ly0)), (X(112), Y(ly0)), stroke: (paint: ink, thickness: 1.1pt, dash: (array: (4pt, 2.2pt))))
  draw.content((X(114), Y(ly0)), text(size: 11pt, style: "italic")[S 过程], anchor: "west")
  draw.rect((X(82) - 0.075, Y(ly0 - 0.75) - 0.075), (X(82) + 0.075, Y(ly0 - 0.75) + 0.075), stroke: 1pt + ink, fill: white)
  draw.line((X(87), Y(ly0 - 0.75)), (X(112), Y(ly0 - 0.75)), stroke: (paint: ink, thickness: 1.1pt, dash: (array: (4pt, 2pt, 1pt, 2pt))))
  draw.content((X(114), Y(ly0 - 0.75)), text(size: 11pt, style: "italic")[R 过程], anchor: "west")
  draw.circle((X(82), Y(ly0 - 1.5)), radius: 0.075, fill: ink)
  draw.line((X(87), Y(ly0 - 1.5)), (X(112), Y(ly0 - 1.5)), stroke: 1.2pt + ink)
  draw.content((X(114), Y(ly0 - 1.5)), text(size: 11pt, style: "italic")[P 过程], anchor: "west")
})
