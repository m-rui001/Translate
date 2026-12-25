// =====================================================================
// 图 16.6  列车运行速度与近似/实测消耗功率（双纵轴）
// 原图：fig_16_6.png（1032×782 px）。蓝=Velocity（km/h，左轴 -60..100），
// 红=Approx. Consumption、绿=Measured Consumption（MW，右轴 -3..5）；
// 顶部标题与左上/底部三块德文统计文字按原图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 1032
#let H = 782
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let blue = rgb("#2f78d8")
#let red = rgb("#f06a6a")
#let green = rgb("#1a8a1a")

// 折线数据（时间 s, 值）——按原图目测近似
#let interp(x, pts) = {
  if x <= pts.at(0).at(0) { return pts.at(0).at(1) }
  for i in range(pts.len() - 1) {
    let a = pts.at(i); let b = pts.at(i + 1)
    if x <= b.at(0) {
      let t = (x - a.at(0)) / (b.at(0) - a.at(0))
      return a.at(1) + (b.at(1) - a.at(1)) * t
    }
  }
  pts.at(pts.len() - 1).at(1)
}

#canvas({
  draw.rect(P(0, 0), P(1032, 782), fill: white, stroke: none)
  draw.content(P(516, 24), text(size: 14pt)[FH - JA UL 62s，起始：2019-04-22 12:14:26 777], anchor: "center")
  let x0 = 120; let pw = 790; let y0 = 48; let ph = 610
  let X(t) = x0 + t / 62 * pw
  let Yv(v) = y0 + ph - (v + 60) / 160 * ph
  let Yp(p) = y0 + ph - (p + 3) / 8 * ph
  // 网格
  for v in (-60, -50, -40, -30, -20, -10, 0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100) {
    draw.line(P(x0, Yv(v)), P(x0 + pw, Yv(v)), stroke: 0.4pt + luma(200))
    draw.content(P(x0 - 10, Yv(v)), text(size: 10pt)[#v], anchor: "east")
  }
  for k in range(6) {
    let t = k * 10
    draw.line(P(X(t), y0), P(X(t), y0 + ph), stroke: 0.4pt + luma(200))
    draw.content(P(X(t), y0 + ph + 16), text(size: 10pt)[#t], anchor: "center")
  }
  for p in (-3, -2, -1, 0, 1, 2, 3, 4, 5) {
    draw.content(P(x0 + pw + 14, Yp(p)), text(size: 10pt)[#p], anchor: "west")
  }
  // 速度曲线
  let vel = ((0, 0), (1, 0), (4, 10), (8, 30), (12, 42), (16, 56), (19, 64), (22, 64), (32, 62), (36, 60), (42, 48), (48, 34), (54, 24), (58, 12), (61, 2), (62, 0))
  let pv = ()
  for i in range(0, 165) {
    let t = i / 164 * 62
    pv.push(P(X(t), Yv(interp(t, vel))))
  }
  draw.line(..pv, stroke: 2.4pt + blue)
  // 近似消耗（右轴 MW）
  let app = ((0, 0.25), (3, 0.75), (7, 1.5), (9, 2.0), (12, 1.9), (16, 1.85), (17, 1.4), (18.5, 0.15), (20, 0.05), (30, 0.05), (33, 0.15), (35, -0.35), (37, -0.65), (42, -0.55), (45, -0.62), (47, -0.6), (50, -0.55), (53, -0.48), (57, -0.25), (60, -0.08), (62, 0))
  let pa = ()
  for i in range(0, 165) {
    let t = i / 164 * 62
    pa.push(P(X(t), Yp(interp(t, app))))
  }
  draw.line(..pa, stroke: 2.6pt + red)
  // 实测消耗（右轴 MW）：带轻微波动
  let meas = ((0, 0.15), (4, 0.75), (8, 1.25), (11, 1.75), (16, 1.85), (17.5, 1.3), (19, 0.12), (22, 0.02), (30, 0.0), (32.5, -0.05), (35, -0.45), (37.5, -0.72), (42, -0.72), (45, -0.9), (47, -0.85), (50, -0.6), (53, -0.72), (56, -0.5), (59, -0.25), (62, -0.1))
  let pm = ()
  for i in range(0, 165) {
    let t = i / 164 * 62
    let v = interp(t, meas)
    if t > 3 and t < 58 { v += 0.04 * calc.sin(t * 2.7) }
    pm.push(P(X(t), Yp(v)))
  }
  draw.line(..pm, stroke: 2.6pt + green)
  // 轴框
  draw.rect(P(x0, y0), P(x0 + pw, y0 + ph), fill: none, stroke: 0.6pt + luma(100))
  // 轴标题
  draw.content(P(44, y0 + ph / 2), text(size: 14pt)[#rotate(-90deg)[速度（km/h）]], anchor: "center")
  draw.content(P(1010, y0 + ph / 2), text(size: 14pt)[#rotate(90deg)[功率（MW）]], anchor: "center")
  draw.content(P(X(31), y0 + ph + 46), text(size: 14pt)[时间（s）], anchor: "center")
  // 左上浅黄统计块
  draw.rect(P(122, 52), P(382, 92), fill: rgb("#fff3cc"), stroke: none)
  draw.content(P(130, 64), text(size: 8.5pt)[总近似消耗：31.49], anchor: "west")
  draw.content(P(130, 80), text(size: 8.5pt)[总实测消耗：28.15], anchor: "west")
  // 底部两块统计
  draw.rect(P(122, 612), P(392, 652), fill: rgb("#fff3cc"), stroke: none)
  draw.content(P(130, 624), text(size: 8pt)[总近似回馈：-16.01], anchor: "west")
  draw.content(P(130, 640), text(size: 8pt)[总实测回馈：-16.17], anchor: "west")
  draw.rect(P(410, 612), P(690, 652), fill: rgb("#fff3cc"), stroke: none)
  draw.content(P(418, 624), text(size: 8pt)[综合近似消耗：15.48], anchor: "west")
  draw.content(P(418, 640), text(size: 8pt)[综合实测消耗：11.98], anchor: "west")
  // 图例
  draw.line(P(700, 68), P(740, 68), stroke: 2.4pt + blue)
  draw.content(P(748, 68), text(size: 10pt)[速度], anchor: "west")
  draw.line(P(700, 88), P(740, 88), stroke: 2.6pt + red)
  draw.content(P(748, 88), text(size: 10pt)[近似消耗], anchor: "west")
  draw.line(P(700, 108), P(740, 108), stroke: 2.6pt + green)
  draw.content(P(748, 108), text(size: 10pt)[实测消耗], anchor: "west")
})
