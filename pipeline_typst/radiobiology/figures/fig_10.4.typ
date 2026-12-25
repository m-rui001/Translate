// =====================================================================
// 图 10.4 —— 银河宇宙线积分通量随粒子能量（10⁸–10²⁰ eV）的变化
// 双对数坐标、蓝色空心圆点列、Knee/Ankle 注释与通量单位标注。
// 原图：fig_10.4.png（933×613 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 613
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 11pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let blue = rgb("#1f6aa8")
#let arrowblue = rgb("#2f6fb0")

// 映射：logE 8..20, logFlux -30..5
#let x0 = 105
#let x1 = 885
#let y0 = 530
#let y1 = 25
#let px(logE) = x0 + (logE - 8) / 12 * (x1 - x0)
#let py(logF) = y0 - (logF + 30) / 35 * (y0 - y1)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外框
  draw.rect(P(x0, y1), P(x1, y0), fill: none, stroke: (paint: black, thickness: 1.4pt))
  // 横轴刻度
  for le in (8, 10, 12, 14, 16, 18, 20) {
    draw.line(P(px(le), y0), P(px(le), y0 + 6), stroke: 1pt)
    T(px(le), y0 + 20, [$10^#le$], size: 12pt)
  }
  T(760, 580, [能量（eV）], size: 16pt)
  // 纵轴刻度
  for lf in range(-30, 6, step: 5) {
    draw.line(P(x0, py(lf)), P(x0 - 6, py(lf)), stroke: 1pt)
    T(x0 - 30, py(lf), [$10^#lf$], size: 11pt)
  }
  // 纵轴标题
  draw.content(P(45, 280), text(size: 16pt, rotate(-90deg, reflow: true)[通量（1 / m² × s × sr × GeV）]), anchor: "center")

  // 蓝色数据点：低能段 ~ 10^3 平台；按 -2.7 斜率下降
  let pts = ()
  for i in range(0, 20) {
    let le = 8.5 + i * 0.15
    let lf = 3.4 - 0.0 * i
    pts.push((le, lf))
  }
  // 主下降段
  for i in range(0, 55) {
    let le = 10.5 + i * 0.17
    let lf = 1.8 - (le - 10.5) * 2.9
    // 在 knee 处略变缓
    if le > 15.5 {
      lf = 1.8 - 5 * 2.9 - (le - 15.5) * 3.25
    }
    if le > 18.6 {
      lf = 1.8 - 5 * 2.9 - 3.1 * 3.25 - (le - 18.6) * 2.9
    }
    pts.push((le, lf))
  }
  for p in pts {
    let le = p.at(0)
    let lf = p.at(1)
    if lf < -30 { continue }
    draw.circle(P(px(le), py(lf)), radius: 6 * u, fill: white, stroke: (paint: blue, thickness: 2pt))
  }

  // 注释箭头与文字
  // (1 particle per m²)/second 指向 10^11 eV 附近
  let ax1 = px(11.0)
  let ay1 = py(2.0)
  draw.line(P(ax1 + 120, ay1), P(ax1 + 10, ay1), stroke: (paint: arrowblue, thickness: 3pt))
  draw.line(P(ax1 + 10, ay1), P(ax1 + 24, ay1 - 6), stroke: (paint: arrowblue, thickness: 3pt))
  draw.line(P(ax1 + 10, ay1), P(ax1 + 24, ay1 + 6), stroke: (paint: arrowblue, thickness: 3pt))
  T(ax1 + 190, ay1 - 14, [每秒 1 个粒子/m²], size: 16pt, anchor: "west")

  // Knee 指向 ~10^15.5
  let ax2 = px(15.3)
  let ay2 = py(-12.5)
  draw.line(P(ax2 + 10, ay2), P(ax2 + 110, ay2), stroke: (paint: arrowblue, thickness: 3pt))
  draw.line(P(ax2 + 110, ay2), P(ax2 + 96, ay2 - 6), stroke: (paint: arrowblue, thickness: 3pt))
  draw.line(P(ax2 + 110, ay2), P(ax2 + 96, ay2 + 6), stroke: (paint: arrowblue, thickness: 3pt))
  T(ax2 - 15, ay2 - 35, [膝区], size: 15pt, anchor: "east")
  T(ax2 + 10, ay2 + 45, [每年 1 个粒子/m²], size: 15pt, anchor: "east")

  // Ankle 指向 ~10^18.5
  let ax3 = px(18.4)
  let ay3 = py(-23.5)
  draw.line(P(ax3 + 10, ay3), P(ax3 + 110, ay3), stroke: (paint: arrowblue, thickness: 3pt))
  draw.line(P(ax3 + 110, ay3), P(ax3 + 96, ay3 - 6), stroke: (paint: arrowblue, thickness: 3pt))
  draw.line(P(ax3 + 110, ay3), P(ax3 + 96, ay3 + 6), stroke: (paint: arrowblue, thickness: 3pt))
  T(ax3 - 5, ay3 - 35, [踝区], size: 15pt, anchor: "east")
  T(ax3 + 5, ay3 + 45, [每年 1 个粒子/km²], size: 15pt, anchor: "east")
})
