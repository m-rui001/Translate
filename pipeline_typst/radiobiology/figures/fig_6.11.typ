// =====================================================================
// 图 6.11 —— 光子空间分次放疗（SFRT）与质子/离子微束（MBRT）剂量模式
// 原图：fig_6.11.png（933×691 px）
// 纯 CeTZ 手绘：上方 Photons 与 Particles 的 conv./GRID/Proton MBRT/
// ion MBRT 四种束流与肿瘤（蓝边不规则块）示意；下方剂量模式对比表。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 691
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 不规则肿瘤轮廓
#let tumor(cx, cy, r) = {
  let pts = ()
  for i in range(28) {
    let a = i / 28 * 360deg
    let rr = r * (1 + 0.12 * calc.sin(3 * a + 10deg) + 0.06 * calc.cos(5 * a))
    pts.push(P(cx + rr * calc.cos(a), cy + rr * 1.1 * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: rgb("#a03a8a"), stroke: (paint: rgb("#2a3a8a"), thickness: 2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上方标题 =================
  T(230, 22, [光子], size: 14pt, fill: rgb("#2a3a8a"))
  T(710, 22, [粒子], size: 14pt, fill: rgb("#2a3a8a"))

  // 行标签
  T(50, 88, [常规], size: 11pt, fill: rgb("#2a3a8a"))
  T(50, 256, [GRID], size: 11pt, fill: rgb("#2a3a8a"))
  T(648, 256, [质子], size: 11pt, fill: rgb("#2a3a8a"))
  T(648, 282, [MBRT], size: 11pt, fill: rgb("#2a3a8a"))
  T(648, 422, [离子], size: 11pt, fill: rgb("#2a3a8a"))
  T(648, 448, [MBRT], size: 11pt, fill: rgb("#2a3a8a"))

  // ---------- Photons ----------
  // conv. 实心长方形
  draw.rect(P(88, 64), P(420, 122), fill: rgb("#a03a8a"), stroke: none)
  tumor(286, 86, 38)
  // GRID 四条水平束
  for k in range(4) {
    let y = 196 + k * 16
    draw.rect(P(70, y), P(430, y + 8), fill: rgb("#a03a8a"), stroke: none)
  }
  tumor(286, 214, 38)

  // ---------- Particles ----------
  // conv.
  draw.rect(P(584, 56), P(828, 122), fill: rgb("#a03a8a"), stroke: none)
  tumor(790, 86, 40)
  // Proton MBRT：楔形叠加束（由宽到窄）
  for k in range(9) {
    let y = 198 + k * 7
    let x1 = 586 + k * 2
    let x2 = 742 + k * 6
    draw.line(P(x1, y), P(x2, y), stroke: (paint: rgb("#a03a8a"), thickness: 3.4pt))
  }
  tumor(776, 232, 40)
  // ion MBRT：5 条平行束
  for k in range(5) {
    let y = 362 + k * 14
    draw.rect(P(584, y), P(752, y + 7), fill: rgb("#a03a8a"), stroke: none)
  }
  tumor(796, 394, 42)

  // ================= 下方表格 =================
  draw.line(P(2, 464), P(928, 464), stroke: (paint: black, thickness: 2.4pt))
  draw.line(P(2, 668), P(928, 668), stroke: (paint: black, thickness: 2pt))
  // 表头
  T(82, 496, [剂量模式], size: 11pt, anchor: "west", weight: "bold", style: "italic")
  T(334, 496, [光子 SFRT], size: 11pt, anchor: "west", weight: "bold", style: "italic")
  T(520, 496, [质子 MBRT], size: 11pt, anchor: "west", weight: "bold", style: "italic")
  T(758, 496, [离子 MBRT], size: 11pt, anchor: "west", weight: "bold", style: "italic")
  // 行内容
  let rows = (
    (570, "In the tumor", "Heterogenous", "Homogeneous", "Heterogenous"),
    (630, "In front of the tumor", "Heterogenous", "Heterogenous", "Heterogenous"),
    (654, "Behind the tumor", "Heterogenous", "No dose", "Heterogenous"),
  )
  // 调整：三行纵向间隔
  let ys = (560, 612, 650)
  let ys2 = (560, 611, 648)
  let data = (
    ("肿瘤内", "不均匀", "均匀", "不均匀"),
    ("肿瘤前方", "不均匀", "不均匀", "不均匀"),
    ("肿瘤后方", "不均匀", "无剂量", "不均匀"),
  )
  for (i, (a, b, c, d)) in data.enumerate() {
    let y = 544 + i * 52
    T(82, y, a, size: 11pt, anchor: "west")
    T(334, y, b, size: 11pt, anchor: "west")
    T(520, y, c, size: 11pt, anchor: "west")
    T(758, y, d, size: 11pt, anchor: "west")
  }
})
