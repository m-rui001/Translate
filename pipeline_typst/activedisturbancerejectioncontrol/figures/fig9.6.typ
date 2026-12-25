// =====================================================================
// 图 9.6 —— 控制器启用与参数在线变化时的闭环响应
// 原图：figures/fig9.6.png（1309×693）
// 上：参考 r(t)（灰色点线）与对象输出 y(t)（蓝）；
// 下：控制器输出 u(t)（红，含测量噪声）。
// 灰色竖虚线依次为：Controller enabled (t=1)、k_ESO reduced to 50% (t=10)、
// ω_CL increased by 50% (t=12)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1309
#let kit = kit(1309, 693, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 693 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cgray = rgb("#9a9a9a")
#let cblue = rgb("#1f5fa8")
#let cred = rgb("#d42626")

#context canvas({
  draw.rect(P(0, 0), P(W, 693), fill: white, stroke: none)

  let x0 = 65
  let xp = 59.3
  let xt(t) = x0 + xp * t
  let tmax = 21.0

  // ================= 上：y(t) =================
  let y0 = 258
  let yp = 110.0
  let yv(v) = y0 - yp * v
  ln((x0, 25), (x0, y0), stroke: st(caxis, 0.9pt))
  ln((x0, y0), (xt(tmax), y0), stroke: st(caxis, 0.9pt))
  for t in (0, 5, 10, 15, 20) {
    ln((xt(t), y0), (xt(t), y0 + 8), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), y0 + 25), text(size: 10pt, fill: ink, str(t)))
  }
  for (k, lab) in ("2", "1.5", "1", "0.5", "0").enumerate() {
    let yy = yv(2 - 0.5 * k)
    ln((x0, yy), (x0 - 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 13, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(658, 300, [时间（s）], size: 10pt)
  // 竖虚线
  for t in (1, 10, 12) {
    pl(((xt(t), yv(0)), (xt(t), yv(2.25))), stroke: st(cgray, 1.5pt, dash: (4pt, 3pt)))
  }
  // 参考 r(t)（灰色点线）
  pl(((x0, yv(1)), (xt(2), yv(1)), (xt(2), yv(2)), (xt(14), yv(2)), (xt(14), yv(1)), (xt(tmax), yv(1))), stroke: st(cgray, 2.0pt, dash: (1.4pt, 1.6pt)))
  // 对象输出 y(t)
  let ypts = ()
  for m in range(0, 241) {
    let t = m * tmax / 240
    let up = if t > 2 { 1 - calc.exp(-calc.pow((t - 2) / 2.2, 1.8)) } else { 0 }
    let dn = if t > 14 { 1 - calc.exp(-calc.pow((t - 14) / 1.9, 1.7)) } else { 0 }
    ypts.push((xt(t), yv(1 + up - dn)))
  }
  pl(ypts, stroke: st(cblue, 2.0pt))
  // 注释与箭头
  draw.content(P(300, 210), text(size: 10pt, fill: cgray)[控制器启用])
  arr((200, 190), (128, 162), col: cgray, t: 0.8pt, scale: 0.36)
  draw.content(P(455, 98), text(size: 10pt, fill: cgray)[$k_("ESO")$ 降低至 50%])
  arr((560, 70), (640, 60), col: cgray, t: 0.8pt, scale: 0.36)
  draw.content(P(508, 152), text(size: 10pt, fill: cgray)[$ω_("CL")$ 提高 50%])
  arr((602, 136), (668, 120), col: cgray, t: 0.8pt, scale: 0.36)
  // 图例
  pl(((920, 190), (976, 190)), stroke: st(cgray, 2.0pt, dash: (1.4pt, 1.6pt)))
  draw.content(P(986, 190), anchor: "west", text(size: 10pt, fill: ink)[参考 $r(t)$])
  ln((920, 228), (976, 228), stroke: st(cblue, 2.0pt))
  draw.content(P(986, 228), anchor: "west", text(size: 10pt, fill: ink)[受控变量 $y(t)$])

  // ================= 下：u(t) =================
  let yb = 490
  let ypb = 60.0
  let yvb(v) = yb - ypb * v
  ln((x0, 355), (x0, 590), stroke: st(caxis, 0.9pt))
  ln((x0, 590), (xt(tmax), 590), stroke: st(caxis, 0.9pt))
  for t in (0, 5, 10, 15, 20) {
    ln((xt(t), 590), (xt(t), 598), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), 615), text(size: 10pt, fill: ink, str(t)))
  }
  for (k, lab) in ("2", "1", "0", "-1").enumerate() {
    let yy = yvb(2 - k)
    ln((x0, yy), (x0 - 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 13, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(658, 640, [时间（s）], size: 10pt)
  for t in (1, 10, 12) {
    pl(((xt(t), 352), (xt(t), 590)), stroke: st(cgray, 1.5pt, dash: (4pt, 3pt)))
  }
  let upts = ()
  for m in range(0, 341) {
    let t = m * tmax / 340
    let noise = 0.045 * calc.sin(41 * t) + 0.035 * calc.sin(67 * t + 0.8) + 0.02 * calc.sin(89 * t)
    let v = if t < 1 {
      1.0
    } else if t < 2 {
      1.0 + noise * 0.6
    } else if t < 14 {
      2.0 + (if t < 2.3 { 0.85 * calc.exp(-(t - 2) / 0.07) } else { 0 }) + noise
    } else {
      0.65 + 0.35 * (1 - calc.exp(-(t - 14) / 3.2)) - 2.15 * calc.exp(-(t - 14) / 0.12) * (if t < 14.6 { 1 } else { 0 }) + noise
    }
    upts.push((xt(t), yvb(v)))
  }
  pl(upts, stroke: st(cred, 2.0pt))
  // 注释与箭头
  draw.content(P(295, 448), text(size: 10pt, fill: cgray)[控制器启用])
  arr((200, 470), (128, 492), col: cgray, t: 0.8pt, scale: 0.36)
  draw.content(P(438, 440), text(size: 10pt, fill: cgray)[$k_("ESO")$ 降低至 50%])
  arr((560, 432), (640, 422), col: cgray, t: 0.8pt, scale: 0.36)
  draw.content(P(508, 495), text(size: 10pt, fill: cgray)[$ω_("CL")$ 提高 50%])
  arr((602, 485), (668, 468), col: cgray, t: 0.8pt, scale: 0.36)
  // 图例
  ln((950, 560), (1020, 560), stroke: st(cred, 2.0pt))
  draw.content(P(1030, 560), anchor: "west", text(size: 10pt, fill: ink)[控制器输出 $u(t)$])
})
