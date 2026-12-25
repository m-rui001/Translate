// =====================================================================
// 图 5.66 —— 目标函数 J 随参数 u 的变化及 ε_j^k / ψ_j^{k^T} 修正项示意（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_66.png（817×533 px）
//
// 画面构成：
//   * 黑轴坐标系：纵轴 J，横轴 u，原点附近标注 u^k；
//   * 三条彩色曲线：红 J(y_m,u)、蓝 J_ad^k(y_m,u)、绿 J(y_p,u)；
//     三条曲线左端分别以 J(y_m^k,u^k)、J(y_p^k,u^k) 起始，右端标出各自名称；
//   * 在 u = u^k 处：竖直虚线落到横轴，绿色曲线的切线（黑色实线）穿过 (u^k, 0)，
//     绿色曲线上方为 ψ_j^{k^T}(u − u^k)；
//   * 红、蓝曲线在 u^k 处的切线（黑色虚线）向右上方延伸，末端为梯度 ∇J(y_m^k,u^k)、
//     ∇J(y_p^k,u^k)；
//   * 两条水平点线给出 u^k 处红/蓝纵坐标，之间以双箭头标注偏差 ε_j^k。
//
// 绘制约定：全部 CeTZ 代码手工绘制；坐标沿用原图像素，经 P(x, y) 换算为画布 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// ---------- 画布：按原图比例 817 : 533，宽 18 cm ----------
#let u = 18 / 817
#set page(width: 18cm, height: 533 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.75pt, lang: "zh", region: "cn")
// 数学公式同样使用无衬线 Arial，与原图黑色无衬线公式一致
#show math.equation: set text(font: "Arial")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------- 调色板（取自原图） ----------
#let c-ink   = rgb("#221F20") // 坐标轴、文字、黑线
#let c-red   = rgb("#EC2227") // J(y_m, u) 红色曲线
#let c-blue  = rgb("#18AEE4") // J_ad^k(y_m, u) 蓝色曲线
#let c-green = rgb("#89C763") // J(y_p, u) 绿色曲线
#let c-dot   = rgb("#444444") // 水平点线
#let c-white = rgb("#FFFFFF")

// ---------- 线型 ----------
#let axis-stroke = stroke(paint: c-ink, thickness: 1.4pt, cap: "round", join: "round")
#let curve-stroke(c) = stroke(paint: c, thickness: 2.2pt, cap: "round", join: "round")
// 黑色相切直线
#let solid-line = stroke(paint: c-ink, thickness: 1.15pt, cap: "round")
// 黑色虚线（切线延长线 / 竖直线）
#let dashed-line = stroke(
  paint: c-ink,
  thickness: 1.15pt,
  cap: "butt",
  dash: (array: (8.5pt, 4.6pt)),
)
// 水平点线（细点划）
#let dotted-line = stroke(
  paint: c-dot,
  thickness: 0.9pt,
  cap: "round",
  dash: (array: (1.1pt, 4.2pt)),
)

// 数学标签助手：使用窄体视觉比例（Arial 横向压缩到 65%）贴近原图窄体公式
#let mlabel(body, size: 11.65pt) = scale(
  x: 65%,
  reflow: true,
  text(size: size, fill: c-ink, body),
)

// 曲线采样点（由原图逐列提取，单位 px）
#let red-curve = (
  (240, 196), (250, 188), (265, 176), (280, 165), (295, 154), (310, 144),
  (325, 135), (340, 128), (355, 122), (370, 117), (385, 113), (400, 109),
  (415, 106), (430, 103), (445, 101), (460, 100), (475, 100), (490, 100),
  (505, 100), (520, 101), (535, 103), (550, 105), (565, 107), (580, 110),
  (595, 114), (610, 118), (625, 123), (640, 129), (655, 136), (670, 143),
  (685, 152), (700, 161), (701, 161),
)
#let blue-curve = (
  (240, 392), (250, 380), (265, 363), (280, 347), (295, 333), (310, 319),
  (325, 306), (340, 294), (355, 283), (370, 272), (385, 264), (400, 257),
  (415, 249), (430, 243), (445, 237), (460, 231), (475, 226), (490, 222),
  (505, 218), (520, 215), (535, 212), (550, 210), (565, 208), (580, 207),
  (595, 206), (610, 206), (625, 207), (640, 208), (655, 209), (670, 211),
  (685, 212), (700, 214), (703, 216),
)
#let green-curve = (
  (251, 428), (265, 402), (280, 374), (295, 347), (310, 325), (325, 307),
  (340, 294), (355, 283), (370, 275), (385, 269), (400, 264), (415, 260),
  (430, 257), (445, 255), (460, 254), (475, 254), (490, 256), (505, 258),
  (520, 262), (535, 266), (550, 270), (565, 275), (580, 282), (595, 288),
  (610, 296), (625, 304), (640, 312), (642, 313),
)

