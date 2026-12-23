// =====================================================================
// 图 5.62 —— 不同流程方案的经济性评价（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_62.png（1059×346 px）
//
// 左图：预期生产成本（€/kg）随 n-十三醛/1-十二烯总收率（%）的散点分布：
//       * CSTR 方案（上方密集红色空心圆点群，收率约 75%–78%）；
//       * 反应器级联方案（下方密集红色空心圆点群，收率约 78%–81%）；
//       * 个别替代方案（左下角“Alternatives”单点）。
// 右图：16 个情景（S6 … S4）下两种方案的生产成本对比：
//       * 蓝色菱形 = CSTR；红色方块 = 反应器级联；两者用细竖线相连表示同一情景的差值。
// 说明：所有散点坐标均由原图逐点量取（像素坐标），由 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图比例 1059 : 346，宽 18 cm
#let u = 18 / 1059
#set page(width: 18cm, height: 346 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 配色（取自原图）
#let c-red = rgb("#EC2227") // 散点/方块红
#let c-blue = rgb("#18AEE4") // 菱形蓝
#let c-ink = rgb("#111111")
#let axis-stroke = stroke(paint: c-ink, thickness: 1pt)
#let tick-stroke = stroke(paint: c-ink, thickness: 0.9pt)

// 刻度文字（原图刻度数字为粗体）
#let tick(x, y, body, anchor: "center") = draw.content(
  P(x, y),
  text(size: 8.5pt, weight: "bold", fill: c-ink, body),
  anchor: anchor,
)
// 轴标题（粗体，可旋转）
#let axis-title(x, y, body, rot: 0deg) = {
  // 外层用零尺寸盒包裹，避免旋转文字参与画布边界计算而把整幅图挤偏；
  // 内层先排成自动宽度的一行，再整体旋转。
  let t = box(text(size: 10pt, weight: "bold", fill: c-ink, body))
  if rot == 0deg {
    draw.content(P(x, y), t, anchor: "center")
  } else {
    draw.content(P(x, y), rotate(rot, origin: center, reflow: true, t), anchor: "center")
  }
}
// 图内说明文字
#let caption(x, y, body, anchor: "center", size: 9pt) = draw.content(
  P(x, y),
  text(size: size, fill: c-ink, body),
  anchor: anchor,
)

// 红色空心圆散点（左图）
#let red-dot(x, y) = draw.circle(
  P(x, y),
  radius: 2.4 * u * 1cm,
  fill: none,
  stroke: stroke(paint: c-red, thickness: 0.85pt),
)

// 蓝色菱形（右图 CSTR）
#let blue-diamond(x, y, r: 4.2) = draw.line(
  P(x, y - r),
  P(x + r, y),
  P(x, y + r),
  P(x - r, y),
  close: true,
  fill: c-blue,
  stroke: stroke(paint: c-blue, thickness: 0.5pt),
)

// 红色方块（右图 Reactor cascade）
#let red-square(x, y, r: 3.3) = draw.rect(
  P(x - r, y - r),
  P(x + r, y + r),
  fill: c-red,
  stroke: none,
)

