// =====================================================================
// 图 3.53 —— 低剂量照射后 ATM 剂量依赖激活与 HRS/IRR 的命运分流
// 原图：fig_3.53.png（1248×196 px）
// 0–1 Gy → ATM 剂量依赖激活；0–0.3 Gy 无阻滞 → 带未修复损伤进入有丝
// 分裂 → 细胞死亡（HRS）；0.3–1 Gy 早期 G₂ 阻滞 → 分裂前修复 → 存活（IRR）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1248
#set page(width: W * 1cm, height: 196 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let c-txt = rgb(90, 45, 120)
#let c-fill = rgb("#f0e9f6")
#let c-red = rgb(175, 50, 70)

#let harrow(x0, x1, y) = {
  draw.line(P(x0, y), P(x1, y), stroke: 1.6pt + c-txt)
  draw.line(P(x1, y), P(x1 - 9, y - 6), stroke: 1.6pt + c-txt)
  draw.line(P(x1, y), P(x1 - 9, y + 6), stroke: 1.6pt + c-txt)
}
#let box(x0, x1, y0, y1, fill: c-fill) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: (paint: c-txt, thickness: 1.2pt), radius: 4 * u)
}
#let squiggle(x0, x1, y) = {
  let pts = ()
  let n = int((x1 - x0) / 7)
  for i in range(n + 1) {
    pts.push(P(x0 + (x1 - x0) * i / n, y + 3 * calc.sin(i * 150deg)))
  }
  draw.line(..pts, stroke: 1.2pt + c-red)
}

#context canvas({
  draw.rect(P(0, 0), P(1248, 196), fill: white, stroke: none)

  // ================= 左侧：剂量与 ATM 激活 =================
  box(10, 150, 55, 145)
  T(80, 86, [低剂量照射], size: 8.5pt, weight: "bold", fill: c-txt)
  T(80, 120, [0–1 Gy], size: 8.5pt, fill: c-txt)
  harrow(150, 168, 100)

  box(170, 320, 58, 142)
  T(245, 86, [剂量依赖性], size: 8.5pt, weight: "bold", fill: c-txt)
  T(245, 114, [ATM 激活], size: 8.5pt, weight: "bold", fill: c-txt)

  // 分支连线
  draw.line(P(320, 100), P(355, 100), stroke: 1.6pt + c-txt)
  draw.line(P(355, 55), P(355, 142), stroke: 1.6pt + c-txt)
  harrow(355, 375, 55)
  harrow(355, 375, 142)

  // ================= 两条路径的方框 =================
  let xs = ((375, 515), (548, 688), (721, 861), (894, 1034), (1067, 1210))
  let cy1 = 55
  let cy2 = 142

  // 上支 HRS
  box(xs.at(0).at(0), xs.at(0).at(1), 24, 86)
  T(445, 45, [0–0.3 Gy], size: 8.5pt, fill: c-txt)
  T(445, 69, [无明显阻滞], size: 7.5pt, fill: c-txt)
  box(xs.at(1).at(0), xs.at(1).at(1), 24, 86)
  T(618, 45, [带未修复损伤], size: 7.5pt, fill: c-txt)
  T(618, 69, [进入有丝分裂], size: 7.5pt, fill: c-txt)
  box(xs.at(2).at(0), xs.at(2).at(1), 24, 86)
  T(791, 55, [细胞死亡], size: 8.5pt, weight: "bold", fill: c-txt)
  box(xs.at(3).at(0), xs.at(3).at(1), 24, 86, fill: rgb("#e2d3ec"))
  T(964, 45, [HRS], size: 9.5pt, weight: "bold", fill: c-txt)
  T(964, 70, [超放射敏感性], size: 7.5pt, fill: c-txt)
  squiggle(1067, 1210, 94)

  // 下支 IRR
  box(xs.at(0).at(0), xs.at(0).at(1), 110, 172)
  T(445, 132, [0.3–1 Gy], size: 8.5pt, fill: c-txt)
  T(445, 156, [早期 G₂ 阻滞], size: 7.5pt, fill: c-txt)
  box(xs.at(1).at(0), xs.at(1).at(1), 110, 172)
  T(618, 132, [有丝分裂前], size: 7.5pt, fill: c-txt)
  T(618, 156, [完成修复], size: 7.5pt, fill: c-txt)
  box(xs.at(2).at(0), xs.at(2).at(1), 110, 172)
  T(791, 141, [细胞存活], size: 8.5pt, weight: "bold", fill: c-txt)
  box(xs.at(3).at(0), xs.at(3).at(1), 110, 172, fill: rgb("#e2d3ec"))
  T(964, 132, [IRR], size: 9.5pt, weight: "bold", fill: c-txt)
  T(964, 156, [放射抗性增强], size: 7.5pt, fill: c-txt)
  squiggle(1067, 1210, 180)

  // 方框间箭头
  harrow(515, 548, cy1)
  harrow(688, 721, cy1)
  harrow(861, 894, cy1)
  harrow(1034, 1067, cy1)
  harrow(515, 548, cy2)
  harrow(688, 721, cy2)
  harrow(861, 894, cy2)
  harrow(1034, 1067, cy2)
})
