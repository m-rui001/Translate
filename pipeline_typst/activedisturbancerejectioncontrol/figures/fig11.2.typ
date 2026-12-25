// =====================================================================
// 图 11.2 —— 同步开关对电阻炉温度控制性能的影响
// 原图：figures/fig11.2.png（1400×400）
// 左（全时域）、中（同步开启前后）、右（局部放大）：
// 蓝：对象输出 y(t)（同步 OFF）；绿：y(t)（同步 ON）；橙：模型输出 y_m(t)；
// 绿色虚线：控制量 u(t)；红色点划线：输入扰动 u_d(t)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1400
#let kit = kit(1400, 400, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 400 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cblue = rgb("#1f5fa8")
#let cgreen = rgb("#2e9e3e")
#let corange = rgb("#d98b1f")
#let cred = rgb("#d43a2a")
#let cgray = rgb("#8a8a8a")

// 确定性伪噪声（多正弦叠加，近似采样保持）
#let nz(t, a) = a * (0.5 * calc.sin(1.37 * t) + 0.3 * calc.sin(2.91 * t + 0.7) + 0.2 * calc.sin(4.53 * t + 1.9))

// 对象温度响应：炉温自 20.5℃ 起始，在 t=300 阶跃上升到 42℃，t=1550 扰动后升至 46.5℃
#let temp(t, tau) = {
  let v = 20.5
  if t > 300 {
    v += 21.5 * (1 - calc.exp(-(t - 300) / tau)) * (1 + 0.035 * calc.exp(-(t - 300) / 180) * calc.sin((t - 300) / 60))
  }
  if t > 1550 {
    let base = 42.0 + 21.5 * (1 - calc.exp(-(t - 300) / tau)) * 0 + 0
    v = 42.0 + 21.5 * 0 + (if true { 21.5 } else { 0 }) * 0
    v = 20.5 + 21.5 * (1 - calc.exp(-(t - 300) / tau)) + 4.5 * (1 - calc.exp(-(t - 1550) / 260))
  }
  v
}

