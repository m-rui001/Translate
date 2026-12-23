// =====================================================================
// 图 6.21 —— 不确定性条件下溶剂与工艺联合设计的工作流框图（CeTZ 手绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_6_21.png（1061×959 px）
//
// 结构说明（自上而下）：
//   1) 顶部圆角框：精准热力学模型 / 代理模型；
//   2) 其下圆角框：不确定性下的超结构优化；
//   3) 中部两个并排框：参数估计、灵敏度分析；
//   4) 底部两个并排框：新实验实施、修正的最优实验设计；
//   5) 左右两侧的说明文字与灰色/黑色箭头，构成完整的设计闭环。
// 坐标沿用原图像素（左上原点、y 向下），经 P(x, y) 换算到画布坐标。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布宽度按原图比例：1061 : 959，宽 24 cm
#let u = 24 / 1061
#set page(width: 24cm, height: 959 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-ink  = rgb("#221F20") // 主线条与黑色文字
#let c-gray = rgb("#6D6E70") // 灰色说明文字与灰色反馈箭头
#let c-dark = rgb("#3A3839") // 粗箭头

// 框线样式：原图约 3 px → 1.9 pt，圆头圆角
#let box-stroke = stroke(paint: c-ink, thickness: 1.9pt, cap: "round", join: "round")
// 普通流程箭头线宽（原图约 2.5 px）
#let arrow-stroke = stroke(paint: c-ink, thickness: 1.6pt, cap: "round", join: "round")
// 灰色反馈箭头
#let gray-stroke = stroke(paint: c-gray, thickness: 1.2pt, cap: "round", join: "round")
// 粗箭头线宽（原图约 7 px）
#let thick-stroke = stroke(paint: c-dark, thickness: 4.6pt, cap: "round", join: "round")

// ---------------------------------------------------------------------
// 基础图形
// ---------------------------------------------------------------------

// 圆角矩形框（白底、黑边）
#let box(x0, y0, x1, y1, radius: 10) = draw.rect(
  P(x0, y0),
  P(x1, y1),
  radius: radius * u,
  fill: white,
  stroke: box-stroke,
)

// 开放式箭头（与原图一致：V 形箭头头部，端点均为圆头）
//   (x0, y0) → (x1, y1)，箭头位于终点 (x1, y1)
#let open-arrow(x0, y0, x1, y1, st: arrow-stroke, head: 17, spread: 7.5) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: st)
  // 由终点反推方向单位向量，构造 V 形两翼
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  // 垂直方向
  let px = -uy
  let py = ux
  let bx = x1 - ux * head
  let by = y1 - uy * head
  draw.line(
    P(bx + px * spread, by + py * spread),
    P(x1, y1),
    P(bx - px * spread, by - py * spread),
    stroke: st,
  )
}

// 粗箭头（原图右侧“Optimal process”）：粗线 + 较圆钝的 V 形大头
#let thick-arrow(x0, y, x1) = {
  draw.line(P(x0, y), P(x1 - 8, y), stroke: thick-stroke)
  draw.line(
    P(x1 - 26, y - 13),
    P(x1, y),
    P(x1 - 26, y + 13),
    stroke: thick-stroke,
  )
}

