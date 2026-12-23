// =====================================================================
// 图 5.2 —— 多相过程建模/仿真软件的概念结构（UML 风格框图，CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_2.png（988×1142 px）
//
// 画面结构（自上而下）：
//   * 顶部左侧三级流程：工程股 → 工程单元套装! → 表示法（虚线/实线圆角框）；
//   * 右上角图例：实线框=所需的类、虚线框=选修课、实线箭头=需要连接、
//     虚线箭头=（可选连接）；
//   * 中部子系统大框（左侧/顶部/右侧实线 U 形边界 + 底部虚线）内：
//       参数/List、接口（虚线框，选修）；
//       公式（实线）、功能、接插件（虚线）；
//       方程组（实线）；
//       工序步骤、学科方向、Transformation（虚线）；
//       流程图（虚线）；
//     各框之间以实线/虚线箭头按原图走向连接。
// 注：原图下半部连接线较密，此处保留全部可见框、文字与主要连线走向，
//     个别并行细线的拐点按原图像素坐标近似还原。
//
// 绘制约定：
//   * 坐标直接沿用原图像素值（左上原点，y 向下），由 P(x, y) 换算为画布坐标；
//   * 全部为 CeTZ 矢量代码，不引用位图。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 988×1142，宽 15 cm（保持原图宽高比）
#let u = 15 / 988
#set page(width: 15cm, height: 1142 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 线型
// ---------------------------------------------------------------------
#let c-ink = rgb("#221F20")
#let ln = stroke(paint: c-ink, thickness: 1.1pt)
#let dln = stroke(paint: c-ink, thickness: 1.1pt, dash: (4.5pt, 3pt))
#let thin = stroke(paint: c-ink, thickness: 1.0pt)

// ---------------------------------------------------------------------
// 基础图形
// ---------------------------------------------------------------------

// 圆角矩形框：(x0,y0)-(x1,y1)，dash=true 为虚线框（选修课）
#let box(x0, y0, x1, y1, r: 16, dash: false, thick: false) = draw.rect(
  P(x0, y0),
  P(x1, y1),
  radius: r * u,
  fill: white,
  stroke: stroke(paint: c-ink, thickness: if thick { 2.2pt } else { 1.1pt }, dash: if dash { (4.5pt, 3pt) } else { none }),
)

// 文字标签（居中）
#let label(cx, cy, body, size: 12pt) = draw.content(
  P(cx, cy),
  text(fill: c-ink, size: size, body),
  anchor: "center",
)

// 开口 V 形箭头：自 (x0,y0) 指向 (x1,y1)
#let arrow(x0, y0, x1, y1, dash: false, head: 13, gap: 6) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let px = -uy
  let py = ux
  let st = if dash { dln } else { ln }
  draw.line(P(x0, y0), P(x1, y1), stroke: st)
  let bx = x1 - ux * head
  let by = y1 - uy * head
  draw.line(P(bx + px * gap, by + py * gap), P(x1, y1), P(bx - px * gap, by - py * gap), stroke: st)
}

