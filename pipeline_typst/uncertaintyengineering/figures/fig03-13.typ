// =====================================================================
// 图 3.13 —— 阀门冲蚀：(a) 节流口截面与颗粒流示意；(b) 无量纲冲蚀速率曲面
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-13.png（997×643 px）
// 画面：(a) 节流口几何（直径 D、开度 z、z_max、体积流量 q、压差 Δp、
//   颗粒体积分数 c_v、冲蚀颗粒），颗粒随液体流经节流口；
//   (b) 三维曲面 K+ 随相对开度 z+ 与颗粒体积分数 c_v 变化，
//   K+ 轴 0–1.2×10⁻³、c_v 轴 0–2×10⁻⁸、z+ 轴 0–1。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 997
#set page(width: 14cm, height: 643 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let g1 = rgb("#888888")

// 箭头线
#let arr(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 1.0pt + ink)
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x1, y1), P(x1 - 10 * ux + 4.5 * uy, y1 - 10 * uy - 4.5 * ux),
            P(x1 - 10 * ux - 4.5 * uy, y1 - 10 * uy + 4.5 * ux),
            close: true, fill: ink, stroke: none)
}

#canvas({
  draw.rect(P(0, 0), P(997, 643), fill: white, stroke: none)

  // ================ (a) 节流口截面 ================
  // 阀体轮廓（上下对称的渐缩流道）
  draw.line(P(60, 120), P(300, 120), P(340, 190), P(340, 260), P(290, 310),
            P(60, 310), stroke: 1.1pt + ink)
  draw.line(P(60, 120), P(60, 310), stroke: 1.1pt + ink)
  // 节流口窄缝
  draw.line(P(140, 205), P(300, 205), stroke: 1.2pt + ink)
  draw.line(P(140, 245), P(300, 245), stroke: 1.2pt + ink)
  draw.line(P(140, 205), P(140, 245), stroke: 1.2pt + ink)
  // 冲蚀颗粒（小圆点）
  for i in range(20) {
    let x = 75 + calc.rem(i * 37, 250)
    let y = 135 + calc.rem(i * 29, 165)
    if y > 200 and y < 250 and x > 145 { continue }
    draw.circle(P(x, y), radius: 3.5 * u, fill: g1, stroke: none)
  }
  // 流动箭头
  arr(80, 170, 260, 170)
  arr(80, 280, 280, 280)
  // 尺寸与符号标注
  draw.line(P(150, 195), P(150, 255), stroke: 0.8pt + ink)
  draw.line(P(150, 195), P(146, 203), stroke: 0.8pt + ink)
  draw.line(P(150, 255), P(146, 247), stroke: 0.8pt + ink)
  draw.content(P(118, 175), text(size: 8.5pt)[$z$], anchor: "center")
  draw.content(P(118, 270), text(size: 8.5pt)[$z_("max")$], anchor: "center")
  draw.content(P(290, 130), text(size: 8.5pt)[$pi D$], anchor: "center")
  draw.content(P(120, 80), text(size: 8.5pt)[冲蚀颗粒], anchor: "center")
  draw.line(P(160, 92), P(190, 140), stroke: 0.8pt + ink)
  // 流量/压差/浓度
  draw.content(P(380, 150), text(size: 8.5pt)[$q$], anchor: "center")
  draw.content(P(380, 185), text(size: 8.5pt)[$Delta p$], anchor: "center")
  draw.content(P(380, 220), text(size: 8.5pt)[$c_v$], anchor: "center")
  draw.content(P(230, 390), text(size: 11pt)[(a)], anchor: "center")
  draw.content(P(230, 360), text(size: 8.5pt)[体积流量], anchor: "center")

  // ================ (b) 3D 曲面 ================
  // 坐标轴：原点 (480, 390)
  arr(480, 390, 900, 390)
  arr(480, 390, 480, 90)
  arr(480, 390, 370, 450)
  draw.content(P(900, 420), text(size: 8.5pt)[相对开度 $z^+$], anchor: "center")
  draw.content(P(450, 75), text(size: 8.5pt)[$K^+$], anchor: "center")
  draw.content(P(345, 470), text(size: 8.5pt)[$c_v$], anchor: "center")
  // 刻度（只保留稀疏标注，避免重叠）
  for (i, t) in ("0", "0.5", "1").enumerate() {
    draw.content(P(480 + i * 190, 412), text(size: 7pt)[#t], anchor: "center")
  }
  for (i, t) in ("0", "0.6", "1.2").enumerate() {
    draw.content(P(452, 390 - i * 155), text(size: 7pt)[#t], anchor: "center")
  }
  for (i, t) in ("0", "1", "2").enumerate() {
    draw.content(P(360 + i * 42, 458 - i * 32), text(size: 7pt)[#t], anchor: "center")
  }
  draw.content(P(720, 455), text(size: 8.5pt)[无量纲冲蚀速率], anchor: "center")
  draw.content(P(500, 60), text(size: 8pt)[$times 10^(-3)$], anchor: "center")

  // 曲面网格（wireframe）
  for j in range(0, 5) {
    let pts = ()
    for i in range(0, 21) {
      let t = i / 20
      let x = 500 + t * 380
      let z = 0.35 + 0.5 * j / 4
      // 随开度先升后平、随浓度抬高
      let h = 0.15 + 0.95 * (1 - calc.exp(-3 * t)) * (0.5 + 0.5 * z)
      let y = 380 - 250 * h - j * 22
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: 0.8pt + ink)
  }
  for i in range(0, 9) {
    let t = i / 8
    let x = 500 + t * 380
    let p1 = (x, 380 - 250 * (0.15 + 0.95 * (1 - calc.exp(-3 * t)) * 0.5))
    let p2 = (x, 380 - 250 * (0.15 + 0.95 * (1 - calc.exp(-3 * t)) * 1.0) - 88)
    draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: 0.8pt + ink)
  }
  draw.content(P(760, 300), text(size: 11pt)[(b)], anchor: "center")
})
