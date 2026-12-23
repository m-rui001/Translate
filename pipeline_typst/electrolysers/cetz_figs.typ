#import "@preview/chemformula:0.1.3": ch as chem

// CeTZ 重绘的关键示意图（中文标注，对照原书图）
// 原书：J.W. Haverkort, Electrolysers, Fuel Cells and Batteries: Analytical modelling
#import "@preview/cetz:0.5.3": canvas, draw

#let c-ink = rgb("#1b1b1b")
#let c-blue = rgb("#6fa8dc")
#let c-blue-d = rgb("#2f5f8f")
#let c-blue-l = rgb("#d6e6f4")
#let c-orange = rgb("#f3b183")
#let c-orange-d = rgb("#a85a2a")
#let c-grey = rgb("#e6e6e6")
#let c-grey-d = rgb("#5a5a5a")

#let _arrow(a, b, color: c-ink, thickness: 0.8pt, scale: 0.65) = {
  draw.line(a, b, stroke: thickness + color,
    mark: (end: (symbol: "stealth", fill: color, scale: scale)))
}

#let _darrow(a, b, color: c-ink, thickness: 0.65pt, scale: 0.55) = {
  draw.line(a, b, stroke: thickness + color,
    mark: (start: (symbol: "stealth", fill: color, scale: scale),
           end: (symbol: "stealth", fill: color, scale: scale)))
}

// ---------- 图 1.2：一般电化学电池示意 ----------
#let fig12-cell() = canvas(length: 1cm, {
  import draw: *
  // 电池主体（阳极—电解质—阴极）
  rect((0.65, 1.25), (1.05, 4.15), fill: rgb("#2f5f8f"), stroke: 0.7pt + c-ink)
  rect((1.05, 1.25), (2.75, 4.15), fill: c-orange, stroke: 0.7pt + c-ink)
  rect((2.75, 1.25), (9.05, 4.15), fill: c-grey, stroke: 0.7pt + c-ink)
  rect((9.05, 1.25), (10.75, 4.15), fill: c-blue-l, stroke: 0.7pt + c-ink)
  rect((10.75, 1.25), (11.15, 4.15), fill: rgb("#2f5f8f"), stroke: 0.7pt + c-ink)
  // 膜/隔膜
  line((5.90, 1.25), (5.90, 4.15), stroke: (paint: c-ink, thickness: 1.0pt, dash: "dashed"))
  // 外电路：电子由阳极流向阴极
  line((0.85, 4.15), (0.85, 5.35), (10.95, 5.35), (10.95, 4.15),
    stroke: 1.1pt + c-ink)
  _arrow((2.4, 5.35), (3.5, 5.35), thickness: 1.1pt)
  content((4.35, 5.72), text(size: 9pt)[电子 $e^-$], anchor: "center")
  // 电流方向与离子电流
  _arrow((3.3, 2.80), (4.8, 2.80), color: c-blue-d, thickness: 1.1pt)
  content((5.05, 2.80), text(size: 9pt, fill: c-blue-d)[离子电流 $bold(i)$，电场 $bold(E)$], anchor: "west")
  content((1.90, 3.50), text(size: 9.5pt, weight: "bold", fill: rgb("#7a3b12"))[阳极], anchor: "center")
  content((1.90, 2.95), text(size: 8.2pt, fill: rgb("#7a3b12"))[氧化反应], anchor: "center")
  content((9.90, 3.50), text(size: 9.5pt, weight: "bold", fill: rgb("#173f66"))[阴极], anchor: "center")
  content((9.90, 2.95), text(size: 8.2pt, fill: rgb("#173f66"))[还原反应], anchor: "center")
  content((4.35, 3.55), text(size: 9pt)[电解质：离子导体], anchor: "center")
  content((5.90, 1.90), text(size: 8.2pt)[膜/隔膜], anchor: "center")
  content((7.55, 3.55), text(size: 9pt)[电解质：离子导体], anchor: "center")
  // 电池电压
  _darrow((0.65, 4.55), (11.15, 4.55), color: c-grey-d, thickness: 0.6pt)
  content((5.90, 4.68), text(size: 8.4pt, fill: c-grey-d)[$V_("cell")$], anchor: "south")
  // 下方标注
  content((1.90, 0.78), text(size: 8.6pt)[阳极：还原剂被氧化], anchor: "center")
  content((9.90, 0.78), text(size: 8.6pt)[阴极：氧化剂被还原], anchor: "center")
  content((5.90, 0.78), text(size: 8.6pt)[电子经外电路由阳极流向阴极], anchor: "center")
})

