// =====================================================================
// 图 3.21 —— 面向起落架 MAFDS 的方法（左）与技术（右）体系
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-21.png（943×577 px）
// 画面：顶部“承载系统（动机）”与起落架简图；左上方法清单（拓扑优化、
// 贝叶斯推断、不确定性量化、不确定性缩放、UMEA与稳健设计）；
// 右上技术清单（被动/主动振动控制、主动稳定、半主动、载荷重分配、集成传感器）；
// 中央 MAFDS；下方“虚拟”（4 个起落架图）与“真实”（桁架结构试验台），
// 底部“描述、评价并驾驭不确定性的方法与技术”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 943
#set page(width: 14cm, height: 577 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let g1 = rgb("#cccccc")

// 起落架简图（支柱 + 机轮）
#let gear(x, y, s: 1) = {
  draw.line(P(x, y), P(x, y + 70 * s), stroke: 2.0pt + ink)
  draw.line(P(x - 25 * s, y + 70 * s), P(x + 25 * s, y + 70 * s), stroke: 1.2pt + ink)
  draw.circle(P(x - 16 * s, y + 80 * s), radius: 12 * s * u, stroke: 1.2pt + ink)
  draw.circle(P(x + 16 * s, y + 80 * s), radius: 12 * s * u, stroke: 1.2pt + ink)
  draw.line(P(x, y), P(x - 33 * s, y), stroke: 1.0pt + ink)
  draw.line(P(x, y), P(x + 33 * s, y), stroke: 1.0pt + ink)
}

// 箭头线
#let arr(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 1.4pt + ink)
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x1, y1), P(x1 - 14 * ux + 6 * uy, y1 - 14 * uy - 6 * ux),
            P(x1 - 14 * ux - 6 * uy, y1 - 14 * uy + 6 * ux),
            close: true, fill: ink, stroke: none)
}

#canvas({
  draw.rect(P(0, 0), P(943, 577), fill: white, stroke: none)

  // 顶部：承载系统（动机）
  draw.content(P(480, 22), text(size: 9pt)[承载系统（动机）], anchor: "center")
  gear(445, 40, s: 0.6)
  gear(515, 40, s: 0.6)
  draw.content(P(480, 130), text(size: 8.5pt)[起落架], anchor: "center")

  // 左侧方法清单（无外框，与原图一致；项目符号用“·”）
  let methods = ("拓扑优化", "贝叶斯推断", "不确定性量化", "不确定性缩放", "UMEA 与稳健设计")
  for (i, m) in methods.enumerate() {
    draw.content(P(105, 105 + i * 32), text(size: 8.5pt)[#m], anchor: "center")
    draw.content(P(42, 105 + i * 32), text(size: 8.5pt)[·], anchor: "center")
  }
  draw.content(P(105, 265), text(size: 9pt)[……], anchor: "center")
  // 右侧技术清单（无外框；“被动/主动振动控制”按原图折成两行）
  let techs = ("被动/主动", "振动控制", "主动稳定", "半主动", "载荷重分配", "集成传感器")
  for (i, t) in techs.enumerate() {
    draw.content(P(842, 95 + i * 28), text(size: 8.5pt)[#t], anchor: "center")
    draw.content(P(778, 95 + i * 28), text(size: 8.5pt)[·], anchor: "center")
  }
  draw.content(P(842, 284), text(size: 9pt)[……], anchor: "center")

  // 中央 MAFDS（原图为无框粗体字）
  draw.content(P(480, 240), text(size: 12pt, weight: "bold")[MAFDS], anchor: "center")

  // 大箭头连接
  arr(200, 220, 390, 245)
  arr(760, 230, 570, 245)
  arr(480, 290, 480, 345)

  // 底部：虚拟与真实
  for (i, x) in (140, 230, 320, 360).enumerate() {
    gear(x, 385, s: 0.45)
  }
  draw.content(P(250, 495), text(size: 9pt)[虚拟], anchor: "center")
  draw.content(P(720, 490), text(size: 9pt)[真实], anchor: "center")
  // 桁架结构
  draw.line(P(600, 400), P(840, 400), stroke: 1.2pt + ink)
  draw.line(P(600, 460), P(840, 460), stroke: 1.2pt + ink)
  for i in range(5) {
    draw.line(P(600 + i * 60, 400), P(600 + i * 60, 460), stroke: 0.9pt + ink)
  }
  for i in range(4) {
    draw.line(P(600 + i * 60, 460), P(660 + i * 60, 400), stroke: 0.9pt + ink)
  }
  // 底部说明
  draw.content(P(480, 515), text(size: 9.5pt)[描述、评价并驾驭不确定性的], anchor: "center")
  draw.content(P(480, 548), text(size: 9.5pt)[方法与技术], anchor: "center")
})
