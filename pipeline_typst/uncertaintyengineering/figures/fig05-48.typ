// =====================================================================
// 图 5.48 —— 轮载标准差 σ_FW/F_W,0 与车身加速度标准差 σ_zB 的权衡曲线
// 原图：figures/fig05-48.png（658×490）
// 说明：黑实线=带阻尼器 FDVA，灰实线=无阻尼器 FDVA，虚线=可调阻尼器；
//       黑/灰圆点为设计点参考车；曲线按原图逐点量取近似重建。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 658
#let H = 490
#let wcm = 12.5
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm, height: H * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
// 坐标：x = 轮载标准差 0.045~0.065；y = 车身加速度标准差 0.34~0.44
#let X(v) = 138 + (v - 0.045) / 0.02 * 500
#let Y(v) = 430 - (v - 0.34) / 0.10 * 410
#let curve(tab, t: 1pt, col: black, dash: none, n: 40) = {
  let pts = ()
  for i in range(0, tab.len() - 1) {
    let a = tab.at(i)
    let b = tab.at(i + 1)
    for k in range(n) {
      let f = k / n
      let x = a.at(0) + (b.at(0) - a.at(0)) * f
      let y = a.at(1) + (b.at(1) - a.at(1)) * f
      pts.push(P(X(x), Y(y)))
    }
  }
  let last = tab.at(tab.len() - 1)
  pts.push(P(X(last.at(0)), Y(last.at(1))))
  draw.line(..pts, stroke: (paint: col, thickness: t, dash: dash))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(138, 430), P(640, 430), stroke: st(1pt, black))
  draw.line(P(138, 430), P(138, 12), stroke: st(1pt, black))
  for (v, label) in ((0.045, "0.045"), (0.05, "0.05"), (0.055, "0.055"), (0.06, "0.06"), (0.065, "0.065")) {
    draw.line(P(X(v), 430), P(X(v), 439), stroke: st(0.8pt, black))
    txt(X(v), 452, label, size: 12pt)
  }
  for (v, label) in ((0.34, "0.34"), (0.36, "0.36"), (0.38, "0.38"), (0.4, "0.4"), (0.42, "0.42"), (0.44, "0.44")) {
    draw.line(P(138, Y(v)), P(130, Y(v)), stroke: st(0.8pt, black))
    txt(96, Y(v), label, size: 12pt)
  }
  // 横轴标题移到刻度标签下方
  txt(390, 482, [车轮载荷标准差 $sigma_("F"_W) / F_("W",0)$], size: 11.5pt, style: "italic")
  // 纵轴标题（含符号与单位）
  draw.content(P(42, 220), text(size: 11.5pt, style: "italic", rotate(-90deg, reflow: true)[车身加速度标准差 $sigma_(dot(dot(z))_B)$（m/s#super[2]）]), anchor: "center", padding: 0pt)

  // ---------- 曲线 ----------
  // 带阻尼器（黑实线）
  curve(((0.0456, 0.440), (0.0460, 0.425), (0.0468, 0.408), (0.0476, 0.395), (0.0490, 0.382),
    (0.0505, 0.370), (0.0520, 0.361), (0.0535, 0.355), (0.0550, 0.352), (0.0570, 0.351),
    (0.0585, 0.347), (0.0600, 0.342), (0.0615, 0.340)), t: 1.3pt)
  // 无阻尼器（灰实线）
  curve(((0.0482, 0.396), (0.0490, 0.380), (0.0500, 0.368), (0.0515, 0.360), (0.0530, 0.355),
    (0.0550, 0.352), (0.0570, 0.350), (0.0590, 0.349), (0.0600, 0.349)), t: 1.3pt, col: rgb("#a0a0a0"))
  // 可调阻尼器（虚线）
  curve(((0.0470, 0.402), (0.0480, 0.398), (0.0495, 0.386), (0.0515, 0.372), (0.0535, 0.365),
    (0.0555, 0.360), (0.0580, 0.357), (0.0605, 0.355), (0.0630, 0.354), (0.0650, 0.354)),
    t: 1.1pt, dash: (5pt, 4pt))

  // ---------- 可调范围短斜线组 ----------
  for (x1, y1, x2, y2) in (
    (0.0472, 0.366, 0.0478, 0.380), (0.0480, 0.364, 0.0487, 0.378),
    (0.0492, 0.360, 0.0500, 0.376), (0.0505, 0.358, 0.0512, 0.371),
    (0.0518, 0.356, 0.0524, 0.366), (0.0530, 0.355, 0.0536, 0.363),
  ) {
    draw.line(P(X(x1), Y(y1)), P(X(x2), Y(y2)), stroke: st(0.7pt, black))
  }
  // 两点
  draw.circle(P(X(0.0528), Y(0.351)), radius: 7 * u, fill: black, stroke: none)
  draw.circle(P(X(0.0552), Y(0.351)), radius: 7 * u, fill: rgb("#9a9a9a"), stroke: none)

  // ---------- 文字标注与引线 ----------
  txt(196, 36, [带阻尼器 FDVA], size: 13pt, style: "italic", anchor: "west")
  draw.line(P(206, 52), P(171, 102), stroke: st(0.7pt, black))
  txt(298, 92, [无阻尼器 FDVA], size: 13pt, style: "italic", anchor: "west")
  draw.line(P(288, 106), P(221, 198), stroke: st(0.7pt, black))
  txt(402, 172, [可调阻尼器], size: 13pt, style: "italic", anchor: "west")
  draw.line(P(386, 186), P(263, 246), stroke: st(0.7pt, black))
  txt(454, 242, [设计点 FDVA], size: 13pt, style: "italic", anchor: "west")
  txt(454, 270, [参考车辆], size: 13pt, style: "italic", anchor: "west")
  // 两条引线分别指向黑色、灰色设计点
  draw.line(P(444, 252), P(338, 378), stroke: st(0.7pt, black))
  draw.line(P(444, 274), P(388, 378), stroke: st(0.7pt, black))
})
