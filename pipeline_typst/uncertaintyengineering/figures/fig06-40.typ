// =====================================================================
// 图 6.40 —— 韧性系统与参考系统的对比:
// (a) 归一化高度随时间变化（基线性能=1.0）;
// (b) 归一化累积损失随时间变化
// 原图：figures/fig06-40.png（949×729）
// 说明：实线=韧性系统；点线=参考系统；水平虚线=基准性能。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 949
#let H = 729
#let wcm = 14.5
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]),
  anchor: anchor, padding: 0pt,
)
// 时间轴 200..1500 → x 100..920
#let X(t) = 100 + (t - 200) / 1300 * 820
// (a) 归一化高度 0.7..1.5 → y 170..20
#let YA(v) = 122 - (v - 1.0) * 240
// (b) 累积损失 0..2.8 → y 560..250
#let YB(v) = 560 - v * 105

#let interp(x, tab) = {
  if x <= tab.at(0).at(0) { return tab.at(0).at(1) }
  for i in range(tab.len() - 1) {
    let a = tab.at(i)
    let b = tab.at(i + 1)
    if x <= b.at(0) {
      return a.at(1) + (x - a.at(0)) / (b.at(0) - a.at(0)) * (b.at(1) - a.at(1))
    }
  }
  return tab.at(tab.len() - 1).at(1)
}
#let curve(tab, xmap, ymap, t: 1pt, paint: black, dash: none, x0: 200, x1: 1500, n: 2600) = {
  let pts = ()
  for i in range(n) {
    let tt = x0 + i / (n - 1) * (x1 - x0)
    pts.push(P(xmap(tt), ymap(interp(tt, tab))))
  }
  let stroke = if dash == none { st(t, paint) } else { (paint: paint, thickness: t, dash: dash) }
  draw.line(..pts, stroke: stroke)
}
// 生成周期振荡段：在 [a,b] 内围绕 base 以周期 per、振幅 amp 振荡，
// 并在 start/end 用给定控制点过渡
#let osc(a, b, base, amp, per, phase: 0) = {
  let out = ()
  let n = int((b - a) / per * 24)
  for i in range(n + 1) {
    let tt = a + (b - a) * i / n
    let v = base + amp * (0.5 * (1 - calc.cos(2 * calc.pi * (tt - a - phase) / per)))
    out.push((tt, v))
  }
  out
}

