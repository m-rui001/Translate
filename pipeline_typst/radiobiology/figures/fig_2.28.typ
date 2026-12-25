// =====================================================================
// 图 2.28 —— 低剂量超敏/增强放射抗性（HRS）存活曲线与线性二次（LQ）模型
// 原图：fig_2.28.png（617×487 px）
// 纯 CeTZ：Linear Survival 0–1、Dose 0–3 Gy；蓝色实线（HRS）与虚线（LQ）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 617
#let H = 487
#let wcm = 11
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 11pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let blue = rgb("#2f3f9e")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 88
  let x1 = 590
  let y0 = 425
  let y1 = 25
  let px(d) = x0 + d / 3 * (x1 - x0)
  let py(s) = y0 - s * (y0 - y1)

  // 外框（四边）
  draw.rect(P(x0, y1), P(x1, y0), fill: none, stroke: (paint: rgb("#555555"), thickness: 1.3pt))
  // 刻度
  for d in range(0, 4) {
    draw.line(P(px(d), y0), P(px(d), y0 + 7), stroke: 1pt)
    T(px(d), y0 + 24, str(d), size: 12pt)
  }
  for (v, lab) in ((0, "0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1, "1")) {
    draw.line(P(x0, py(v)), P(x0 - 7, py(v)), stroke: 1pt)
    T(x0 - 26, py(v), lab, size: 12pt)
  }
  T((x0 + x1) / 2, 480, [剂量 (Gy)], size: 14pt)
  draw.content(P(30, 225), text(size: 14pt, rotate(-90deg, reflow: true)[存活分数]), anchor: "center")

  // 曲线 1：HRS 实线（0→1，先快降，0.5 处约 0.84 回升至 0.86，1.0 后与 LQ 合并下降）
  // 用分段采样
  let hrs = ()
  // 0..0.5 快速下降
  for i in range(0, 21) {
    let d = i / 20 * 0.5
    // 0.5 处 min ~0.84
    let s = 1.0 - 0.16 * calc.sin((d / 0.5) * calc.pi / 2)
    hrs.push((d, s))
  }
  // 0.5..1.1 缓慢回升
  for i in range(1, 25) {
    let d = 0.5 + i / 24 * 0.6
    let s = 0.84 + 0.025 * calc.sin((d - 0.5) / 0.6 * calc.pi)
    hrs.push((d, s))
  }
  // 1.1..2.55 LQ 下降
  for i in range(1, 61) {
    let d = 1.1 + i / 60 * 1.45
    // 拟合经过 (1.1,0.86),(2.5,0.33)
    let s = 0.86 * calc.exp(-0.35 * (d - 1.1) - 0.115 * (calc.pow(d, 2) - calc.pow(1.1, 2)))
    hrs.push((d, s))
  }
  for i in range(hrs.len() - 1) {
    let a = hrs.at(i)
    let b = hrs.at(i + 1)
    draw.line(P(px(a.at(0)), py(a.at(1))), P(px(b.at(0)), py(b.at(1))), stroke: (paint: blue, thickness: 2.8pt))
  }
  // LQ 虚线（从 0,1 到 ~1.15,0.85）
  let lq = ()
  for i in range(0, 61) {
    let d = i / 60 * 1.15
    let s = calc.exp(-0.35 * d - 0.115 * d * d)
    lq.push((d, s))
  }
  for i in range(lq.len() - 1) {
    let a = lq.at(i)
    let b = lq.at(i + 1)
    draw.line(P(px(a.at(0)), py(a.at(1))), P(px(b.at(0)), py(b.at(1))), stroke: (paint: blue, thickness: 2.6pt, dash: "dashed"))
  }

  // 标签
  T(px(1.0), py(0.96), [LQ], size: 14pt)
  T(px(0.55), py(0.73), [HRS], size: 14pt)
})