// ---------- 图 2.1：电极附近边界层浓度分布 ----------
#let fig21-layer() = canvas(length: 1cm, {
  import draw: *
  // 坐标轴
  _arrow((0.85, 0.70), (9.15, 0.70), thickness: 0.9pt)
  _arrow((0.85, 0.70), (0.85, 4.55), thickness: 0.9pt)
  content((9.35, 0.70), text(size: 10pt)[$x$], anchor: "west")
  content((0.85, 4.85), text(size: 10pt)[$c$], anchor: "center")
  // 边界层分界
  line((4.85, 0.70), (4.85, 4.25), stroke: (paint: luma(175), thickness: 0.6pt, dash: "dashed"))
  content((4.85, 0.42), text(size: 9pt)[$x = delta$], anchor: "center")
  // 浓度曲线
  line((0.85, 1.35), (4.85, 3.75), stroke: 1.9pt + rgb("#9fc5e8"))
  line((4.85, 3.75), (8.95, 3.75), stroke: 1.9pt + rgb("#9fc5e8"))
  // 标注
  content((0.55, 1.35), text(size: 9.5pt)[$c_0$], anchor: "east")
  content((7.25, 4.10), text(size: 9.5pt)[$c_("eq")$], anchor: "center")
  content((2.55, 4.05), text(size: 9.2pt)[边界层（$x < delta$）], anchor: "center")
  content((7.25, 2.85), text(size: 9.2pt)[主体溶液], anchor: "center")
  content((7.25, 2.28), text(size: 8.6pt)[（完全混合）], anchor: "center")
  content((2.45, 2.42), text(size: 9.2pt)[$c(x)$], anchor: "center")
  content((1.65, 0.42), text(size: 8.4pt)[电极表面], anchor: "center")
})

// ---------- 图 5.5：PEM 燃料电池中的电渗拖曳与扩散 ----------
#let fig55-pem() = canvas(length: 1cm, {
  import draw: *
  // 电池主体
  rect((0.55, 0.60), (0.85, 2.85), fill: rgb("#2f5f8f"), stroke: 0.7pt + c-ink)
  rect((0.85, 0.60), (2.45, 2.85), fill: c-orange, stroke: 0.7pt + c-ink)
  rect((2.45, 0.60), (8.75, 2.85), fill: c-grey, stroke: 0.7pt + c-ink)
  rect((8.75, 0.60), (10.35, 2.85), fill: c-blue-l, stroke: 0.7pt + c-ink)
  rect((10.35, 0.60), (10.65, 2.85), fill: rgb("#2f5f8f"), stroke: 0.7pt + c-ink)
  // 界面虚线
  line((2.20, 0.60), (2.20, 2.85), stroke: (paint: c-ink, thickness: 0.8pt, dash: "dashed"))
  line((9.00, 0.60), (9.00, 2.85), stroke: (paint: c-ink, thickness: 0.8pt, dash: "dashed"))
  // 上方电极名称
  content((1.65, 3.25), text(size: 10.5pt, weight: "bold", fill: rgb("#7a3b12"))[阳极], anchor: "center")
  content((9.55, 3.25), text(size: 10.5pt, weight: "bold", fill: rgb("#173f66"))[阴极], anchor: "center")
  // 质子电渗拖曳
  _arrow((3.15, 2.08), (5.55, 2.08), thickness: 1.3pt)
  content((3.35, 2.40), text(size: 10pt)[$chem("H+")$], anchor: "center")
  content((4.35, 1.63), text(size: 9pt)[电渗拖曳], anchor: "center")
  // 水的反扩散
  _arrow((8.05, 1.22), (5.65, 1.22), thickness: 1.3pt)
  content((7.85, 1.52), text(size: 10pt)[$chem("H2O")$], anchor: "center")
  content((6.85, 0.86), text(size: 9pt)[扩散], anchor: "center")
  // 膜区标注
  content((5.60, 3.83), text(size: 8.6pt, fill: c-grey-d)[灰色区域为质子交换膜], anchor: "center")
})

