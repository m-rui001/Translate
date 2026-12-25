// =====================================================================
// 图 5.55 —— 轮载标准差 σ_Fw/F_w,0 与车身加速度标准差 σ_z̈b 的 Pareto 前沿
// 原图：figures/fig05-55.png（787×397）
// 说明：黑方块=主动系统设计点，黑菱形=被动系统设计点；
//       两曲线为对应 Pareto 线，形态按原图坐标量取近似重建。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 787
#let H = 397
#let wcm = 13.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.57 * 1cm, height: H * u * 1cm + 0.57 * 1cm, margin: 0.28cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let interp(x, tab) = {
  if x <= tab.at(0).at(0) { return tab.at(0).at(1) }
  for i in range(tab.len() - 1) {
    let a = tab.at(i)
    let b = tab.at(i + 1)
    if x <= b.at(0) {
      let k = (x - a.at(0)) / (b.at(0) - a.at(0))
      return a.at(1) + k * (b.at(1) - a.at(1))
    }
  }
  return tab.at(tab.len() - 1).at(1)
}
// 坐标：x = σ_Fw/F_w,0 0.04~0.12；y = σ_z̈b 0~0.6
#let X(v) = 102 + (v - 0.04) / 0.08 * 660
#let Y(v) = 330 - v / 0.6 * 312

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(102, 330), P(764, 330), stroke: st(1pt, black))
  draw.line(P(102, 330), P(102, 14), stroke: st(1pt, black))
  for (v, label) in ((0.04, "0.04"), (0.06, "0.06"), (0.08, "0.08"), (0.1, "0.1"), (0.12, "0.12")) {
    draw.line(P(X(v), 330), P(X(v), 340), stroke: st(0.8pt, black))
    txt(X(v), 355, label, size: 12pt)
  }
  for i in range(7) {
    let v = i * 0.1
    draw.line(P(102, Y(v)), P(92, Y(v)), stroke: st(0.8pt, black))
    txt(74, Y(v), if i == 0 { "0" } else { str(v) }, size: 12pt)
  }
  draw.content(P(430, 388), text(size: 12.5pt)[$sigma_("F"_w) \/ F_("w",0)$], anchor: "center", padding: 0pt)
  draw.content(P(28, 172), text(size: 12.5pt, style: "italic", rotate(-90deg, reflow: true)[$sigma_(dot(dot(z))_b)$ in m/s#super[2]]), anchor: "center", padding: 0pt)

  // ---------- 前沿曲线 ----------
  // 主动系统前沿（下方曲线）
  let active = ((0.04, 0.60), (0.045, 0.525), (0.05, 0.46), (0.06, 0.37), (0.07, 0.305),
    (0.08, 0.255), (0.09, 0.205), (0.10, 0.155), (0.11, 0.09), (0.12, 0.03))
  let passive = ((0.0755, 0.50), (0.078, 0.43), (0.081, 0.365), (0.085, 0.31),
    (0.09, 0.26), (0.095, 0.22), (0.10, 0.19), (0.105, 0.155), (0.11, 0.115), (0.12, 0.03))
  let curve(tab, t: 1pt) = {
    let pts = ()
    for i in range(0, 400) {
      let x = tab.at(0).at(0) + (tab.at(tab.len() - 1).at(0) - tab.at(0).at(0)) * i / 399
      pts.push(P(X(x), Y(interp(x, tab))))
    }
    draw.line(..pts, stroke: st(t, black))
  }
  curve(active, t: 1.0pt)
  curve(passive, t: 1.0pt)

  // ---------- 设计点 ----------
  // 主动（黑方块）(0.0808, 0.30)
  draw.rect(P(X(0.0808) - 10, Y(0.30) - 10), P(X(0.0808) + 10, Y(0.30) + 10), fill: black, stroke: none)
  // 被动（黑菱形）(0.0778, 0.415)
  let dx = X(0.0778)
  let dy = Y(0.415)
  draw.line(P(dx, dy - 14), P(dx + 11, dy), P(dx, dy + 14), P(dx - 11, dy), close: true, fill: black, stroke: none)

  // ---------- 文字标注 ----------
  txt(420, 52, [被动], size: 12.5pt, style: "italic")
  draw.line(P(406, 62), P(374, 102), stroke: st(0.8pt, black))
  txt(456, 142, [主动], size: 12.5pt, style: "italic")
  draw.line(P(444, 152), P(414, 170), stroke: st(0.8pt, black))
  // 曲线名称（沿曲线旋转）
  txt(420, 74, [被动系统 Pareto 前沿], size: 9.5pt, style: "italic", rot: -28deg)
  txt(360, 214, [主动系统 Pareto 前沿], size: 9.5pt, style: "italic", rot: -28deg)
})
