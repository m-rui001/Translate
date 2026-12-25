// =====================================================================
// 图 9.2 —— 控制量限幅 u_max 对抗饱和（AW）与否的闭环响应影响
// 原图：figures/fig9.2.png（1301×659）
// 上：y(t)（蓝：无限幅；红：u_max=1.5 无 AW；绿：u_max=1.5 有 AW）；
// 下：u(t)（含限幅前粉色曲线）。t≈7.75 起输入扰动 d（符号反向）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1301
#let kit = kit(1301, 659, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 659 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cgray = rgb("#9a9a9a")
#let cblue = rgb("#3a8fd0")
#let cred = rgb("#e02020")
#let cgreen = rgb("#2e9b3a")
#let cpink = rgb("#f2a8b4")
#let cpur = rgb("#b89acc")

// 一些平滑“台阶”函数
#let step01(t, t0, w) = 1 / (1 + calc.exp(-(t - t0) / w))

#context canvas({
  draw.rect(P(0, 0), P(W, 659), fill: white, stroke: none)

  // ================= 上：y(t) =================
  let x0 = 68
  let xp = 74.5
  let xt(t) = x0 + xp * t
  let ytop = 218
  let ypt = 200.0
  let yv(v) = ytop - ypt * v
  ln((x0, 12), (x0, 218), stroke: st(caxis, 0.9pt))
  ln((x0, 218), (xt(16.3), 218), stroke: st(caxis, 0.9pt))
  for t in (0, 5, 10, 15) {
    ln((xt(t), 218), (xt(t), 227), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), 246), text(size: 10pt, fill: ink, str(t)))
  }
  for (k, lab) in ("1", "0.5", "0").enumerate() {
    let yy = yv(1 - 0.5 * k)
    ln((x0, yy), (x0 - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 14, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(650, 292, [时间（s）], size: 10pt)
  // 参考 1（灰色点线）
  pl(((x0, yv(1)), (xt(16.3), yv(1))), stroke: st(cgray, 1.5pt, dash: (1.5pt, 1.8pt)))
  // 输入扰动（紫色虚线脉冲）：t=7.75 上升、t=8.55 下降
  pl(((xt(7.75), yv(0.55)), (xt(7.75), yv(1.0)), (xt(8.55), yv(1.0)), (xt(8.55), yv(0.0))), stroke: st(cpur, 1.7pt, dash: (5pt, 3pt)))

  // 蓝色：u_max 无限幅
  let b = ()
  for m in range(0, 201) {
    let t = m * 16.3 / 200
    let v = 1 - calc.exp(-calc.pow(t / 0.82, 1.75))
    if t > 7.75 {
      let s = t - 7.75
      v = 1 - 0.065 * calc.pow(s / 0.6, 1.4) * calc.exp(1.4 * (1 - s / 0.6)) + 0.03 * calc.exp(-calc.pow((s - 1.5) / 0.6, 2))
    }
    b.push((xt(t), yv(v)))
  }
  pl(b, stroke: st(cblue, 2.0pt))
  // 红色：无 AW（大超调、慢恢复）
  let r = ()
  for m in range(0, 201) {
    let t = m * 16.3 / 200
    let v = 1 - calc.exp(-calc.pow(t / 0.98, 2.15))
    if t > 7.75 {
      let s = t - 7.75
      v = 1 - 0.16 * calc.pow(s / 0.75, 1.35) * calc.exp(1.35 * (1 - s / 0.75)) + 0.125 * calc.pow(s / 3.3, 2.0) * calc.exp(2.0 * (1 - s / 3.3))
    }
    r.push((xt(t), yv(v)))
  }
  pl(r, stroke: st(cred, 2.0pt))
  // 绿色：有 AW（小超调）
  let g = ()
  for m in range(0, 201) {
    let t = m * 16.3 / 200
    let v = 1 - calc.exp(-calc.pow(t / 0.9, 1.65))
    if t > 7.75 {
      let s = t - 7.75
      v = 1 - 0.16 * calc.pow(s / 0.85, 1.35) * calc.exp(1.35 * (1 - s / 0.85)) + 0.01 * calc.exp(-calc.pow((s - 2.0) / 0.7, 2))
    }
    g.push((xt(t), yv(v)))
  }
  pl(g, stroke: st(cgreen, 2.0pt))
  // 图例
  pl(((232, 112), (310, 112)), stroke: st(cgray, 1.5pt, dash: (1.5pt, 1.8pt)))
  draw.content(P(324, 112), anchor: "west", text(size: 8.6pt, fill: ink)[参考 $r$])
  ln((232, 153), (310, 153), stroke: st(cblue, 2.0pt))
  draw.content(P(324, 153), anchor: "west", text(size: 8.6pt, fill: ink)[$y(t)$, $u_("max")$ 无限制])
  ln((232, 194), (310, 194), stroke: st(cred, 2.0pt))
  draw.content(P(324, 194), anchor: "west", text(size: 8.6pt, fill: ink)[$y(t)$, $u_("max") = 1.5$ (无抗饱和)])
  pl(((780, 112), (858, 112)), stroke: st(cpur, 1.7pt, dash: (5pt, 3pt)))
  draw.content(P(872, 112), anchor: "west", text(size: 8.6pt, fill: ink)[输入扰动 $d$ （符号相反）])
  ln((780, 153), (858, 153), stroke: st(cgreen, 2.0pt))
  draw.content(P(872, 153), anchor: "west", text(size: 8.6pt, fill: ink)[$y(t)$, $u_("max") = 1.5$ (有抗饱和)])

  // ================= 下：u(t) =================
  let ybot = 555
  let ypb = 53.0
  let yvb(v) = ybot - ypb * v
  ln((x0, 320), (x0, 555), stroke: st(caxis, 0.9pt))
  ln((x0, 555), (xt(16.3), 555), stroke: st(caxis, 0.9pt))
  for t in (0, 5, 10, 15) {
    ln((xt(t), 555), (xt(t), 564), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), 583), text(size: 10pt, fill: ink, str(t)))
  }
  for (k, lab) in ("4", "3", "2", "1", "0").enumerate() {
    let yy = yvb(4 - k)
    ln((x0, yy), (x0 - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 14, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(650, 625, [时间（s）], size: 10pt)

  // 粉色：限幅前（无 AW）曲线
  let pk = ()
  for m in range(0, 241) {
    let t = m * 16.3 / 240
    let v = 1.0 + 1.85 * calc.exp(-t / 0.55) * (1 - step01(t, 2.2, 0.3)) + 0.35 * calc.exp(-calc.pow((t - 0.35) / 0.25, 2))
    if t > 7.6 {
      let s = t - 7.6
      let bmp = 3.15 * calc.pow(s / 0.95, 1.8) * calc.exp(1.8 * (1 - s / 0.95))
      v = v + bmp * (1 - step01(s, 2.6, 0.25))
    }
    pk.push((xt(t), yvb(calc.min(4.3, v))))
  }
  pl(pk, stroke: st(cpink, 2.0pt))
  // 蓝色：无限幅 u
  let ub = ()
  for m in range(0, 201) {
    let t = m * 16.3 / 200
    let v = 1.0 + 2.55 * (1 / (1 + calc.exp((t - 0.06) / 0.02))) * calc.exp(-t / 0.38)
    v = v + 0.45 * calc.exp(-calc.pow((t - 0.15) / 0.12, 2)) - 0.06
    if t > 7.75 {
      let s = t - 7.75
      v = v + 1.1 * calc.pow(s / 0.8, 1.5) * calc.exp(1.5 * (1 - s / 0.8)) - 0.12 * calc.exp(-calc.pow((s - 2.2) / 0.4, 2))
    }
    ub.push((xt(t), yvb(v)))
  }
  pl(ub, stroke: st(cblue, 2.0pt))
  // 红色：无 AW u（被限幅在 1.5）
  let ur = ()
  for m in range(0, 201) {
    let t = m * 16.3 / 200
    let v = 1.5 - 0.5 * step01(t, 2.25, 0.12)
    if t > 7.75 { v = v + 0.06 * step01(t, 7.8, 0.1) - 0.06 * step01(t, 10.3, 0.12) }
    ur.push((xt(t), yvb(v)))
  }
  pl(ur, stroke: st(cred, 2.0pt))
  // 绿色：有 AW u
  let ug = ()
  for m in range(0, 201) {
    let t = m * 16.3 / 200
    let v = 1.5 - 0.5 * step01(t, 2.25, 0.3)
    if t > 7.75 {
      let s = t - 7.75
      v = v + 0.5 * step01(t, 8.3, 0.12) - 0.5 * step01(t, 9.5, 0.15) - 0.15 * calc.exp(-calc.pow((s - 1.95) / 0.3, 2)) + 0.06 * calc.exp(-calc.pow((s - 2.6) / 0.4, 2))
    }
    ug.push((xt(t), yvb(v)))
  }
  pl(ug, stroke: st(cgreen, 2.0pt))
  // 图例
  ln((140, 345), (218, 345), stroke: st(cblue, 2.0pt))
  draw.content(P(232, 345), anchor: "west", text(size: 8.6pt, fill: ink)[$u(t)$, $u_("max")$ 无限制])
  ln((140, 392), (218, 392), stroke: st(cpink, 2.0pt))
  draw.content(P(232, 392), anchor: "west", text(size: 8.6pt, fill: ink)[$u(t)$, $u_("max") = 1.5$ (无抗饱和，限幅前)])
  ln((840, 345), (918, 345), stroke: st(cgreen, 2.0pt))
  draw.content(P(932, 345), anchor: "west", text(size: 8.6pt, fill: ink)[$u(t)$, $u_("max") = 1.5$ (有抗饱和)])
  ln((840, 392), (918, 392), stroke: st(cred, 2.0pt))
  draw.content(P(932, 392), anchor: "west", text(size: 8.6pt, fill: ink)[$u(t)$, $u_("max") = 1.5$ (无抗饱和)])
  // 扰动开始标注
  draw.content(P(430, 582), text(size: 10pt, fill: cgray)[输入开始： disturbance $d$])
  arr((665, 568), (748, 505), col: cgray, t: 0.8pt, scale: 0.4)
})