// @@ 主体 @@
#canvas({
  // 白色底，固定画布边界
  draw.rect((0pt, 0pt), (18cm, -346 * u * 1cm), fill: white, stroke: none)

  // ===================================================================
  // 一、左图：预期生产成本 vs 总收率
  //    坐标框：x 73 → 520（73% → 83%，5 个等距刻度），y 280 → 22（7.3 → 8.8 €/kg）
  // ===================================================================
  {
    let x0 = 73
    let x1 = 520
    let y0 = 280
    let y1 = 22
    // 坐标轴
    draw.line(P(x0, y1), P(x0, y0), stroke: axis-stroke)
    draw.line(P(x0, y0), P(x1, y0), stroke: axis-stroke)
    // x 轴刻度与标签（73%、76%、78%、81%、83%）
    let xt = ((73, "73%"), (185, "76%"), (296, "78%"), (408, "81%"), (520, "83%"))
    for (x, s) in xt {
      draw.line(P(x, y0), P(x, y0 + 6), stroke: tick-stroke)
      tick(x, y0 + 17, text(s))
    }
    axis-title((x0 + x1) / 2, 331, [Overall Yield n-Tridecanal / 1-Dodecene])
    // y 轴刻度与标签（7.3 … 8.8）
    let yt = ((280, "7.3"), (237, "7.55"), (194, "7.8"), (151, "8.05"), (108, "8.3"), (65, "8.55"), (22, "8.8"))
    for (y, s) in yt {
      draw.line(P(x0 - 6, y), P(x0, y), stroke: tick-stroke)
      tick(x0 - 9, y, text(s), anchor: "east")
    }
    axis-title(14, (y0 + y1) / 2, [Expected Production Cost [€/kg]], rot: -90deg)

    // --- 替代方案单点（左下角，红色空心圆）+ 文字说明 ---
    red-dot(92, 262)
    caption(150, 262, [Alternatives], anchor: "center")

    // --- CSTR 方案散点群（收率 75%–78%，成本 8.1–8.5 €/kg） ---
    // 最左端两个离散点 + 密集主群（逐点量取）
    let cstr-pts = (
      (138, 104), (147, 89), (153, 88), (153, 85), (160, 92), (162, 114), (162, 94),
      (172, 102), (174, 100), (176, 113), (177, 103), (178, 110), (178, 108),
      (180, 117), (183, 115), (183, 111), (185, 119), (186, 113), (189, 118),
      (191, 115), (191, 110), (194, 115), (194, 119), (198, 117), (198, 124),
      (198, 121), (203, 120), (203, 117), (206, 125), (208, 122), (208, 117),
      (209, 126), (212, 121), (213, 125), (216, 122), (216, 128), (218, 126),
      (220, 122), (223, 121), (223, 125), (226, 120), (227, 124), (230, 124),
      (231, 120), (231, 117), (232, 127), (234, 120), (235, 125), (238, 119),
      (239, 127), (239, 124), (240, 116), (241, 126), (243, 121),
    )
    for p in cstr-pts { red-dot(..p) }
    caption(206, 146, [Solutions with CSTR])

    // --- 反应器级联方案散点群（收率 78%–81%） ---
    let casc-pts = (
      (239, 212), (275, 179), (287, 185), (293, 189), (299, 188), (302, 193),
      (303, 191), (312, 200), (316, 204), (318, 201), (322, 204), (324, 208),
      (327, 205), (329, 209), (334, 210), (337, 215), (338, 212), (341, 219),
      (342, 213), (342, 216), (345, 223), (346, 215), (346, 220), (350, 223),
      (350, 218), (353, 217), (354, 224), (355, 221), (356, 217), (356, 154),
      (358, 224), (360, 220), (361, 216), (365, 218), (366, 184), (368, 216),
      (369, 223), (370, 221), (374, 222), (375, 219), (376, 216), (377, 181),
      (380, 219), (384, 216), (384, 220), (388, 218), (391, 215), (392, 218),
      (400, 198), (402, 216), (405, 204), (408, 216), (409, 213), (410, 204),
      (414, 215),
    )
    for p in casc-pts { red-dot(..p) }
    caption(388, 240, [Solutions with reactor cascade])
  }

  // ===================================================================
  // 二、右图：各情景下两种方案的生产成本对比
  //    坐标框：x 580 → 1046（16 个情景），y 280 → 22（6 → 10 €/kg）
  // ===================================================================
  {
    let x0 = 580
    let x1 = 1046
    let y0 = 280
    let y1 = 22
    draw.line(P(x0, y1), P(x0, y0), stroke: axis-stroke)
    draw.line(P(x0, y0), P(x1, y0), stroke: axis-stroke)
    // y 轴刻度 6、7、8、9、10
    for i in range(5) {
      let y = y0 - i * (y0 - y1) / 4
      draw.line(P(x0 - 6, y), P(x0, y), stroke: tick-stroke)
      tick(x0 - 9, y, text(str(6 + i)), anchor: "east")
    }
    axis-title(545, (y0 + y1) / 2, [Production cost [€/kg]], rot: -90deg)
    axis-title((x0 + x1) / 2, 331, [Scenario index])

    // 16 个情景：x 位置 + 情景标签 + CSTR（蓝菱形）/ 级联（红方块）成本坐标
    let data = (
      (595, "S6", 220.7, 245.5), (624, "S8", 203.4, 231.5),
      (653, "S15", 184.7, 214.6), (682, "S2", 181.7, 212.7),
      (711, "S7", 173.0, 205.0), (740, "S14", 168.8, 201.4),
      (769, "S1", 145.8, 182.4), (798, "S13", 143.0, 179.5),
      (827, "S10", 126.5, 164.5), (856, "S3", 121.2, 160.5),
      (885, "S5", 115.6, 155.4), (915, "S16", 115.0, 153.3),
      (944, "S11", 112.0, 152.9), (973, "S9", 83.4, 124.5),
      (1002, "S12", 75.7, 119.0), (1031, "S4", 54.5, 99.0),
    )
    for (x, s, yb, yr) in data {
      // 同一情景两方案之间用细竖线相连，直观显示成本差
      draw.line(P(x, yb), P(x, yr), stroke: stroke(paint: c-ink, thickness: 0.8pt))
      // 情景标签（略向轴下偏移；字号缩小以免相邻标签相碰）
      draw.content(P(x, y0 + 17), text(size: 7.4pt, weight: "bold", fill: c-ink, s), anchor: "center")
    }
    for (x, s, yb, yr) in data {
      blue-diamond(x, yb)
      red-square(x, yr)
    }

    // 图例（右下角）
    blue-diamond(892, 229.6)
    caption(903, 230, [CSTR], anchor: "west", size: 7.8pt)
    red-square(892, 260)
    caption(903, 260, [Reactor cascade], anchor: "west", size: 7.8pt)
  }
})
