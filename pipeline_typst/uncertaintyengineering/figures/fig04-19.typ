// =====================================================================
// 图 4.19 —— 三个方向的支反力测量对比及差异度时间曲线
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-19.png（997×816 px）
// 上排 (a)(b)(c)：x、y、z 方向支反力（N）随时间 tn（5.5–7 s）变化；
//   浅灰带为 F_S1+F_S11+F_S15（多传感器合成，含不确定带），黑线为 F_P1；
// 下排 (d)(e)(f)：三个方向对应的差异度（0–15）。
// 数据曲线按原图走势与峰位用解析函数采样绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 997
#set page(width: 14cm, height: 816 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-band = rgb("#d8d8d8")
#let c-gray = rgb("#9a9a9a")

// 高斯函数
#let gauss(t, mu, s) = calc.exp(-0.5 * calc.pow((t - mu) / s, 2))

// 频率采样
#let ts = range(121).map(i => 5.5 + 1.5 * i / 120)

// 三个面板的横向映射
#let xa(t) = 101 + (t - 5.5) / 1.5 * 226
#let xb(t) = 426 + (t - 5.5) / 1.5 * 226
#let xc(t) = 754 + (t - 5.5) / 1.5 * 226
// 上排纵向映射（p1: 100→145, 0→216；p2/p3: 0→182, -1000→365）
#let ya(v) = 216 - 0.71 * v
#let yb(v) = 182 - 0.183 * v
#let yc(v) = 184 - 0.184 * v
// 下排纵向映射：0→692，15→520
#let yd(v) = 692 - 11.47 * v

// 画曲线（给定 x 映射与 y 映射）
#let plot(fn, xmap, ymap, stroke) = {
  let pts = ts.map(t => (xmap(t), ymap(fn(t))))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
}

// 画不确定带：mean±w
#let band(mean-fn, w-fn, xmap, ymap) = {
  let top = ts.map(t => (xmap(t), ymap(mean-fn(t) + w-fn(t))))
  let bot = ts.rev().map(t => (xmap(t), ymap(mean-fn(t) - w-fn(t))))
  draw.line(..(top + bot).map(p => P(p.at(0), p.at(1))), close: true, fill: c-band, stroke: none)
  // 带内灰色中值线
  let mid = ts.map(t => (xmap(t), ymap(mean-fn(t))))
  draw.line(..mid.map(p => P(p.at(0), p.at(1))), stroke: 0.8pt + c-gray)
}