// ---------------------------------------------------------------------
// 绘制
// ---------------------------------------------------------------------
#canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(988, 1142), fill: white, stroke: none)

  // ---------------- 子系统边界（U 形实线 + 底部虚线） ----------------
  draw.line(P(12, 389.5), P(909, 389.5), stroke: ln) // 顶边
  draw.line(P(13, 389.5), P(13, 1128), stroke: ln) // 左边
  draw.line(P(909, 389.5), P(909, 870), stroke: ln) // 右边（至 Transformation 顶部）
  // 底部虚线（长划）
  draw.line(
    P(13, 1128), P(864, 1128),
    stroke: stroke(paint: c-ink, thickness: 1.1pt, dash: (8pt, 4pt)),
  )
  draw.line(
    P(864, 904), P(864, 1128),
    stroke: stroke(paint: c-ink, thickness: 1.1pt, dash: (8pt, 4pt)),
  )

  // ---------------- 上部流程框 ----------------
  box(44, 8, 269, 103, dash: true)
  label(156, 55, [工程股])
  arrow(156, 103, 156, 133)
  box(44, 136, 269, 216, dash: true)
  label(156, 177, [工程单元套装!])
  arrow(156, 216, 156, 272)
  box(50, 275, 270, 350)
  label(160, 313, [表示法])

  // ---------------- 图例框 ----------------
  box(503, 29, 910, 246, r: 18, thick: true)
  // 所需的类（实线小框）
  draw.rect(P(522, 44), P(672, 83), stroke: ln)
  label(754, 64, [所需的类])
  // 选修课（虚线小框）
  draw.rect(P(522, 97), P(672, 137), stroke: dln)
  label(754, 117, [选修课])
  // 需要连接（实线箭头）
  arrow(522, 172.5, 672, 172.5)
  label(754, 172, [需要连接])
  // （可选连接）（虚线箭头）
  arrow(522, 225, 672, 225, dash: true)
  label(762, 225, [(可选连接)])

  // ---------------- 子系统内模块框 ----------------
  box(200, 420, 418, 493, dash: true)
  label(262, 462, [参数], size: 11pt)
  label(370, 452, [List])
  box(492, 420, 718, 493, dash: true)
  label(580, 462, [接口])

  box(50, 574, 270, 650)
  label(160, 612, [公式])
  box(348, 570, 568, 644, dash: true)
  label(452, 607, [功能])
  box(640, 570, 860, 644, dash: true)
  label(752, 607, [接插件])

  box(48, 722, 270, 796)
  label(160, 758, [方程组])

  box(48, 869, 270, 943, dash: true)
  label(158, 905, [工序步骤])
  box(492, 869, 718, 943, dash: true)
  label(638, 905, [学科方向])
  box(758, 869, 978, 943, dash: true)
  label(868, 905, [Transformation])

  box(164, 1010, 383, 1083, dash: true)
  label(273, 1046, [流程图])

  // ---------------- 上部主干连接 ----------------
  // 顶部分支：表示法/子系统顶边 → 参数/List、功能、接口、接插件
  arrow(309, 389.5, 309, 416) // → 参数/List
  arrow(456.5, 389.5, 456.5, 566) // → 功能
  arrow(604.5, 389.5, 604.5, 416) // → 接口
  arrow(755.5, 389.5, 755.5, 566) // → 接插件
  // 表示法 → 公式
  arrow(160, 350, 160, 570)
  // 左侧边界 → 方程组
  draw.line(P(13, 684.5), P(105, 684.5), stroke: ln)
  arrow(105, 684.5, 105, 718)
  // 参数/List → 公式（虚线）
  arrow(215, 493, 215, 570, dash: true)
  // 参数/List → 功能（虚线，折线）
  draw.line(P(309, 493), P(309, 525), stroke: dln)
  draw.line(P(309, 525), P(400, 525), stroke: dln)
  arrow(400, 525, 400, 566, dash: true)
  // 接口 → 功能（虚线，折线）
  draw.line(P(570, 493), P(570, 525), stroke: dln)
  draw.line(P(505, 525), P(570, 525), stroke: dln)
  arrow(505, 525, 505, 566, dash: true)
  // 功能 → 方程组（虚线，折线）
  draw.line(P(460, 644), P(460, 674), stroke: dln)
  draw.line(P(215, 674), P(460, 674), stroke: dln)
  arrow(215, 674, 215, 718, dash: true)
  // 公式 → 方程组
  arrow(160, 650, 160, 718)

  // ---------------- 中下部连接（方程组/功能/接插件/现场层） ----------------
  // 接口 → 方程组（实线：x=604.5 自接口下方向下至 y=721，再左行至 x=344，向下至 y=906 左行入工序步骤）
  draw.line(P(604.5, 493), P(604.5, 721.5), stroke: ln)
  draw.line(P(344, 721.5), P(604.5, 721.5), stroke: ln)
  draw.line(P(344, 721.5), P(344, 906), stroke: ln)
  arrow(344, 906, 274, 906) // → 工序步骤右侧
  // 方程组下方总线：y=832 横线
  draw.line(P(160, 832), P(809, 832), stroke: ln)
  // 方程组 → 工序步骤
  arrow(160, 796, 160, 865)
  // 功能/方程组 → 学科方向（x=550 自 y=721.5 向下经总线至学科方向）
  draw.line(P(550, 721.5), P(550, 832), stroke: ln)
  arrow(550, 832, 550, 865)
  // 总线 → 学科方向（第二路，x=657）
  arrow(657, 832, 657, 865)
  // 总线 → Transformation（x=809）
  draw.line(P(809, 832), P(809, 865), stroke: ln)
  arrow(809, 832, 809, 865)
  // 接插件 → 学科方向 / Transformation（虚线折线）
  draw.line(P(710, 644), P(710, 758), stroke: dln)
  draw.line(P(657, 758), P(710, 758), stroke: dln)
  arrow(657, 758, 657, 865, dash: true)
  draw.line(P(812, 644), P(812, 758), stroke: dln)
  draw.line(P(812, 758), P(757, 758), stroke: dln)
  arrow(757, 758, 757, 865, dash: true)

  // ---------------- 底部连接（工序步骤/学科方向 → 流程图） ----------------
  // 工序步骤底部 → 水平段 → 流程图顶部（x=216）
  draw.line(P(160, 943), P(160, 980.5), stroke: ln)
  draw.line(P(160, 980.5), P(216, 980.5), stroke: ln)
  arrow(216, 980.5, 216, 1006)
  // 学科方向底部 → 水平段 → 流程图顶部（x=338）
  draw.line(P(607, 943), P(607, 980.5), stroke: ln)
  draw.line(P(338, 980.5), P(607, 980.5), stroke: ln)
  arrow(338, 980.5, 338, 1006)
  // Transformation 底部 → 右侧虚线边界（保持到页面底部）
  draw.line(P(864, 943), P(864, 1128), stroke: stroke(paint: c-ink, thickness: 1.1pt, dash: (8pt, 4pt)))
})
