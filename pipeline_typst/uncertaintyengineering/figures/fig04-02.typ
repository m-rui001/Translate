// =====================================================================
// 图 4.2 —— 不同吸振/阻尼方案的幅频与相频特性（Bode 图）
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-02.png（913×749 px）
// 上：幅值 |V|/dB 对激励频率 Ω（1/s，对数横轴 10–200），并标出最大值 Vmax
//     （空心圆）与 ω0、ω_iso 两条特征频率竖直虚线，参考线 0 dB 与 -15 dB；
// 下：相位 ψ/(°)（0 到 -180°），ω0 处竖直参考线，-90° 虚线。
// 各频率响应用二阶/高阶传递函数的解析采样绘制；空心圆标出幅值峰位。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 913
#set page(width: 14cm, height: 749 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-gray = rgb("#a8a8a8")
#let c-xl = rgb("#6a6a6a") // 图中紫灰色参考曲线可近似为中灰

// 以 10 为底的对数（Typst 的 calc.log 需显式指定底数）
#let log10(v) = calc.log(v, base: 10)

// 横轴：对数频率 Ω → 像素 x（Ω=10 → x=113，Ω=100 → x=700）
#let fx(w) = 113 + 587 * calc.log(w / 10, base: 10)
// 上幅值轴：dB → 像素 y（20 dB → 20，0 dB → 158，-20 dB → 267）
#let fy(db) = 158 - db * (138 / 20)
// 下相位轴：度 → 像素 y（0° → 393，-180° → 657）
#let fp(deg) = 393 - deg * (264 / 180)

// 采样频率序列（对数等距）
#let freqs = range(60).map(i => 10 * calc.pow(10, 1.301 * i / 59))

// 绘制曲线：xs 为频率序列，ys 为对应纵向像素值
#let curve(ys, stroke) = {
  let pts = ()
  for (i, w) in freqs.enumerate() {
    pts.push((fx(w), ys.at(i)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
}

// 用 dB 幅值函数列表绘制（截断在纵轴范围 20…-20 dB 内）
#let mag-curve(db-fn, stroke) = {
  curve(freqs.map(w => fy(calc.max(-20, calc.min(20, db-fn(w))))), stroke)
}
#let phase-curve(deg-fn, stroke) = {
  curve(freqs.map(w => fp(deg-fn(w))), stroke)
}

// 二阶系统幅值（dB）：k 为静态增益 dB，w0 固有频率，zeta 阻尼比
#let mag2(w, w0, zeta, gain: 0) = {
  let r = w / w0
  let amp = 1 / calc.sqrt(calc.pow(1 - r * r, 2) + calc.pow(2 * zeta * r, 2))
  gain + 20 * log10(amp)
}

// 二阶系统相位（度）
#let ph2(w, w0, zeta, base: 0) = {
  let r = w / w0
  // calc.atan 返回角度，先换算为弧度数值再转为度
  let a = -calc.atan(2 * zeta * r / (1 - r * r)).rad() * 180 / calc.pi
  if r > 1 { a -= 180 }
  base + a
}

// 虚线样式
#let dash-ink = (paint: c-ink, thickness: 0.9pt, dash: (7pt, 5pt))
#let dash-gray = (paint: c-gray, thickness: 0.9pt, dash: (7pt, 5pt))
#let dotdash-gray = (paint: c-gray, thickness: 0.9pt, dash: (8pt, 3pt, 2pt, 3pt))
#let dash-ref = (paint: c-ink, thickness: 0.8pt, dash: (9pt, 6pt))

