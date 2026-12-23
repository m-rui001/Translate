// =====================================================================
// 图 6.22 —— 基于 EPF 方法论的可持续化工过程设计工作流（流程图）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_6_22.png（1061×925 px）
//
// 流程结构：
//   顶部：Reactor network synthesis using the EPF methodology
//     ↓(实线) Reactor network candidates        ↑(虚线) (Global) Parameter sensitivities
//   中部：Superstructure optimization under uncertainties
//     →(粗箭头) Optimal process（对所有不确定参数实现均相同的优化设计）
//   下部闭环：参数估计 ← 可行性实验/预选溶剂(粗箭头)
//             →(最优设计参数) 敏感性分析
//             →(新测量) 新实验性能
//             ←(最优实验条件) 改进后的最优实验设计
//             改进实验设计 →(成本函数敏感性) 敏感性分析
// 所有方框、箭头、文字均为 CeTZ 矢量绘制。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 1061
#let H = 925
#let u = 19 / W
#set page(width: 19cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#111111")
#let c-gray = rgb("#7E7E7E")
#let c-border = rgb("#9A9A9A")

// 普通文字行：居中式辅助
#let lbl(x, y, body, size: 9.5pt, col: c-ink, weight: "regular", anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: col, weight: weight, font: ("Arial", "Noto Sans SC"))[#body], anchor: anchor)
}

// 圆角方框（可带阴影）
#let box(x0, y0, x1, y1, st: stroke(paint: c-ink, thickness: 2pt), shadow: false) = {
  if shadow {
    draw.rect(P(x0 + 4, y0 + 4), P(x1 + 4, y1 + 4), fill: rgb("#C8C8C8"), stroke: none, radius: 7 * u)
  }
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: st, radius: 7 * u)
}

// 细线箭头：末端带开口 V 形箭头
#let varrow(x1, y1, x2, y2, col: c-ink, thick: 1.6pt, dash: none, head: 13, spread: 7) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: col, thickness: thick, dash: dash))
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / l, dy / l)
  let hx = -uy * spread
  let hy = ux * spread
  draw.line(
    P(x2 - ux * head + hx, y2 - uy * head + hy),
    P(x2, y2),
    P(x2 - ux * head - hx, y2 - uy * head - hy),
    stroke: (paint: col, thickness: thick, dash: none),
  )
}

// 粗实心箭头(粗箭杆 + 大三角箭头)，向右 dir=1 或向左 dir=-1
#let fat-arrow(x1, x2, y, dir: 1) = {
  draw.line(P(x1, y), P(x2 - dir * 16, y), stroke: stroke(paint: c-ink, thickness: 5.5pt))
  draw.line(
    P(x2, y),
    P(x2 - dir * 26, y - 13),
    P(x2 - dir * 26, y + 13),
    close: true, fill: c-ink, stroke: none,
  )
}