// 多行文字块：`cy` 为首行中心 y，`dy` 为行距（px）
#let lines(cx, cy, dy, body-list, fill: c-ink, weight: "regular", size: 12pt) = {
  for (i, body) in body-list.enumerate() {
    draw.content(
      P(cx, cy + i * dy),
      text(size: size, fill: fill, weight: weight, body),
      anchor: "center",
    )
  }
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布边界到原图范围 (0,0)~(1061,959)
  draw.rect(P(0, 0), P(1061, 959), fill: white, stroke: none)

  // ---------------- 六个圆角框 ----------------
  box(543, 14, 732, 143)   // 顶部：精准热力学模型 / 代理模型
  box(543, 316, 732, 420)  // 超结构优化（不确定性下）
  box(373, 545, 553, 650)  // 参数估计
  box(716, 545, 899, 650)  // 灵敏度分析
  box(373, 778, 553, 885)  // 新实验实施
  box(716, 778, 894, 885)  // 修正的最优实验设计

  // ---------------- 框内文字 ----------------
  // 顶部框：中文“精准”加粗，其余为常规英文
  draw.content(P(637.5, 42), text(size: 12pt, weight: "bold", fill: c-ink)[精准], anchor: "center")
  lines(637.5, 68, 26, ([thermodynamic], [models, Surrogate], [modeling]))

  // 超结构优化框
  lines(637.5, 342, 24.5, ([Superstructure], [optimization under], [uncertainties]))

  // 参数估计框
  lines(463, 593, 26, ([参数], [estimation]))

  // 灵敏度分析框
  draw.content(P(807.5, 598), text(size: 12pt, fill: c-ink)[Sensitivitiy analysis], anchor: "center")

  // 新实验实施框
  lines(463, 833, 25.5, ([Performance of new], [experiments]))

  // 修正的最优实验设计框
  lines(805, 819, 25.5, ([Modified optimal], [design of], [experiments]))

  // ---------------- 主流程箭头 ----------------
  // 顶部框 ↔ 超结构优化框：左列向上、右列向下
  open-arrow(597, 305, 597, 150)
  open-arrow(678, 155, 678, 305)

  // 双向说明文字（左右各一条）
  draw.content(P(462, 219), text(size: 12pt, fill: c-ink)[Promising set of solvents], anchor: "center")
  draw.content(P(805, 219), text(size: 12pt, fill: c-ink)[Promising set of solvents], anchor: "center")

  // 超结构优化 → 最优工艺（粗箭头 + 右侧文字）
  thick-arrow(752, 371, 950)
  lines(980, 360, 26, ([Optimal], [process]))

  // 粗箭头上方说明
  lines(880, 277, 25.5, (
    [Same optimal design for all],
    [realizations of the uncertain],
    [parameters],
  ))

  // 左侧说明：两行参数说明 + 两行加粗热力学不确定性
  lines(333, 388, 24, ([Model parameters, confidence], [intervals]), fill: c-gray, size: 12pt)
  lines(333, 443, 25, ([Thermodynamic uncertainty], [as constant factors]), weight: "bold")
  // 由热力学不确定性斜向右上指向优化框的箭头
  open-arrow(461, 520, 525, 450)

  // 左下：预筛选条件（加粗、左对齐，贴合原图左边界）与粗箭头
  for (i, body) in ([Feasible reaction,], [Screening experiments,]).enumerate() {
    draw.content(P(8, 561 + i * 25), text(weight: "bold", size: 12pt, fill: c-ink, body), anchor: "west")
  }
  for (i, body) in ([Pre-selection of solvents,], [UNIFAC-DO, COSMO]).enumerate() {
    draw.content(P(8, 616 + i * 25), text(weight: "bold", size: 12pt, fill: c-ink, body), anchor: "west")
  }
  thick-arrow(242, 598, 340)

  // ---------------- 灰色反馈路径 ----------------
  // 超结构优化 → 灵敏度分析：灰色斜箭头 + 标签
  draw.line(P(738, 445), P(806, 512), stroke: gray-stroke)
  draw.line(P(790, 512), P(806, 512), P(806, 494), stroke: gray-stroke)
  draw.content(P(910, 461), text(size: 10.5pt, fill: c-gray)[Optimal design parameters], anchor: "center")

  // 参数估计 → 新实验：灰色斜箭头（指向左上）+ 标签
  draw.line(P(525, 745), P(458, 680), stroke: gray-stroke)
  draw.line(P(458, 698), P(458, 680), P(477, 680), stroke: gray-stroke)
  draw.content(P(369, 718), text(size: 10.5pt, fill: c-gray)[New measurements], anchor: "center")

  // 灵敏度分析 → 修正的实验设计：灰色斜箭头（指向左下）+ 三行标签
  draw.line(P(806, 680), P(741, 745), stroke: gray-stroke)
  draw.line(P(741, 728), P(741, 745), P(760, 745), stroke: gray-stroke)
  lines(945, 697, 24.5, (
    [Sensitivities of the cost],
    [function with respect to],
    [the uncertain parameters],
  ), fill: c-gray, size: 10.5pt)

  // 修正的实验设计 → 新实验：灰色水平箭头（向左）+ 三行标签
  draw.line(P(682, 840), P(585, 840), stroke: gray-stroke)
  draw.line(P(601, 832), P(585, 840), P(601, 848), stroke: gray-stroke)
  lines(641, 888, 24, (
    [Optimal],
    [experimental],
    [conditions],
  ), fill: c-gray, size: 10.5pt)
})