// ===== (a) 韧性系统（实线）控制点 =====
#let res-a = (
  (200, 1.0), (205, 0.93), (212, 0.86), (220, 0.80), (228, 0.76), (236, 0.78), (245, 0.86), (255, 0.93),
  (268, 0.98), (280, 1.02), (292, 0.99), (300, 1.05),
) + osc(305, 380, 1.01, 0.28, 25, phase: 12) + (
  (382, 0.99), (392, 1.05),
) + osc(395, 660, 1.01, 0.30, 25, phase: 12) + (
  (660, 1.15), (672, 1.24), (682, 1.30), (694, 1.34), (706, 1.35), (716, 1.30), (726, 1.18), (736, 1.04),
  (744, 0.94), (752, 0.90), (762, 0.93), (772, 0.97), (782, 0.99), (795, 1.02),
) + osc(800, 930, 1.0, 0.02, 30) + (
  (930, 0.99), (938, 0.90), (946, 0.82), (954, 0.77), (962, 0.80), (970, 0.89), (980, 0.96), (990, 1.0),
  (1000, 1.03),
) + osc(1005, 1300, 1.01, 0.28, 25, phase: 12) + (
  (1300, 1.12), (1312, 1.24), (1322, 1.32), (1332, 1.36), (1344, 1.35), (1354, 1.28), (1364, 1.15), (1374, 1.03),
  (1384, 0.93), (1394, 0.90), (1404, 0.94), (1416, 0.98), (1430, 1.01), (1445, 1.0), (1470, 1.0), (1500, 1.0),
)
// ===== (a) 参考系统（点线）控制点 =====
#let ref-a = (
  (200, 1.0), (240, 1.0), (250, 1.0),
) + osc(252, 640, 0.86, 0.28, 18, phase: 9) + (
  (640, 1.0), (660, 1.0), (700, 1.0), (750, 1.02), (800, 1.0), (850, 1.0), (900, 1.02), (930, 1.0),
  (942, 1.0),
) + osc(944, 1330, 0.86, 0.28, 18, phase: 9) + (
  (1330, 1.0), (1380, 1.0), (1420, 1.01), (1450, 0.99), (1470, 0.99), (1500, 1.0),
)
// 参考系统振荡段的包络：改为振幅交替强弱（按原图局部峰谷），
// 这里 osc 已给出规则振荡；叠加弱化中间段以接近原图。
#let ref-a2 = (
  (200, 1.0), (238, 1.0), (250, 0.99),
) + osc(252, 380, 0.86, 0.28, 18, phase: 9) + osc(380, 520, 0.86, 0.18, 18, phase: 9) + osc(520, 640, 0.86, 0.28, 18, phase: 9) + (
  (640, 1.0), (700, 1.0), (760, 1.01), (820, 1.0), (880, 1.0), (920, 1.01), (942, 1.0),
) + osc(944, 1080, 0.86, 0.28, 18, phase: 9) + osc(1080, 1200, 0.86, 0.18, 18, phase: 9) + osc(1200, 1330, 0.86, 0.28, 18, phase: 9) + (
  (1330, 1.0), (1360, 0.92), (1390, 0.90), (1420, 0.97), (1450, 1.0), (1500, 1.0),
)
// ===== (b) 韧性系统累积损失（实线）=====
#let res-b = (
  (200, 0), (225, 0.0), (235, 0.15), (250, 0.26), (270, 0.38), (300, 0.40), (690, 0.40), (700, 0.44),
  (712, 0.54), (740, 0.56), (930, 0.56), (940, 0.63), (955, 0.78), (975, 0.86), (1000, 0.88),
  (1340, 0.88), (1352, 0.94), (1380, 0.97), (1410, 1.03), (1440, 1.05), (1500, 1.05),
)
// ===== (b) 参考系统累积损失（点线）=====
#let ref-b = (
  (200, 0), (250, 0.0), (265, 0.12), (280, 0.25), (330, 0.35), (380, 0.50), (430, 0.60), (470, 0.72),
  (520, 0.82), (560, 0.92), (590, 1.15), (620, 1.30), (660, 1.40), (680, 1.46), (720, 1.48),
  (930, 1.48), (945, 1.60), (980, 1.78), (1010, 1.86), (1050, 1.98), (1090, 2.08), (1130, 2.20),
  (1170, 2.28), (1210, 2.32), (1250, 2.36), (1290, 2.36), (1310, 2.62), (1340, 2.72), (1380, 2.74),
  (1500, 2.74),
)
// 累积损失用阶梯状：由插值再量化成阶梯（在代码中处理）
#let stepify(tab, x) = {
  let v = interp(x, tab)
  return v
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) =================
  draw.line(P(X(200), YA(0.7)), P(X(1520), YA(0.7)), stroke: st(1pt, black))
  draw.line(P(X(200), YA(0.7)), P(X(200), YA(1.52)), stroke: st(1pt, black))
  for v in (0.8, 1.0, 1.2, 1.4) {
    draw.line(P(X(200), YA(v)), P(X(200) - 8, YA(v)), stroke: st(0.8pt, black))
    txt(X(200) - 26, YA(v), str(v), size: 13pt)
  }
  for i in range(6) {
    let t = 200 + i * 200
    draw.line(P(X(t), YA(0.7)), P(X(t), YA(0.7) + 8), stroke: st(0.8pt, black))
    txt(X(t), 186, str(t), size: 13pt)
  }
  draw.content(P(62, 136), text(size: 15pt, rotate(-90deg, reflow: true)[归一化 高度]), anchor: "center", padding: 0pt)
  txt(404, 214, [时间 以s], size: 15pt)
  txt(482, 258, [(a)], size: 15pt)
  // 基准性能虚线
  draw.line(P(X(200), YA(1.0)), P(X(1520), YA(1.0)), stroke: (paint: black, thickness: 0.9pt, dash: (6pt, 4pt)))
  // 曲线
  curve(ref-a2, X, YA, t: 1pt, paint: rgb("#8a8a8a"), dash: (2pt, 3pt))
  curve(res-a, X, YA, t: 1.1pt, paint: black)
  // 标注
  txt(310, 18, [韧性系统], size: 15pt)
  draw.line(P(345, 26), P(X(430), YA(1.21)), stroke: st(0.9pt, black))
  txt(610, 18, [参考系统], size: 15pt, fill: rgb("#8a8a8a"))
  draw.line(P(648, 26), P(X(1160), YA(1.3)), stroke: st(0.9pt, rgb("#8a8a8a")))
  txt(878, 28, [基准], size: 15pt)
  txt(878, 60, [性能], size: 15pt)
  draw.line(P(898, 70), P(X(1440), YA(1.02)), stroke: st(0.9pt, black))

  // ================= (b) =================
  draw.line(P(X(200), YB(0)), P(X(1520), YB(0)), stroke: st(1pt, black))
  draw.line(P(X(200), YB(0)), P(X(200), YB(2.9)), stroke: st(1pt, black))
  for v in (0, 1, 2) {
    draw.line(P(X(200), YB(v)), P(X(200) - 8, YB(v)), stroke: st(0.8pt, black))
    txt(X(200) - 26, YB(v), str(v), size: 13pt)
  }
  for i in range(6) {
    let t = 200 + i * 200
    draw.line(P(X(t), YB(0)), P(X(t), YB(0) + 8), stroke: st(0.8pt, black))
    txt(X(t), 578, str(t), size: 13pt)
  }
  draw.content(P(48, 420), text(size: 15pt, rotate(-90deg, reflow: true)[归一化]), anchor: "center", padding: 0pt)
  draw.content(P(96, 420), text(size: 15pt, rotate(-90deg, reflow: true)[累积 损失]), anchor: "center", padding: 0pt)
  txt(404, 606, [时间 以s], size: 15pt)
  txt(482, 650, [(b)], size: 15pt)
  // 阶梯曲线：参考系统（点线灰）、韧性系统（实线黑）
  let stepped(tab, paint, t, dash) = {
    let pts = ()
    let n = 260
    for i in range(n) {
      let x0 = 200 + i * 1300 / n
      let x1 = 200 + (i + 1) * 1300 / n
      let v = stepify(tab, x0)
      pts.push(P(X(x0), YB(v)))
      pts.push(P(X(x1), YB(v)))
    }
    let stroke = if dash == none { st(t, paint) } else { (paint: paint, thickness: t, dash: dash) }
    draw.line(..pts, stroke: stroke)
  }
  stepped(ref-b, rgb("#8a8a8a"), 1pt, (2pt, 3pt))
  stepped(res-b, black, 1.1pt, none)
  // 标注
  txt(310, 316, [参考系统], size: 15pt, fill: rgb("#8a8a8a"))
  draw.line(P(380, 326), P(X(650), YB(1.44)), stroke: st(0.9pt, rgb("#8a8a8a")))
  txt(772, 330, [韧性系统], size: 15pt)
  draw.line(P(818, 340), P(X(1320), YB(0.88)), stroke: st(0.9pt, black))
})
