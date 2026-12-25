// =====================================================================
// 图 5.16 —— 额外极点（时间常数 T_P）对 G_yr 与 G_ur 阶跃响应的影响
// 原图：figures/fig5.16.png（1385×1096，含上方公式与英文说明段落，均为原图内容）
// 上半部分：对象模型公式与正文说明；下半部分：两个阶跃响应面板。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1385
#let kit = kit(1385, 1096, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 1096 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cblk = rgb("#111111")
#let cgray = rgb("#8a8a8a")
#let reds = (rgb("#670720"), rgb("#8a0d25"), rgb("#a51b2d"), rgb("#bd3438"), rgb("#d15646"), rgb("#e47f62"), rgb("#f0a98a"))
#let linkblue = rgb("#1a4fa0")

#context canvas({
  draw.rect(P(0, 0), P(W, 1096), fill: white, stroke: none)

  // ================= 上方公式 =================
  draw.content(
    P(695, 74),
    text(size: 10.5pt, fill: ink)[$P(s) = frac(1, s^2 + 2 s + 1) dot frac(1, T_("P") s + 1).$],
  )

  // ================= 英文说明段落 =================
  let lines = (
    [As $T_("P")$ is assumed to be unknown when designing the controller, the plant is only],
    [modeled with $N = 2$ and $b_0 = 1$. Figure 5.16 shows several examples with values],
    [of $T_("P")$ ranging up to $T_("P") = 1 "s"$—quite a large range of values considered, as the],
    [在后一种情况下，对象将有三个相同极点，但被当作二阶],
    [阶对象。可以证明该控制回路对附加的],
    [次要动态，支持 ADRC 的初始主张：粗略模型],
    [主导动态确实是该过程的一个合理起点],
    [设计控制器。],
  )
  for (i, l) in lines.enumerate() {
    draw.content(P(115, 182 + i * 47.5), anchor: "west", text(size: 9.0pt, fill: ink, l))
  }

  // ================= 左面板：G_yr =================
  let xl = 65
  let yl0 = 955
  let xpl = 56.3
  let ypl = 260
  let xt(t) = xl + xpl * t
  let yv(v) = yl0 - ypl * v
  ln((xl, 685), (xl, yl0), stroke: st(caxis, 0.9pt))
  ln((xl, yl0), (xl + 10 * xpl, yl0), stroke: st(caxis, 0.9pt))
  for t in (0, 2, 4, 6, 8, 10) {
    ln((xt(t), yl0), (xt(t), yl0 + 9), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), yl0 + 25), text(size: 7.8pt, fill: ink, str(t)))
  }
  for (k, lab) in ("1", "0.5", "0").enumerate() {
    let yy = yv(1 - 0.5 * k)
    ln((xl, yy), (xl - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(xl - 14, yy + 1), anchor: "east", text(size: 7.8pt, fill: ink, lab))
  }
  txt(352, 612, [阶跃响应： $G_("yr")$, 附加极点], size: 8.4pt)
  txt(352, 1030, [时间（s）], size: 8.4pt)
  // 红色系：T_P 由小到大（浅 → 深），上升逐渐变快
  for j in range(7) {
    let u0 = j / 6
    let tau = 1.95 - 0.8 * u0
    let pts = ()
    for m in range(0, 61) {
      let t = m * 10 / 60
      let v = 1 - calc.exp(-calc.pow(t / tau, 1.5))
      pts.push((xt(t), yv(v)))
    }
    pl(pts, stroke: st(reds.at(6 - j), 1.6pt))
  }
  // 黑色：无额外极点的标称情形
  let bpts = ()
  for m in range(0, 61) {
    let t = m * 10 / 60
    let v = 1 - calc.exp(-calc.pow(t / 1.45, 1.5))
    bpts.push((xt(t), yv(v)))
  }
  pl(bpts, stroke: st(cblk, 2.1pt))
  draw.content(P(305, 922), text(size: 8.2pt, fill: cgray)[$T_("P") ↑$])
  draw.catmull(P(255, 858), P(285, 892), P(302, 912), P(310, 920), stroke: st(cgray, 0.9pt), mark: (end: "stealth", scale: 0.38, fill: cgray))

  // ================= 右面板：G_ur =================
  let xr = 785
  let yr0 = 1005
  let xpr = 57.0
  let ypr = 140
  let xtr(t) = xr + xpr * t
  let yvr(v) = yr0 - ypr * v
  ln((xr, 700), (xr, yr0), stroke: st(caxis, 0.9pt))
  ln((xr, yr0), (xr + 10 * xpr, yr0), stroke: st(caxis, 0.9pt))
  for t in (0, 2, 4, 6, 8, 10) {
    ln((xtr(t), yr0), (xtr(t), yr0 + 9), stroke: st(caxis, 0.9pt))
    draw.content(P(xtr(t), yr0 + 25), text(size: 7.8pt, fill: ink, str(t)))
  }
  for (k, lab) in ("1.5", "1").enumerate() {
    let yy = yvr(1.5 - 0.5 * k)
    ln((xr, yy), (xr - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(xr - 14, yy + 1), anchor: "east", text(size: 7.8pt, fill: ink, lab))
  }
  txt(1070, 612, [阶跃响应： $G_("ur")$, 附加极点], size: 8.4pt)
  txt(1070, 1030, [时间（s）], size: 8.4pt)
  // 黑色：快速下冲后平缓回到 1
  let bupts = ()
  for m in range(0, 81) {
    let t = m * 10 / 80
    let v = 1 + 0.5 * calc.exp(-5 * t) - 0.72 * calc.pow(t / 0.45, 1.5) * calc.exp(1.5 * (1 - t / 0.45))
    bupts.push((xtr(t), yvr(v)))
  }
  pl(bupts, stroke: st(cblk, 2.1pt))
  // 红色系：T_P 越大，初始峰越高、振荡越慢
  for j in range(7) {
    let u0 = j / 6
    let A = 0.16 + 0.36 * u0
    let om = 6.5 - 3.6 * u0
    let sig = 1.0 - 0.72 * u0
    let dip = 0.12 + 0.16 * u0
    let pts = ()
    for m in range(0, 121) {
      let t = m * 10 / 120
      let v = 1 + 0.5 * calc.exp(-5 * t) + A * calc.exp(-sig * t) * (1 - calc.cos(om * t))
      // 欠冲修正：让每个周期谷值略低于 1
      v = v - dip * calc.exp(-calc.pow((t - calc.pi / om) / (0.35 + 0.25 * u0), 2))
      pts.push((xtr(t), yvr(v)))
    }
    pl(pts, stroke: st(reds.at(6 - j), 1.6pt))
  }
  draw.content(P(1095, 792), text(size: 8.2pt, fill: cgray)[$T_("P") ↑$])
  draw.catmull(P(1030, 858), P(1062, 825), P(1085, 802), P(1092, 796), stroke: st(cgray, 0.9pt), mark: (end: "stealth", scale: 0.38, fill: cgray))
})
