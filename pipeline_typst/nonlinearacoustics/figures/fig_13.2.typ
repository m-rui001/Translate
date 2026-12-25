// =====================================================================
// 图 13.2 —— (a) 射流混合噪声谱 (b) 相位概率分布
// 原图：figures/fig_13.2.png（1014×385 px）
//   (a) 纵轴 dB（100–150），横轴 f [kHz] 对数（1–20）
//       曲线 1：带离散音调峰；曲线 2：宽带衰减；黑点为对应实验值
//   (b) 横轴 φ/φ_T（-3–3），纵轴归一化分布；虚线与两条实线（标号 1、2）
// 坐标沿用原图像素（左上原点，y 向下）；曲线按解析近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1014
#let H = 385
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)
#let pl(pts, stroke: 1.5pt, dash: ()) = {
  if dash.len() > 0 {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.4pt, dash: dash))
  } else {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
  }
}

// (a) 框：log f∈[log1,log20] → px 105..440；dB∈[100,150] → px 345..22
#let AX(f) = 105 + (440 - 105) * (calc.log(f, base: 10) - 0) / calc.log(20, base: 10)
#let AY(db) = 345 - (345 - 22) * (db - 100) / 50

// 曲线 1：两个强音调峰 + 快速下降
#let c1(f) = {
  if f < 1.35 { 123 + 8 * calc.sin(8 * f) }
  else if f < 2.15 { 150 * calc.exp(-calc.pow((f - 1.72) / 0.09, 2)) + 118 }
  else if f < 3.2 { 146 * calc.exp(-calc.pow((f - 2.75) / 0.12, 2)) + 106 }
  else { 104 + 38 * calc.exp(-(f - 3.2) / 0.55) }
}
// 曲线 2：起伏衰减
#let c2(f) = 118 + 14 * calc.sin(7.5 * calc.log(f, base: 10) + 3.2) * calc.exp(-0.25 * f) + 22 * calc.exp(-0.32 * f) + 4
// (b) 框：u∈[-3,3] → px 595..1010；归一化 0..1.1 → px 345..22
#let BX(u) = 595 + (1010 - 595) * (u + 3) / 6
#let BY(v) = 345 - (345 - 22) * v / 1.1

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) =================
  draw.line(P(105, 22), P(105, 345), stroke: 1.3pt)
  draw.line(P(105, 345), P(460, 345), stroke: 1.3pt)
  draw.content(P(98, 12), text(size: 10pt)[dB], anchor: "east")
  draw.content(P(475, 348), text(size: 11pt)[f（kHz）], anchor: "center")
  for i in range(0, 6) {
    let db = 100 + 10 * i
    draw.line(P(105, AY(db)), P(95, AY(db)), stroke: 0.9pt)
    draw.content(P(90, AY(db)), text(size: 9pt)[#db], anchor: "east")
  }
  for (lab, f) in (("1", 1), ("2", 2), ("5", 5), ("10", 10), ("20", 20)) {
    draw.line(P(AX(f), 345), P(AX(f), 355), stroke: 0.9pt)
    draw.content(P(AX(f), 368), text(size: 9pt)[#lab], anchor: "center")
  }
  draw.content(P(412, 85), text(size: 11pt)[(a)], anchor: "center")

  let s1 = ()
  let s2 = ()
  for i in range(0, 401) {
    let f = calc.pow(10, calc.log(20, base: 10) * i / 400)
    s1.push((AX(f), AY(calc.min(c1(f), 150))))
    s2.push((AX(f), AY(calc.min(calc.max(c2(f), 100), 150))))
  }
  pl(s2, stroke: 1.6pt)
  pl(s1, stroke: 1.6pt)
  // 实验点：曲线 1 在 f>2 后贴峰
  for (f, db) in ((2.6, 143.5), (3.3, 138.5), (4.1, 135), (5.6, 131), (8.2, 127), (11.2, 123.5), (14.0, 121), (17.5, 118)) {
    draw.circle(P(AX(f), AY(db)), radius: 2.6 * u, fill: black, stroke: none)
  }
  draw.content(P(236, 290), text(size: 10.5pt)[2], anchor: "center")
  draw.content(P(236, 330), text(size: 10.5pt)[1], anchor: "center")

  // ================= (b) =================
  draw.line(P(800, 12), P(800, 345), stroke: 1.2pt)
  draw.line(P(595, 345), P(1015, 345), stroke: 1.3pt)
  draw.content(P(812, 42), text(size: 10pt)[0.5], anchor: "west")
  draw.line(P(800, BY(0.5)), P(808, BY(0.5)), stroke: 1pt)
  for (lab, u) in (("-3", -3), ("-2", -2), ("-1", -1), ("0", 0), ("1", 1), ("2", 2), ("3", 3)) {
    draw.line(P(BX(u), 345), P(BX(u), 355), stroke: 0.9pt)
    draw.content(P(BX(u), 368), text(size: 9pt)[#lab], anchor: "center")
  }
  draw.content(P(1022, 345), text(size: 11pt)[φ/φ#sub[T]], anchor: "center")
  draw.content(P(800, 6), text(size: 10pt)[φ#sub[T]], anchor: "center")
  draw.content(P(945, 95), text(size: 11pt)[(b)], anchor: "center")

  // 虚线：尖锐高斯
  let d = ()
  for i in range(0, 161) {
    let u = -3 + 6 * i / 160
    d.push((BX(u), BY(1.08 * calc.exp(-calc.pow(u / 1.12, 2)))))
  }
  pl(d, stroke: 1.4pt, dash: (7pt, 5pt))

  // 曲线 1：实线，顶部有双峰凹陷 + 平台
  let c1b = ()
  let c2b = ()
  for i in range(0, 201) {
    let u = -3 + 6 * i / 200
    let v1 = calc.exp(-calc.pow(u / 1.35, 2)) * (0.93 + 0.06 * calc.sin(9 * u)) * (1 - 0.10 * calc.exp(-calc.pow((u - 0.4) / 0.35, 2)))
    let v2 = 0.99 * calc.exp(-calc.pow((u + 0.15) / 1.28, 2)) * (0.97 + 0.03 * calc.sin(11 * u))
    c1b.push((BX(u), BY(v1)))
    c2b.push((BX(u), BY(v2)))
  }
  pl(c1b, stroke: 1.6pt)
  pl(c2b, stroke: 1.6pt)
  draw.content(P(730, 88), text(size: 10.5pt)[1], anchor: "center")
  draw.content(P(628, 150), text(size: 10.5pt)[2], anchor: "center")
})
