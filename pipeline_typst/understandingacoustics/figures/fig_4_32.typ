// =====================================================================
// 图 4.32 —— 不同刚度比 α=K∞/K_o 下的传递率（dB）随频率比 Ω 的变化
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_32.png（707×601 px）
// 实线 α=1.5、δmax=0.20；虚线 α=3.0、δmax=0.58；点线 α=6.0、δmax=1.02；
// 点划线 T_DHO、δ_R=0.29。纵轴 20～-80 dB，横轴 0.1～100.0。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 707
#let Hp = 601
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(20)
#let ax = 1.3pt + ink
// 绘图区：x=91..688 对应 log10Ω=-1..2；0 dB 在 y=164，每 5.83 px/dB
#let X(lg) = 91 + (lg + 1) / 3 * 597
#let Y(db) = 164 - db * 5.83

#let interp(ctrl, lg) = {
  let res = if lg >= ctrl.last().at(0) { ctrl.last().at(1) } else if lg <= ctrl.first().at(0) { ctrl.first().at(1) } else { ctrl.first().at(1) }
  for i in range(0, ctrl.len() - 1) {
    let (x0, y0) = ctrl.at(i)
    let (x1, y1) = ctrl.at(i + 1)
    if lg >= x0 and lg <= x1 { res = y0 + (y1 - y0) * (lg - x0) / (x1 - x0) }
  }
  res
}
// α=1.5：峰值约 14 dB
#let c1 = ((-1, 0), (-0.1, 0.8), (0.0, 5), (0.05, 14), (0.1, 8), (0.16, 0), (0.4, -12), (1, -34), (1.5, -53), (2, -72))
// α=3.0：峰值约 6 dB
#let c2 = ((-1, 0), (-0.1, 0.6), (0.0, 6), (0.1, 4), (0.2, 0), (0.5, -11), (1, -28), (1.5, -48), (2, -72))
// α=6.0：峰值约 5 dB，高频端略缓
#let c3 = ((-1, 0), (-0.15, 0.8), (-0.05, 5), (0.05, 4), (0.18, 0), (0.5, -12), (1, -30), (1.5, -46), (2, -62))
// T_DHO(δ_R=0.29)
#let c4 = ((-1, 0), (-0.15, 0.5), (0.0, 4), (0.1, 3), (0.2, 0), (0.5, -10), (1, -25), (1.5, -38), (2, -48))

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(91, 26), P(91, 560), stroke: ax)
  draw.line(P(91, 164), P(688, 164), stroke: 1.0pt + ink)

  // 纵轴 20～-70 dB（步长 10）
  for db in range(-70, 21, step: 10) {
    let yy = Y(db)
    draw.line(P(91, yy), P(101, yy), stroke: 1.1pt + ink)
    let lbl = if db < 0 { "-" + str(-db) } else { str(db) }
    draw.content(P(84, yy), anchor: "east", text(size: 10pt)[#lbl])
  }
  // 横轴 0.1, 1.0, 10.0, 100.0
  let xlbls = ("0.1", "1.0", "10.0", "100.0")
  for i in range(0, 4) {
    let xx = X(i - 1)
    draw.line(P(xx, 164), P(xx, 154), stroke: 1.1pt + ink)
    draw.content(P(xx, 171), anchor: "north", text(size: 10pt)[#xlbls.at(i)])
  }

  // 四条曲线
  for (ctrl, st) in (
    (c1, 1.8pt + ink),
    (c2, (paint: ink, thickness: 1.5pt, dash: (7pt, 3pt))),
    (c3, (paint: ink, thickness: 1.5pt, dash: (1.2pt, 3pt))),
    (c4, (paint: ink, thickness: 1.5pt, dash: (7pt, 3pt, 1.5pt, 3pt))),
  ) {
    let pts = ()
    for i in range(0, 241) {
      let lg = -1 + i / 240 * 3
      pts.push(P(X(lg), Y(interp(ctrl, lg))))
    }
    draw.line(..pts, stroke: st, smooth: true)
  }

  // ---------- 标注 ----------
  draw.content(P(425, 34), anchor: "center", text(size: 10pt)[$alpha = K_infinity / K_o = 1.5$])
  draw.line(P(392, 54), P(302, 92), stroke: 1.4pt + ink, mark: (end: "stealth", scale: 0.65))
  draw.content(P(470, 62), anchor: "center", text(size: 10pt)[$delta_(max) = 0.20$])
  draw.content(P(490, 140), anchor: "center", text(size: 10.5pt)[频率比 Ω = ω/ω#sub[o]])
  draw.content(P(215, 278), anchor: "center", text(size: 10pt)[$alpha = K_infinity / K_o = 3.0$])
  draw.line(P(262, 260), P(282, 210), stroke: 1.4pt + ink, mark: (end: "stealth", scale: 0.65))
  draw.content(P(215, 300), anchor: "center", text(size: 10pt)[$delta_(max) = 0.58$])
  draw.content(P(505, 245), anchor: "center", text(size: 10pt)[$alpha = K_infinity / K_o = 6.0$])
  draw.line(P(470, 235), P(425, 224), stroke: 1.4pt + ink, mark: (end: "stealth", scale: 0.65))
  draw.content(P(505, 268), anchor: "center", text(size: 10pt)[$delta_(max) = 1.02$])
  draw.content(P(580, 330), anchor: "center", text(size: 10pt)[$T_("DHO")$])
  draw.content(P(585, 362), anchor: "center", text(size: 10pt)[$delta_R = 0.29$])
  draw.line(P(545, 330), P(510, 330), stroke: 1.4pt + ink, mark: (end: "stealth", scale: 0.65))

  // 纵轴标题
  draw.content(P(24, 300), anchor: "center", text(size: 11pt, rotate(-90deg, reflow: true)[传递率（dB）]))
})
