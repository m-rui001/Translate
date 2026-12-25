// =====================================================================
// 图 11.11 —— 降压变换器 ADRC 闭环（对比参数）：负载阶跃与卸载响应
// 原图：figures/fig11.11.png（1341×688）
// 上：输出电压 y(t)（蓝）与参考 r(t)（灰虚线）；
// 下：占空比 u(t)（红，% PWM）；t=4ms 负载阶跃，t=6ms 卸载。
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

#let nz(t, a) = a * (0.5 * calc.sin(59 * t) + 0.3 * calc.sin(103 * t + 0.7) + 0.2 * calc.sin(149 * t + 1.3))

#let ref(t) = {
  if t < 2 { 2.0 } else if t < 3.4 { 2.2 } else if t < 4 { 2.0 } else if t < 5.15 { 2.2 } else if t < 6 { 2.0 } else { 2.2 }
}

#let yvolt(t) = {
  let v = 2.0
  if t > 2 { v = 2.0 + 0.2 * (1 - calc.exp(-(t - 2) / 0.19)) }
  if t > 4 { v = v - 0.10 * calc.exp(-(t - 4) / 0.09) * calc.cos((t - 4) / 0.08) }
  if t > 6 { v = v + 0.11 * calc.exp(-(t - 6) / 0.16) * calc.cos((t - 6) / 0.09) }
  v
}

#let upwm(t) = {
  let v = 23.4
  if t > 2 { v = 23.4 + 2.3 * (1 - calc.exp(-(t - 2) / 0.28)) - 0.1 * calc.exp(-(t - 2) / 0.05) }
  if t > 4 { v = v + 1.0 * (1 - calc.exp(-(t - 4) / 0.4)) + 2.0 * calc.exp(-(t - 4) / 0.05) + 0.35 * calc.exp(-(t - 4) / 0.12) }
  if t > 6 { v = v - 0.85 * (1 - calc.exp(-(t - 6) / 0.45)) - 1.6 * calc.exp(-(t - 6) / 0.05) }
  v
}

#context canvas({
  draw.rect(P(0, 0), P(W, 688), fill: white, stroke: none)

  // ================= 上：输出电压 =================
  let x0 = 120
  let xp = 150.0
  let xt(t) = x0 + xp * t
  let y20 = 205
  let yp = 420.0
  let yv(v) = y20 - yp * (v - 2.0)
  let ybot = 260
  ln((x0, 20), (x0, ybot), stroke: st(caxis, 0.9pt))
  ln((x0, ybot), (xt(8), ybot), stroke: st(caxis, 0.9pt))
  for t in (0, 2, 4, 6) {
    ln((xt(t), ybot), (xt(t), ybot + 8), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), ybot + 27), text(size: 11pt, fill: ink, str(t)))
  }
  for (v, lab) in ((2.4, "2.4"), (2.2, "2.2"), (2.0, "2")) {
    ln((x0, yv(v)), (x0 - 8, yv(v)), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 13, yv(v) + 1), anchor: "east", text(size: 11pt, fill: ink, lab))
  }
  draw.content(P(48, 145), text(size: 11pt, fill: ink)[输出电压（V）], angle: 90deg)
  txt(600, 315, [时间（ms）], size: 11pt)
  let rp = ()
  for m in range(0, 161) {
    let t = m * 8 / 160
    rp.push((xt(t), yv(ref(t))))
  }
  pl(rp, stroke: st(cgray, 2.0pt, dash: (5pt, 3pt)))
  let yp2 = ()
  for m in range(0, 401) {
    let t = m * 8 / 400
    yp2.push((xt(t), yv(yvolt(t) + nz(t, 0.003))))
  }
  pl(yp2, stroke: st(cblue, 1.5pt))
  draw.content(P(590, 42), text(size: 11pt, fill: cgray)[负载阶跃])
  arr((650, 58), (708, 85), col: cgray, t: 0.8pt, scale: 0.4)
  draw.content(P(900, 42), text(size: 11pt, fill: cgray)[负载突卸])
  arr((965, 58), (1022, 90), col: cgray, t: 0.8pt, scale: 0.4)
  pl(((1000, 155), (1068, 155)), stroke: st(cgray, 2.0pt, dash: (5pt, 3pt)))
  draw.content(P(1080, 155), anchor: "west", text(size: 11pt, fill: ink)[参考 $r(t)$])
  ln((1000, 195), (1068, 195), stroke: st(cblue, 1.6pt))
  draw.content(P(1080, 195), anchor: "west", text(size: 11pt, fill: ink)[受控变量 $y(t)$])

  // ================= 下：占空比 =================
  let yb = 620
  let ypb = 30.0
  let yvb(v) = yb - ypb * (v - 21)
  ln((x0, 380), (x0, yb), stroke: st(caxis, 0.9pt))
  ln((x0, yb), (xt(8), yb), stroke: st(caxis, 0.9pt))
  for t in (0, 2, 4, 6) {
    ln((xt(t), yb), (xt(t), yb + 8), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), yb + 27), text(size: 11pt, fill: ink, str(t)))
  }
  for (v, lab) in ((29, "29"), (27, "27"), (25, "25"), (23, "23"), (21, "21")) {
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
  draw.content(P(590, 398), text(size: 11pt, fill: cgray)[负载阶跃])
  arr((650, 413), (708, 440), col: cgray, t: 0.8pt, scale: 0.4)
  draw.content(P(900, 398), text(size: 11pt, fill: cgray)[负载突卸])
  arr((965, 416), (1022, 446), col: cgray, t: 0.8pt, scale: 0.4)
  ln((1000, 553), (1068, 553), stroke: st(cred, 1.6pt))
  draw.content(P(1080, 553), anchor: "west", text(size: 11pt, fill: ink)[控制器输出 $u(t)$])
})
