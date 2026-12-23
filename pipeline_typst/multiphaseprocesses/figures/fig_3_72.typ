// =====================================================================
// 图 3.72 —— 传质系数与扩散系数的关系（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_72.png（772×560 px）
//
// 画面内容：
//   * 横轴：扩散系数 D（0～1E-08 m² s⁻¹）；纵轴：传质系数（0～3E-04 m s⁻¹）；
//   * 三组数据：Water @ T=25°C（蓝色圆）、Water @ T=40°C（蓝色菱形）、
//     n-dodecane @ T=90°C（橙色三角）；各点旁标注气体 N₂/O₂/H₂/He；
//   * 一条实线和一条虚线为两套模型的关联曲线（自原点起，随 D 上升）；
//   * 左上角圆角图例框。
// 数据点坐标按原图像素逐点量取后换算为物理量。
// 坐标沿用原图像素值（左上原点，y 向下），经 P(x,y) 换算为画布坐标。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：按原图 772:560 比例，宽 19 cm
#let u = 19 / 772
#set page(width: 19cm, height: 560 * u * 1cm, margin: 0pt, background: rect(width: 100%, height: 100%, fill: white))
#set text(font: ("Noto Sans SC", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// 调色板（取自原图）
#let c-blue   = rgb("#08A8E0") // 水体系数据点
#let c-orange = rgb("#F89520") // 正十二烷体系数据点
#let c-ink    = rgb("#1A1A1A") // 坐标轴与文字
#let c-curve  = rgb("#2A2A2A") // 关联曲线

// 绘图区几何常量（原图像素）
#let x0 = 165    // 横轴左端（D = 0）x
#let x1 = 726    // 横轴右端（D = 1E-08）x
#let y0 = 460    // 纵轴下端（0）y
#let y1 = 25     // 纵轴上端（3E-04）y

// 物理量 → 画布坐标：d 以 1E-09 m²/s 为单位，cap 为传质系数（以 1E-05 m/s 为单位）
#let pt(d, cap) = P(x0 + (d / 10) * (x1 - x0), y0 - (cap / 30) * (y0 - y1))

// 数据点绘制函数
#let circle-pt(d, cap) = {
  let (x, y) = pt(d, cap)
  draw.circle((x, y), radius: 6.2 * u, fill: c-blue, stroke: stroke(paint: c-ink, thickness: 1.2pt))
}
#let diamond-pt(d, cap) = {
  let (x, y) = pt(d, cap)
  let s = 7.0 * u
  draw.line((x, y - s), (x + s, y), (x, y + s), (x - s, y), close: true, fill: c-blue, stroke: stroke(paint: c-ink, thickness: 1.2pt))
}
#let triangle-pt(d, cap) = {
  let (x, y) = pt(d, cap)
  // 画布 y 向上：顶点取 y + 8.3（屏幕上 8.3 px 偏上），底边取 y - 6.7
  draw.line((x, y + 8.3 * u), (x - 9 * u, y - 6.7 * u), (x + 9 * u, y - 6.7 * u), close: true, fill: c-orange, stroke: stroke(paint: c-ink, thickness: 1.8pt))
}

// 标注文字（气体名称，含下标）
#let gas(x, y, body) = {
  draw.content(P(x, y), box(inset: 0pt, text(size: 13.5pt, fill: c-ink, body)))
}

// 平滑曲线（折线采样，自 (d, cap) 列表）
#let curve(pts, dash: none) = {
  let st = if dash == none {
    stroke(paint: c-curve, thickness: 1.7pt)
  } else {
    stroke(paint: c-curve, thickness: 2.0pt, dash: (7pt, 5pt))
  }
  draw.line(..pts.map(p => pt(p.at(0), p.at(1))), stroke: st, fill: none)
}

