// =====================================================================
// 图 12.5 —— 射线折射的增益函数：(a) G(θ) 随出射角 (b) G(n=1) 随 c/c₊
// 原图：figures/fig_12.5.png（770×1265 px，上下两幅）
//   (a) G∈[0.8,1.2]，θ∈[-20°,+20°]（反向排列）；n=0 与 n=1 两条曲线，
//       标注 Λ∝c⁰、Λ∝c⁻¹、λ=22.5°；上方插图为弯曲射线路径 s
//   (b) G∈[0.8,1.2]，c/c₊∈[0.9,1.1]；标注 (c/c₊)⁻¹·⁵ 与不同角度曲线
// 坐标沿用原图像素（左上原点，y 向下）；曲线按解析近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 770
#let H = 1265
#let u = 12 / W
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

// (a) 坐标：θ∈[+20,-20]（左正右负） → px 60..670；G∈[0.8,1.2] → px 360..24
#let AX(th) = 60 + (670 - 60) * (20 - th) / 40
#let AY(g) = 360 - (360 - 24) * (g - 0.8) / 0.4
// (b) 坐标：c/c+∈[0.9,1.1] → px 150..568；G∈[0.8,1.2] → px 790..30
#let BX(cr) = 150 + (568 - 150) * (cr - 0.9) / 0.2
#let BY(g) = 790 - (790 - 30) * (g - 0.8) / 0.4

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) =================
  // y 轴（x=60，从 1.2 到 0.8）
  draw.line(P(60, 24), P(60, 360), stroke: 1.3pt)
  // x 轴（G=1.0，y=165），向右
  draw.line(P(60, 165), P(680, 165), stroke: 1.3pt)
  // y 刻度 0.8,0.9,1.0,1.1,1.2
  for (lab, g) in (("0.8", 0.8), ("0.9", 0.9), ("1.0", 1.0), ("1.1", 1.1), ("1.2", 1.2)) {
    draw.line(P(60, AY(g)), P(48, AY(g)), stroke: 1.1pt)
    draw.content(P(42, AY(g)), text(size: 10pt)[#lab], anchor: "east")
  }
  draw.content(P(36, 16), text(size: 11pt)[G], anchor: "center")
  // θ 刻度：+20,+10,0,-10,-20 及每 1° 小刻度
  for i in range(0, 41) {
    let th = 20 - i
    let xp = AX(th)
    draw.line(P(xp, 165), P(xp, if calc.rem(i, 5) == 0 { 152 } else { 158 }), stroke: 0.8pt)
  }
  for (lab, th) in (("+20", 20), ("+10", 10), ("0", 0), ("-10", -10), ("-20", -20)) {
    draw.content(P(AX(th), 142), text(size: 10pt)[#lab], anchor: "center")
  }
  draw.content(P(690, 128), text(size: 10pt)[θ [deg]], anchor: "center")

  // 曲线 n=0：从 (20,1.0) 缓降到 (-20,0.9)
  let c0 = ()
  let c1 = ()
  for i in range(0, 201) {
    let th = 20 - 40 * i / 200
    let g0 = 1.0 - 0.10 * calc.pow((20 - th) / 40, 1.2)
    let g1 = 1.0 - 0.215 * calc.pow((20 - th) / 40, 1.08)
    c0.push((AX(th), AY(g0)))
    c1.push((AX(th), AY(g1)))
  }
  draw.line(..c0.map(p => P(p.at(0), p.at(1))), stroke: 1.7pt)
  draw.line(..c1.map(p => P(p.at(0), p.at(1))), stroke: 1.7pt)
  draw.content(P(400, 185), text(size: 10.5pt)[n=0], anchor: "center")
  draw.content(P(260, 245), text(size: 10.5pt)[n=1], anchor: "center")
  draw.content(P(160, 45), text(size: 11pt)[λ = 22.5°], anchor: "west")
  // 指向原点的折线箭头
  draw.line(P(155, 40), P(90, 40), stroke: 1pt)
  draw.line(P(90, 40), P(90, 155), stroke: 1pt)
  draw.line(P(90, 155), P(84, 144), stroke: 1pt)
  draw.line(P(90, 155), P(96, 144), stroke: 1pt)
  // Λ 标注
  draw.content(P(590, 228), text(size: 10.5pt)[Λ ∝ c#super[0]], anchor: "center")
  draw.line(P(560, 240), P(530, 235), stroke: 1pt)
  draw.line(P(530, 235), P(545, 232), stroke: 1pt)
  draw.line(P(530, 235), P(545, 242), stroke: 1pt)
  draw.content(P(600, 320), text(size: 10.5pt)[Λ ∝ c#super[-1]], anchor: "center")
  draw.line(P(555, 330), P(530, 318), stroke: 1pt)
  draw.line(P(530, 318), P(546, 318), stroke: 1pt)
  draw.line(P(530, 318), P(543, 329), stroke: 1pt)

  // 插图：弯曲射线路径
  let path = ()
  for i in range(0, 121) {
    let t = i / 120
    let x = 258 + 340 * t
    let y = 58 + 35 * calc.sin(calc.pi * t) - 10 * t
    path.push((x, y))
  }
  draw.line(..path.map(p => P(p.at(0), p.at(1))), stroke: 1.8pt)
  draw.line(P(248, 40), P(370, 40), stroke: 1.2pt)
  draw.line(P(590, 50), P(603, 61), stroke: 1.8pt)
  draw.line(P(590, 50), P(592, 68), stroke: 1.8pt)
  draw.content(P(628, 45), text(size: 11pt)[s], anchor: "center")
  draw.content(P(400, 430), text(size: 13pt)[(a)], anchor: "center")

  // ================= (b) =================
  // 坐标轴交点 (405,650)
  draw.line(P(405, 30), P(405, 800), stroke: 1.3pt)
  draw.line(P(140, 650), P(570, 650), stroke: 1.3pt)
  for (lab, g) in (("0.8", 0.8), ("1.2", 1.2)) {
    draw.line(P(405, BY(g)), P(395, BY(g)), stroke: 1.1pt)
    draw.content(P(388, BY(g)), text(size: 10pt)[#lab], anchor: "east")
  }
  draw.line(P(405, BY(1.1)), P(395, BY(1.1)), stroke: 1.1pt)
  draw.line(P(405, BY(0.9)), P(395, BY(0.9)), stroke: 1.1pt)
  draw.content(P(360, BY(0.9)), text(size: 10pt)[0.9], anchor: "east")
  draw.content(P(360, BY(1.1)), text(size: 10pt)[1.1], anchor: "east")
  draw.content(P(430, 45), text(size: 11pt)[G#sub[(n = 1)]], anchor: "west")
  draw.content(P(115, 640), text(size: 10pt)[0.9], anchor: "east")
  draw.content(P(585, 640), text(size: 10pt)[1.1], anchor: "west")
  draw.line(P(BX(0.9), 650), P(BX(0.9), 642), stroke: 1pt)
  draw.line(P(BX(1.1), 650), P(BX(1.1), 642), stroke: 1pt)

  // 直线 (c/c+)^-1.5
  draw.line(P(BX(0.9), BY(1.17)), P(BX(1.1), BY(0.86)), stroke: 1.8pt)
  draw.content(P(220, 86), text(size: 11pt)[(c/c#sub[+])#super[-1.5]], anchor: "center")

  // 左侧三条曲线（从左上到原点）：标注 -30°, 15°, 0°
  let dash = (paint: black, thickness: 1.4pt, dash: (8pt, 5pt))
  draw.line(P(BX(0.9), BY(1.14)), P(BX(1.0), BY(1.0)), stroke: 1.4pt)
  draw.line(P(BX(0.9), BY(1.10)), P(BX(1.0), BY(1.0)), stroke: 1.4pt)
  draw.line(P(BX(0.9), BY(1.02)), P(BX(1.0), BY(1.0)), stroke: 1.6pt)
  draw.line(P(BX(0.91), BY(1.13)), P(BX(1.0), BY(1.0)), stroke: dash)
  draw.content(P(185, 235), text(size: 11pt)[-30°], anchor: "west")
  draw.content(P(185, 268), text(size: 11pt)[15°], anchor: "west")
  draw.content(P(185, 335), text(size: 11pt)[0°], anchor: "west")

  // 右侧曲线：从原点向下弯，标注 15°、22.5°、30°
  let r15 = ()
  let r225 = ()
  let r30 = ()
  for i in range(0, 101) {
    let cr = 1.0 + 0.1 * i / 100
    let d = cr - 1.0
    r15.push((BX(cr), BY(1.0 - 1.5 * d - 1.0 * d * d)))
    r225.push((BX(cr), BY(1.0 - 1.75 * d - 2.0 * d * d)))
    r30.push((BX(cr), BY(1.0 - 1.55 * d - 1.5 * d * d)))
  }
  draw.line(..r15.map(p => P(p.at(0), p.at(1))), stroke: 1.6pt)
  draw.line(..r225.map(p => P(p.at(0), p.at(1))), stroke: 1.6pt)
  draw.line(..r30.map(p => P(p.at(0), p.at(1))), stroke: 1.6pt)
  // 15° 虚线分支
  draw.line(P(BX(1.02), BY(0.955)), P(BX(1.07), BY(0.83)), stroke: dash)
  draw.content(P(465, 790), text(size: 11pt)[15°], anchor: "west")
  draw.content(P(545, 845), text(size: 11pt)[30°], anchor: "west")
  draw.content(P(520, 900), text(size: 11pt)[22.5°], anchor: "west")

  // 右侧公式
  draw.content(P(480, 690), text(size: 11pt)[#math.frac([$cos θ$], [$cos λ$]) = #math.frac([$c$], [$c_+$])], anchor: "west")
  draw.content(P(380, 980), text(size: 13pt)[(b)], anchor: "center")
})
