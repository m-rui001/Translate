// =====================================================================
// 图 5.35 —— 传感夹紧力（左轴 kN）与集成换能器信号（右轴 mV/V）随时间变化
// 原图：figures/fig05-35.png（1000×532）
// 说明：两条高频振荡带按包络用密集竖线近似重建；右侧附校准段局部放大插图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1000
#let H = 532
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
// 时间 t(s) → 像素；夹紧力 kN → 像素（0 kN 在 232，5 kN = 82 px）
#let X(t) = 95 + t * 11.25
#let Y(f) = 232 - f * 16.4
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
// 时间区间内密集振荡带（上下包络折线表）
#let band(t0, t1, lot, hit, step: 1.6, paint: rgb("#333333"), t: 0.35pt) = {
  let x = X(t0)
  let xend = X(t1)
  let i = 0
  while x < xend {
    let tt = t0 + (x - X(t0)) / 11.25
    let lo = interp(tt, lot)
    let hi = interp(tt, hit)
    if calc.rem(i, 2) == 0 {
      draw.line(P(x, Y(hi)), P(x, Y(lo)), stroke: st(t, paint))
    } else {
      draw.line(P(x, Y(hi * 0.97)), P(x, Y(lo + (hi - lo) * 0.2)), stroke: st(t, paint))
    }
    x += step
    i += 1
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标轴（左/右/下）----------
  draw.line(P(95, 20), P(95, 442), stroke: st(1pt, black))
  draw.line(P(95, 442), P(800, 442), stroke: st(1pt, black))
  for (f, label) in ((10, "10"), (5, "5"), (0, "0"), (-5, "-5"), (-10, "-10")) {
    let py = Y(f)
    draw.line(P(95, py), P(88, py), stroke: st(0.7pt, black))
    txt(74, py, label, size: 9.5pt)
  }
  for s in (0, 10, 20, 30, 40, 50, 60) {
    let px = X(s)
    draw.line(P(px, 442), P(px, 449), stroke: st(0.7pt, black))
    txt(px, 464, str(s), size: 9.5pt)
  }
  txt(430, 506, [时间（s）], size: 11.5pt, style: "italic")
  txt(30, 230, [传感夹紧力（kN）], size: 11.5pt, rot: 90deg, style: "italic")

  // 右轴（mV/V）
  draw.line(P(800, 20), P(800, 442), stroke: st(1pt, black))
  for (v, label) in ((0.3, "0.3"), (0.2, "0.2"), (0.1, "0.1"), (0, "0"), (-0.1, "-0.1"), (-0.2, "-0.2"), (-0.3, "-0.3")) {
    let py = 232 - v * 540
    draw.line(P(800, py), P(808, py), stroke: st(0.7pt, black))
    txt(822, py, label, size: 9.5pt)
  }
  txt(848, 230, [集成换能器（mV/V）], size: 11.5pt, rot: 90deg, style: "italic")

  // ---------- 图例 ----------
  draw.line(P(150, 20), P(172, 20), stroke: st(1.2pt, rgb("#b0b0b0")))
  draw.circle(P(161, 20), radius: 2.5 * u, fill: rgb("#b0b0b0"), stroke: none)
  txt(184, 20, [集成换能器], size: 11.5pt, anchor: "west", style: "italic")
  draw.line(P(150, 46), P(172, 46), stroke: st(1.2pt, rgb("#333333")))
  txt(184, 46, [传感夹紧], size: 11.5pt, anchor: "west", style: "italic")

  // ---------- 灰色带：integrated transducer ----------
  // 基线附近（0~4s）
  band(0, 4.0, ((0, -0.2), (4, -0.2)), ((0, 0.3), (4, 0.3)), step: 2.2, paint: rgb("#c8c8c8"), t: 0.3pt)
  // 4~8s 向下尖峰（至 -12 kN）
  band(4, 8.0, ((4, -0.5), (5.5, -2), (6.5, -6), (7.5, -12), (8.0, -9)),
    ((4, 0.4), (8.0, 0.4)), step: 1.5, paint: rgb("#c0c0c0"), t: 0.4pt)
  // 8~21.5s 下界到 0/-2，上界 2~4
  band(8.0, 21.5, ((8, -9), (9, -3.5), (10, -2.1), (12, -1.4), (16, -1.0), (21.5, -0.8)),
    ((8, 0), (11, 1.6), (13, 3.4), (16, 4.0), (20, 3.4), (21.5, 2.6)), step: 1.5, paint: rgb("#a8a8a8"), t: 0.45pt)
  // 21.5~63s 指数衰减带
  band(21.5, 63.0, ((21.5, 2.5), (25, 1.9), (30, 1.2), (36, 0.7), (44, 0.2), (52, -0.3), (63, -1.6)),
    ((21.5, 11.4), (24, 10.8), (30, 9.4), (36, 8.0), (44, 5.6), (52, 3.0), (58, 4.0), (63, 2.0)),
    step: 1.5, paint: rgb("#bdbdbd"), t: 0.45pt)

  // ---------- 黑色带：sensory clamping ----------
  band(0, 4.0, ((0, 0), (4, 0)), ((0, 0.15), (4, 0.15)), step: 2.4, paint: rgb("#555555"), t: 0.3pt)
  band(4.0, 7.2, ((4, 0), (5, -0.2), (6, -0.5), (7, -0.8)), ((4, 0.4), (5.5, 1.2), (7, 0.9)), step: 1.6, paint: rgb("#222222"), t: 0.4pt)
  band(7.2, 21.5, ((7.2, -0.7), (8, 0.1), (10, 0.9), (12, 1.0), (16, 0.7), (21.5, 0.8)),
    ((7.2, 1.3), (9, 2.6), (11, 3.6), (13, 4.0), (16, 3.7), (20, 3.2), (21.5, 2.9)), step: 1.6, paint: rgb("#222222"), t: 0.5pt)
  band(21.5, 36.0, ((21.5, 8.2), (24, 7.9), (30, 6.6), (36, 5.3)),
    ((21.5, 10.6), (24, 11.2), (30, 11.6), (33, 12.6), (36, 10.2)), step: 1.5, paint: rgb("#222222"), t: 0.5pt)
  band(36.0, 44.0, ((36, 5.4), (40, 4.2), (44, 3.2)),
    ((36, 9.0), (38, 11.0), (42, 11.6), (44, 11.2)), step: 1.6, paint: rgb("#222222"), t: 0.5pt)
  band(44.0, 63.0, ((44, 2.4), (50, 1.4), (56, 1.0), (63, 0.8)),
    ((44, 9.2), (46, 11.4), (50, 10.8), (54, 12.0), (60, 11.4), (63, 9.0)), step: 1.9, paint: rgb("#333333"), t: 0.45pt)

  // ---------- 关键标注 ----------
  // 芯棒力结束
  txt(410, 268, [芯棒力结束], size: 11.5pt, style: "italic")
  draw.line(P(352, 292), P(352, 262), stroke: st(1pt, rgb("#555555")))
  draw.line(P(352, 292), P(350, 302), P(350, 292), stroke: st(1pt, rgb("#555555")))
  // 校准阶段
  txt(660, 300, [校准], size: 11.5pt, style: "italic")
  txt(660, 326, [阶段], size: 11.5pt, style: "italic")
  draw.line(P(640, 292), P(640, 272), stroke: st(1pt, rgb("#555555")))
  draw.line(P(640, 300), P(652, 290), P(640, 300), stroke: st(1pt, rgb("#555555")))

  // ---------- 右侧局部放大插图（校准段 4 个脉冲）----------
  draw.rect(P(900, 20), P(995, 272), fill: white, stroke: st(0.8pt, rgb("#444444")))
  // 基线横线与 4 个尖峰脉冲
  draw.line(P(904, 150), P(990, 150), stroke: st(0.7pt, rgb("#333333")))
  for k in range(4) {
    let px = 918 + k * 18
    draw.line(P(px, 150), P(px, 40), P(px + 3, 40), P(px + 3, 150), stroke: st(0.8pt, rgb("#333333")))
    draw.line(P(px + 3, 150), P(px + 3, 240), P(px + 6, 240), P(px + 6, 150), stroke: st(0.8pt, rgb("#333333")))
  }
  // 插图外引线（与主图右轴相连）
  draw.line(P(800, 20), P(900, 20), stroke: st(0.6pt, rgb("#666666")))
  draw.line(P(800, 272), P(900, 272), stroke: st(0.6pt, rgb("#666666")))
})
