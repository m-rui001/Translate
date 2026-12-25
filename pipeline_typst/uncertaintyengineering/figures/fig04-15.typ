// =====================================================================
// 图 4.15 —— 泵–阀系统的工作点：无磨损工况与磨损工况（含模型不确定性带）
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-15.png（787×472 px）
// 画面：p–Q 坐标系中两条模型曲线均带灰色不确定性带：
//   * 泵模型：下降的直线（从 (280,50) 到 (448,392)）；
//   * 阀模型：上升的 S 形曲线（从 (38,338) 到 (445,45)）。
//   实线交点为“工况点 无磨损”（实心方块，约 (346,164)）；
//   磨损后泵、阀曲线变为虚线（磨损泵为过新工况点的下降直线，磨损阀为上升虚线），
//   两条虚线交于“工况点 磨损”（空心圆，约 (333,257)），Q 由 QV 变为 QP。
// 曲线/阴影/标注坐标均由原图像素量取；浅灰阴影为两曲线与横轴围成的区域。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 787
#set page(width: 14cm, height: 472 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-band = rgb("#c9c9c9")
#let c-fill = rgb("#e9e9e9")

// 实心三角箭头头部：(x,y) → (tx,ty)
#let head(x, y, tx, ty, size: 12) = {
  let dx = tx - x
  let dy = ty - y
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let px = -uy
  let py = ux
  let bx = tx - ux * size
  let by = ty - uy * size
  let hw = size * 0.42
  draw.line(
    P(tx, ty),
    P(bx + px * hw, by + py * hw),
    P(bx - px * hw, by - py * hw),
    close: true,
    fill: c-ink,
    stroke: none,
  )
}

// 阀模型中心曲线（上升 S 形，由原图逐点量取）
#let valve = (
  (38, 338), (60, 334), (75, 330), (90, 327), (105, 322), (120, 317), (135, 310),
  (150, 304), (165, 297), (180, 290), (195, 283), (210, 275), (225, 266), (240, 257),
  (255, 246), (270, 235), (285, 222), (300, 209), (315, 194), (330, 179), (345, 164),
  (360, 146), (375, 127), (390, 107), (405, 87), (420, 66), (432, 55), (443, 45),
)
// 磨损阀虚线曲线（上升较缓）
#let worn-valve = (
  (40, 338), (90, 334), (150, 319), (210, 302), (270, 285), (330, 259),
  (390, 225), (450, 172), (495, 143),
)

