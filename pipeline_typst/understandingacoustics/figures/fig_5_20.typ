// =====================================================================
// 图 5.20 —— 剪切模量与损耗因子随约化频率的变化（双对数/双纵轴）
// 原图：pipeline_typst/understandingacoustics/figures/fig_5_20.png（953×752 px）
// 左纵轴：SHEAR MODULUS [Pa]，10^7～10^9（对数）；右纵轴：LOSS TANGENT 0.0～0.3；
// 横轴：REDUCED FREQUENCY [Hz]，10^-3～10^8（对数）。方块=剪切模量，圆点=损耗。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 953
#let Hp = 752
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(20)
#let ax = 1.4pt + ink
// 绘图区：x 111..848（11 个十倍频程），y 21..648
#let X(logf) = 111 + (logf + 3) / 11 * 737
#let YL(logm) = 648 - (logm - 7) / 2 * 627
#let YR(v) = 648 - v / 0.3 * 627
#let log10(v) = calc.log(v) / calc.ln(10)

// 对数插值助手：按控制点 (logf, value) 线性插值
#let interp(ctrl, lf) = {
  let res = if lf >= ctrl.last().at(0) { ctrl.last().at(1) } else if lf <= ctrl.first().at(0) { ctrl.first().at(1) } else { ctrl.first().at(1) }
  for i in range(0, ctrl.len() - 1) {
    let (x0, y0) = ctrl.at(i)
    let (x1, y1) = ctrl.at(i + 1)
    if lf >= x0 and lf <= x1 {
      res = y0 + (y1 - y0) * (lf - x0) / (x1 - x0)
    }
  }
  res
}

// 剪切模量控制点（log10 f, log10 G）
#let shear-ctrl = (
  (-3, 7.65), (-2, 8.00), (-1.9, 7.93), (-1, 8.32), (0, 8.58),
  (1, 8.76), (2, 8.91), (2.5, 8.93), (3, 8.86), (4, 8.72),
  (5, 8.60), (5.5, 8.48), (6, 8.30), (7, 8.14), (7.3, 8.10),
)
// 损耗因子控制点（log10 f, tanδ）
#let loss-ctrl = (
  (-3, 0.058), (-2, 0.066), (-1, 0.080), (0, 0.100), (1, 0.124),
  (2, 0.148), (3, 0.168), (4, 0.184), (5, 0.198), (6, 0.212),
  (7, 0.226), (7.3, 0.232),
)

#let sq(x, y) = draw.rect(P(x - 2.1, y + 2.1), P(x + 2.1, y - 2.1), stroke: 0.9pt + ink, fill: white)
#let ci(x, y) = draw.circle(P(x, y), radius: 2.2pt, stroke: 0.9pt + ink, fill: white)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)
  draw.rect(P(111, 21), P(848, 648), stroke: ax, fill: none)

  // ---------- 对数横轴：主刻度与次刻度 ----------
  for d in range(-3, 9) {
    let xx = X(d)
    draw.line(P(xx, 648), P(xx, 637), stroke: 1.2pt + ink)
    draw.content(P(xx, 655), anchor: "north", text(size: 9.5pt)[10#super[#d]])
    // 每个十倍频程内 2..9 的次刻度
    if d < 8 {
      for m in range(2, 10) {
        let xm = X(d + log10(m))
        draw.line(P(xm, 648), P(xm, 642), stroke: 0.8pt + ink)
      }
    }
  }
  // ---------- 左纵轴：10^7, 10^8, 10^9 + 对数次刻度 ----------
  for k in range(7, 10) {
    let yy = YL(k)
    draw.line(P(111, yy), P(122, yy), stroke: 1.2pt + ink)
    draw.content(P(103, yy), anchor: "east", text(size: 10pt)[10#super[#k]])
  }
  for k in range(7, 9) {
    for m in range(2, 10) {
      let ym = YL(k + log10(m))
      draw.line(P(111, ym), P(117, ym), stroke: 0.8pt + ink)
    }
  }
  // ---------- 右纵轴：0.0～0.3，步长 0.1 ----------
  for i in range(0, 4) {
    let v = i * 0.1
    let yy = YR(v)
    draw.line(P(848, yy), P(837, yy), stroke: 1.2pt + ink)
    let lbl = if i == 0 { "0.0" } else { str(calc.round(v * 10) / 10) }
    draw.content(P(856, yy), anchor: "west", text(size: 10pt)[#lbl])
  }

  // ---------- 数据曲线与标记 ----------
  // 剪切模量：方块标记
  let sp = ()
  let n = 220
  for i in range(0, n + 1) {
    let lf = -3 + i / n * 10.3
    let xx = X(lf)
    let yy = YL(interp(shear-ctrl, lf))
    sp.push(P(xx, yy))
  }
  draw.line(..sp, stroke: 1.4pt + ink)
  for i in range(0, 106) {
    let lf = -3 + i / 105 * 10.3
    sq(X(lf), YL(interp(shear-ctrl, lf)))
  }
  // 损耗因子：圆点标记
  let lp = ()
  for i in range(0, n + 1) {
    let lf = -3 + i / n * 10.3
    lp.push(P(X(lf), YR(interp(loss-ctrl, lf))))
  }
  draw.line(..lp, stroke: 1.4pt + ink)
  for i in range(0, 106) {
    let lf = -3 + i / 105 * 10.3
    ci(X(lf), YR(interp(loss-ctrl, lf)))
  }

  // ---------- 图例 ----------
  draw.line(P(361, 535), P(405, 535), stroke: 1.3pt + ink)
  sq(383, 535)
  draw.content(P(422, 535), anchor: "west", text(size: 10pt)[剪切])
  draw.line(P(361, 572), P(405, 572), stroke: 1.3pt + ink)
  ci(383, 572)
  draw.content(P(422, 572), anchor: "west", text(size: 10pt)[损耗角正切(1)])

  // ---------- 轴标题 ----------
  draw.content(P(480, 723), anchor: "center", text(size: 11pt)[折合频率 [Hz]])
  draw.content(P(24, 335), anchor: "center", text(size: 11pt, rotate(-90deg, reflow: true)[剪切模量 [Pa]]))
  draw.content(P(925, 335), anchor: "center", text(size: 11pt, rotate(-90deg, reflow: true)[损耗角正切]))
})
