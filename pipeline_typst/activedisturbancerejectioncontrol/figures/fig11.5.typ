// =====================================================================
// 图 11.5 —— 带饱和限制的 ADRC 电阻炉控制：采样输出与扰动阶跃
// 原图：figures/fig11.5.png（1363×505）
// 左：采样对象输出 y(t)（同步 OFF 蓝 / 同步 ON 绿）与参考 r(t)（灰点线），
//     约 t=1300s 处输入扰动阶跃；
// 右：控制器输出 u(t) 与扰动输入 u_d(t)（红色点划线，阶跃至 80%）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1363
#let kit = kit(1363, 505, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 13.6cm, height: 505 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cblue = rgb("#1f5fa8")
#let cgreen = rgb("#2e9e3e")
#let cred = rgb("#d43a2a")
#let cgray = rgb("#9a9a9a")

// 采样保持噪声：每 dt 秒保持一次伪随机值
#let held(t, dt, seed) = {
  let k = calc.floor(t / dt)
  (0.5 * calc.sin(k * 12.9898 + seed) + 0.3 * calc.sin(k * 78.233 + seed * 2) + 0.2 * calc.sin(k * 37.719 + 1.1))
}

#context canvas({
  draw.rect(P(0, 0), P(W, 505), fill: white, stroke: none)

  // ================= 左：采样输出 =================
  let x0 = 65
  let xp = 0.264
  let xt(t) = x0 + xp * t
  let y20 = 428
  let yp = 13.2
  let yv(v) = y20 - yp * (v - 20)
  ln((x0, 55), (x0, y20), stroke: st(caxis, 0.9pt))
  ln((x0, y20), (xt(2400), y20), stroke: st(caxis, 0.9pt))
  for t in (0, 500, 1000, 1500, 2000) {
    ln((xt(t), y20), (xt(t), y20 + 8), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), y20 + 25), text(size: 10pt, fill: ink, str(t)))
  }
  for (k, lab) in ("40", "30", "20").enumerate() {
    let yy = yv(40 - 10 * k)
    ln((x0, yy), (x0 - 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 13, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(370, 25, [采样对象输出与参考值（°C）], size: 9.8pt)
  txt(370, 468, [时间（s）], size: 10pt)
  // 参考（灰点线）
  pl(((x0, yv(40)), (xt(2400), yv(40))), stroke: st(cgray, 1.8pt, dash: (1.4pt, 1.6pt)))
  // 绿色采样曲线
  let yg = ()
  for m in range(0, 241) {
    let t = m * 2400 / 240
    let base = if t < 30 { 23.2 } else { 23.2 + 16.8 * (1 - calc.exp(-(t - 30) / 165)) }
    if t > 1300 { base = base + 0.55 * (1 - calc.exp(-(t - 1300) / 180)) }
    let v = base + 0.55 * held(t, 32, 1.7)
    yg.push((xt(t), yv(v)))
  }
  pl(yg, stroke: st(cgreen, 1.1pt))
  // 蓝色采样曲线
  let yb = ()
  for m in range(0, 241) {
    let t = m * 2400 / 240
    let base = if t < 30 { 23.2 } else { 23.2 + 16.8 * (1 - calc.exp(-(t - 30) / 140)) }
    if t > 1300 { base = base + 0.45 * (1 - calc.exp(-(t - 1300) / 160)) }
    let v = base + 0.55 * held(t, 32, 0.3)
    yb.push((xt(t), yv(v)))
  }
  pl(yb, stroke: st(cblue, 1.1pt))
  // 扰动标注
  draw.content(P(345, 258), text(size: 9.4pt, fill: cgray)[输入扰动阶跃])
  arr((328, 236), (398, 180), col: cgray, t: 0.7pt, scale: 0.34)
  // 图例
  ln((375, 322), (425, 322), stroke: st(cblue, 1.6pt))
  draw.content(P(432, 322), anchor: "west", text(size: 8.8pt, fill: ink)[$y(t)$ （同步关闭）])
  ln((375, 355), (425, 355), stroke: st(cgreen, 1.6pt))
  draw.content(P(432, 355), anchor: "west", text(size: 8.8pt, fill: ink)[$y(t)$ （同步开启）])
  pl(((375, 388), (425, 388)), stroke: st(cgray, 1.8pt, dash: (1.4pt, 1.6pt)))
  draw.content(P(432, 388), anchor: "west", text(size: 8.8pt, fill: ink)[参考 $r(t)$])

  // ================= 右：控制量与扰动 =================
  let xr = 760
  let xpr = 0.27
  let xtr(t) = xr + xpr * t
  let yr0 = 430
  let ypr = 4.4
  let yvr(v) = yr0 - ypr * v
  ln((xr, 55), (xr, yr0), stroke: st(caxis, 0.9pt))
  ln((xr, yr0), (xtr(2400), yr0), stroke: st(caxis, 0.9pt))
  for t in (0, 500, 1000, 1500, 2000) {
    ln((xtr(t), yr0), (xtr(t), yr0 + 8), stroke: st(caxis, 0.9pt))
    draw.content(P(xtr(t), yr0 + 25), text(size: 10pt, fill: ink, str(t)))
  }
  for (k, lab) in ("80", "60", "40", "20", "0").enumerate() {
    let yy = yvr(80 - 20 * k)
    ln((xr, yy), (xr - 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(xr - 13, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(1050, 25, [控制器输出与扰动输入（% PWM）], size: 9.6pt)
  txt(1050, 468, [时间（s）], size: 10pt)
  // 扰动（红点划线）
  pl(((xr, yvr(0)), (xtr(1180), yvr(0)), (xtr(1180), yvr(80)), (xtr(2400), yvr(80))), stroke: st(cred, 1.8pt, dash: (5pt, 2pt, 1.2pt, 2pt)))
  // 蓝色 u(t)
  let ub = ()
  for m in range(0, 301) {
    let t = m * 2400 / 300
    let v = if t < 20 { 0 } else if t < 1180 {
      30 + 40 * calc.exp(-(t - 20) / 42) * calc.cos((t - 20) / 24) + 2.5 * calc.exp(-(t - 20) / 200) + 1.6 * calc.sin(t / 31) * calc.sin(t / 13)
    } else {
      15 + 15 * calc.exp(-(t - 1180) / 60) + 1.5 * calc.sin(t / 27) * calc.sin(t / 11)
    }
    ub.push((xtr(t), yvr(v)))
  }
  pl(ub, stroke: st(cblue, 1.4pt))
  // 绿色 u(t)
  let ug = ()
  for m in range(0, 301) {
    let t = m * 2400 / 300
    let v = if t < 20 { 0 } else if t < 1180 {
      31 + 31 * calc.exp(-(t - 20) / 40) * calc.cos((t - 20) / 26) + 2.0 * calc.exp(-(t - 20) / 220) + 1.4 * calc.sin(t / 29) * calc.sin(t / 15)
    } else {
      14 + 17 * calc.exp(-(t - 1180) / 55) + 1.5 * calc.sin(t / 25) * calc.sin(t / 12)
    }
    ug.push((xtr(t), yvr(v)))
  }
  pl(ug, stroke: st(cgreen, 1.4pt))
  // 图例
  ln((1030, 92), (1090, 92), stroke: st(cblue, 1.6pt))
  draw.content(P(1096, 92), anchor: "west", text(size: 8.0pt, fill: ink)[$u(t)$ （同步关闭）])
  ln((1030, 124), (1090, 124), stroke: st(cgreen, 1.6pt))
  draw.content(P(1096, 124), anchor: "west", text(size: 8.0pt, fill: ink)[$u(t)$ （同步开启）])
  pl(((1030, 156), (1090, 156)), stroke: st(cred, 1.8pt, dash: (5pt, 2pt, 1.2pt, 2pt)))
  draw.content(P(1096, 156), anchor: "west", text(size: 8.0pt, fill: ink)[扰动输入 $u_("d")(t)$])
})
