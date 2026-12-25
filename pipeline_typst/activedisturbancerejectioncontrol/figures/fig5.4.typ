// =====================================================================
// 图 5.4 —— 二阶 ADRC 的参考跟踪与输入扰动阶跃响应（三幅纵向排列）
// 原图：figures/fig5.4.png（1311×1028）
// 上：参考 r(t)、输入扰动 d(t) 与对象输出 y(t)；
// 中：控制器输出 u(t)；下：扩张状态观测器状态 x̂1、x̂2 与总扰动估计 x̂3=f̂。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1311
#let kit = kit(1311, 1028, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 1028 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let cblue = rgb("#1f5da8")
#let clblue = rgb("#a8c8e0")
#let cgreen = rgb("#2e7d32")
#let cgray = rgb("#8a8a8a")
#let cpur = rgb("#a88bb0")
#let cred = rgb("#c02020")
#let caxis = rgb("#333333")
#let tx = 68
#let X(t) = tx + t * 71.4

// 三段面板的坐标轴骨架
#let frame(y0, ylo, yhi, ylabs) = {
  // 左轴与下轴
  ln((tx, y0 - 6), (tx, ylo), stroke: st(caxis, 0.9pt))
  ln((tx, ylo), (1262, ylo), stroke: st(caxis, 0.9pt))
  // 横轴刻度 0,5,10,15
  for t in (0, 5, 10, 15) {
    ln((X(t), ylo), (X(t), ylo + 9), stroke: st(caxis, 0.9pt))
    draw.content(P(X(t), ylo + 25), text(size: 7.8pt, fill: ink, str(t)))
  }
  // 纵轴刻度
  for (k, lab) in ylabs.enumerate() {
    let yp = ylo - (yhi - ylo) * k / (ylabs.len() - 1)
    ln((tx, yp), (tx - 9, yp), stroke: st(caxis, 0.9pt))
    draw.content(P(tx - 14, yp + 1), anchor: "east", text(size: 7.8pt, fill: ink, lab))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, 1028), fill: white, stroke: none)

  // ================= 上图：r(t), d(t), y(t) =================
  // y：0 在 y=233，1 在 y=18（215 px/单位）
  let ytop(v) = 233 - 215 * v
  frame(26, 233, 18, ("0", "0.5", "1"))
  txt(620, 305, [时间（s）], size: 8.4pt)

  // 参考 r(t)：灰色点线阶跃（0 → 1）
  pl(((68, 233), (68, ytop(1.0)), (1262, ytop(1.0))), stroke: st(cgray, 1.8pt, dash: (1.2pt, 1.6pt)))
  // 输入扰动 d(t)：紫色虚线阶跃（t=10 处 0 → 0.5）
  pl(((68, 233), (X(10), 233), (X(10), ytop(0.5)), (1262, ytop(0.5))), stroke: st(cpur, 1.8pt, dash: (5pt, 4pt)))
  // 对象输出 y(t)：先跟踪至 1，扰动后在 t≈11.5 略升后回到 1
  let ypts = ()
  for i in range(0, 121) {
    let t = i * 16 / 120
    let far = if t <= 10 { 0 } else { 0.045 * calc.exp(-(t - 10) / 0.9) * (1 - calc.exp(-(t - 10) / 0.25)) }
    let yy = 1 - calc.exp(-calc.pow(t / 1.55, 1.35)) + far
    ypts.push((X(t), ytop(yy)))
  }
  pl(ypts, stroke: st(cblue, 2.0pt))

  // 图例（位于绘图区内上方）
  ln((340, 92), (405, 92), stroke: st(cgray, 1.8pt, dash: (1.2pt, 1.6pt)))
  draw.content(P(412, 92), anchor: "west", text(size: 8.0pt, fill: ink)[参考 $r(t)$])
  ln((595, 92), (660, 92), stroke: st(cpur, 1.8pt, dash: (5pt, 4pt)))
  draw.content(P(667, 92), anchor: "west", text(size: 8.0pt, fill: ink)[输入扰动 $d(t)$])
  ln((920, 92), (985, 92), stroke: st(cblue, 2.0pt))
  draw.content(P(992, 92), anchor: "west", text(size: 8.0pt, fill: ink)[受控变量 $y(t)$])

  // ================= 中图：u(t) =================
  // u：0 在 y=582，1 在 415（167 px/单位）
  let ymid(v) = 582 - 167 * v
  frame(326, 582, 330, ("0", "0.5", "1", "1.5"))
  txt(620, 660, [时间（s）], size: 8.4pt)
  let upts = ()
  for i in range(0, 121) {
    let t = i * 16 / 120
    // 初始冲击 1.5 后回落至约 0.75，再升至 1.0；t=10 扰动后跌落至约 0.54 再趋近 0.5
    let v1 = if t < 10 {
      1.0 + 0.52 * calc.exp(-t / 0.28) - 0.27 * calc.exp(-t / 0.55) * calc.cos(3.2 * t) - 0.02 * calc.exp(-t / 0.35)
    } else {
      0.5 + 0.50 * calc.exp(-(t - 10) / 0.32) + 0.025 * calc.exp(-(t - 10) / 1.2)
    }
    upts.push((X(t), ymid(v1)))
  }
  pl(upts, stroke: st(cred, 2.0pt))
  // 图例
  ln((945, 388), (1010, 388), stroke: st(cred, 2.0pt))
  draw.content(P(1017, 388), anchor: "west", text(size: 8.0pt, fill: ink)[控制器输出 $u(t)$])
  // 扰动标注与灰色箭头
  draw.content(P(688, 548), text(size: 7.6pt, fill: cgray)[输入阶跃： disturbance $d(t)$])
  arr((770, 520), (838, 452), col: cgray, t: 0.8pt, scale: 0.4)

  // ================= 下图：观测器状态 =================
  // y：0 在 y=828，1 在 750（78 px/单位）
  let ybot(v) = 828 - 78 * v
  frame(692, 828, 748, ("-1", "0", "1"))
  txt(620, 982, [时间（s）], size: 8.4pt)

  // x̂1(t)：蓝色实线，跟踪到 1；扰动后略升并维持
  let x1pts = ()
  for i in range(0, 121) {
    let t = i * 16 / 120
    let v = 1 - calc.exp(-calc.pow(t / 2.2, 1.5))
    if t > 10 { v = v + 0.045 * calc.exp(-(t - 10) / 1.4) }
    x1pts.push((X(t), ybot(v)))
  }
  pl(x1pts, stroke: st(cblue, 2.0pt))
  // x̂2(t)：浅蓝实线，先升后降；扰动后再起小峰
  let x2pts = ()
  for i in range(0, 121) {
    let t = i * 16 / 120
    let v = 0.42 * (calc.exp(-t / 1.15) - calc.exp(-t / 0.28))
    if t > 10 { v = v + 0.14 * (calc.exp(-(t - 10) / 0.9) - calc.exp(-(t - 10) / 0.22)) }
    x2pts.push((X(t), ybot(v)))
  }
  pl(x2pts, stroke: st(clblue, 2.0pt))
  // x̂3(t)=f̂：绿色点线，跌到约 -1.2；扰动后回升到约 -0.65
  let x3pts = ()
  for i in range(0, 121) {
    let t = i * 16 / 120
    let v = -1.22 * (1 - calc.exp(-calc.pow(t / 1.5, 1.25)))
    if t > 10 { v = v + 0.57 * (1 - calc.exp(-(t - 10) / 1.6)) }
    x3pts.push((X(t), ybot(v)))
  }
  pl(x3pts, stroke: st(cgreen, 1.8pt, dash: (2pt, 2pt)))
  // 图例
  ln((845, 728), (905, 728), stroke: st(cblue, 2.0pt))
  draw.content(P(912, 728), anchor: "west", text(size: 8.0pt, fill: ink)[$hat(x)_1 (t)$])
  ln((1010, 728), (1070, 728), stroke: st(clblue, 2.0pt))
  draw.content(P(1077, 728), anchor: "west", text(size: 8.0pt, fill: ink)[$hat(x)_2 (t)$])
  ln((1125, 728), (1185, 728), stroke: st(cgreen, 1.8pt, dash: (2pt, 2pt)))
  draw.content(P(1192, 728), anchor: "west", text(size: 8.0pt, fill: ink)[$hat(x)_3 (t) = hat(f)$])
  // 扰动标注与灰色箭头
  draw.content(P(675, 808), text(size: 7.6pt, fill: cgray)[输入阶跃： disturbance $d(t)$])
  arr((770, 822), (830, 882), col: cgray, t: 0.8pt, scale: 0.4)
})
