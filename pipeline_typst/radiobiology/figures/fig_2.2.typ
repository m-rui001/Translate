// =====================================================================
// 图 2.2 —— 电磁波谱（波长/光子能量/频率对照 + 各波段名称 + 可见光放大）
// 原图：fig_2.2.png（933×526 px）
// 纯 CeTZ：对数刻度、正弦波（波长由长变短）、可见光彩色条、辐射标志。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 526
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

// 光谱渐变条颜色
#let vis-colors = (rgb("#d02020"), rgb("#ff9a00"), rgb("#ffe600"), rgb("#4fcf3f"), rgb("#1fb7e0"), rgb("#2543d8"), rgb("#5a1fd0"))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  T(465, 22, [电磁波谱], size: 16pt, weight: "bold")

  // ---------- 上部：波长刻度轴 ----------
  T(22, 88, [波长 (m)], size: 9pt, anchor: "west")
  draw.line(P(130, 116), P(910, 116), stroke: 1.1pt)
  let wl-labels = ("10³", "10²", "10¹", "1", "10⁻¹", "10⁻²", "10⁻³", "10⁻⁴", "10⁻⁵", "10⁻⁶", "10⁻⁷", "10⁻⁸", "10⁻⁹", "10⁻¹⁰", "10⁻¹¹", "10⁻¹²")
  for i in range(16) {
    let x = 130 + i * 52
    draw.line(P(x, 110), P(x, 122), stroke: 1pt)
    T(x, 98, wl-labels.at(i), size: 9pt)
    // 竖向虚线网格
    draw.line(P(x, 140), P(x, 470), stroke: (paint: rgb("#aaaaaa"), thickness: 0.6pt, dash: "dotted"))
  }

  // ---------- 波段名称 ----------
  let bands = ((140, 290, "无线电波"), (325, 470, "微波"), (485, 585, "红外线"), (600, 690, "紫外线"), (705, 820, "X 射线"), (840, 900, "γ 射线"))
  for (x1, x2, name) in bands {
    T((x1 + x2) / 2, 156, name, size: 10pt, weight: "bold")
  }

  // ---------- 正弦波：波长从长到短 ----------
  // 分段生成，每段振幅相同、波长递减
  let pts = ()
  let x = 132.0
  let y0 = 204
  let n = 0
  let wl = 66.0
  while x < 905 {
    let amp = 12
    let yy = y0 + amp * calc.sin((x - 132) / wl * 2 * calc.pi)
    pts.push(P(x, yy))
    x += 2
  }
  // 逐段画线（各段用当前波长）——用积分相位法
  let phase = 0.0
  let prev = P(132, y0)
  let xx = 132.0
  while xx < 905 {
    // 波长随 x 指数缩短，从 ~66 px 到 ~4 px
    let step = 2.0
    let t = (xx - 132) / (905 - 132)
    let wl2 = 66 * calc.pow(0.06, calc.pow(t, 1.5))
    phase += step / wl2 * 2 * calc.pi
    let yy = y0 + 12 * calc.sin(phase)
    let cur = P(xx + step, yy)
    draw.line(prev, cur, stroke: (paint: rgb("#2b2b2b"), thickness: 1.6pt))
    prev = cur
    xx += step
  }

  // ---------- 可见光放大框 ----------
  // 放大引线：从紫外/可见附近向下的楔形
  draw.line(P(615, 228), P(565, 258), stroke: 1pt)
  draw.line(P(640, 238), P(675, 258), stroke: 1pt)
  // 彩色光谱条
  let x0 = 568
  let bw = 108 / vis-colors.len()
  for (i, c) in vis-colors.enumerate() {
    draw.rect(P(x0 + i * bw, 260), P(x0 + (i + 1) * bw, 292), fill: c, stroke: none)
  }
  draw.rect(P(x0, 260), P(x0 + 108, 292), fill: none, stroke: 1pt)
  T(622, 312, [可见光], size: 10pt, weight: "bold")

  // ---------- 右侧紫色 X/γ 渐变带 + 辐射标志 ----------
  // 渐变条：白 -> 紫
  let nx = 40
  for i in range(nx) {
    let t = i / (nx - 1)
    let c = rgb(int(255 * (1 - 0.7 * t)), int(255 * (1 - 0.5 * t)), int(255 * (1 - 0.25 * t)))
    draw.rect(P(700 + i * 220 / nx, 325), P(700 + (i + 1) * 220 / nx, 388), fill: c, stroke: none)
  }
  // 辐射三叶标志
  let cx = 803
  let cy = 356
  draw.circle(P(cx, cy), radius: 15 * u, fill: rgb("#ffd400"), stroke: (paint: rgb("#222222"), thickness: 1.2pt))
  for k in range(3) {
    let a = k * 120 + 30
    let pts3 = ()
    for s in range(13) {
      let ang = a - 30 + s * 5
      pts3.push(P(cx + 14 * calc.cos(ang * 1deg), cy + 14 * calc.sin(ang * 1deg)))
    }
    for s in range(6) {
      let ang = a + 30 - s * 30 / 5
      pts3.push(P(cx + 5 * calc.cos(ang * 1deg), cy + 5 * calc.sin(ang * 1deg)))
    }
    for j in range(pts3.len()) { draw.line(pts3.at(j), pts3.at(calc.rem(j + 1, pts3.len())), stroke: (paint: rgb("#222222"), thickness: 0.8pt)) }
  }
  draw.circle(P(cx, cy), radius: 4 * u, fill: rgb("#ffd400"), stroke: none)

  // ---------- 中部：光子能量轴 ----------
  T(22, 386, [单个光子], size: 9pt, anchor: "west")
  T(22, 408, [能量 (eV)], size: 9pt, anchor: "west")
  draw.line(P(130, 428), P(910, 428), stroke: 1.1pt)
  let en-labels = ("10⁻⁹", "10⁻⁸", "10⁻⁷", "10⁻⁶", "10⁻⁵", "10⁻⁴", "10⁻³", "10⁻²", "10⁻¹", "1", "10¹", "10²", "10³", "10⁴", "10⁵", "10⁶")
  for i in range(16) {
    let x = 130 + i * 52
    draw.line(P(x, 422), P(x, 434), stroke: 1pt)
    T(x, 412, en-labels.at(i), size: 9pt)
  }

  // ---------- 底部：频率轴 ----------
  T(22, 486, [频率], size: 9pt, anchor: "west")
  T(22, 506, [(Hz)], size: 9pt, anchor: "west")
  draw.line(P(130, 522), P(910, 522), stroke: 1.1pt)
  let fr-labels = ("10⁶", "10⁷", "10⁸", "10⁹", "10¹⁰", "10¹¹", "10¹²", "10¹³", "10¹⁴", "10¹⁵", "10¹⁶", "10¹⁷", "10¹⁸", "10¹⁹", "10²⁰", "")
  for i in range(15) {
    let x = 182 + i * 52
    draw.line(P(x, 516), P(x, 528), stroke: 1pt)
    T(x, 505, fr-labels.at(i), size: 9pt)
  }
})
