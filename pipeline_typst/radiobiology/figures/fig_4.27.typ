// =====================================================================
// 图 4.27 —— 不同剂量率照射后的存活曲线与毒物兴奋效应（Hormesis）
// 原图：pipeline_typst/radiobiology/figures/fig_4.27.png（617×398 px）
// 紫线自下而上：急性高剂量率（~1 Gy/min）→ 中低剂量率（~0.37 Gy/h）→
// 低剂量率（~0.8 Gy/h）→ 阈值剂量率；顶部黑色虚线为 hormesis。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let u = W / 617
#set page(width: W * 1cm, height: 398 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-purp = rgb(130, 40, 140)

// 坐标：y log 1..1e-4 → 90..360；x 0..16 → 60..560
#let gy(s) = 90 - (360 - 90) * calc.log(s, base: 10) / 4

#context canvas({
  draw.rect(P(0, 0), P(617, 398), fill: white, stroke: none)

  // ---------- 坐标轴（带箭头） ----------
  draw.line(P(60, 370), P(60, 20), stroke: 2pt + black)
  draw.line(P(60, 20), P(53, 34), stroke: 2pt + black)
  draw.line(P(60, 20), P(67, 34), stroke: 2pt + black)
  draw.line(P(60, 370), P(600, 370), stroke: 2pt + black)
  draw.line(P(600, 370), P(586, 363), stroke: 2pt + black)
  draw.line(P(600, 370), P(586, 377), stroke: 2pt + black)
  // y 轴刻度
  for (t, s) in (("10⁰", 1.0), ("10⁻¹", 0.1), ("10⁻²", 0.01), ("10⁻³", 0.001), ("10⁻⁴", 0.0001)) {
    let y = gy(s)
    draw.line(P(53, y), P(60, y), stroke: 1pt + black)
    draw.content(P(48, y), text(size: 9pt)[#t], anchor: "mid-east")
  }
  // x 轴小刻度（无数字）
  for k in range(1, 10) {
    let x = 60 + k * 50
    draw.line(P(x, 370), P(x, 378), stroke: 1.4pt + black)
  }
  draw.content(P(325, 394), text(size: 10pt)[剂量], anchor: "center")
  draw.content(P(20, 210), rotate(-90deg, reflow: true, text(size: 10.5pt)[存活分数]), anchor: "center")

  // ---------- Hormesis（黑色虚线，自 1 上升） ----------
  let hp = ()
  for i in range(21) {
    let t = i / 20
    hp.push(P(60 + t * 520, gy(1.0) - 32 * t * t))
  }
  draw.line(..hp, stroke: (paint: black, thickness: 1.6pt, dash: "dashed"))
  draw.content(P(490, 60), text(size: 9pt)[兴奋效应], anchor: "center")

  // ---------- 4 条紫色存活曲线（自 1.0 出发） ----------
  // 阈值剂量率（最上，缓慢下降）
  let th = ()
  for i in range(21) {
    let t = i / 20
    th.push(P(60 + t * 510, gy(calc.exp(-0.18 * t * 3.2))))
  }
  draw.line(..th, stroke: 2.2pt + c-purp)
  // 低剂量率 ~0.8 Gy/h
  let low = ()
  for i in range(21) {
    let t = i / 20
    low.push(P(60 + t * 490, gy(calc.exp(-0.9 * t * 3.0))))
  }
  draw.line(..low, stroke: 2.2pt + c-purp)
  // 较低剂量率 ~0.37 Gy/h
  let lower = ()
  for i in range(21) {
    let t = i / 20
    lower.push(P(60 + t * 330, gy(calc.exp(-1.7 * t * 3.0))))
  }
  draw.line(..lower, stroke: 2.2pt + c-purp)
  // 急性高剂量率 ~1 Gy/min
  let ac = ()
  for i in range(21) {
    let t = i / 20
    ac.push(P(60 + t * 230, gy(calc.exp(-2.6 * t * 3.0))))
  }
  draw.line(..ac, stroke: 2.2pt + c-purp)

  // ---------- 文字标注与引线 ----------
  // 阈值剂量率
  draw.content(P(495, 200), text(size: 9pt)[阈值], anchor: "center")
  draw.content(P(495, 218), text(size: 9pt)[剂量率], anchor: "center")
  draw.line(P(495, 188), P(500, 160), stroke: 1pt + black)
  draw.line(P(500, 160), P(496, 170), stroke: 1pt + black)
  draw.line(P(500, 160), P(504, 170), stroke: 1pt + black)

  // 低剂量率
  draw.content(P(470, 248), text(size: 9pt)[低剂量率], anchor: "center")
  draw.content(P(470, 266), text(size: 9pt)[~0.8 Gy/h], anchor: "center")
  draw.line(P(470, 278), P(485, 305), stroke: 1pt + black)
  draw.line(P(485, 305), P(480, 296), stroke: 1pt + black)
  draw.line(P(485, 305), P(488, 296), stroke: 1pt + black)

  // 较低剂量率
  draw.content(P(360, 296), text(size: 9pt)[较低], anchor: "center")
  draw.content(P(360, 314), text(size: 9pt)[剂量率], anchor: "center")
  draw.content(P(360, 332), text(size: 9pt)[~0.37 Gy/h], anchor: "center")
  draw.line(P(360, 288), P(330, 255), stroke: 1pt + black)
  draw.line(P(330, 255), P(337, 262), stroke: 1pt + black)
  draw.line(P(330, 255), P(340, 252), stroke: 1pt + black)

  // 急性高剂量率
  draw.content(P(165, 310), text(size: 9pt)[“急性”高], anchor: "center")
  draw.content(P(165, 328), text(size: 9pt)[剂量率], anchor: "center")
  draw.content(P(165, 346), text(size: 9pt)[~1 Gy/min], anchor: "center")
  draw.line(P(210, 305), P(245, 262), stroke: 1pt + black)
  draw.line(P(245, 262), P(236, 268), stroke: 1pt + black)
  draw.line(P(245, 262), P(238, 272), stroke: 1pt + black)
})
