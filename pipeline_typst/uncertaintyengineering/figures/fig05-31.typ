// =====================================================================
// 图 5.31 —— 成形力—时间曲线（含特征时刻 t1–t4）与相关系数表
// 原图：figures/fig05-31.png（895×674）
// 说明：纵轴 0~20 kN，横轴 0~3.5 s 后断轴至 55 s。
//       曲线的高频振动与均值包络按原图轮廓近似重建；
//       下方表格给出各特征力与力曲线相关系数 r（12 个试件）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 895
#let H = 674
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 8pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
// 坐标换算
#let X(t) = 190 + t / 3.5 * 458
#let Y(f) = 395 - f / 20 * 365
#let interp(x, table) = {
  if x <= table.at(0).at(0) { return table.at(0).at(1) }
  for i in range(table.len() - 1) {
    let a = table.at(i)
    let b = table.at(i + 1)
    if x <= b.at(0) {
      let k = (x - a.at(0)) / (b.at(0) - a.at(0))
      return a.at(1) + k * (b.at(1) - a.at(1))
    }
  }
  return table.at(table.len() - 1).at(1)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(190, 395), P(654, 395), stroke: st(1pt, black))
  draw.line(P(190, 395), P(190, 14), stroke: st(1pt, black))
  for i in range(8) {
    let t = i * 0.5
    let px = X(t)
    draw.line(P(px, 395), P(px, 403), stroke: st(0.7pt, black))
    txt(px, 416, if calc.fract(t) == 0 { str(int(t)) } else { str(t) }, size: 9pt)
  }
  for i in (0, 5, 10, 15, 20) {
    let py = Y(i)
    draw.line(P(190, py), P(182, py), stroke: st(0.7pt, black))
    txt(166, py, str(i), size: 9pt)
  }
  txt(410, 452, [时间（s）], size: 11pt, style: "italic")
  // 纵轴标题旋转
  draw.content(P(128, 200), text(size: 11pt, style: "italic", rotate(-90deg, reflow: true)[力（kN）]), anchor: "center", padding: 0pt)

  // ---------- 曲线包络 ----------
  let mean-tab = ((0.0, 2.35), (0.7, 2.4), (0.9, 4.0), (1.05, 6.5), (1.2, 9.0),
    (1.3, 9.7), (1.45, 9.4), (1.7, 8.2), (2.1, 7.6), (2.3, 7.4),
    (2.6, 8.0), (2.8, 7.5), (3.0, 6.6), (3.2, 5.5), (3.45, 4.6))
  let amp-tab = ((0.0, 0.6), (0.7, 0.6), (0.9, 1.5), (1.0, 3.8), (1.1, 6.0),
    (1.2, 8.0), (1.3, 10.6), (1.45, 8.8), (1.7, 5.5), (2.1, 4.6),
    (2.3, 3.0), (2.6, 1.9), (2.8, 2.0), (3.0, 2.2), (3.2, 2.2), (3.45, 1.8))
  // 画连续振荡折线（约 19 Hz，每周期 2 个采样点，保证尖峰清晰可辨）
  let pts = ()
  for i in range(0, 140) {
    let t = i / 38.0
    if t > 3.47 { break }
    let m = interp(t, mean-tab)
    let a = interp(t, amp-tab)
    let y = if calc.rem(i, 2) == 0 { m + a } else { m - a * 0.75 }
    pts.push(P(X(t), Y(y)))
  }
  draw.line(..pts, stroke: st(0.55pt, rgb("#444444")))
  // 均值虚线（细点线）
  let mpts = ()
  for i in range(0, 70) {
    let t = i / 20.0
    if t > 3.47 { break }
    mpts.push(P(X(t), Y(interp(t, mean-tab))))
  }
  draw.line(..mpts, stroke: (paint: rgb("#333333"), thickness: 0.6pt, dash: (2pt, 2pt)))

  // ---------- 特征时刻竖线、圆点、t 标签、表格引线 ----------
  // t 标签统一放在横轴标题下方，避免与刻度数字/轴标题相压
  let marks = ((1.36, [$t_1$], 480), (2.16, [$t_2$], 480), (2.68, [$t_3$], 480), (3.00, [$t_4$], 480))
  for (t, label, ly) in marks {
    let px = X(t)
    let fy = interp(t, mean-tab)
    draw.line(P(px, Y(fy)), P(px, 395), stroke: st(0.45pt, rgb("#bbbbbb")))
    draw.circle(P(px, Y(fy)), radius: 3.2 * u, fill: white, stroke: st(0.8pt, black))
    draw.line(P(px, 432), P(px, 462), stroke: st(0.45pt, rgb("#bbbbbb")))
    draw.line(P(px, 498), P(px, 520), stroke: st(0.45pt, rgb("#bbbbbb")))
    draw.content(P(px, ly), text(size: 10pt)[#label], anchor: "center", padding: 0pt)
  }
  // 顶部表格列引线
  let cols = (280, 392, 504, 616, 728, 840)
  draw.line(P(X(1.36), 520), P(280, 530), stroke: st(0.45pt, rgb("#bbbbbb")))
  draw.line(P(X(2.16), 520), P(392, 530), stroke: st(0.45pt, rgb("#bbbbbb")))
  draw.line(P(X(2.68), 520), P(504, 530), stroke: st(0.45pt, rgb("#bbbbbb")))
  draw.line(P(X(3.00), 520), P(616, 530), stroke: st(0.45pt, rgb("#bbbbbb")))

  // ---------- 断轴与 55 s 段 ----------
  let bx = 660
  draw.line(P(bx, 383), P(bx + 6, 372), P(bx + 12, 386), P(bx + 18, 374), stroke: st(1pt, black))
  // 55 s 段曲线（小型振荡后水平约 5.5 kN）
  let pts55 = ()
  for i in range(0, 40) {
    let x = 700 + i * 1.0
    let y = if x < 740 { 5.5 + 0.6 * calc.sin(i * 2.2) } else { 5.5 }
    pts55.push(P(x, Y(y)))
  }
  draw.line(..pts55, stroke: st(0.7pt, rgb("#333333")))
  draw.line(P(696, 372), P(700, 398), stroke: st(0.7pt, black))
  txt(738, 416, [55], size: 9pt)
  // 55 s 引线到 F_rem,end 列
  draw.line(P(738, Y(5.5)), P(738, 490), P(840, 490), P(840, 530), stroke: st(0.45pt, rgb("#bbbbbb")))
  draw.line(P(715, Y(5.5)), P(700, 490), P(700, 516), P(728, 516), P(728, 530), stroke: st(0.45pt, rgb("#bbbbbb")))

  // ---------- 表格 ----------
  let tx0 = 10
  let tx1 = 886
  let ty0 = 536
  let ty1 = 668
  let c0 = 186
  let cw = (tx1 - c0) / 6
  let rh = (ty1 - ty0) / 2
  draw.rect(P(tx0, ty0), P(tx1, ty1), fill: none, stroke: st(1pt, black))
  for i in range(6) {
    draw.line(P(c0 + i * cw, ty0), P(c0 + i * cw, ty1), stroke: st(0.8pt, black))
  }
  // 表头与数值两行
  draw.line(P(tx0, ty0 + rh), P(tx1, ty0 + rh), stroke: st(0.8pt, black))
  let heads = ([$F_"max"$], [$F_"rem,max"$], [$F_"rem"$  ($t_2$)], [$F_"rem"$  ($t_3$)], [$F_"rem"$  ($t_4$)], [$F_"rem,end"$])
  for (i, h) in heads.enumerate() {
    draw.content(P(c0 + (i + 0.5) * cw, ty0 + rh / 2), text(size: 9.5pt, h), anchor: "center", padding: 0pt)
  }
  let vals = ("61%", "56%", "79%", "83%", "89%", "100%")
  for (i, v) in vals.enumerate() {
    txt(c0 + (i + 0.5) * cw, ty0 + 1.5 * rh, v, size: 11pt)
  }
  // 左侧行标题（限定在数据行内，两行不越界）
  txt(tx0 + 12, ty0 + rh + 22, [相关系数 $r$], size: 10.5pt, anchor: "west", style: "italic")
  txt(tx0 + 12, ty0 + rh + 48, [（12 个试样）], size: 10.5pt, anchor: "west", style: "italic")
})
