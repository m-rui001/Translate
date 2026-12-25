// =====================================================================
// 图 6.21 —— 不同失效情形下的性能—影响因子曲线 f_A(x), f_B(x), f_C(x), f_k(x)
// 原图：figures/fig06-21.png（914×337）
// 说明：性能曲线采用峰形近似重建；虚线为 f_min 与设计点位置；
//       右侧为各曲线对应的失效情形说明。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 914
#let H = 337
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.67 * 1cm, height: H * u * 1cm + 0.67 * 1cm, margin: 0.33cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左图：坐标轴 ----------
  ln((40, 315), (352, 315), t: 1pt)
  ln((40, 315), (40, 8), t: 1pt)
  draw.line(P(40, 10), P(34, 26), P(46, 26), close: true, fill: black, stroke: none)
  draw.line(P(350, 315), P(334, 309), P(334, 321), close: true, fill: black, stroke: none)
  draw.content(P(22, 160), text(size: 13pt, rotate(-90deg, reflow: true)[性能]), anchor: "center", padding: 0pt)
  txt(26, 22, [$f$], size: 14pt, style: "italic")
  txt(306, 334, [影响因子], size: 13pt)
  txt(386, 334, [$i$], size: 14pt, style: "italic")

  // 曲线辅助：路径插值
  let curve(tab, t: 1.2pt, dash: none) = {
    let pts = ()
    for i in range(0, tab.len() - 1) {
      let a = tab.at(i)
      let b = tab.at(i + 1)
      for k in range(12) {
        let f = k / 12
        let xx = a.at(0) + (b.at(0) - a.at(0)) * f
        let yy = a.at(1) + (b.at(1) - a.at(1)) * f
        pts.push(P(xx, yy))
      }
    }
    let e = tab.at(tab.len() - 1)
    pts.push(P(e.at(0), e.at(1)))
    draw.line(..pts, stroke: (paint: black, thickness: t, dash: dash))
  }
  // f_A(x)（虚线，较低峰）
  curve(((70, 300), (85, 250), (100, 200), (115, 168), (130, 158), (148, 170), (170, 205),
    (195, 250), (225, 285), (265, 305), (320, 312)), dash: (6pt, 4pt))
  // f_B(x)（点划线，峰略右移）
  curve(((72, 290), (95, 225), (118, 175), (140, 155), (162, 160), (190, 190), (220, 232),
    (255, 270), (300, 300), (330, 312)), dash: (6pt, 3pt, 1.5pt, 3pt))
  // f_C(x)（点划线，宽峰，尾部较高）
  curve(((68, 292), (90, 235), (112, 182), (138, 148), (165, 140), (195, 148), (225, 168),
    (258, 200), (292, 245), (322, 286), (348, 306)), dash: (6pt, 3pt, 1.5pt, 3pt))
  // f_k=1(x)（实线，峰居中，尾部最低）
  curve(((68, 305), (84, 262), (102, 212), (122, 178), (145, 164), (168, 172), (192, 196),
    (216, 224), (245, 262), (278, 292), (310, 310), (345, 314)), t: 1.6pt)

  // f_min 水平虚线
  let ymin = 208
  draw.line(P(50, ymin), P(390, ymin), stroke: (paint: black, thickness: 0.6pt, dash: (6pt, 4pt)))
  txt(426, ymin + 2, [$f_"min"$], size: 14pt, style: "italic")
  // 设计点竖虚线
  let xd = 148
  draw.line(P(xd, 38), P(xd, 318), stroke: (paint: black, thickness: 0.6pt, dash: (6pt, 4pt)))
  txt(268, 20, [设计点], size: 13pt)
  txt(356, 20, [$d$], size: 14pt, style: "italic")
  draw.line(P(238, 30), P(184, 80), stroke: st(0.7pt, black))
  // 不确定性集合 U
  txt(318, 108, [不确定性], size: 13pt)
  txt(304, 134, [集合 $U$], size: 13pt)
  draw.line(P(282, 142), P(176, 194), stroke: st(0.7pt, black))
  // 水平双箭头
  draw.line(P(118, 246), P(220, 246), stroke: st(1.2pt, black), mark: (start: "stealth", end: "stealth", fill: black, scale: 0.45))
  ln((118, 236), (118, 262), t: 0.8pt)
  ln((220, 236), (220, 262), t: 0.8pt)
  draw.line(P(170, 246), P(262, 300), stroke: st(0.6pt, black))

  // ---------- 图例列 ----------
  let lx = 444
  let lx2 = 488
  let lt = 528
  let rows = ((22, [$f_A (x),$], (6pt, 4pt), none), (78, [$f_B (x),$], (6pt, 3pt, 1.5pt, 3pt), none),
    (134, [$f_C (x),$], (6pt, 3pt, 1.5pt, 3pt), none), (268, [$f_(k=1) (x),$], none, 1.4pt))
  for (yy, label, dash, tt) in rows {
    draw.line(P(lx, yy), P(lx2, yy), stroke: (paint: black, thickness: 1.1pt, dash: dash))
    draw.content(P(lt, yy), text(size: 14pt)[#label], anchor: "west", padding: 0pt)
  }
  // 第 4 行前面加实线示意的说明
  draw.line(P(lx, 252), P(lx2, 252), stroke: st(1.1pt, black))
  draw.content(P(lt, 252), text(size: 14pt)[$f_(k=1) (x)$], anchor: "west", padding: 0pt)

  // ---------- 右侧说明文字 ----------
  let cols = ((582, 744, 806, 758, [部件失效], [$A$]), (582, 744, 806, 812, [部件失效], [$B$]),
    (582, 744, 806, 868, [部件失效], [$C$]), (582, 744, 806, 946, [最坏情况失效], [1 个部件]))
  // 四行（y 位置：22/54、82/114、140/172、220/252/286）
  let entries = (
    (24, [功能], [性能], [在......之], [部件失效], [$A$], 778),
    (84, [功能], [性能], [在......之], [部件失效], [$B$], 782),
    (142, [功能], [性能], [在......之], [部件失效], [$C$], 792),
    (238, [功能], [性能], [在......之], [最坏情况失效], [1 个部件], 794),
  )
  for (yy, w1, w2, w3, w4, w5, x5) in entries {
    draw.content(P(590, yy), text(size: 15pt, lang: "zh", region: "cn")[#w1], anchor: "west", padding: 0pt)
    draw.content(P(696, yy), text(size: 15pt, lang: "zh", region: "cn")[#w2], anchor: "west", padding: 0pt)
    draw.content(P(784, yy), text(size: 15pt, lang: "zh", region: "cn")[#w3], anchor: "west", padding: 0pt)
    draw.content(P(590, yy + 32), text(size: 15pt, lang: "zh", region: "cn")[#w4], anchor: "west", padding: 0pt)
    draw.content(P(x5, yy + 32), text(size: 15pt)[#w5], anchor: "west", padding: 0pt)
  }
})
