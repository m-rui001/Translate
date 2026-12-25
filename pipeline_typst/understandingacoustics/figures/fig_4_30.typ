// =====================================================================
// 图 4.30 —— 黏弹性隔振传递率（dB）随频率比 Ω 的变化（不同损耗因子）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_30.png（796×573 px）
// 横轴：Frequency ratio Ω=ω/ω_o（0.1～100，对数）；纵轴：Transmissibility (dB) 40～-80。
// 实线 δ_I=0.02；双点划线 δ_I=0.20；虚线 T_DHO(δ_R=0.10)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 796
#let Hp = 573
#let Wc = 13.5
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10.5pt, lang: "en")

#let ink = luma(20)
#let ax = 1.3pt + ink
// 绘图区：x=111..765 对应 log10Ω=-1..2；y=14..524 对应 40..-80 dB
#let X(lg) = 111 + (lg + 1) / 3 * 654
#let Y(db) = 14 + (40 - db) / 120 * 510

// 控制点 (log10Ω, dB) 分段线性插值
#let interp(ctrl, lg) = {
  let res = if lg >= ctrl.last().at(0) { ctrl.last().at(1) } else if lg <= ctrl.first().at(0) { ctrl.first().at(1) } else { ctrl.first().at(1) }
  for i in range(0, ctrl.len() - 1) {
    let (x0, y0) = ctrl.at(i)
    let (x1, y1) = ctrl.at(i + 1)
    if lg >= x0 and lg <= x1 { res = y0 + (y1 - y0) * (lg - x0) / (x1 - x0) }
  }
  res
}
// δ_I=0.02：高尖峰（约 33 dB）后 40 dB/dec 下降
#let c1 = ((-1, 0), (-0.1, 0.4), (0.0, 33), (0.06, 12), (0.14, 0), (0.5, -14), (1, -34), (1.5, -56), (2, -79))
// δ_I=0.20：较钝峰（约 14 dB），高频段与 c1 斜率相近
#let c2 = ((-1, 0), (-0.1, 0.5), (0.005, 14), (0.08, 6), (0.16, 0), (0.5, -15), (1, -36), (1.5, -57), (2, -80))
// T_DHO(δ_R=0.10)：峰值约 14 dB，高频渐近 -54 dB
#let c3 = ((-1, 0), (-0.1, 0.4), (0.005, 14), (0.08, 6), (0.16, 0), (0.5, -13), (1, -30), (1.5, -44), (2, -54))

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(111, 14), P(111, 524), stroke: ax)
  draw.line(P(111, 196), P(765, 196), stroke: 1.0pt + ink) // 0 dB 基准线

  // 纵轴刻度与数字
  for db in range(-80, 41, step: 20) {
    let yy = Y(db)
    draw.line(P(111, yy), P(121, yy), stroke: 1.1pt + ink)
    let lbl = if db < 0 { "-" + str(-db) } else { str(db) }
    draw.content(P(104, yy), anchor: "east", text(size: 10pt)[#lbl])
  }
  // 横轴刻度与数字
  let xlbls = ("0.1", "1.0", "10.0", "100.0")
  for i in range(0, 4) {
    let xx = X(i - 1)
    draw.line(P(xx, 196), P(xx, 186), stroke: 1.1pt + ink)
    draw.content(P(xx, 204), anchor: "north", text(size: 10pt)[#xlbls.at(i)])
  }

  // ---------- 三条曲线 ----------
  for (ctrl, st) in (
    (c1, 1.5pt + ink),
    (c2, (paint: ink, thickness: 1.5pt, dash: (8pt, 3pt, 1.5pt, 3pt))),
    (c3, (paint: ink, thickness: 1.5pt, dash: (6pt, 3pt))),
  ) {
    let pts = ()
    for i in range(0, 241) {
      let lg = -1 + i / 240 * 3
      pts.push(P(X(lg), Y(interp(ctrl, lg))))
    }
    draw.line(..pts, stroke: st, smooth: true)
  }

  // ---------- 标注与引线 ----------
  draw.content(P(196, 86), anchor: "center", text(size: 10.5pt)[$delta_I = 0.02$])
  draw.line(P(283, 84), P(342, 84), stroke: 1.4pt + ink, mark: (end: "stealth", scale: 0.65))
  draw.content(P(560, 164), anchor: "center", text(size: 10.5pt)[频率比 Ω = ω/ω#sub[o]])
  draw.line(P(560, 196), P(560, 172), stroke: 1.4pt + ink, mark: (end: "stealth", scale: 0.65))
  draw.content(P(425, 380), anchor: "center", text(size: 10.5pt)[$delta_I = 0.20$])
  draw.line(P(500, 380), P(570, 380), stroke: 1.4pt + ink, mark: (end: "stealth", scale: 0.65))
  draw.content(P(650, 260), anchor: "center", text(size: 10.5pt)[$T_("DHO") (delta_R = 0.10)$])
  draw.line(P(618, 276), P(586, 330), stroke: 1.4pt + ink, mark: (end: "stealth", scale: 0.65))

  // ---------- 轴标题 ----------
  draw.content(P(30, 270), anchor: "center", text(size: 11pt, rotate(-90deg, reflow: true)[传递率（dB）]))
})
