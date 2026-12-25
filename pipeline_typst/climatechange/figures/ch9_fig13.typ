// =====================================================================
// 图 9-13 —— 内部气候响应：亚洲季风（Fe/K 代用指标，0–2000 kyr）
// 原图：figures/ch9_fig13.png（1200×435）
// 左：大北半球冰盖（0–1200 kyr）；右：小北半球冰盖（1200–2000 kyr）。
// 黑色实线/点线为 Fe/K 记录，底部黑/红/蓝/灰线为各周期分量。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 435
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.4pt, lang: "zh", region: "cn")

#let c-blue = rgb("#2c5fa8")
#let c-red = rgb("#c0392b")
#let c-gray = rgb("#8a8a8a")

#let panel(x0, x1, a0, a1, title, seed) = {
  let yT = 48
  let yB = 360
  let X(a) = x0 + (a - a0) * (x1 - x0) / (a1 - a0)
  let Y(v) = yB - v * (yB - yT) / 4.2
  // 图框
  rect(x0, yT, x1, yB, stroke: st(luma(160), 0.7pt))
  for v in range(0, 5) {
    ln((x0, Y(v)), (x0 - 5, Y(v)), stroke: st(luma(100), 0.6pt))
    txt(x0 - 9, Y(v), str(v), size: 6.8pt, anchor: "east")
  }
  txt(34, (yT + yB) / 2, [Fe/K], size: 8.6pt, angle: 90deg)
  for a in range(a0, a1 + 1, step: 200) {
    ln((X(a), yB), (X(a), yB + 5), stroke: st(luma(100), 0.6pt))
    txt(X(a), yB + 16, str(a), size: 6.8pt)
  }
  txt((x0 + x1) / 2, yB + 34, [年龄（距今千年）], size: 7.6pt)
  txt((x0 + x1) / 2, yT + 22, title, size: 9.0pt)

  // 黑色主曲线：冰期—间冰期旋回 + 高频波动
  let p1 = ()
  let p2 = ()
  for i in range(0, 1201) {
    let a = a0 + i * (a1 - a0) / 1200.0
    let cyc = calc.pow(calc.sin(a * calc.pi / 100.0 + seed * 0.7), 2)
    let base = 1.2 + 1.1 * cyc + 0.45 * calc.sin(a * 2 * calc.pi / 41.0 + seed) + 0.35 * calc.sin(a * 2 * calc.pi / 23.0 + seed * 2)
    let v = base + 0.30 * calc.sin(a * 1.7 + seed) * calc.sin(a * 0.37 + 0.4) + 0.22 * calc.sin(a * 3.1 + seed * 1.3) + 0.16 * calc.sin(a * 5.3 + 0.5)
    // 冰消期尖峰
    for sp in ((a0 + 100, 1.0), (a0 + 300, 1.1), (a0 + 500, 1.0), (a0 + 700, 1.3), (a0 + 900, 1.1), (a0 + 1050, 1.5), (a0 + 1120, 1.4)) {
      v += sp.at(1) * calc.exp(-0.5 * calc.pow((a - sp.at(0)) / 12, 2))
    }
    p1.push((X(a), Y(calc.max(0.2, calc.min(3.9, v)))))
  }
  pl(p1, stroke: st(ink, 0.75pt))
  // 点线平滑版
  let p2 = ()
  for i in range(0, 601) {
    let a = a0 + i * (a1 - a0) / 600.0
    let cyc = calc.pow(calc.sin(a * calc.pi / 100.0 + seed * 0.7), 2)
    let v = 1.25 + 1.0 * cyc + 0.3 * calc.sin(a * 2 * calc.pi / 41.0 + seed)
    p2.push((X(a), Y(v)))
  }
  pl(p2, stroke: st(ink, 0.7pt, dash: "dotted"))
  // 底部 100 kyr 黑色分量
  let c100 = ()
  for i in range(0, 601) {
    let a = a0 + i * (a1 - a0) / 600.0
    let v = 0.75 + 0.55 * calc.sin(a * calc.pi / 100.0 + seed * 0.7)
    c100.push((X(a), Y(v)))
  }
  pl(c100, stroke: st(ink, 0.9pt))
  // 底部红/蓝快变分量
  let fr = ()
  let fb = ()
  for i in range(0, 1201) {
    let a = a0 + i * (a1 - a0) / 1200.0
    let vr = 0.55 + 0.14 * calc.sin(a * 2 * calc.pi / 23.0 + seed) + 0.08 * calc.sin(a * 2 * calc.pi / 19.0 + 1.1) + 0.05 * calc.sin(a * 2 * calc.pi / 11.0)
    let vb = 0.55 + 0.12 * calc.sin(a * 2 * calc.pi / 41.0 + 0.4) + 0.07 * calc.sin(a * 2 * calc.pi / 23.0 + seed * 2)
    fr.push((X(a), Y(vr)))
    fb.push((X(a), Y(vb)))
  }
  pl(fr, stroke: st(c-red, 0.75pt))
  pl(fb, stroke: st(c-blue, 0.75pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(600, 18, [内部气候响应：亚洲季风], size: 13pt)
  panel(75, 560, 0, 1200, [北半球大冰盖], 0.3)
  panel(640, 1140, 1200, 2000, [北半球小冰盖], 1.4)
})
