// =====================================================================
// 图 10.1 —— 聚焦/衍射声束的声线（ray）与波前（wavefront）示意
// 原图：figures/fig_10.1.png（794×291 px）
//   横轴：轴向距离 z/(2π/k_z)，范围 0–5.5；纵轴：横向距离 x/L，范围 -1–1
//   矩形绘图框内为周期性收缩/扩张的射线轨迹与弯曲波前簇
// 全部用 CeTZ 手写曲线绘制；坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 794
#let H = 291
#let u = 14 / W // 画布宽 14 cm
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let pline(pts, stroke: 1pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 绘图框与坐标映射：x ∈ [0,5.5] → px 52..786；y ∈ [-1,1] → px 128∓100
#let X0 = 52
#let X1 = 786
#let YC = 128
#let sx(z) = X0 + (X1 - X0) * z / 5.5
#let sy(y) = YC - 100 * y

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 绘图框
  draw.rect(P(X0, 28), P(X1, 228), stroke: 1pt)
  // 纵横网格（细线）
  for z in range(1, 11) {
    let xp = X0 + (X1 - X0) * z / 11
    draw.line(P(xp, 28), P(xp, 228), stroke: 0.35pt + luma(120))
  }
  for k in (-0.5, 0.5) {
    draw.line(P(X0, sy(k)), P(X1, sy(k)), stroke: 0.35pt + luma(120))
  }

  // 射线轨迹：上下对称的两条波动曲线（横向位置随 z 周期变化）
  for sgn in (-1, 1) {
    let pts = ()
    for i in range(0, 301) {
      let z = 5.5 * i / 300
      let y = 0.42 * calc.exp(-0.55 * (z - 0.15)) * (0.55 + 0.28 * calc.cos(2.0 * z) + 0.12 * calc.cos(3.6 * z))
      pts.push((sx(z), sy(sgn * y)))
    }
    pline(pts, stroke: 1.3pt)
  }
  // 中轴
  draw.line(P(X0, YC), P(X1, YC), stroke: 1.1pt)

  // 波前簇：沿 z 方向间隔约 0.28 的弯曲波前，交替向两侧弯曲形成透镜状
  for k in range(1, 19) {
    let zc = 0.36 + k * 0.285
    let s = if calc.rem(k, 2) == 0 { 1 } else { -1 }
    let xc = sx(zc)
    let pts = ()
    for j in range(0, 81) {
      let y = -0.5 + j * 1.0 / 80
      let dx = s * 30 * calc.cos(calc.pi * y)
      pts.push((xc + dx, sy(y)))
    }
    pline(pts, stroke: 0.55pt + luma(100))
  }

  // 粗竖线（强调某一波前位置）
  draw.line(P(584, 28), P(584, 228), stroke: 2.2pt)

  // 图内文字标注
  draw.content(P(168, 76), text(size: 9pt)[射线], anchor: "center")
  draw.content(P(236, 84), rotate(-90deg, reflow: true, text(size: 9pt)[波前]), anchor: "center")

  // 坐标轴刻度与标注
  for (lab, yy) in (("1", 28), ("0", 128), ("-1", 228)) {
    draw.content(P(40, yy), text(size: 8.5pt)[#lab], anchor: "east")
  }
  for i in range(0, 6) {
    let xp = sx(i)
    draw.line(P(xp, 228), P(xp, 236), stroke: 0.8pt)
    draw.content(P(xp, 250), text(size: 8.5pt)[#i], anchor: "center")
  }
  // 纵轴标题（旋转 90°）
  draw.content(P(14, 128), rotate(-90deg, reflow: true, text(size: 8.5pt)[横向距离 x/L]), anchor: "center")
  // 横轴标题
  draw.content(P(420, 278), text(size: 8.5pt)[axial distance #h(2pt) z/(2π/k#sub[z])], anchor: "center")
})