// 通用坐标框
#let axes(x0, x1, y0-axis: 392, ytop: 115, xticks: ("5.5", "6", "6.5", "7"), yticks: ()) = {
  draw.line(P(x0, ytop), P(x0, y0-axis), stroke: 1.0pt + c-ink)
  draw.line(P(x0, y0-axis), P(x1, y0-axis), stroke: 1.0pt + c-ink)
  for (i, lab) in xticks.enumerate() {
    let xx = x0 + (x1 - x0) * i / 3
    draw.line(P(xx, y0-axis), P(xx, y0-axis + 7), stroke: 0.9pt + c-ink)
    draw.content(P(xx, y0-axis + 22), text(size: 9.5pt)[#lab], anchor: "center")
  }
  for (lab, yy) in yticks {
    draw.line(P(x0 - 7, yy), P(x0, yy), stroke: 0.9pt + c-ink)
    draw.content(P(x0 - 12, yy), text(size: 9.5pt)[#lab], anchor: "east")
  }
}

#canvas({
  draw.rect(P(0, 0), P(997, 816), fill: white, stroke: none)

  // ======================= 上排：支反力 =======================
  axes(101, 327, yticks: (("100", 145), ("0", 216), ("-100", 287), ("-200", 355)))
  axes(426, 652, y0-axis: 392, ytop: 154, yticks: (("0", 182), ("-500", 274), ("-1000", 365)))
  axes(754, 980, yticks: (("0", 184), ("-500", 276), ("-1000", 368)))

  // ---- (a) x 方向 ----
  // F_S1+F_S11+F_S15：宽不确定带 + 灰色均值线
  let mean-a(t) = 70 * gauss(t, 6.25, 0.055) - 18 * gauss(t, 6.5, 0.08) + 10 * gauss(t, 5.9, 0.05)
  let width-a(t) = 80 + 55 * gauss(t, 6.15, 0.06) + 45 * gauss(t, 6.38, 0.05) + 38 * gauss(t, 5.78, 0.05) + 28 * gauss(t, 6.72, 0.08)
  band(mean-a, t => width-a(t) * (1 + 0.12 * calc.sin(70 * t) + 0.06 * calc.sin(150 * t)), xa, ya)
  // F_P1 黑线
  let bp-a(t) = 62 * gauss(t, 6.25, 0.05) - 16 * gauss(t, 6.05, 0.04) - 22 * gauss(t, 6.52, 0.07) - 20 * gauss(t, 6.9, 0.1)
  plot(t => 8 + bp-a(t), xa, ya, 1.3pt + c-ink)

  // ---- (b) y 方向 ----
  let bp-b(t) = -1050 * gauss(t, 6.17, 0.055) - 620 * gauss(t, 6.08, 0.04) + 180 * gauss(t, 6.36, 0.035) - 60 * gauss(t, 6.55, 0.05) + 45 * gauss(t, 6.85, 0.07)
  let width-b(t) = 40 + 130 * gauss(t, 6.17, 0.07)
  band(t => bp-b(t) - 20 * gauss(t, 6.17, 0.04), t => width-b(t) * (1 + 0.16 * calc.sin(65 * t)), xb, yb)
  plot(bp-b, xb, yb, 1.3pt + c-ink)

  // ---- (c) z 方向 ----
  let mean-c(t) = -1080 * gauss(t, 6.18, 0.06) - 320 * gauss(t, 6.53, 0.05) + 120 * gauss(t, 6.38, 0.03)
  let width-c(t) = 70 + 180 * gauss(t, 6.20, 0.07) + 60 * gauss(t, 6.52, 0.05)
  band(mean-c, t => width-c(t) * (1 + 0.14 * calc.sin(58 * t) + 0.06 * calc.sin(130 * t)), xc, yc)
  let bp-c(t) = -520 * gauss(t, 6.16, 0.045) + 150 * gauss(t, 6.33, 0.03) - 70 * gauss(t, 6.50, 0.05) + 120 * gauss(t, 6.02, 0.04)
  plot(bp-c, xc, yc, 1.3pt + c-ink)

  // 面板标注与轴标题
  for (xx, lab) in ((214, "(a)"), (539, "(b)"), (855, "(c)")) {
    draw.content(P(xx, 450), text(size: 11pt)[#lab], anchor: "center")
  }
  for (xx, lab) in ((214, "x 方向"), (539, "y 方向"), (855, "z 方向")) {
    draw.content(P(xx, 102), text(size: 11pt)[#lab], anchor: "center")
  }
  draw.content(P(30, 250), text(size: 11pt, rotate(-90deg, reflow: true)[支反力 \/ N]), anchor: "center")

  // 图例（右上）
  draw.line(P(660, 22), P(722, 22), stroke: 0.9pt + c-gray)
  draw.content(P(730, 22), text(size: 9.5pt)[$F_("S1") + F_("S11") + F_("S15")$], anchor: "west")
  draw.line(P(660, 52), P(722, 52), stroke: 1.3pt + c-ink)
  draw.content(P(730, 52), text(size: 9.5pt)[$F_("P1")$], anchor: "west")

  // ======================= 下排：差异度 =======================
  axes(98, 326, y0-axis: 692, ytop: 520, yticks: (("0", 692), ("5", 635), ("10", 577), ("15", 520)))
  axes(424, 652, y0-axis: 692, ytop: 520, yticks: (("0", 692), ("5", 635), ("10", 577), ("15", 520)))
  axes(752, 979, y0-axis: 692, ytop: 520, yticks: (("0", 692), ("5", 635), ("10", 577), ("15", 520)))

  // (d)
  let fd(t) = 3.4 * gauss(t, 6.25, 0.052) + 1.4 * gauss(t, 6.42, 0.02) + 0.3 * gauss(t, 6.1, 0.02)
  plot(fd, t => 98 + (t - 5.5) / 1.5 * 228, yd, 1.3pt + c-ink)
  // (e)
  let fe(t) = 15 * gauss(t, 6.21, 0.05) + 4.0 * gauss(t, 6.02, 0.045) + 3.0 * gauss(t, 6.43, 0.03) + 2.5 / (1 + calc.exp(-(t - 6.6) * 18))
  plot(fe, t => 424 + (t - 5.5) / 1.5 * 228, yd, 1.3pt + c-ink)
  // (f)
  let ff(t) = 6.7 * gauss(t, 6.25, 0.055) + 1.1 * gauss(t, 6.42, 0.02)
  plot(ff, t => 752 + (t - 5.5) / 1.5 * 227, yd, 1.3pt + c-ink)

  for (xx, lab) in ((212, "(d)"), (538, "(e)"), (865, "(f)")) {
    draw.content(P(xx, 798), text(size: 11pt)[#lab], anchor: "center")
  }
  draw.content(P(28, 606), text(size: 11pt, rotate(-90deg, reflow: true)[差异度]), anchor: "center")
  for xx in (212, 538, 865) {
    draw.content(P(xx, 764), text(size: 10pt)[时间 $t_n$ \/ s], anchor: "center")
  }
})
