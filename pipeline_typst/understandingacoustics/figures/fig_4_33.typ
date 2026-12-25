// =====================================================================
// 图 4.33 —— 不同刚度-频率比 K=ω_max/ω_o 下的传递率曲线（原图右侧与左侧有裁切）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_33.png（654×557 px）
// 实线 K=3.0；虚线 K=4.0（标签右端被裁）；点线 K=6.0（标签右端被裁）。
// 保留原图裁切后的可见内容与断字，不补全被裁去的字符。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 654
#let Hp = 557
#let Wc = 12
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10.5pt, lang: "en")

#let ink = luma(20)
#let ax = 1.3pt + ink
// 绘图区：x=10..648 对应 log10Ω=-1..1；0 dB 在 y=175，每 6.3 px/dB
#let X(lg) = 10 + (lg + 1) / 2 * 638
#let Y(db) = 175 - db * 6.3

#let interp(ctrl, lg) = {
  let res = if lg >= ctrl.last().at(0) { ctrl.last().at(1) } else if lg <= ctrl.first().at(0) { ctrl.first().at(1) } else { ctrl.first().at(1) }
  for i in range(0, ctrl.len() - 1) {
    let (x0, y0) = ctrl.at(i)
    let (x1, y1) = ctrl.at(i + 1)
    if lg >= x0 and lg <= x1 { res = y0 + (y1 - y0) * (lg - x0) / (x1 - x0) }
  }
  res
}
// K=3.0 实线：轻微峰值后陡降
#let c1 = ((-1, 0), (-0.3, 0.1), (0.0, 4), (0.08, 3), (0.2, -6), (0.5, -28), (0.8, -52), (1, -62))
// K=4.0 虚线：峰值约 18 dB，随后更陡
#let c2 = ((-1, 0), (-0.2, 0.4), (0.05, 8), (0.1, 18), (0.16, 17), (0.25, 8), (0.4, -10), (0.7, -42), (1, -80))
// K=6.0 点线：峰值约 12 dB（偏左）
#let c3 = ((-1, 0), (-0.3, 0.6), (-0.08, 9), (0.0, 12), (0.06, 11), (0.15, 4), (0.3, -12), (0.6, -40), (0.8, -58), (1, -74))

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 坐标轴（原图 y 轴数字被裁去，仅保留刻度；x 轴右端 10 被裁）
  draw.line(P(10, 6), P(10, 540), stroke: ax)
  draw.line(P(10, 175), P(650, 175), stroke: 1.0pt + ink)

  // 纵轴可见刻度（无数字）
  for db in (20, 0, -20, -40, -60) {
    let yy = Y(db)
    draw.line(P(10, yy), P(20, yy), stroke: 1.1pt + ink)
  }
  // 横轴刻度
  for (lg, lbl) in ((-1, "0.1"), (0, "1.0"), (1, "10")) {
    let xx = X(lg)
    draw.line(P(xx, 175), P(xx, 165), stroke: 1.1pt + ink)
    draw.content(P(xx, 182), anchor: "north", text(size: 10.5pt)[#lbl])
  }

  // 三条曲线
  for (ctrl, st) in (
    (c1, 1.8pt + ink),
    (c2, (paint: ink, thickness: 1.6pt, dash: (8pt, 4pt))),
    (c3, (paint: ink, thickness: 1.6pt, dash: (1.2pt, 3pt))),
  ) {
    let pts = ()
    for i in range(0, 181) {
      let lg = -1 + i / 180 * 2
      pts.push(P(X(lg), Y(interp(ctrl, lg))))
    }
    draw.line(..pts, stroke: st, smooth: true)
  }

  // ---------- 标注（右端按原图裁切） ----------
  draw.content(P(175, 40), anchor: "center", text(size: 10.5pt)[K = ω#sub[max]/ω#sub[o] = 3.0])
  draw.line(P(198, 52), P(268, 82), stroke: 1.4pt + ink, mark: (end: "stealth", scale: 0.65))
  // 右上标签：原图在右缘截断为 "K = ω_max/ω_o ="（粘贴/裁切残留）
  draw.content(P(520, 40), anchor: "center", text(size: 10.5pt)[K = ω#sub[max]/ω#sub[o] =])
  draw.line(P(470, 52), P(392, 96), stroke: 1.4pt + ink, mark: (end: "stealth", scale: 0.65))
  // 右中标签：原图截断为 "K = ω_max/ω_o"
  draw.content(P(580, 252), anchor: "center", text(size: 10.5pt)[K = ω#sub[max]/ω#sub[o]])
  draw.line(P(535, 238), P(485, 222), stroke: 1.4pt + ink, mark: (end: "stealth", scale: 0.65))

  // 图内横轴标题
  draw.content(P(215, 208), anchor: "center", text(size: 10pt)[Frequency Ratio Ω = ω/ω#sub[o]])
})
