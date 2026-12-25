// =====================================================================
// 图 11.4 —— 带饱和限制的 ADRC 电阻炉温度控制：对象输出与控制量
// 原图：figures/fig11.4.png（1376×535）
// 左：对象输出 y(t)（蓝，sync. OFF）与（绿，sync. ON）及参考 r(t)（灰点线）；
// 右：控制器输出 u(t)（% PWM）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1376
#let kit = kit(1376, 535, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 535 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cblue = rgb("#1f5fa8")
#let cgreen = rgb("#2e9e3e")
#let cgray = rgb("#9a9a9a")

#let nz(t, a) = a * (0.5 * calc.sin(0.73 * t) + 0.3 * calc.sin(1.57 * t + 0.6) + 0.2 * calc.sin(2.31 * t + 1.4))

#context canvas({
  draw.rect(P(0, 0), P(W, 535), fill: white, stroke: none)

  // ================= 左：温度 =================
  let x0 = 65
  let xp = 0.608
  let xt(t) = x0 + xp * t
  let y20 = 468
  let yp = 19.8
  let yv(v) = y20 - yp * (v - 20)
  ln((x0, 55), (x0, y20), stroke: st(caxis, 0.9pt))
  ln((x0, y20), (xt(1100), y20), stroke: st(caxis, 0.9pt))
  for t in (0, 200, 400, 600, 800, 1000) {
    ln((xt(t), y20), (xt(t), y20 + 8), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), y20 + 25), text(size: 10pt, fill: ink, str(t)))
  }
  for (k, lab) in ("40", "30", "20").enumerate() {
    let yy = yv(40 - 10 * k)
    ln((x0, yy), (x0 - 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 13, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(370, 28, [对象输出与参考值（°C）], size: 9.8pt)
  txt(370, 495, [时间（s）], size: 10pt)
  // 蓝色（sync OFF）
  let yb = ()
  for m in range(0, 281) {
    let t = m * 1100 / 280
    let v = if t < 30 { 23.2 } else {
      23.2 + 16.8 * (1 - calc.exp(-(t - 30) / 130)) + 0.35 * calc.exp(-(t - 30) / 70) * calc.sin((t - 30) / 17) + nz(t, 0.07)
    }
    yb.push((xt(t), yv(v)))
  }
  pl(yb, stroke: st(cblue, 1.6pt))
  // 绿色（sync ON）
  let yg = ()
  for m in range(0, 281) {
    let t = m * 1100 / 280
    let v = if t < 30 { 23.2 } else {
      23.2 + 16.8 * (1 - calc.exp(-(t - 30) / 158)) - 0.55 * calc.exp(-calc.pow((t - 150) / 55, 2)) + nz(t, 0.06)
    }
    yg.push((xt(t), yv(v)))
  }
  pl(yg, stroke: st(cgreen, 1.6pt))
  // 参考（灰点线）
  pl(((x0, yv(40)), (xt(1100), yv(40))), stroke: st(cgray, 1.8pt, dash: (1.4pt, 1.6pt)))
  // 图例
  ln((360, 315), (430, 315), stroke: st(cblue, 1.6pt))
  draw.content(P(437, 315), anchor: "west", text(size: 9.0pt, fill: ink)[$y(t)$ （同步关闭）])
  ln((360, 350), (430, 350), stroke: st(cgreen, 1.6pt))
  draw.content(P(437, 350), anchor: "west", text(size: 9.0pt, fill: ink)[$y(t)$ （同步开启）])
  pl(((360, 385), (430, 385)), stroke: st(cgray, 1.8pt, dash: (1.4pt, 1.6pt)))
  draw.content(P(437, 385), anchor: "west", text(size: 9.0pt, fill: ink)[参考 $r(t)$])

  // ================= 右：控制量 =================
  let xr = 760
  let xpr = 0.595
  let xtr(t) = xr + xpr * t
  let yr0 = 468
  let ypr = 4.8
  let yvr(v) = yr0 - ypr * v
  ln((xr, 55), (xr, yr0), stroke: st(caxis, 0.9pt))
  ln((xr, yr0), (xtr(1100), yr0), stroke: st(caxis, 0.9pt))
  for t in (0, 200, 400, 600, 800, 1000) {
    ln((xtr(t), yr0), (xtr(t), yr0 + 8), stroke: st(caxis, 0.9pt))
    draw.content(P(xtr(t), yr0 + 25), text(size: 10pt, fill: ink, str(t)))
  }
  for (k, lab) in ("80", "60", "40", "20", "0").enumerate() {
    let yy = yvr(80 - 20 * k)
    ln((xr, yy), (xr - 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(xr - 13, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(1080, 28, [控制器输出（% PWM）], size: 9.8pt)
  txt(1080, 495, [时间（s）], size: 10pt)
  // 蓝色
  let ub = ()
  for m in range(0, 281) {
    let t = m * 1100 / 280
    let v = if t < 25 { 0 } else {
      30 + 36 * calc.exp(-(t - 25) / 38) * calc.cos((t - 25) / 26) + 5 * calc.exp(-(t - 25) / 180) + nz(t, 0.7)
    }
    ub.push((xtr(t), yvr(v)))
  }
  pl(ub, stroke: st(cblue, 1.6pt))
  // 绿色
  let ug = ()
  for m in range(0, 281) {
    let t = m * 1100 / 280
    let v = if t < 25 { 0 } else {
      30 + 30 * calc.exp(-(t - 25) / 42) * calc.cos((t - 25) / 28) + 4 * calc.exp(-(t - 25) / 200) + nz(t, 0.6)
    }
    ug.push((xtr(t), yvr(v)))
  }
  pl(ug, stroke: st(cgreen, 1.6pt))
  // 图例
  ln((1035, 352), (1095, 352), stroke: st(cblue, 1.6pt))
  draw.content(P(1102, 352), anchor: "west", text(size: 8.6pt, fill: ink)[$u(t)$ （同步关闭）])
  ln((1035, 388), (1095, 388), stroke: st(cgreen, 1.6pt))
  draw.content(P(1102, 388), anchor: "west", text(size: 8.6pt, fill: ink)[$u(t)$ （同步开启）])
})