#canvas({
  draw.rect(P(0, 0), P(787, 472), fill: white, stroke: none)

  // --- 1. 浅灰填充区：阀曲线（左）→ 交点 → 泵直线（右）→ 横轴 ---
  let fill-poly = (
    (38, 395), (38, 338),
  ) + valve + (
    (448, 395),
  )
  draw.line(..fill-poly.map(p => P(p.at(0), p.at(1))), close: true, fill: c-fill, stroke: none)

  // --- 2. 两条曲线的不确定性灰带（粗灰线，位于中心黑线之下）---
  draw.line(..valve.map(p => P(p.at(0), p.at(1))), stroke: 10pt + c-band)
  draw.line(P(280, 50), P(448, 392), stroke: 10pt + c-band)

  // --- 3. 模型中心线（细黑实线）---
  draw.line(..valve.map(p => P(p.at(0), p.at(1))), stroke: 1.2pt + c-ink)
  draw.line(P(280, 50), P(448, 392), stroke: 1.2pt + c-ink)

  // --- 4. 磨损后的虚线曲线 ---
  // 磨损泵：从左上 (188,103) 过新工况点下降至 (463,398)
  draw.line(P(188, 103), P(463, 398), stroke: (paint: c-ink, thickness: 1.0pt, dash: "dashed"))
  // 磨损阀：上升虚线
  draw.line(..worn-valve.map(p => P(p.at(0), p.at(1))), stroke: (paint: c-ink, thickness: 1.0pt, dash: "dashed"))

  // --- 5. 坐标轴 ---
  draw.line(P(38, 395), P(748, 395), stroke: 1.1pt + c-ink)
  head(730, 395, 762, 395)
  draw.line(P(38, 395), P(38, 37), stroke: 1.1pt + c-ink)
  head(38, 55, 38, 15)

  // --- 6. 新旧工况点与投影线 ---
  // 无磨损工况点：实心方块
  draw.rect(P(340, 158), P(352, 170), fill: c-ink, stroke: none)
  // 磨损工况点：空心圆
  draw.circle(P(333, 257), radius: 6.5 * u, fill: white, stroke: 1.1pt + c-ink)
  // 水平投影线 y=254 与两个 Q 竖线
  draw.line(P(38, 254), P(246, 254), stroke: 0.9pt + c-ink)
  draw.line(P(263, 254), P(392, 254), stroke: 0.9pt + c-ink)
  draw.line(P(245, 395), P(245, 254), stroke: 1.0pt + c-ink)
  draw.line(P(392, 395), P(392, 254), stroke: 1.0pt + c-ink)
  // 新旧 Q 之间的两个实心箭头（向外指）
  draw.line(P(250, 254), P(270, 246), P(270, 262), close: true, fill: c-ink, stroke: none)
  draw.line(P(375, 254), P(355, 246), P(355, 262), close: true, fill: c-ink, stroke: none)

  // --- 7. 引线与文字标注 ---
  // 泵模型 / 阀模型 / 已知测量与模型不确定性
  draw.line(P(248, 44), P(283, 52), stroke: 0.9pt + c-ink)
  draw.line(P(505, 30), P(440, 58), stroke: 0.9pt + c-ink)
  draw.line(P(505, 74), P(436, 60), stroke: 0.9pt + c-ink)
  // 工况点无磨损引线
  draw.line(P(200, 170), P(338, 165), stroke: 0.9pt + c-ink)
  // 工况点磨损引线（从空心圆向右上）
  draw.line(P(339, 252), P(495, 213), stroke: 0.9pt + c-ink)
  // 数据诱发冲突引线（从空心圆向右下）
  draw.line(P(339, 260), P(505, 328), stroke: 0.9pt + c-ink)
  // 磨损阀虚线与标签之间的短虚线引线
  draw.line(P(525, 143), P(497, 143), stroke: (paint: c-ink, thickness: 0.9pt, dash: "dashed"))

  // 中文标签（字号按原图约 24 px 文字高度对应 11.5–12 pt）
  draw.content(P(180, 28), text(size: 11.5pt)[泵], anchor: "center")
  draw.content(P(180, 58), text(size: 11.5pt)[模型], anchor: "center")
  draw.content(P(535, 30), text(size: 11.5pt)[阀模型], anchor: "west")
  draw.content(P(535, 73), text(size: 11.5pt)[已知测量], anchor: "west")
  draw.content(P(535, 103), text(size: 11.5pt)[与模型不确定性], anchor: "west")
  draw.content(P(140, 102), text(size: 11.5pt)[磨损泵], anchor: "center")
  draw.content(P(528, 140), text(size: 11.5pt)[磨损阀], anchor: "west")
  draw.content(P(108, 208), text(size: 11.5pt)[工况点], anchor: "center")
  draw.content(P(100, 238), text(size: 11.5pt)[无磨损], anchor: "center")
  draw.content(P(535, 213), text(size: 11.5pt)[工况点], anchor: "west")
  draw.content(P(535, 246), text(size: 11.5pt)[磨损], anchor: "west")
  draw.content(P(530, 318), text(size: 11.5pt)[数据诱发], anchor: "west")
  draw.content(P(530, 350), text(size: 11.5pt)[冲突], anchor: "west")

  // 坐标轴标题与刻度标签
  draw.content(P(16, 205), text(size: 11.5pt, rotate(-90deg, reflow: true)[压力]), anchor: "center")
  draw.content(P(272, 455), text(size: 10pt)[体积流量], anchor: "center")
  draw.content(P(245, 428), text(size: 10pt)[$Q_V$], anchor: "center")
  draw.content(P(392, 428), text(size: 10pt)[$Q_P$], anchor: "center")
  draw.content(P(318, 430), text(size: 10pt)[$!=$], anchor: "center")
})
