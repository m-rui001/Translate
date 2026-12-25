// =====================================================================
// 图 6.20 —— 性能 f 的影响因子模型：(a) 半径/范围与所需最小性能；
//             (b) 裕度 m 与优雅度 g（在 f_min 处的斜率/夹角）
// 原图：figures/fig06-20.png（871×857）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 871
#let H = 857
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))
#let arrow2(a, b, t: 0.8pt) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black),
  mark: (start: "stealth", end: "stealth", fill: black, scale: 0.42),
)
// 坐标轴：ox, oy 原点
#let axes(ox, oy, top: 40, right: 760) = {
  ln((ox, oy), (right, oy), t: 1pt)
  ln((ox, oy), (ox, top), t: 1pt)
  draw.line(P(ox, top), P(ox - 7, top + 18), P(ox + 7, top + 18), close: true, fill: black, stroke: none)
  draw.line(P(right, oy), P(right - 18, oy - 7), P(right - 18, oy + 7), close: true, fill: black, stroke: none)
  txt(ox + 24, top + 8, [$f$], size: 16pt, style: "italic")
  txt(ox + 34, oy - 44, [性能], size: 13pt, rot: 90deg)
  txt(right + 16, oy - 6, [$i$], size: 16pt, style: "italic")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) ============
  let ox = 128
  let oy = 408
  axes(ox, oy, top: 30, right: 740)
  // f_min 水平虚线
  let ymin = 258
  draw.line(P(ox + 6, ymin), P(700, ymin), stroke: (paint: black, thickness: 0.8pt, dash: (7pt, 4pt)))
  txt(666, ymin + 26, [所需最小], size: 13pt)
  txt(666, ymin + 52, [性能], size: 13pt)
  txt(748, ymin + 44, [$f_"min"$], size: 16pt, style: "italic")
  // 设计点 d 竖虚线
  let xd = 220
  draw.line(P(xd, oy + 26), P(xd, 108), stroke: (paint: black, thickness: 0.8pt, dash: (7pt, 4pt)))
  txt(96, oy + 8, [设计点], size: 13pt)
  txt(198, oy + 8, [$d$], size: 16pt, style: "italic")
  draw.line(P(170, oy - 6), P(148, oy + 12), stroke: st(0.7pt, black))
  // 曲线：双峰 + 中间谷
  let curve = ()
  for i in range(0, 500) {
    let xx = 100 + i * 1.14
    // 峰值曲线：第一个峰在 xx=250（高 170），谷 340（低 35），第二峰 396（高 100）
    let p1 = 170 * calc.exp(-((xx - 252) / 62) * ((xx - 252) / 62))
    let p2 = 100 * calc.exp(-((xx - 398) / 34) * ((xx - 398) / 34))
    let base = 40
    let yy = ymin + 26 - (base + p1 + p2 - 10)
    curve.push(P(xx, yy))
  }
  draw.line(..curve, stroke: st(1.2pt, black))

  // 半径的性能 r_p：水平双箭头（从设计点竖线到右侧边界线）
  let xr = 322
  draw.line(P(xr, oy), P(xr, 104), stroke: st(0.8pt, black))
  arrow2((xd, 112), (xr, 112), t: 1.2pt)
  txt(152, 22, [半径          的], size: 13pt)
  txt(272, 50, [性能], size: 13pt)
  txt(410, 84, [$r_p$], size: 16pt, style: "italic")
  draw.line(P(300, 46), P(300, 66), stroke: st(0.8pt, black))
  // 下方双向箭头（从设计点到参考线）
  arrow2((142, 284), (xr, 284), t: 1.2pt)
  draw.line(P(142, 258), P(142, 300), stroke: st(0.8pt, black))
  draw.line(P(xr, 258), P(xr, 300), stroke: st(0.8pt, black))
  // 范围 p（第二峰宽度）
  let xa = 452
  let xb = 508
  draw.line(P(xa, ymin - 18), P(xa, oy), stroke: st(0.6pt, black))
  draw.line(P(xb, ymin - 18), P(xb, oy), stroke: st(0.6pt, black))
  arrow2((xa, ymin - 6), (xb, ymin - 6), t: 1.2pt)
  txt(482, ymin + 30, [范围], size: 13pt)
  txt(568, ymin + 34, [$p$], size: 16pt, style: "italic")
  draw.line(P(520, ymin + 18), P(500, ymin + 4), stroke: st(0.7pt, black))
  // 性能 / 影响 因子 i
  txt(360, oy + 28, [性能], size: 13pt)
  draw.line(P(316, oy - 6), P(290, oy - 150), stroke: st(0.7pt, black))
  txt(706, oy + 30, [影响], size: 13pt)
  txt(834, oy + 26, [因子 $i$], size: 13pt)
  txt(452, 452, [(a)], size: 14pt)

  // ============ (b) ============
  let ox2 = 128
  let oy2 = 590
  axes(ox2, oy2, top: 190, right: 740)
  // f_min 水平虚线
  let ymin2 = 468
  draw.line(P(ox2 + 6, ymin2), P(760, ymin2), stroke: (paint: black, thickness: 0.8pt, dash: (7pt, 4pt)))
  txt(780, ymin2 - 2, [$f_"min"$], size: 16pt, style: "italic")
  // 设计点 d 竖虚线
  let xd2 = 272
  draw.line(P(xd2, oy2 + 26), P(xd2, 220), stroke: (paint: black, thickness: 0.8pt, dash: (7pt, 4pt)))
  txt(100, oy2 + 16, [设计点], size: 13pt)
  txt(278, oy2 + 18, [$d$], size: 16pt, style: "italic")
  draw.line(P(232, oy2 - 6), P(206, oy2 + 22), stroke: st(0.7pt, black))
  // 曲线（先升后降，穿越 f_min）
  let curve2 = ()
  for i in range(0, 520) {
    let xx = 138 + i * 1.0
    let yy = 220 + ((xx - 240) / 108) * ((xx - 240) / 108) * 44 + (if xx > 240 { (xx - 240) * 0.62 } else { 0 })
    curve2.push(P(xx, yy))
  }
  draw.line(..curve2, stroke: st(1.2pt, black))
  // 交叉点（f_min 与曲线交点）竖虚线
  let xc = 442
  draw.line(P(xc, ymin2), P(xc, oy2 + 24), stroke: (paint: black, thickness: 0.8pt, dash: (7pt, 4pt)))
  // 切线（在交点处的斜线）
  let xp1 = 350
  let xp2 = 520
  ln((xp1, 340), (xp2, 570), t: 1pt)
  // 夹角弧（优雅度 g）
  let arcpts = ()
  for i in range(0, 11) {
    let a = 30deg + i * 40deg / 10
    arcpts.push(P(xc - 34 * calc.cos(a), ymin2 + 34 * calc.sin(a) * 0.9))
  }
  draw.line(..arcpts, stroke: st(1.2pt, black))
  // 裕度 m 双向竖箭头（设计点到 f_min）
  arrow2((xd2 + 148, 228), (xd2 + 148, ymin2), t: 1.2pt)
  ln((xd2 + 130, 228), (xd2 + 166, 228), t: 0.8pt)
  ln((xd2 + 130, ymin2), (xd2 + 166, ymin2), t: 0.8pt)
  // 文字
  txt(430, 220, [裕度], size: 13pt)
  txt(500, 250, [$m$], size: 16pt, style: "italic")
  draw.line(P(444, 236), P(410, 248), stroke: st(0.7pt, black))
  txt(560, 330, [优雅度], size: 13pt)
  txt(654, 356, [$g$], size: 16pt, style: "italic")
  draw.line(P(540, 344), P(486, 396), stroke: st(0.7pt, black))
  // 轴尾标签
  txt(706, oy2 + 42, [影响], size: 13pt)
  txt(832, oy2 + 40, [因子 $i$], size: 13pt)
  txt(448, 630, [(b)], size: 14pt)
})
