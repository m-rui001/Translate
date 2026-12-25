// =====================================================================
// 图 6.1 —— 标准 ADRC 与采用增强对象模型 ADRC 的阶跃响应对比
// 原图：figures/fig6.1.png（1404×1273）
// 顶部：对象状态空间模型 (A, b, c^T) 的公式；
// 四个面板：左上 y(t) 标准 ADRC（绿）、右上 y(t) 增强对象模型（蓝）、
//          左下 u(t) 标准 ADRC（绿）、右下 u(t) 增强对象模型（蓝）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1404
#let kit = kit(1404, 1273, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 1273 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cgray = rgb("#9a9a9a")
#let greens = (rgb("#1b5e20"), rgb("#2e7d32"), rgb("#388e3c"), rgb("#43a047"), rgb("#58b368"), rgb("#74c686"), rgb("#95d5a3"), rgb("#b7e2bf"))
#let blues = (rgb("#173f7a"), rgb("#245aa0"), rgb("#3377bd"), rgb("#4a92d0"), rgb("#6aa9dd"), rgb("#8ec2e8"))

#let title-y = 348
// 面板需绘制的坐标轴骨架
#let axpanel(x0, xp, y0, yp, yticks, title, ytitle) = {
  let xt(t) = x0 + xp * t
  let yv(v) = y0 - yp * v
  ln((x0, y0 - yticks.at(0) * yp - 22), (x0, y0), stroke: st(caxis, 0.9pt))
  ln((x0, y0), (x0 + 3.5 * xp, y0), stroke: st(caxis, 0.9pt))
  for t in (0, 1, 2, 3) {
    ln((xt(t), y0), (xt(t), y0 + 8), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), y0 + 24), text(size: 7.8pt, fill: ink, str(t)))
  }
  for (k, lab) in yticks.enumerate() {
    let yy = y0 - lab * yp
    ln((x0, yy), (x0 - 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 13, yy + 1), anchor: "east", text(size: 7.8pt, fill: ink, str(lab)))
  }
  txt(x0 + 1.75 * xp, title-y, title, size: 8.4pt)
  txt(x0 + 1.75 * xp, y0 + 82, [时间（s）], size: 8.4pt)
}
#context canvas({
  draw.rect(P(0, 0), P(W, 1273), fill: white, stroke: none)

  // ================= 顶部公式 =================
  draw.content(
    P(702, 72),
    text(size: 11pt, fill: ink)[$bold(A) = mat(delim: "(", bold(0)^((N-1) times 1), bold(I)^((N-1) times (N-1)); -a_0, -a_1 dots.h -a_(N-1)), quad bold(b) = mat(delim: "(", bold(0)^((N-1) times 1); b_0), quad bold(c)^"T" = mat(delim: "(", 1, bold(0)^(1 times (N-1))) "."$],
  )

  // ================= 左上：y(t)，标准 ADRC =================
  let x0 = 65
  let xp = 175.0
  let y0 = 772
  let yp = 324
  let xt(t) = x0 + xp * t
  let yv(v) = y0 - yp * v
  axpanel(x0, xp, y0, yp, (0, 0.5, 1), [$y(t)$, “标准”ADRC], true)
  // 参考 1 的灰色点线
  pl(((x0, yv(1)), (xt(3.5), yv(1))), stroke: st(cgray, 1.1pt, dash: (1pt, 1.7pt)))
  for j in range(8) {
    let u0 = j / 7
    let tau = 1.28 + 0.3 * u0
    let pts = ()
    for m in range(0, 81) {
      let t = m * 3.5 / 80
      let v = 1 - calc.exp(-calc.pow(t / tau, 1.75))
      // 标准 ADRC 存在轻微超调与缓慢衰减
      v = v + 0.02 + 0.03 * (1 - u0) * calc.exp(-calc.pow((t - 2.2) / 0.55, 2))
      pts.push((xt(t), yv(v)))
    }
    pl(pts, stroke: st(greens.at(7 - j), 1.7pt))
  }

  // ================= 右上：y(t)，增强对象模型 =================
  let x0b = 790
  let xtb(t) = x0b + xp * t
  axpanel(x0b, xp, y0, yp, (0, 0.5, 1), [$y(t)$, 使用增强对象模型], true)
  pl(((x0b, yv(1)), (xtb(3.5), yv(1))), stroke: st(cgray, 1.1pt, dash: (1pt, 1.7pt)))
  for j in range(6) {
    let u0 = j / 5
    let tau = 1.12 + 0.1 * u0
    let pts = ()
    for m in range(0, 81) {
      let t = m * 3.5 / 80
      let v = 1 - calc.exp(-calc.pow(t / tau, 1.65))
      pts.push((xtb(t), yv(v)))
    }
    pl(pts, stroke: st(blues.at(j), 1.7pt))
  }

  // ================= 左下：u(t)，标准 ADRC =================
  let y0b = 1245
  let ypb = 25.0
  let yvb(v) = y0b - ypb * v
  axpanel(x0, xp, y0b, ypb, (0, 5, 10, 15), [$u(t)$, “标准”ADRC], false)
  for j in range(6) {
    let u0 = j / 5
    let A = 4.6 + 5.7 * u0
    let tp = 0.36 + 0.16 * u0
    let pts = ()
    for m in range(0, 81) {
      let t = m * 3.5 / 80
      let bump = calc.pow(t / tp, 2.2) * calc.exp(2.2 * (1 - t / tp))
      let v = 0.9 + A * bump + 7.5 * calc.exp(-calc.pow(t / 0.14, 1.4)) - 3.2 * calc.exp(-t / 0.45)
      pts.push((xt(t), yvb(v)))
    }
    pl(pts, stroke: st(greens.at(7 - j), 1.7pt))
  }

  // ================= 右下：u(t)，增强对象模型 =================
  let xtb2(t) = x0b + xp * t
  axpanel(x0b, xp, y0b, ypb, (0, 5, 10, 15), [$u(t)$, 使用增强对象模型], false)
  for j in range(6) {
    let u0 = j / 5
    let U0 = 9.2 + 0.2 * j
    let tau = 0.42 + 0.05 * j
    let A = 3.6 * u0 + 0.2
    let tp = 0.28
    let pts = ()
    for m in range(0, 81) {
      let t = m * 3.5 / 80
      let bump = A * calc.pow(t / tp, 1.8) * calc.exp(1.8 * (1 - t / tp))
      let v = 0.9 + (U0 - 0.9) * calc.exp(-t / tau) + bump
      pts.push((xtb2(t), yvb(v)))
    }
    pl(pts, stroke: st(blues.at(j), 1.7pt))
  }
})
