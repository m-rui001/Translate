// =====================================================================
// 图 2.43 —— 两个耦合摆（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_43.png（796×533 px）
//
// 天花板下悬挂两个等长摆 l（质量均为 m），两摆球之间由刚度为 k 的弹簧耦合；
// 左图标注重力 g；两摆的侧向位移分别记为 η1、η2，间距 d。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 796
#let H = 533
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.4pt)

// 水平弹簧
#let spring-h(x0, x1, y, n: 8, r: 12) = {
  let lead = 6
  let xa = x0 + lead
  let xb = x1 - lead
  let pts = ((x0, y),)
  let steps = n * 36
  for i in range(steps + 1) {
    let t = i / steps
    let th = 2 * calc.pi * n * t
    let x = xa + (xb - xa) * t - r * 0.7 * calc.sin(th)
    let yy = y - r * calc.cos(th)
    pts.push((x, yy))
  }
  pts.push((x1, y))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 天花板 ----------
  draw.line(P(148, 42), P(796, 42), stroke: st)
  for i in range(28) {
    let x = 156 + i * 23
    draw.line(P(x, 42), P(x - 14, 18), stroke: st)
  }

  // ---------- 几何常量 ----------
  let lp-x = 218
  let rp-x = 588
  let mass-y = 398
  let lm-x = 350
  let rm-x = 720

  // ---------- 竖直参考线（虚线） ----------
  draw.line(P(lp-x, 42), P(lp-x, 510), stroke: (paint: ink, thickness: 1pt, dash: (4pt, 4pt)))
  draw.line(P(rp-x, 42), P(rp-x, 510), stroke: (paint: ink, thickness: 1pt, dash: (4pt, 4pt)))

  // ---------- 两摆杆 ----------
  draw.line(P(lp-x, 42), P(lm-x, mass-y), stroke: stroke(paint: ink, thickness: 2pt))
  draw.line(P(rp-x, 42), P(rm-x, mass-y), stroke: stroke(paint: ink, thickness: 2pt))
  // 摆球
  draw.circle(P(lm-x, mass-y), radius: 11 * u, fill: ink, stroke: none)
  draw.circle(P(rm-x, mass-y), radius: 11 * u, fill: ink, stroke: none)

  // ---------- 耦合弹簧 k ----------
  let gap = 12
  spring-h(lm-x + gap, rm-x - gap, mass-y, 10, r: 11)
  draw.content(P((lm-x + rm-x) / 2, 366), text(size: 11pt, fill: ink, $k$), anchor: "center")

  // ---------- 重力 g ----------
  draw.line(P(24, 62), P(24, 390), stroke: stroke(paint: ink, thickness: 2.2pt), mark: (end: "stealth", scale: 1.0))
  draw.content(P(8, 200), text(size: 12pt, fill: ink, weight: "bold", font: ("Arial",))[g], anchor: "center")

  // ---------- 标注 l、m ----------
  draw.content(P(306, 178), text(size: 11pt, fill: ink, $l$), anchor: "center")
  draw.content(P(668, 178), text(size: 11pt, fill: ink, $l$), anchor: "center")
  draw.content(P(315, 386), text(size: 11pt, fill: ink, $m$), anchor: "center")
  draw.content(P(752, 386), text(size: 11pt, fill: ink, $m$), anchor: "center")

  // ---------- 角 θ1、θ2 的弧线 ----------
  // 左摆：从竖直虚线到摆杆
  let arc1 = ()
  for i in range(0, 21) {
    let a = (270 + (318 - 270) * i / 20) * 1deg // 屏幕角：竖直向上为 -90°，向摆杆方向偏移
    arc1.push(P(lp-x + 62 * calc.cos(a), 270 - 62 * calc.sin(a)))
  }
  draw.line(..arc1, stroke: st, mark: (end: "stealth", scale: 0.7))
  draw.content(P(268, 278), text(size: 11pt, fill: ink, $theta_1$), anchor: "center")
  // 右摆
  let arc2 = ()
  for i in range(0, 21) {
    let a = (270 + (318 - 270) * i / 20) * 1deg
    arc2.push(P(rp-x + 62 * calc.cos(a), 270 - 62 * calc.sin(a)))
  }
  draw.line(..arc2, stroke: st, mark: (end: "stealth", scale: 0.7))
  draw.content(P(640, 278), text(size: 11pt, fill: ink, $theta_2$), anchor: "center")

  // ---------- 间距 d ----------
  draw.line(P(lm-x, 408), P(lm-x, 450), stroke: st)
  draw.line(P(rm-x, 408), P(rm-x, 450), stroke: st)
  draw.line(P(lm-x + 4, 430), P(506, 430), stroke: st, mark: (start: "stealth", scale: 0.8))
  draw.line(P(558, 430), P(rm-x - 4, 430), stroke: st, mark: (end: "stealth", scale: 0.8))
  draw.content(P(532, 430), text(size: 11pt, fill: ink, $d$), anchor: "center")

  // ---------- 位移 η1、η2 ----------
  // 左：竖直刻度 + 水平箭头
  draw.line(P(258, 478), P(258, 512), stroke: st)
  draw.line(P(lm-x, 478), P(lm-x, 512), stroke: st)
  draw.line(P(260, 495), P(lm-x - 2, 495), stroke: st, mark: (end: "stealth", scale: 0.8))
  draw.content(P(290, 517), text(size: 11pt, fill: ink, $eta_1$), anchor: "center")
  // 右
  draw.line(P(630, 478), P(630, 512), stroke: st)
  draw.line(P(rm-x, 478), P(rm-x, 512), stroke: st)
  draw.line(P(632, 495), P(rm-x - 2, 495), stroke: st, mark: (end: "stealth", scale: 0.8))
  draw.content(P(662, 517), text(size: 11pt, fill: ink, $eta_2$), anchor: "center")
})