// ---------- 图 7.1：通用氧化还原液流电池 ----------
#let fig71-rfb() = canvas(length: 1cm, {
  import draw: *
  // 两侧电解液储罐
  rect((0.45, 2.35), (2.60, 4.35), fill: c-orange, stroke: 1.0pt + c-ink, radius: 0.35)
  rect((9.95, 2.35), (12.10, 4.35), fill: c-blue-l, stroke: 1.0pt + c-ink, radius: 0.35)
  content((1.525, 3.35), text(size: 8.8pt)[负极 \ 电解液], anchor: "center")
  content((11.025, 3.35), text(size: 8.8pt)[正极 \ 电解液], anchor: "center")
  // 中间电池：流场—阳极—膜—阴极—流场
  rect((4.75, 1.35), (5.30, 4.95), fill: c-grey, stroke: 0.8pt + c-ink)
  rect((5.30, 1.95), (5.95, 4.65), fill: c-orange, stroke: 0.8pt + c-ink)
  rect((5.95, 1.95), (6.25, 4.65), fill: rgb("#8c8c8c"), stroke: 0.8pt + c-ink)
  rect((6.25, 1.95), (6.90, 4.65), fill: c-blue-l, stroke: 0.8pt + c-ink)
  rect((6.90, 1.35), (7.45, 4.95), fill: c-grey, stroke: 0.8pt + c-ink)
  // 竖排标注
  content((5.025, 3.15), text(size: 8pt)[流 \ 场], anchor: "center")
  content((5.625, 3.30), text(size: 8pt)[阳 \ 极], anchor: "center")
  content((6.575, 3.30), text(size: 8pt)[阴 \ 极], anchor: "center")
  content((7.175, 3.15), text(size: 8pt)[流 \ 场], anchor: "center")
  // 左侧回路（橙色）
  line((1.525, 4.35), (1.525, 6.15), (5.025, 6.15), (5.025, 4.95),
    stroke: 1.8pt + c-orange-d)
  line((1.525, 2.35), (1.525, 0.95), (5.025, 0.95), (5.025, 1.35),
    stroke: 1.8pt + c-orange-d)
  _arrow((5.025, 1.45), (5.025, 2.15), color: c-orange-d, thickness: 1.4pt)
  circle((3.30, 0.95), radius: 0.36, fill: white, stroke: 1.2pt + c-orange-d)
  content((3.30, 0.95), text(size: 8pt)[泵], anchor: "center")
  // 右侧回路（蓝色）
  line((11.025, 4.35), (11.025, 6.15), (7.175, 6.15), (7.175, 4.95),
    stroke: 1.8pt + c-blue-d)
  line((11.025, 2.35), (11.025, 0.95), (7.175, 0.95), (7.175, 1.35),
    stroke: 1.8pt + c-blue-d)
  _arrow((7.175, 1.45), (7.175, 2.15), color: c-blue-d, thickness: 1.4pt)
  circle((9.25, 0.95), radius: 0.36, fill: white, stroke: 1.2pt + c-blue-d)
  content((9.25, 0.95), text(size: 8pt)[泵], anchor: "center")
  // 膜
  _arrow((6.10, 0.70), (6.10, 1.55), thickness: 1.0pt)
  content((6.10, 0.38), text(size: 8.8pt)[膜], anchor: "center")
})

