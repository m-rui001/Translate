// =====================================================================
// 图 11.10 —— 降压变换器 ADRC 闭环：负载阶跃与卸载响应
// 原图：figures/fig11.10.png（1341×688）
// 上：输出电压 y(t)（蓝）与参考 r(t)（灰虚线），负载阶跃 t=4ms、卸载 t=6ms；
// 下：占空比 u(t)（红，% PWM）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1341
#let kit = kit(1341, 688, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 688 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cblue = rgb("#1f5fa8")
#let cred = rgb("#d0302a")
#let cgray = rgb("#8a8a8a")

// 伪噪声
#let nz(t, a) = a * (0.5 * calc.sin(59 * t) + 0.3 * calc.sin(103 * t + 0.7) + 0.2 * calc.sin(149 * t + 1.3))

// 参考 r(t)：2.0 → 2.2 (t=2) → 2.0 (t=3.4) → 2.2 (t=4) → 2.0 (t=5.15) → 2.2 (t=6)
#let ref(t) = {
  if t < 2 { 2.0 } else if t < 3.4 { 2.2 } else if t < 4 { 2.0 } else if t < 5.15 { 2.2 } else if t < 6 { 2.0 } else { 2.2 }
}

// 输出电压 y(t)：阶跃响应 + 负载阶跃下冲 + 卸载上冲
#let yvolt(t) = {
  let v = 2.0
  if t > 2 { v = 2.0 + 0.2 * (1 - calc.exp(-(t - 2) / 0.16)) }
  if t > 4 { v = v - 0.12 * calc.exp(-(t - 4) / 0.08) * calc.cos((t - 4) / 0.07) }
  if t > 6 { v = v + 0.13 * calc.exp(-(t - 6) / 0.11) * calc.cos((t - 6) / 0.07) }
  v
}

// 占空比 u(t)（% PWM）
#let upwm(t) = {
  let v = 22.4
  if t > 2 { v = 22.4 + 2.2 * (1 - calc.exp(-(t - 2) / 0.25)) + 0.7 * calc.exp(-(t - 2) / 0.05) }
  if t > 4 { v = v + 0.6 * (1 - calc.exp(-(t - 4) / 0.3)) + 1.7 * calc.exp(-(t - 4) / 0.06) * calc.cos((t - 4) / 0.05) - 0.5 * calc.exp(-(t - 4) / 0.09) }
  if t > 6 { v = v - 0.55 * (1 - calc.exp(-(t - 6) / 0.35)) - 1.8 * calc.exp(-(t - 6) / 0.05) + 0.9 * calc.exp(-(t - 6) / 0.07) }
  v
}

#context canvas({
  draw.rect(P(0, 0), P(W, 688), fill: white, stroke: none)

  // ================= 上：输出电压 =================
  let x0 = 120
  let xp = 150.0
  let xt(t) = x0 + xp * t
  let y20 = 210
  let yp = 400.0
  let yv(v) = y20 - yp * (v - 2.0)
  let ybot = 265
  ln((x0, 22), (x0, ybot), stroke: st(caxis, 0.9pt))
  ln((x0, ybot), (xt(8), ybot), stroke: st(caxis, 0.9pt))
  for t in (0, 2, 4, 6) {
    ln((xt(t), ybot), (xt(t), ybot + 8), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), ybot + 27), text(size: 11pt, fill: ink, str(t)))
  }
  for (v, lab) in ((2.4, "2.4"), (2.2, "2.2"), (2.0, "2")) {
    ln((x0, yv(v)), (x0 - 8, yv(v)), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 13, yv(v) + 1), anchor: "east", text(size: 11pt, fill: ink, lab))
  }
  draw.content(P(48, 150), text(size: 11pt, fill: ink)[输出电压（V）], angle: 90deg)
  txt(600, 320, [时间（ms）], size: 11pt)
  // 参考（灰虚线）
  let rp = ()
  for m in range(0, 161) {
    let t = m * 8 / 160
    rp.push((xt(t), yv(ref(t))))
  }
  pl(rp, stroke: st(cgray, 2.0pt, dash: (5pt, 3pt)))
  // 输出 y（蓝）
  let yp2 = ()
  for m in range(0, 401) {
    let t = m * 8 / 400
    yp2.push((xt(t), yv(yvolt(t) + nz(t, 0.003))))
  }
  pl(yp2, stroke: st(cblue, 1.5pt))
  // 注释
  draw.content(P(590, 45), text(size: 11pt, fill: cgray)[负载阶跃])
  arr((650, 62), (708, 88), col: cgray, t: 0.8pt, scale: 0.4)
  draw.content(P(900, 45), text(size: 11pt, fill: cgray)[负载突卸])
  arr((965, 62), (1022, 92), col: cgray, t: 0.8pt, scale: 0.4)
  // 图例
  pl(((1000, 160), (1068, 160)), stroke: st(cgray, 2.0pt, dash: (5pt, 3pt)))
  draw.content(P(1080, 160), anchor: "west", text(size: 11pt, fill: ink)[参考 $r(t)$])
  ln((1000, 200), (1068, 200), stroke: st(cblue, 1.6pt))
  draw.content(P(1080, 200), anchor: "west", text(size: 11pt, fill: ink)[受控变量 $y(t)$])

  // ================= 下：占空比 =================
  let yb = 620
  let ypb = 36.0
  let yvb(v) = yb - ypb * (v - 20)
  ln((x0, 385), (x0, yb), stroke: st(caxis, 0.9pt))
  ln((x0, yb), (xt(8), yb), stroke: st(caxis, 0.9pt))
  for t in (0, 2, 4, 6) {
    ln((xt(t), yb), (xt(t), yb + 8), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), yb + 27), text(size: 11pt, fill: ink, str(t)))
  }
  for (v, lab) in ((28, "28"), (26, "26"), (24, "24"), (22, "22"), (20, "20")) {
    ln((x0, yvb(v)), (x0 - 8, yvb(v)), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 13, yvb(v) + 1), anchor: "east", text(size: 11pt, fill: ink, lab))
  }
  draw.content(P(48, 500), text(size: 11pt, fill: ink)[占空比（% PWM）], angle: 90deg)
  txt(600, 670, [时间（ms）], size: 11pt)
  let up = ()
  for m in range(0, 401) {
    let t = m * 8 / 400
    up.push((xt(t), yvb(upwm(t) + nz(t, 0.06))))
  }
  pl(up, stroke: st(cred, 1.5pt))
  draw.content(P(590, 400), text(size: 11pt, fill: cgray)[负载阶跃])
  arr((650, 415), (708, 442), col: cgray, t: 0.8pt, scale: 0.4)
  draw.content(P(900, 400), text(size: 11pt, fill: cgray)[负载突卸])
  arr((965, 418), (1022, 448), col: cgray, t: 0.8pt, scale: 0.4)
  ln((1000, 553), (1068, 553), stroke: st(cred, 1.6pt))
  draw.content(P(1080, 553), anchor: "west", text(size: 11pt, fill: ink)[控制器输出 $u(t)$])
})