#canvas({
  draw.rect(P(0, 0), P(913, 749), fill: white, stroke: none)

  // ==================== 上：幅频图 ====================
  // 坐标轴
  draw.line(P(113, 20), P(113, 267), stroke: 1.0pt + c-ink)
  draw.line(P(113, 267), P(880, 267), stroke: 1.0pt + c-ink)
  // y 刻度 20 / 0 / -15 / -20
  for (val, yy) in (("20", 20), ("0", 158), ("-15", 240), ("-20", 267)) {
    draw.line(P(106, yy), P(113, yy), stroke: 0.9pt + c-ink)
    draw.content(P(98, yy), text(size: 10pt)[#val], anchor: "east")
  }
  // x 刻度 10 / 100 / 200
  for (val, xx) in (("10", 113), ("100", 700), ("200", 880)) {
    draw.line(P(xx, 267), P(xx, 274), stroke: 0.9pt + c-ink)
    draw.content(P(xx, 295), text(size: 10pt)[#val], anchor: "center")
  }
  // 竖直参考虚线 ω0、ω_iso、100
  let x0 = fx(32)
  let xiso = fx(46)
  for xx in (x0, xiso, 700) {
    draw.line(P(xx, 24), P(xx, 267), stroke: dash-ref)
  }
  draw.content(P(x0, 315), text(size: 10pt)[$omega_0$], anchor: "center")
  draw.content(P(xiso + 6, 315), text(size: 10pt)[$omega_"iso"$], anchor: "center")
  // 水平参考虚线 0 dB、-15 dB
  draw.line(P(113, 158), P(880, 158), stroke: dash-ref)
  draw.line(P(113, 240), P(880, 240), stroke: dash-ref)

  // 幅值曲线（按原图线型：浅灰实线、黑实线、浅灰虚线、黑虚线、黑点划线）
  // 1) 浅灰实线：ω0 处共振峰超出 20 dB 顶边
  mag-curve(w => 20 * log10(1 / calc.sqrt(calc.pow(1 - calc.pow(w / 32, 2), 2) + calc.pow(0.045 * w / 32, 2))), 1.0pt + c-gray)
  // 2) 浅灰虚线：峰值约 11.5 dB（Ω≈31）
  mag-curve(w => 20 * log10(1 / calc.sqrt(calc.pow(1 - calc.pow(w / 31.5, 2), 2) + calc.pow(0.22 * w / 31.5, 2))), dash-gray)
  // 3) 黑实线：峰值约 6.5 dB（Ω≈29）
  mag-curve(w => 20 * log10(1 / calc.sqrt(calc.pow(1 - calc.pow(w / 29, 2), 2) + calc.pow(0.40 * w / 29, 2))), 1.2pt + c-ink)
  // 4) 黑虚线：峰值约 3.6 dB（Ω≈25.5）
  mag-curve(w => 20 * log10(1 / calc.sqrt(calc.pow(1 - calc.pow(w / 25.5, 2), 2) + calc.pow(0.62 * w / 25.5, 2))), dash-ink)
  // 5) 黑点划线：峰值约 0.7 dB（Ω≈20）
  mag-curve(w => 20 * log10(1 / calc.sqrt(calc.pow(1 - calc.pow(w / 20, 2), 2) + calc.pow(1.05 * w / 20, 2))), dotdash-gray)

  // 峰值空心圆标记（最大幅值 Vmax）
  for (xx, yy) in ((fx(31), 79), (fx(29), 113), (fx(25.5), 133), (fx(20), 153)) {
    draw.circle(P(xx, yy), radius: 7.5 * u, fill: white, stroke: 1.0pt + c-ink)
  }
  draw.content(P(175, 88), text(size: 12pt)[最大幅值 $V_"max"$], anchor: "center")

  // 上轴标题
  draw.content(
    P(34, 145),
    text(size: 9pt, rotate(-90deg, reflow: true)[幅值 $|V| \/ "dB"$]),
    anchor: "center",
  )
  draw.content(P(505, 344), text(size: 9.5pt)[激励频率 $Omega$（1/s）], anchor: "center")

  // ==================== 下：相频图 ====================
  draw.line(P(113, 393), P(113, 657), stroke: 1.0pt + c-ink)
  draw.line(P(113, 657), P(880, 657), stroke: 1.0pt + c-ink)
  for (val, yy) in (("0", 393), ("-90", 527), ("-180", 657)) {
    draw.line(P(106, yy), P(113, yy), stroke: 0.9pt + c-ink)
    draw.content(P(98, yy), text(size: 10pt)[#val], anchor: "east")
  }
  for (val, xx) in (("10", 113), ("100", 700), ("200", 880)) {
    draw.line(P(xx, 657), P(xx, 664), stroke: 0.9pt + c-ink)
    draw.content(P(xx, 685), text(size: 10pt)[#val], anchor: "center")
  }
  draw.line(P(113, 527), P(880, 527), stroke: dash-ref)
  // ω0 处竖直实线参考（灰色）
  draw.line(P(x0, 393), P(x0, 657), stroke: 1.0pt + c-gray)
  draw.content(P(x0, 685), text(size: 10pt)[$omega_0$], anchor: "center")

  // 相位曲线
  // 1) 浅灰实线：ω0 附近由 0° 骤降至 -180°（近似无阻尼）
  phase-curve(w => if w < 31.2 { -2 } else if w < 32.2 { -90 } else { -178 }, 1.0pt + c-gray)
  // 2) 黑实线：低阻尼，过 (ω0,-90°)
  phase-curve(w => ph2(w, 32, 0.35, base: -5), 1.2pt + c-ink)
  // 3) 黑虚线：中阻尼
  phase-curve(w => ph2(w, 32, 0.55, base: -8), dash-ink)
  // 4) 黑点划线：较大阻尼
  phase-curve(w => ph2(w, 32, 0.85, base: -14), dotdash-gray)
  // 5) 浅灰虚线：高频段趋于约 -110°，末端略有回升
  phase-curve(w => -105 + 55 * calc.exp(-calc.pow(w / 38, 2)), dash-gray)
  // 6) 浅灰点划线：高频段趋于约 -120°
  phase-curve(w => -125 + 70 * calc.exp(-calc.pow(w / 34, 2)), dotdash-gray)

  draw.content(
    P(30, 525),
    text(size: 9pt, rotate(-90deg, reflow: true)[相位 $psi$（°）]),
    anchor: "center",
  )
  draw.content(P(505, 720), text(size: 9.5pt)[激励频率 $Omega$（1/s）], anchor: "center")
})