// ---------- 图 8.3：8 µm/2 µm 方形固体–孔隙周期结构（二维截面） ----------
#let fig83-periodic() = canvas(length: 1cm, {
  import draw: *
  let sq = 1.34       // 8 µm 对应长度
  let gap = 0.335     // 2 µm 对应长度
  let x0 = 2.95
  let y0 = 0.55
  for i in range(3) {
    for j in range(3) {
      let x = x0 + i * (sq + gap)
      let y = y0 + j * (sq + gap)
      rect((x, y), (x + sq, y + sq), fill: rgb("#5b94c9"), stroke: 0.5pt + rgb("#2b5d8f"))
    }
  }
  // 水平输运方向
  _darrow((0.75, 3.22), (2.35, 3.22), thickness: 1.4pt)
  content((1.55, 3.70), text(size: 10pt, weight: "bold")[输运方向], anchor: "center")
  // 8 µm 尺寸标注（顶部第一块）
  let x_top = x0 + (sq + gap)
  _darrow((x_top, y0 + 2 * (sq + gap) + sq + 0.55),
          (x_top + sq, y0 + 2 * (sq + gap) + sq + 0.55),
          thickness: 0.6pt)
  content((x_top + sq / 2, y0 + 2 * (sq + gap) + sq + 0.90),
          text(size: 9pt)[$8$ µm], anchor: "center")
  // 2 µm 孔隙标注（顶部同排相邻块之间）
  _darrow((x_top + sq, y0 + 2 * (sq + gap) + sq + 0.55),
          (x_top + sq + gap, y0 + 2 * (sq + gap) + sq + 0.55),
          thickness: 0.6pt, scale: 0.4)
  content((x_top + sq + gap / 2, y0 + 2 * (sq + gap) + sq + 0.95),
          text(size: 8.4pt)[$2$ µm], anchor: "center")
  // 左侧竖向尺寸标注
  let x_dim = x0 - 0.30
  _darrow((x_dim, y0 + 2 * (sq + gap)), (x_dim, y0 + 2 * (sq + gap) + sq), thickness: 0.6pt)
  content((x_dim - 0.50, y0 + 2 * (sq + gap) + sq / 2),
          text(size: 8.4pt)[$8$ µm], anchor: "center")
})

// ---------- 图 1.3：电极–电解质界面处的通量与电流密度 ----------
#let fig13-interface() = canvas(length: 1cm, {
  import draw: *
  // 两侧电极表面
  line((2.2, 0.45), (2.2, 2.75), stroke: 1.3pt + luma(90))
  line((8.8, 0.45), (8.8, 2.75), stroke: 1.3pt + luma(90))
  content((2.2, 3.10), text(size: 9.5pt, weight: "bold")[阳极], anchor: "center")
  content((8.8, 3.10), text(size: 9.5pt, weight: "bold")[阴极], anchor: "center")
  // 左侧（阳极）：法向、电子电流、产物通量
  _arrow((1.15, 2.30), (2.20, 2.30), thickness: 0.9pt)
  content((1.68, 2.55), text(size: 8.8pt)[$hat(n)$], anchor: "center")
  _arrow((1.15, 1.68), (2.20, 1.68), thickness: 0.9pt)
  content((1.68, 1.35), text(size: 8.8pt)[$bold(j)$], anchor: "center")
  _arrow((1.15, 0.98), (2.20, 0.98), thickness: 0.9pt)
  content((1.68, 0.68), text(size: 8.8pt)[$bold(N)$], anchor: "center")
  content((0.72, 2.30), text(size: 8.2pt)[$0 < j_(perp, "a")$], anchor: "east")
  // 中间：离子电流
  _arrow((3.35, 1.48), (7.65, 1.48), color: c-blue-d, thickness: 1.1pt)
  content((5.50, 1.78), text(size: 9pt, fill: c-blue-d)[$bold(i)$], anchor: "center")
  // 右侧（阴极）
  _arrow((9.85, 2.30), (8.80, 2.30), thickness: 0.9pt)
  content((9.32, 2.55), text(size: 8.8pt)[$hat(n)$], anchor: "center")
  _arrow((9.85, 1.68), (8.80, 1.68), thickness: 0.9pt)
  content((9.32, 1.35), text(size: 8.8pt)[$bold(j)$], anchor: "center")
  _arrow((9.85, 0.98), (8.80, 0.98), thickness: 0.9pt)
  content((9.32, 0.68), text(size: 8.8pt)[$bold(N)$], anchor: "center")
  content((10.28, 2.30), text(size: 8.2pt)[$j_(perp, "c") < 0$], anchor: "west")
})
