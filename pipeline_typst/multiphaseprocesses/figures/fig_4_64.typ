// =====================================================================
// 图 4.64 —— 体系预筛流程（Step 3: Prescreening of the system）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_64.png（1062×822 px）
//
// 流程：Shake & Wait 实验 → 分离动力学/相平衡 → 可行性分析；
//       “Feasible” 支路进入 Sensitivity and Operation Region（阶段 2 调查）；
//       “Infeasible” 支路进入泡沫/通用相分离障碍分析，分别给出脱气、外场、表面活性剂措施，
//       并经右侧回路返回实验起点；底部列出预筛结论要点。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 1062
#let H = 822
#let u = 20 / W
#set page(width: 20cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.8pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#111111")
#let c-bg  = rgb("#D0D0D0")
#let c-gry = rgb("#C8C8C8")
#let c-wht = white

#let est = stroke(paint: c-ink, thickness: 1.4pt)
#let thin = stroke(paint: c-ink, thickness: 1.2pt)
#let dash = stroke(paint: c-ink, thickness: 1.4pt, dash: "dashed")

// 圆角矩形 + 居中文字
#let box(x0, y0, x1, y1, body, fill: white, st: est, rad: 12, font: 9.6pt, lh: 1.2) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: st, radius: rad * u)
  draw.content(
    P((x0 + x1) / 2, (y0 + y1) / 2),
    text(size: font, fill: c-ink, body),
    anchor: "center",
  )
}

// 直线箭头（a→b）
#let arrow(a, b, s: 13, w: 6) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: est)
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let bx = b.at(0) - ux * s
  let by = b.at(1) - uy * s
  draw.line(P(b.at(0), b.at(1)), P(bx - uy * w, by + ux * w), stroke: est)
  draw.line(P(b.at(0), b.at(1)), P(bx + uy * w, by - ux * w), stroke: est)
}

// =====================================================================
#canvas({
  // 灰色大背景
  draw.rect(P(0, 0), P(W, H), fill: c-bg, stroke: none, radius: 8 * u)

  // 顶部标题
  draw.content(P(22, 30), text(size: 9.8pt, fill: c-ink)[Step 3: Prescreening of the system], anchor: "west")

  // ---------- 左侧阶段标签 ----------
  box(18, 50, 138, 112, [Investigation #linebreak() Stage 1], rad: 10, font: 9.6pt)
  box(18, 146, 140, 212, [Observation #linebreak() Stage], rad: 10, font: 9.6pt)
  box(18, 570, 140, 632, [Investigation #linebreak() Stage 2], rad: 10, font: 9.6pt)
  box(18, 710, 140, 772, [Prescreening #linebreak() conclusions], rad: 10, font: 9.2pt)

  // ---------- 主干流程框 ----------
  box(205, 55, 985, 110, [Shake & Wait experiments], rad: 10)
  box(205, 145, 985, 200, [Separation kinetics & Phase equilibrium \~ f(T,c#sub[i], ...)], rad: 10)
  box(205, 220, 985, 272, [Feasibility Analysis: Phase equilibria, dynamics, and component distribution], rad: 10)

  // 主干箭头
  arrow((595, 110), (595, 145))
  arrow((595, 200), (595, 220))

  // 分支虚线标签
  box(215, 290, 345, 325, [Feasible], fill: white, st: dash, rad: 8, font: 10pt)
  box(655, 290, 785, 325, [Infeasible], fill: white, st: dash, rad: 8, font: 10pt)
  draw.line(P(280, 272), P(280, 290), stroke: est)
  draw.line(P(720, 272), P(720, 290), stroke: est)

  // Feasible 支路：长箭头 → 敏感性与操作区
  arrow((282, 325), (282, 550))
  box(215, 550, 360, 660, [Sensitivity and #linebreak() Operation #linebreak() Region], rad: 10, font: 10pt)

  // Infeasible 支路：向下箭头进入白色面板
  arrow((720, 325), (720, 360))
  draw.rect(P(495, 360), P(985, 665), fill: white, stroke: none, radius: 10 * u)

  // 白色面板内：两个障碍分析框
  box(512, 375, 675, 485, [Phase #linebreak() separation #linebreak() impediment #linebreak() due to foaming], st: dash, rad: 8, font: 9.6pt, lh: 1.15)
  box(678, 375, 970, 483, [General phase separation #linebreak() impediment], fill: c-gry, st: dash, rad: 8, font: 9.6pt)

  // 向下箭头
  arrow((580, 488), (580, 540))
  arrow((760, 488), (760, 540))
  arrow((900, 488), (900, 540))

  // 底部措施框
  box(512, 543, 668, 650, [Degassing #linebreak() investigations], rad: 10, font: 9.6pt)
  // 粗边框组合框（内分两个措施）
  draw.rect(P(678, 543), P(970, 650), fill: white, stroke: stroke(paint: c-ink, thickness: 2.6pt), radius: 12 * u)
  draw.rect(P(685, 550), P(838, 643), fill: white, stroke: thin, radius: 8 * u)
  draw.content(
    P(761, 596),
    text(size: 8.2pt, fill: c-ink)[Apply electric, #linebreak() magnetic, or #linebreak() gravitational #linebreak() force field],
    anchor: "center",
  )
  draw.rect(P(843, 550), P(963, 643), fill: c-gry, stroke: thin, radius: 8 * u)
  draw.content(
    P(903, 596),
    text(size: 8.2pt, fill: c-ink)[Add #linebreak() surface active #linebreak() substance],
    anchor: "center",
  )

  // 右侧反馈回路：从白色面板右侧 → 上 → 回到 Shake & Wait
  draw.line(P(985, 512), P(1028, 512), P(1028, 80), P(985, 80), stroke: est)
  draw.line(P(998, 80), P(985, 73), stroke: est)
  draw.line(P(998, 80), P(985, 87), stroke: est)

  // ---------- 底部结论要点 ----------
  let L(y, body) = draw.content(P(270, y), text(size: 8.8pt, fill: c-ink, body), anchor: "west")
  L(708, [Preliminary region of interest  e.g. T#sub[min,max], c#sub[i,min,max], τ#sub[min], τ = f(T,ci),])
  L(735, [Relevance ranking of influence parameter])
  L(762, [Flow and geometrical restrictions])
  L(789, [Additional applied means (fields, substances, etc.)])
})
