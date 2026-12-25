// =====================================================================
// 图 6.6 —— 声场扰动引起的相对频移 Δf₁/f₁ 与 Δf₂/f₂ 随归一化位置 X/L 的变化
// 原图：figures/fig_6.6.png（722×648 px）
//   上：(a) ℓ=1 MODE，Δf₁/f₁ (×10⁻²)，范围 -1.0–1.0
//   下：(b) ℓ=2 MODE，Δf₂/f₂ (×10⁻²)，范围 -0.5–0.5
//   横轴 X/L (×10^{+1})，0–10；实线为理论，实心圆为数据点
// 坐标沿用原图像素（左上原点，y 向下）；曲线按余弦函数采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 722
#let H = 648
#let u = 12 / W
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let pline(pts, stroke: 1.6pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 公共横轴：x∈[0,10] → px 122..700
#let X(x) = 122 + (700 - 122) * x / 10
// 上面板框：(x 122..700, y 14..310)，纵轴 -1.0..1.0
#let YA(v) = 162 - v * (162 - 14) / 1.0
// 下面板框：(y 312..600)，纵轴 -0.5..0.5
#let YB(v) = 458 - v * (458 - 312) / 0.5

#let fA(x) = -0.10 + 0.43 * calc.cos(2 * calc.pi * x / 10)
#let fB(x) = -0.07 + 0.40 * calc.cos(2 * calc.pi * x / 5)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上面板 ℓ = 1 =================
  draw.rect(P(122, 14), P(700, 310), stroke: 1.3pt)
  // 零水平线
  draw.line(P(122, YA(0)), P(700, YA(0)), stroke: 1pt)
  // 纵轴刻度 1.0, 0.5, 0, -0.5, -1.0
  for (lab, v) in (("1.0", 1.0), ("0.5", 0.5), ("0", 0), ("-0.5", -0.5), ("-1.0", -1.0)) {
    let yp = YA(v)
    draw.line(P(122, yp), P(133, yp), stroke: 0.9pt)
    draw.content(P(110, yp), text(size: 10pt)[#lab], anchor: "east")
  }
  // 上边刻度
  for i in range(0, 11) {
    draw.line(P(X(i * 1.0), 14), P(X(i * 1.0), 26), stroke: 0.9pt)
  }
  // 曲线
  let ca = ()
  for i in range(0, 301) {
    let x = 10 * i / 300
    ca.push((X(x), YA(fA(x))))
  }
  pline(ca, stroke: 1.8pt)
  // 数据点（x ≈ 0.8..9.2）
  for i in range(0, 39) {
    let x = 0.8 + i * 0.22
    if x > 9.3 { break }
    let v = fA(x) + 0.02 * calc.sin(i * 1.1)
    draw.circle(P(X(x), YA(v)), radius: 7.5 * u, fill: black, stroke: none)
  }
  draw.content(P(440, 70), text(size: 11.5pt, weight: "bold")[ℓ = 1 阶模态], anchor: "center")
  draw.content(P(54, 162), rotate(-90deg, reflow: true, text(size: 11.5pt, weight: "bold")[Δf#sub[1]/f#sub[1] (×10#super[-2])]), anchor: "center")

  // ================= 下面板 ℓ = 2 =================
  draw.rect(P(122, 312), P(700, 600), stroke: 1.3pt)
  draw.line(P(122, YB(0)), P(700, YB(0)), stroke: 1pt)
  for (lab, v) in (("0.5", 0.5), ("0", 0), ("-0.5", -0.5)) {
    let yp = YB(v)
    draw.line(P(122, yp), P(133, yp), stroke: 0.9pt)
    draw.content(P(110, yp), text(size: 10pt)[#lab], anchor: "east")
  }
  for i in range(0, 11) {
    draw.line(P(X(i * 1.0), 312), P(X(i * 1.0), 324), stroke: 0.9pt)
  }
  let cb = ()
  for i in range(0, 301) {
    let x = 10 * i / 300
    cb.push((X(x), YB(fB(x))))
  }
  pline(cb, stroke: 1.8pt)
  for i in range(0, 39) {
    let x = 0.8 + i * 0.22
    if x > 9.3 { break }
    let v = fB(x) + 0.025 * calc.sin(i * 1.3)
    draw.circle(P(X(x), YB(v)), radius: 7.5 * u, fill: black, stroke: none)
  }
  draw.content(P(440, 355), text(size: 11.5pt, weight: "bold")[ℓ = 2 阶模态], anchor: "center")
  draw.content(P(54, 456), rotate(-90deg, reflow: true, text(size: 11.5pt, weight: "bold")[Δf#sub[2]/f#sub[2] (×10#super[-2])]), anchor: "center")

  // 底部横轴刻度与标题
  for i in range(0, 11) {
    let xp = X(i * 1.0)
    draw.line(P(xp, 600), P(xp, 614), stroke: 1pt)
    draw.content(P(xp, 636), text(size: 10pt)[#i], anchor: "center")
  }
  draw.content(P(411, 625), text(size: 11.5pt, weight: "bold")[X/L (x10#super[+1])], anchor: "center")
})
