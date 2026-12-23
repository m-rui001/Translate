// =====================================================================
// 图 1.3 —— 两种相图的对比示意（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_1_3.png（800×326 px）
//
// 内容：两个并排的灰色三角形（组成三角形相图）。
//   * 左图：灰色区域为“同质”区，下方白色穹顶（圆被底边截出的部分）为多组分
//     区域，白色圆点位于穹顶上方；顶点标“添加剂”，底边两端标“component/极性”。
//   * 右图：与左图相同的三角形与白色穹顶，但穹顶内画一条倾斜的结线
//     （tie line），结线穿过白色圆点；表示两相平衡时两相组成点连线。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布比例：800 × 326 px，宽 18 cm
#let u = 18 / 800
#set page(width: 18cm, height: 326 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

// 原图像素坐标（左上原点，y 向下）→ 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取色自原图）
// ---------------------------------------------------------------------
#let c-gray = rgb("#BBBDC0") // 三角形内部灰色（单相区）
#let c-ink  = rgb("#221F20") // 轮廓线、文字
#let c-white = white         // 穹顶区域（多相区）

// 轮廓线：原图约 2 px，换算约 1.3 pt
#let outline = stroke(paint: c-ink, thickness: 1.3pt, join: "round")
#let thin = stroke(paint: c-ink, thickness: 1.1pt)

// ---------------------------------------------------------------------
// 几何常量（原图像素）
// ---------------------------------------------------------------------
#let apex-y = 49      // 三角形顶点 y
#let base-y = 249     // 三角形底边 y
#let half-base = 115.5 // 底边半宽（由顶点斜率 0.578 量得）
#let left-apex-x = 185
#let right-apex-x = 615

// 左图白色穹顶：圆心 (185, 298.5)、半径 98 的圆，在底边 y=249 以上被截出
#let dome-cx = 185
#let dome-cy = 298.5
#let dome-r  = 98
// 圆与底边 y=249 的交点半宽
#let dome-half(x, cy, r, y) = calc.sqrt(calc.max(0, r * r - (y - cy) * (y - cy)))
#let left-dome-x = dome-half(dome-cx, dome-cy, dome-r, base-y) // ≈ 84.6

// 右图白色穹顶：原图为一条比圆更尖的拱形曲线（近抛物线），
// 逐列量得右半边的轮廓采样点 (x, y)，再镜像得到完整穹顶。
#let right-dome-pts = (
  (527, 249), (530, 241), (535, 232), (540, 221), (545, 210), (550, 201),
  (555, 192), (560, 183), (565, 175), (570, 168), (575, 161), (580, 156),
  (585, 150), (590, 146), (595, 142), (600, 139), (605, 137), (610, 136),
  (615, 135),
)

// 画三角形（灰色填充 + 黑色描边）
#let triangle(ax) = {
  let pts = (
    P(ax, apex-y),
    P(ax + half-base, base-y),
    P(ax - half-base, base-y),
  )
  draw.line(..pts, close: true, fill: c-gray, stroke: outline)
}

// 左图穹顶：圆 (185, 298.5, r=98) 在底边 y=249 以上的上半圆弧，
// 逐点采样成闭合白色区域（弧 + 底边）。参数为 x，由圆方程求 y。
#let left-dome() = {
  let pts = ()
  let n = 48
  for i in range(0, n + 1) {
    let x = dome-cx - left-dome-x + 2 * left-dome-x * i / n
    let dx = x - dome-cx
    let y = dome-cy - calc.sqrt(dome-r * dome-r - dx * dx)
    pts.push(P(x, y))
  }
  draw.line(..pts, close: true, fill: c-white, stroke: outline)
}

// 右图穹顶：用采样点拼出闭合白色区域（右侧点镜像到左侧）
#let right-dome() = {
  let pts = ()
  for (x, y) in right-dome-pts {
    pts.push(P(x, y))
  }
  // 左侧镜像，自底向上
  for (x, y) in right-dome-pts.rev() {
    pts.push(P(right-apex-x * 2 - x, y))
  }
  draw.line(..pts, close: true, fill: c-white, stroke: outline)
}

// 白色圆点（带黑色描边）
#let marker(cx, cy, r: 8.5) = {
  draw.circle(P(cx, cy), radius: r * u, fill: c-white, stroke: thin)
}

// 文本辅助：以中心点定位
#let label(cx, cy, size, body) = {
  draw.content(P(cx, cy), text(size: size, fill: c-ink, body), anchor: "center")
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布边界为整张原图范围
  draw.rect(P(0, 0), P(800, 326), fill: white, stroke: none)

  // ---------------- 左图 ----------------
  triangle(left-apex-x)
  left-dome()
  marker(172.5, 185.5, r: 8.5)
  label(143, 166, 9.5pt, [同质])
  // 穹顶内说明：“由很多种类组成的”（两相/多组分混合区）
  label(185.5, 236, 9.5pt, [由很多种类组成的])
  label(170, 27, 11pt, [添加剂])
  // 底边两端说明
  label(72, 277, 6pt, [极地数据集标签])
  label(266, 278, 12.5pt, [极性])
  label(70, 305, 13.5pt, [component])
  label(300, 305, 13.5pt, [component])

  // ---------------- 右图 ----------------
  triangle(right-apex-x)
  right-dome()
  // 结线：穿过穹顶、经过圆点
  draw.line(P(567, 174), P(691, 206), stroke: thin)
  marker(602, 184, r: 8)
  label(599, 27, 11pt, [添加剂])
  // 底边两端说明
  label(501, 277, 6pt, [极地数据集标签])
  label(697, 278, 12.5pt, [极性])
  label(499, 305, 13.5pt, [component])
  label(729, 305, 13.5pt, [component])

  // ---------------- 中间：温度更改 →
  label(353.5, 117, 11.5pt, [温度])
  label(385, 145, 14.5pt, [更改])
  // 水平箭头：杆 y=172，自 x=320 指向 x=483，箭翼在 x=474
  draw.line(P(320, 172), P(483, 172), stroke: thin)
  draw.line(P(474, 163), P(483, 172), P(474, 180), stroke: thin)
})