// =====================================================================
#canvas({
  // 白色底矩形，固定画布边界
  draw.rect((0pt, 0pt), (18cm, -533 * u * 1cm), fill: c-white, stroke: none)

  // ===================================================================
  // 1. 坐标轴（x: y=487.5, x 132→803；y: x=132.5, y 488→13）
  // ===================================================================
  draw.line(P(132.5, 488), P(132.5, 14), stroke: axis-stroke)
  // y 轴顶端开口箭头（尖在 y=13）
  draw.line(P(132.5, 13), P(124.5, 21), stroke: axis-stroke)
  draw.line(P(132.5, 13), P(140.5, 21), stroke: axis-stroke)

  draw.line(P(132, 487.5), P(802, 487.5), stroke: axis-stroke)
  // x 轴右端开口箭头（尖在 x=803）
  draw.line(P(803, 487.5), P(794.5, 479.5), stroke: axis-stroke)
  draw.line(P(803, 487.5), P(794.5, 495.5), stroke: axis-stroke)

  // ===================================================================
  // 2. 水平点线（u^k 处两条参考高度）
  // ===================================================================
  draw.line(P(133, 124.5), P(356, 124.5), stroke: dotted-line)
  draw.line(P(133, 278.5), P(356, 278.5), stroke: dotted-line)

  // ===================================================================
  // 3. 竖直线：u^k 处
  //    * y=124.5 → 279.5：带有上下箭头的实线（标注 ε_j^k）
  //    * y=282 → 488：落到横轴的黑色虚线
  // ===================================================================
  draw.line(P(360.5, 124.5), P(360.5, 279.5), stroke: solid-line)
  // 上端箭头（尖向上）
  draw.line(P(360.5, 124.5), P(353.5, 131.5), stroke: solid-line)
  draw.line(P(360.5, 124.5), P(367.5, 131.5), stroke: solid-line)
  // 下端箭头（尖向下）
  draw.line(P(360.5, 279.5), P(353.5, 271.5), stroke: solid-line)
  draw.line(P(360.5, 279.5), P(367.5, 271.5), stroke: solid-line)
  // 竖轴测量线以下的虚线部分
  draw.line(P(360.5, 282), P(360.5, 488), stroke: dashed-line)

  // ===================================================================
  // 4. 黑色相切/延长直线
  // ===================================================================
  // 绿曲线在 u^k 处的切线（实线），穿过 (u^k, 0)，左右各延伸一段
  draw.line(P(229, 517), P(673, 416), stroke: solid-line)
  // 红曲线在 u^k 处的切线（虚线），右上端指向 ∇J(y_m^k, u^k)
  draw.line(P(220, 171.5), P(576, 42), stroke: dashed-line)
  // 蓝曲线在 u^k 处的切线（虚线），右上端指向 ∇J(y_p^k, u^k)
  draw.line(P(221, 369.5), P(503, 192), stroke: dashed-line)

  // ===================================================================
  // 5. 三条彩色曲线
  // ===================================================================
  draw.hobby(..green-curve.map(((x, y)) => P(x, y)), stroke: curve-stroke(c-green))
  draw.hobby(..blue-curve.map(((x, y)) => P(x, y)), stroke: curve-stroke(c-blue))
  draw.hobby(..red-curve.map(((x, y)) => P(x, y)), stroke: curve-stroke(c-red))

  // ===================================================================
  // 6. 公式与变量标注
  // ===================================================================
  // 坐标轴变量名
  draw.content(P(114, 52), anchor: "center", mlabel($upright(J)$))
  draw.content(P(385, 510.5), anchor: "center", mlabel($upright(u^k)$))
  draw.content(P(787, 511), anchor: "center", mlabel($upright(u)$))

  // 曲线左端功能值标签
  draw.content(
    P(56.5, 130.5), anchor: "center",
    mlabel($upright(J) #h(2pt) upright((y_m^k, u^k))$),
  )
  draw.content(
    P(53, 281.5), anchor: "center",
    mlabel($upright(J) #h(2pt) upright((y_p^k, u^k))$),
  )

  // 梯度标签（虚线延长线末端）
  draw.content(
    P(637.5, 39.5), anchor: "center",
    mlabel($upright(nabla J) #h(2pt) upright((y_m^k, u^k))$),
  )
  draw.content(
    P(562, 181), anchor: "center",
    mlabel($upright(nabla J) #h(2pt) upright((y_p^k, u^k))$),
  )

  // 曲线右端名称标签
  draw.content(
    P(745.5, 166.5), anchor: "center",
    mlabel($upright(J) #h(2pt) upright((y_m, u))$),
  )
  draw.content(
    P(752.5, 216), anchor: "center",
    mlabel($upright(J_"ad"^k) #h(2pt) upright((y_m, u))$),
  )
  draw.content(
    P(689.5, 321), anchor: "center",
    mlabel($upright(J) #h(2pt) upright((y_p, u))$),
  )

  // 偏差标注 ε_j^k（箭头右侧）
  draw.content(P(377.5, 205.5), anchor: "center", mlabel($upright(epsilon_j^k)$))

  // 切线修正项 ψ_j^{k^T}(u − u^k)（绿色切线下方、横轴上方）
  draw.content(
    P(622, 462), anchor: "center",
    mlabel($upright(psi_j^(k^T)) #h(2pt) upright((u - u^k))$),
  )
})