#context canvas({
  draw.rect(P(0, 0), P(W, 400), fill: white, stroke: none)

  // ================= 左：全时域 =================
  let x0 = 55
  let xp = 0.135
  let xt(t) = x0 + xp * t
  let y20 = 343
  let y0 = 200
  let ypL = 2.83
  let ypR = 8.0
  let yL(v) = y0 - ypL * (v - 50)
  let yR(v) = y20 - ypR * (v - 20)
  ln((x0, 40), (x0, 343), stroke: st(caxis, 0.9pt))
  ln((x0, 343), (xt(3000), 343), stroke: st(caxis, 0.9pt))
  // 左轴 %
  for v in (0, 50, 100) {
    let yy = y20 - ypL * v
    ln((x0, yy), (x0 - 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 12, yy + 1), anchor: "east", text(size: 9.6pt, fill: ink, str(v)))
  }
  // 右轴 ℃
  for v in (20, 30, 40, 50) {
    let yy = yR(v)
    ln((xt(3000), yy), (xt(3000) + 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(3000) + 13, yy + 1), anchor: "west", text(size: 9.6pt, fill: ink, str(v)))
  }
  for t in (0, 500, 1000, 1500, 2000, 2500, 3000) {
    ln((xt(t), 343), (xt(t), 350), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), 368), text(size: 9.6pt, fill: ink, str(t)))
  }
  txt(260, 390, [时间（s）], size: 10pt)
  txt(255, 16, [采样对象输出与参考值（°C）], size: 9pt)
  // 扰动（红线点划线）左轴 %：0→50
  pl(((x0, yL(0)), (xt(1550), yL(0)), (xt(1550), yL(50)), (xt(3000), yL(50))), stroke: st(cred, 1.8pt, dash: (5pt, 2pt, 1.2pt, 2pt)))
  // 控制量（绿虚线）左轴 %：0→38
  let uc = ()
  for m in range(0, 301) {
    let t = m * 3000 / 300
    uc.push((xt(t), yL(if t < 300 { 0 } else { 38 })))
  }
  pl(uc, stroke: st(cgreen, 1.8pt, dash: (4pt, 2.5pt)))
  // 输出 y（蓝）右轴 ℃
  let yy2 = ()
  for m in range(0, 601) {
    let t = m * 3000 / 600
    let v = if t < 300 { 20.5 } else { 20.5 + 21.5 * (1 - calc.exp(-(t - 300) / 210)) }
    if t > 1550 { v = 20.5 + 21.5 * (1 - calc.exp(-(t - 300) / 210)) + 4.5 * (1 - calc.exp(-(t - 1550) / 250)) }
    v = v + nz(t, 0.65)
    yy2.push((xt(t), yR(v)))
  }
  pl(yy2, stroke: st(cblue, 1.4pt))
  // 图例
  ln((78, 72), (128, 72), stroke: st(cgreen, 1.8pt, dash: (4pt, 2.5pt)))
  draw.content(P(136, 72), anchor: "west", text(size: 8.4pt, fill: ink)[Input $u(t)$])
  pl(((78, 105), (128, 105)), stroke: st(cred, 1.8pt, dash: (5pt, 2pt, 1.2pt, 2pt)))
  draw.content(P(136, 105), anchor: "west", text(size: 8.4pt, fill: ink)[扰动 $u_("d")(t)$])
  ln((230, 290), (285, 290), stroke: st(cblue, 1.6pt))
  draw.content(P(292, 290), anchor: "west", text(size: 8.4pt, fill: ink)[$y(t)$ （同步关闭）])

  // ================= 中：切换前后 =================
  let xm = 555
  let xpm = 0.30
  let xtm(t) = xm + xpm * t
  ln((xm, 40), (xm, 343), stroke: st(caxis, 0.9pt))
  ln((xm, 343), (xtm(1500), 343), stroke: st(caxis, 0.9pt))
  for v in (0, 50, 100) {
    let yy = y20 - ypL * v
    ln((xm, yy), (xm - 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(xm - 12, yy + 1), anchor: "east", text(size: 9.6pt, fill: ink, str(v)))
  }
  for v in (20, 30, 40, 50) {
    let yy = yR(v)
    ln((xtm(1500), yy), (xtm(1500) + 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(xtm(1500) + 13, yy + 1), anchor: "west", text(size: 9.6pt, fill: ink, str(v)))
  }
  for t in (0, 300, 600, 900, 1200, 1500) {
    ln((xtm(t), 343), (xtm(t), 350), stroke: st(caxis, 0.9pt))
    draw.content(P(xtm(t), 368), text(size: 9.6pt, fill: ink, str(t)))
  }
  txt(780, 390, [时间（s）], size: 10pt)
  txt(800, 16, [对象与模型的输入（% PWM）及输出（°C）], size: 8.6pt)
  // 控制量绿虚线
  let um = ()
  for m in range(0, 151) {
    let t = m * 1500 / 150
    um.push((xtm(t), yL(if t < 300 { 0 } else { 38 })))
  }
  pl(um, stroke: st(cgreen, 1.8pt, dash: (4pt, 2.5pt)))
  // 模型输出（橙）
  let ym = ()
  for m in range(0, 301) {
    let t = m * 1500 / 300
    let v = if t < 300 { 20.5 } else { 20.5 + 22.0 * (1 - calc.exp(-(t - 300) / 200)) }
    ym.push((xtm(t), yR(v)))
  }
  pl(ym, stroke: st(corange, 1.6pt))
  // 对象输出（蓝）
  let yb = ()
  for m in range(0, 301) {
    let t = m * 1500 / 300
    let v = if t < 300 { 20.5 } else { 20.5 + 21.5 * (1 - calc.exp(-(t - 300) / 225)) + 0.35 * calc.exp(-(t - 300) / 150) * calc.sin((t - 300) / 28) }
    yb.push((xtm(t), yR(v)))
  }
  pl(yb, stroke: st(cblue, 1.6pt))
  ln((1165, 258), (1225, 258), stroke: st(cblue, 1.6pt))
  draw.content(P(1193, 258), anchor: "west", text(size: 8.4pt, fill: ink)[$y(t)$])
  ln((1165, 290), (1225, 290), stroke: st(corange, 1.6pt))
  draw.content(P(1193, 290), anchor: "west", text(size: 8.4pt, fill: ink)[$y_m (t)$])

  // ================= 右：局部放大 =================
  let xr = 1005
  let xtr(t) = if t <= 300 { 1005 + 80 * t / 300 } else { 1085 + 3.35 * (t - 300) }
  let yr20 = 290
  let ypr = 40.0
  let yrv(v) = yr20 - ypr * (v - 20)
  let ybot = 362
  ln((xr, 40), (xr, ybot), stroke: st(caxis, 0.9pt))
  ln((xr, ybot), (xtr(356), ybot), stroke: st(caxis, 0.9pt))
  for v in (0, 50, 100) {
    let yy = y20 - ypL * v
    ln((xr, yy), (xr - 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(xr - 12, yy + 1), anchor: "east", text(size: 9.6pt, fill: ink, str(v)))
  }
  for v in (18, 20, 22, 24) {
    let yy = yrv(v)
    ln((xtr(356), yy), (xtr(356) + 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(xtr(356) + 13, yy + 1), anchor: "west", text(size: 9.6pt, fill: ink, str(v)))
  }
  for t in (0, 300, 320, 340) {
    ln((xtr(t), ybot), (xtr(t), ybot + 7), stroke: st(caxis, 0.9pt))
    draw.content(P(xtr(t), 385), text(size: 9.6pt, fill: ink, str(t)))
  }
  txt(1100, 392, [时间（s）], size: 10pt)
  txt(1125, 16, [输入与输出（放大）], size: 9pt)
  // 控制量（绿虚线）阶跃
  pl(((xr, y20), (xtr(300), y20), (xtr(300), y20 - ypL * 36), (xtr(356), y20 - ypL * 36)), stroke: st(cgreen, 1.8pt, dash: (4pt, 2.5pt)))
  // 模型输出 y_m（橙，阶梯）
  let ym_steps = ((0, 20.3), (305, 20.38), (308, 20.72), (314, 20.95), (322, 21.45), (330, 21.72), (337, 22.15), (343, 22.95), (347, 23.42), (351, 23.72), (354, 24.28), (356, 24.32))
  // 对象输出 y（蓝，阶梯）
  let y_steps = ((0, 20.4), (305, 20.55), (312, 21.28), (330, 21.33), (330.5, 22.58), (337, 22.95), (345, 23.58), (349, 23.1), (350.5, 24.3), (356, 24.32))
  let mkpts(steps) = {
    let pts = ()
    for (k, s) in steps.enumerate() {
      let (ts, v) = s
      if k > 0 { pts.push((xtr(ts), yrv(steps.at(k - 1).at(1)))) }
      pts.push((xtr(ts), yrv(v)))
    }
    pts.push((xtr(356), yrv(steps.last().at(1))))
    pts
  }
  pl(mkpts(ym_steps), stroke: st(corange, 1.6pt))
  pl(mkpts(y_steps), stroke: st(cblue, 1.6pt))
  ln((1130, 258), (1185, 258), stroke: st(cblue, 1.6pt))
  draw.content(P(1193, 258), anchor: "west", text(size: 8.4pt, fill: ink)[$y(t)$])
  ln((1130, 290), (1185, 290), stroke: st(corange, 1.6pt))
  draw.content(P(1193, 290), anchor: "west", text(size: 8.4pt, fill: ink)[$y_m (t)$])
})