#canvas({
  // 铺满整页的白色矩形，固定画布边界
  draw.rect(P(0, 0), P(772, 560), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 1. 关联曲线（先画，使数据点覆盖其上）
  // -------------------------------------------------------------------
  // 虚线：上方的关联线（自原点起快速上升，后趋缓；按原图逐点量取）
  curve(((0.1, 0.4), (0.27, 1.03), (0.62, 1.72), (0.98, 2.21), (1.34, 2.62), (1.69, 3.03), (2.23, 3.52), (2.59, 3.79), (2.94, 4.07), (3.48, 4.41), (4.01, 4.69), (4.72, 5.10), (5.26, 5.31), (5.97, 5.66), (6.33, 5.86), (7.40, 6.28), (8.11, 6.55), (9.54, 7.03), (9.89, 7.17), (10, 7.22)), dash: true)
  // 实线：下方的关联线（近似线性）
  curve(((0.1, 0.05), (1, 0.49), (2, 0.99), (4, 1.98), (6, 2.97), (8, 3.96), (10, 4.95)))

  // -------------------------------------------------------------------
  // 2. 坐标框与刻度
  // -------------------------------------------------------------------
  draw.rect(P(x0, y1), P(x1, y0), stroke: stroke(paint: c-ink, thickness: 1.2pt), fill: none)
  // 纵轴刻度（0 ~ 3E-04，步长 5E-05），刻度线向内
  let ylabels = ("0.0E+00", "5.0E-05", "1.0E-04", "1.5E-04", "2.0E-04", "2.5E-04", "3.0E-04")
  for i in range(7) {
    let y = y0 - i * (y0 - y1) / 6
    draw.line(P(x0, y), P(x0 + 13, y), stroke: stroke(paint: c-ink, thickness: 1.2pt))
    draw.content(P(x0 - 16, y), box(inset: 0pt, text(weight: "bold", size: 15pt, fill: c-ink, ylabels.at(i))), anchor: "east")
  }
  // 横轴刻度（0 ~ 1E-08，步长 2E-09），刻度线向内
  let xlabels = ("0", "2E-09", "4E-09", "6E-09", "8E-09", "1E-08")
  for i in range(6) {
    let x = x0 + i * (x1 - x0) / 5
    draw.line(P(x, y0), P(x, y0 - 13), stroke: stroke(paint: c-ink, thickness: 1.2pt))
    draw.content(P(x, y0 + 32), box(inset: 0pt, align(center, text(weight: "bold", size: 15pt, fill: c-ink, xlabels.at(i)))))
  }
  // 纵轴标题（旋转 90°）
  draw.content(
    P(25.5, (y0 + y1) / 2 + 10),
    box(inset: 0pt, rotate(-90deg, reflow: true, text(weight: "bold", size: 16pt, fill: c-ink, [Mass transfer coefficient [m s#super[−1]]]))),
  )
  // 横轴标题
  draw.content(
    P(443, 535),
    box(inset: 0pt, text(weight: "bold", size: 17pt, fill: c-ink, [Diffusion coefficient [m#super[2] s#super[−1]]])),
  )

  // -------------------------------------------------------------------
  // 3. 数据点（Water @ 25°C：圆点）
  // -------------------------------------------------------------------
  circle-pt(2.105, 9.13)  // N₂
  circle-pt(2.458, 9.13)  // O₂
  circle-pt(4.633, 16.69) // H₂
  circle-pt(6.969, 18.78) // He
  // 数据点（Water @ 40°C：菱形）
  diamond-pt(3.282, 7.945) // N₂
  diamond-pt(3.316, 9.99)  // N₂（原图左侧上方另有该点）
  diamond-pt(3.797, 10.555) // O₂
  diamond-pt(7.202, 14.626) // H₂
  // 数据点（n-dodecane @ 90°C：三角）
  triangle-pt(9.60, 25.7) // H₂

  // -------------------------------------------------------------------
  // 4. 各数据点的气体标注（位置按原图）
  // -------------------------------------------------------------------
  gas(258.5, 330, [N#sub[2]])
  gas(307, 307.5, [O#sub[2]])
  gas(348.5, 292, [N#sub[2]])
  gas(400.5, 309.5, [O#sub[2]])
  gas(400, 221, [H#sub[2]])
  gas(374, 349.5, [N#sub[2]])
  gas(595, 251, [H#sub[2]])
  gas(536, 187.5, [He])
  gas(675, 90, [H#sub[2]])

  // -------------------------------------------------------------------
  // 5. 图例框（左上角圆角矩形）
  // -------------------------------------------------------------------
  draw.rect(P(193, 37), P(538, 162), radius: 8 * u, stroke: stroke(paint: c-ink, thickness: 1.8pt), fill: none)
  // 第一项：蓝圆 — Water @ T=25°C
  let lx = 237 * u
  let (_, l1) = P(237, 62.5)
  draw.circle((lx, l1), radius: 8.5 * u, fill: c-blue, stroke: stroke(paint: c-ink, thickness: 1.8pt))
  draw.content(P(256, 62.5), box(inset: 0pt, text(size: 14pt, fill: c-ink, [Water @ T=25°C])), anchor: "west")
  // 第二项：蓝菱形 — Water @ T=40°C
  let (_, l2) = P(237, 100)
  let s = 10.5 * u
  draw.line((lx, l2 - s), (lx + s, l2), (lx, l2 + s), (lx - s, l2), close: true, fill: c-blue, stroke: stroke(paint: c-ink, thickness: 1.8pt))
  draw.content(P(256, 100), box(inset: 0pt, text(size: 14pt, fill: c-ink, [Water @ T=40°C])), anchor: "west")
  // 第三项：橙三角（顶点向上）— n-dodecane @ T=90°C
  let (_, l3) = P(237, 139.5)
  draw.line((lx, l3 + 8.3 * u), (lx - 9 * u, l3 - 6.7 * u), (lx + 9 * u, l3 - 6.7 * u), close: true, fill: c-orange, stroke: stroke(paint: c-ink, thickness: 1.8pt))
  draw.content(P(256, 139.5), box(inset: 0pt, text(size: 14pt, fill: c-ink, [n-dodecane @ T=90°C])), anchor: "west")
})
