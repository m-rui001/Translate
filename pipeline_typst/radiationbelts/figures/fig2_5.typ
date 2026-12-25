// =====================================================================
// 图 2.5 —— 电子在偶极场中的三种周期性运动（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig2_5.png（974×582 px）
// 左：回旋运动（绕磁力线的螺旋）；中：反弹运动（南北镜点间往返）；
// 右：漂移运动（绕地球的环向漂移）。B 为品红色磁场方向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 974
#let H = 582
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)

#let mag = rgb("#d81e6a")     // 磁场/标注品红
#let eblue = rgb("#3f4fb5")   // 电子与轨迹蓝色
#let dblue = rgb("#3f4fb5")

// 电子符号（深蓝圆点）
#let electron(x, y, r: 10) = {
  circ(x, y, r, u, fill: dblue, color: dblue, w: 0.2pt)
  draw.circle(P(x - 2, y - 2, u), radius: 2.2 * u, fill: rgb("#8fa0e8"), stroke: none)
}

#canvas({
  bg(W, H, u)

  // ================= 左：回旋运动 =================
  // 磁力线（略带弯曲的品红直线）
  curve(((150, 540), (250, 400), (285, 240), (250, 80)), u, color: mag, w: lw(2.0, u))
  arrow((240, 105), (247, 48), u, color: mag, w: lw(2.0, u), scale: 0.9)
  draw.content(P(300, 62, u), anchor: "center", text(font: sfont, size: 20pt, fill: mag, weight: "bold")[B])

  // 螺旋轨迹（点线椭圆环逐圈上升）
  for k in range(0, 10) {
    let yc = 495 - k * 46
    let xc = 228 - k * 4
    let rx = 62
    let ry = 15
    // 椭圆（后半圈/前半圈用虚线：整圈点线即可与原图示意一致）
    let ps = ()
    for j in range(0, 41) {
      let t = j / 40 * 2 * calc.pi
      ps.push((xc + rx * calc.cos(t), yc + ry * calc.sin(t) * 0.7))
    }
    draw.line(..tr(ps, u), stroke: (paint: eblue, thickness: lw(1.4, u), dash: (1.4pt, 1.6pt), cap: "round"))
  }
  electron(208, 268, r: 11)
  draw.content(P(120, 562, u), anchor: "center", text(font: cfont, size: 17pt)[回旋运动])

  // ================= 中：反弹运动 =================
  // 三条会聚到南北极点的磁力线
  for (xoff, amp) in ((-120, 96), (0, 0), (120, 96)) {
    let ps = ()
    for k in range(0, 41) {
      let yy = 40 + k / 40 * 500
      let bulge = amp * calc.sin((yy - 40) / 500 * calc.pi)
      ps.push((520 + xoff * (1 - bulge / 140) + (if xoff == 0 { 0 } else { bulge * (if xoff > 0 { 1 } else { -1 }) } * 0.0), yy))
    }
    // 更直接的会聚曲线
    let pts2 = ((520 + xoff * 1.0, 40), (520 + xoff * 1.25, 160), (520 + xoff * 1.35, 290),
                (520 + xoff * 1.25, 420), (520 + xoff * 1.0, 540))
    curve(pts2, u, color: mag, w: lw(2.0, u))
  }
  // 顶端合成箭头
  arrow((520 - 120, 52), (520 - 105, 18), u, color: mag, w: lw(2.0, u), scale: 0.8)
  arrow((520 + 120, 52), (520 + 105, 18), u, color: mag, w: lw(2.0, u), scale: 0.8)
  draw.content(P(660, 62, u), anchor: "center", text(font: sfont, size: 20pt, fill: mag, weight: "bold")[B])

  // 螺旋（沿中央轴上下往返：用点线椭圆堆叠）
  for k in range(0, 17) {
    let yc = 80 + k * 27
    let amp = 30 + 14 * calc.sin((yc - 80) / 460 * calc.pi)
    let ps = ()
    for j in range(0, 33) {
      let t = j / 32 * 2 * calc.pi
      ps.push((520 + amp * calc.cos(t), yc + 7 * calc.sin(t)))
    }
    draw.line(..tr(ps, u), stroke: (paint: eblue, thickness: lw(1.2, u), dash: (1.2pt, 1.4pt), cap: "round"))
  }
  electron(488, 250, r: 11)

  // 左侧双向箭头（表示往返反弹）
  arrow((385, 255), (385, 375), u, color: eblue, w: lw(2.0, u), scale: 0.8, start: true, end: true)
  draw.content(P(520, 568, u), anchor: "center", text(font: cfont, size: 17pt)[反弹运动])

  // ================= 右：漂移运动 =================
  // 外部大地形椭圆（磁层/赤道面示意，浅灰填充）
  oval(785, 265, 155, 115, u, fill: rgb("#f0f7f5"), color: ink, w: lw(1.6, u))
  // 内部上方椭圆（球面透视）
  oval(785, 185, 145, 52, u, fill: none, color: ink, w: lw(1.4, u))

  // 磁力线（品红弧线）
  curve(((790, 370), (800, 310), (820, 250), (795, 190)), u, color: mag, w: lw(2.0, u))
  arrow((798, 210), (800, 185), u, color: mag, w: lw(2.0, u), scale: 0.8)
  draw.content(P(880, 268, u), anchor: "center", text(font: sfont, size: 20pt, fill: mag, weight: "bold")[B])

  // 电子与螺旋
  electron(778, 292, r: 11)
  for k in range(0, 6) {
    let yc = 330 - k * 12
    let ps = ()
    for j in range(0, 25) {
      let t = j / 24 * 2 * calc.pi
      ps.push((760 + 25 * calc.cos(t), yc + 5 * calc.sin(t)))
    }
    draw.line(..tr(ps, u), stroke: (paint: eblue, thickness: lw(1.1, u), dash: (1.2pt, 1.4pt)))
  }

  // 漂移轨迹（从电子出发绕磁层向右上方的蓝色环）
  curve(((805, 300), (865, 305), (915, 290), (945, 255), (955, 220)), u, color: dblue, w: lw(2.0, u))
  arrow((950, 232), (958, 198), u, color: dblue, w: lw(2.0, u), scale: 0.85)
  draw.content(P(790, 470, u), anchor: "center", text(font: cfont, size: 17pt)[漂移运动])
})