// =====================================================================
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ------------------------------------------------------------------
  // 1) 顶部方框：EPF 方法合成反应网络
  // ------------------------------------------------------------------
  box(535, 13, 718, 118, st: stroke(paint: c-ink, thickness: 2.2pt))
  lbl(627, 41, [Reactor network])
  lbl(627, 67, [synthesis using the])
  lbl(627, 92, [EPF methodology])

  // 双向反馈/传递箭头
  // 左：虚线向上（参数敏感性 → 反应网络合成）
  varrow(585, 282, 585, 139, dash: (7pt, 5pt), thick: 1.8pt)
  // 右：实线向下（反应网络候选物 → 超结构优化）
  varrow(667, 136, 667, 278, thick: 1.8pt)
  lbl(402, 194, [(Global) Parameter sensitivities])
  lbl(821, 194, [Reactor network candidates])

  // ------------------------------------------------------------------
  // 2) 中部方框：不确定性下的超结构优化
  // ------------------------------------------------------------------
  box(534, 293, 718, 398, st: stroke(paint: c-ink, thickness: 2.6pt), shadow: true)
  lbl(626, 321, [Superstructure])
  lbl(626, 346, [optimization under])
  lbl(626, 372, [uncertainties])

  // 右侧粗箭头：最优过程
  lbl(848, 250, [Same optimal design for all])
  lbl(848, 276, [realizations of the uncertain])
  lbl(848, 301, [parameters])
  fat-arrow(759, 947, 346, dir: 1)
  lbl(1001, 337, [Optimal])
  lbl(1001, 362, [process])

  // ------------------------------------------------------------------
  // 3) 左侧说明文字 + 粗箭头 → 参数估计
  // ------------------------------------------------------------------
  // 参数/不确定性说明(灰 + 黑粗体两行)
  lbl(13, 359, [Model parameters, confidence], col: c-gray, anchor: "west")
  lbl(13, 385, [intervals,], col: c-gray, anchor: "west")
  lbl(13, 411, [Local/Global Parameter], weight: "bold", anchor: "west")
  lbl(13, 436, [sensitivities & non-idealities], weight: "bold", anchor: "west")

  // 斜箭头：参数说明 → 超结构优化
  varrow(456, 485, 518, 428, thick: 1.8pt)

  // 可行性实验/预选溶剂说明(灰 + 黑粗体)
  lbl(13, 534, [Feasible reaction,], col: c-gray, anchor: "west")
  lbl(13, 559, [Screening experiments,], col: c-gray, anchor: "west")
  lbl(13, 585, [Pre-selection of solvents,], weight: "bold", anchor: "west")
  lbl(13, 611, [UNIFAC-DO, COSMO], weight: "bold", anchor: "west")
  fat-arrow(238, 338, 568, dir: 1)

  // ------------------------------------------------------------------
  // 4) 参数估计方框（中左）
  // ------------------------------------------------------------------
  box(364, 516, 545, 621, st: stroke(paint: c-border, thickness: 2pt))
  draw.content(P(455, 556), text(size: 10pt, font: ("DejaVu Serif", "Noto Sans SC"))[参数], anchor: "center")
  draw.content(P(455, 583), text(size: 9.6pt, font: ("DejaVu Serif", "Times New Roman"))[estimation], anchor: "center")

  // 新测量反馈箭头（从下方新实验指回参数估计）
  lbl(366, 688, [New measurements], col: c-gray)
  varrow(519, 715, 450, 654, col: c-gray, thick: 1.5pt, head: 13)
  // 参数估计 → 超结构优化（向上斜箭头）
  // （上面已画）

  // ------------------------------------------------------------------
  // 5) 敏感性分析方框（中右）
  // ------------------------------------------------------------------
  box(702, 516, 891, 621, st: stroke(paint: c-border, thickness: 2pt))
  draw.content(P(796, 569), text(size: 8.6pt, font: ("DejaVu Serif", "Times New Roman"))[Sensitivitiy analysis], anchor: "center")

  // 超结构优化 → 敏感性分析（最优设计参数，灰色斜箭头）
  lbl(877, 436, [Optimal design parameters], col: c-gray)
  varrow(730, 426, 791, 486, col: c-gray, thick: 1.5pt, head: 13)

  // ------------------------------------------------------------------
  // 6) 新实验性能方框（左下）
  // ------------------------------------------------------------------
  box(364, 752, 545, 857, st: stroke(paint: c-border, thickness: 2pt))
  lbl(455, 786, [Performance of new])
  lbl(455, 812, [experiments])

  // ------------------------------------------------------------------
  // 7) 改进的实验设计方框（右下）
  // ------------------------------------------------------------------
  box(702, 752, 891, 858, st: stroke(paint: c-border, thickness: 2pt))
  lbl(796, 786, [Modified optimal])
  lbl(796, 812, [design of])
  lbl(796, 838, [experiments])

  // 新实验 → 参数估计反馈
  // （已在上方画 New measurements 箭头）

  // 敏感性分析 → 改进实验设计（成本函数对不确定参数的敏感性）
  lbl(898, 655, [Sensitivities of the cost], col: c-gray)
  lbl(898, 680, [function with respect to], col: c-gray)
  lbl(898, 705, [the uncertain parameters], col: c-gray)
  varrow(796, 654, 731, 715, col: c-gray, thick: 1.5pt, head: 13)

  // 改进实验设计 → 新实验性能（最优实验条件，灰色水平左箭头）
  varrow(670, 807, 573, 807, col: c-gray, thick: 1.5pt, head: 15)
  lbl(632, 848, [Optimal], col: c-gray)
  lbl(632, 874, [experimental], col: c-gray)
  lbl(632, 899, [conditions], col: c-gray)
})
