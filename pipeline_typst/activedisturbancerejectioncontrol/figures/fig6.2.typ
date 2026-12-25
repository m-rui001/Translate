// =====================================================================
// 图 6.2 —— 标准 ADRC 与增强扰动模型 ADRC 的闭环响应与观测器状态对比
// 原图：figures/fig6.2.png（1403×1101）
// 四面板：(左上) 参考与对象输出；(右上) 控制器输出；
//         (左下) 标准 ADRC 观测器状态；(右下) 增强扰动模型观测器状态。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1403
#let kit = kit(1403, 1101, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 1101 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cblk = rgb("#111111")
#let cgray = rgb("#8a8a8a")
#let cgreen = rgb("#7cc499")
#let cblue = rgb("#1f4e9c")
#let clblue = rgb("#a9cbe8")
#let cgdot = rgb("#2e8b3a")
#let corange = rgb("#e07b1a")
#let clorange = rgb("#f2a65a")

// 通用面板框架：x 0..4.2，x0 像素起点，ybase 为 v=0 的行，ypx 每单位像素，axisy 为横轴所在行
#let frame(x0, xp, ybase, ypx, axisy, yticks, title, ylab-fmt: it => str(it)) = {
  let xt(t) = x0 + xp * t
  ln((x0, axisy - (axisy - ybase) - 30), (x0, axisy), stroke: st(caxis, 0.9pt))
  ln((x0, axisy), (xt(4.2), axisy), stroke: st(caxis, 0.9pt))
  for t in (0, 1, 2, 3, 4) {
    ln((xt(t), axisy), (xt(t), axisy + 8), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), axisy + 24), text(size: 7.8pt, fill: ink, str(t)))
  }
  for lab in yticks {
    let yy = ybase - ypx * lab
    ln((x0, yy), (x0 - 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 13, yy + 1), anchor: "east", text(size: 7.8pt, fill: ink, ylab-fmt(lab)))
  }
  txt(x0 + 2.1 * xp, 28, title, size: 8.4pt)
  txt(x0 + 2.1 * xp, axisy + 82, [时间（s）], size: 8.4pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, 1101), fill: white, stroke: none)

  // ================= 左上：参考 and controlled variable =================
  let x0 = 65
  let xp = 150.0
  let ybase = 415
  let ypx = 287
  let xt(t) = x0 + xp * t
  let yv(v) = ybase - ypx * v
  frame(x0, xp, ybase, ypx, 415, (0, 0.5, 1), [参考量与受控变量])
  pl(((x0, yv(1)), (xt(4.2), yv(1))), stroke: st(cgray, 1.1pt, dash: (1pt, 1.6pt)))
  // 标准 ADRC（浅绿）：略有过冲并缓慢衰减振荡
  let gpts = ()
  for m in range(0, 121) {
    let t = m * 4.2 / 120
    let v = 1 - calc.exp(-calc.pow(t / 1.28, 1.65)) + 0.024 * calc.exp(-0.22 * t) * calc.sin(2 * calc.pi * (t - 1.35) / 0.36) + 0.03 * calc.exp(-calc.pow((t - 2.0) / 0.55, 2))
    gpts.push((xt(t), yv(v)))
  }
  pl(gpts, stroke: st(cgreen, 1.9pt))
  // 增强扰动模型（蓝）：平滑跟踪
  let bpts = ()
  for m in range(0, 121) {
    let t = m * 4.2 / 120
    let v = 1 - calc.exp(-calc.pow(t / 1.02, 1.7))
    bpts.push((xt(t), yv(v)))
  }
  pl(bpts, stroke: st(cblue, 1.9pt))
  // 图例
  pl(((200, 322), (255, 322)), stroke: st(cgray, 1.1pt, dash: (1pt, 1.6pt)))
  draw.content(P(268, 322), anchor: "west", text(size: 7.8pt, fill: ink)[参考 $r(t)$])
  ln((200, 360), (255, 360), stroke: st(cgreen, 1.9pt))
  draw.content(P(268, 360), anchor: "west", text(size: 7.8pt, fill: ink)[$y(t)$, “标准”ADRC])
  ln((200, 398), (255, 398), stroke: st(cblue, 1.9pt))
  draw.content(P(268, 398), anchor: "west", text(size: 7.8pt, fill: ink)[$y(t)$, 增强扰动模型])

  // ================= 右上：控制器输出 =================
  let x0r = 785
  let xtr(t) = x0r + xp * t
  let ybaseR = 330
  let ypxR = 17.0
  let yvR(v) = ybaseR - ypxR * v
  ln((x0r, 150), (x0r, 415), stroke: st(caxis, 0.9pt))
  ln((x0r, 415), (xtr(4.2), 415), stroke: st(caxis, 0.9pt))
  for t in (0, 1, 2, 3, 4) {
    ln((xtr(t), 415), (xtr(t), 423), stroke: st(caxis, 0.9pt))
    draw.content(P(xtr(t), 439), text(size: 7.8pt, fill: ink, str(t)))
  }
  for (k, lab) in ("10", "5", "0", "-5").enumerate() {
    let yy = yvR(10 - 5 * k)
    ln((x0r, yy), (x0r - 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x0r - 13, yy + 1), anchor: "east", text(size: 7.8pt, fill: ink, lab))
  }
  txt(x0r + 2.1 * xp, 28, [控制器输出], size: 8.4pt)
  txt(x0r + 2.1 * xp, 497, [时间（s）], size: 8.4pt)
  // 绿色曲线（标准 ADRC，略滞后、幅度略大）
  let ug = ()
  for m in range(0, 181) {
    let t = m * 4.2 / 180
    let v = 1.6 + 4.55 * calc.exp(-0.03 * t) * calc.sin(2 * calc.pi * (t - 0.145) / 0.385)
    ug.push((xtr(t), yvR(v)))
  }
  pl(ug, stroke: st(cgreen, 1.9pt))
  // 蓝色曲线（增强扰动模型）
  let ub = ()
  for m in range(0, 181) {
    let t = m * 4.2 / 180
    let v = 1.5 + 4.7 * calc.exp(-0.02 * t) * calc.sin(2 * calc.pi * (t - 0.115) / 0.36)
    ub.push((xtr(t), yvR(v)))
  }
  pl(ub, stroke: st(cblue, 1.9pt))
  // 图例
  ln((820, 102), (875, 102), stroke: st(cgreen, 1.9pt))
  draw.content(P(888, 102), anchor: "west", text(size: 7.8pt, fill: ink)[$u(t)$, “标准”ADRC])
  ln((820, 139), (875, 139), stroke: st(cblue, 1.9pt))
  draw.content(P(888, 139), anchor: "west", text(size: 7.8pt, fill: ink)[$u(t)$, 使用增强扰动模型])

  // ================= 左下：标准 ADRC 观测器状态 =================
  let x0b = 68
  let xtb(t) = x0b + xp * t
  let ybaseB = 795
  let ypxB = 40.0
  let yvB(v) = ybaseB - ypxB * v
  ln((x0b, 605), (x0b, 985), stroke: st(caxis, 0.9pt))
  ln((x0b, 985), (xtb(4.2), 985), stroke: st(caxis, 0.9pt))
  for t in (0, 1, 2, 3, 4) {
    ln((xtb(t), 985), (xtb(t), 993), stroke: st(caxis, 0.9pt))
    draw.content(P(xtb(t), 1008), text(size: 7.8pt, fill: ink, str(t)))
  }
  for lab in (4, 2, 0, -2, -4) {
    let yy = yvB(lab)
    ln((x0b, yy), (x0b - 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x0b - 13, yy + 1), anchor: "east", text(size: 7.8pt, fill: ink, str(lab)))
  }
  txt(x0b + 2.1 * xp, 568, [观测器状态，“标准”ADRC], size: 8.4pt)
  txt(x0b + 2.1 * xp, 1064, [时间（s）], size: 8.4pt)
  let x1s = ()
  let x2s = ()
  let x3s = ()
  for m in range(0, 141) {
    let t = m * 4.2 / 140
    let v1 = 1 - calc.exp(-t / 1.1)
    let v2 = 1 - calc.exp(-t / 0.32) + 0.16 * calc.exp(-1.2 * t) * calc.sin(2 * calc.pi * t / 0.75 + 0.4) - 0.04 * calc.sin(2 * calc.pi * t / 0.78)
    let v3 = -1.5 * (1 - calc.exp(-t / 0.3)) + 3.35 * calc.exp(-0.05 * t) * calc.sin(2 * calc.pi * t / 0.63)
    x1s.push((xtb(t), yvB(v1)))
    x2s.push((xtb(t), yvB(v2)))
    x3s.push((xtb(t), yvB(v3)))
  }
  pl(x1s, stroke: st(cblue, 1.9pt))
  pl(x2s, stroke: st(clblue, 1.9pt))
  pl(x3s, stroke: st(cgdot, 1.9pt, dash: (1.8pt, 1.4pt)))
  // 图例
  ln((255, 612), (310, 612), stroke: st(cblue, 1.9pt))
  draw.content(P(322, 612), anchor: "west", text(size: 8.6pt, fill: ink)[$hat(x)_1 (t)$])
  ln((425, 612), (480, 612), stroke: st(clblue, 1.9pt))
  draw.content(P(492, 612), anchor: "west", text(size: 8.6pt, fill: ink)[$hat(x)_2 (t)$])
  ln((595, 612), (650, 612), stroke: st(cgdot, 1.9pt, dash: (1.8pt, 1.4pt)))
  draw.content(P(662, 612), anchor: "west", text(size: 8.6pt, fill: ink)[$hat(x)_3 (t) = hat(f)$])

  // ================= 右下：增强扰动模型观测器状态 =================
  let x0br = 780
  let xtb2(t) = x0br + xp * t
  ln((x0br, 605), (x0br, 985), stroke: st(caxis, 0.9pt))
  ln((x0br, 985), (xtb2(4.2), 985), stroke: st(caxis, 0.9pt))
  for t in (0, 1, 2, 3, 4) {
    ln((xtb2(t), 985), (xtb2(t), 993), stroke: st(caxis, 0.9pt))
    draw.content(P(xtb2(t), 1008), text(size: 7.8pt, fill: ink, str(t)))
  }
  for lab in (4, 2, 0, -2, -4) {
    let yy = yvB(lab)
    ln((x0br, yy), (x0br - 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x0br - 13, yy + 1), anchor: "east", text(size: 7.8pt, fill: ink, str(lab)))
  }
  txt(x0br + 2.1 * xp, 568, [带增强扰动模型的观测器状态], size: 8.4pt)
  txt(x0br + 2.1 * xp, 1064, [时间（s）], size: 8.4pt)
  let x1e = ()
  let x2e = ()
  let x3e = ()
  let xd1 = ()
  let xd2 = ()
  for m in range(0, 141) {
    let t = m * 4.2 / 140
    let v1 = 1.02 - 1.0 * calc.exp(-t / 0.9)
    let v2 = 1.05 - calc.exp(-t / 0.35) * (1.0 + 0.3 * calc.sin(2 * calc.pi * t / 0.7))
    let v3 = -1.5 * (1 - calc.exp(-t / 1.1)) - 0.45 * calc.exp(-calc.pow((t - 0.75) / 0.35, 2)) + 0.3 * calc.exp(-calc.pow((t - 0.2) / 0.08, 2))
    let d1 = 4.1 * calc.sin(2 * calc.pi * t / 0.63) * calc.exp(-0.015 * t)
    let d2 = -0.55 * calc.sin(2 * calc.pi * t / 0.63 + 0.2) * calc.exp(-0.25 * t)
    x1e.push((xtb2(t), yvB(v1)))
    x2e.push((xtb2(t), yvB(v2)))
    x3e.push((xtb2(t), yvB(v3)))
    xd1.push((xtb2(t), yvB(d1)))
    xd2.push((xtb2(t), yvB(d2)))
  }
  pl(x1e, stroke: st(cblue, 1.9pt))
  pl(x2e, stroke: st(clblue, 1.9pt))
  pl(x3e, stroke: st(cgdot, 1.9pt, dash: (1.8pt, 1.4pt)))
  pl(xd2, stroke: st(clorange, 1.6pt, dash: (4pt, 2.4pt)))
  pl(xd1, stroke: st(corange, 1.9pt, dash: (4pt, 2.4pt)))
  // 图例（两行）
  ln((845, 604), (900, 604), stroke: st(cblue, 1.9pt))
  draw.content(P(912, 604), anchor: "west", text(size: 8.2pt, fill: ink)[$hat(x)_1 (t)$])
  ln((1000, 604), (1055, 604), stroke: st(clblue, 1.9pt))
  draw.content(P(1067, 604), anchor: "west", text(size: 8.2pt, fill: ink)[$hat(x)_2 (t)$])
  ln((1160, 604), (1215, 604), stroke: st(cgdot, 1.9pt, dash: (1.8pt, 1.4pt)))
  draw.content(P(1227, 604), anchor: "west", text(size: 8.2pt, fill: ink)[$hat(x)_3 (t) = hat(f)$])
  ln((845, 642), (900, 642), stroke: st(corange, 1.9pt, dash: (4pt, 2.4pt)))
  draw.content(P(912, 642), anchor: "west", text(size: 8.2pt, fill: ink)[$hat(x)_("d1") (t) = hat(d)$])
  ln((1065, 642), (1120, 642), stroke: st(clorange, 1.6pt, dash: (4pt, 2.4pt)))
  draw.content(P(1132, 642), anchor: "west", text(size: 8.2pt, fill: ink)[$hat(x)_("d2") (t)$])
})
