// =====================================================================
// 图 4-10 —— 秘鲁 Quelccaya 冰帽的 δ¹⁸O 与粉尘浓度剖面
// 原图：figures/ch4_fig10.png（1200×421）
// 蓝色：δ¹⁸O（‰，左轴，-10 至 -35）；棕色：粉尘浓度（右轴，0–3×10⁶ /mL）。
// 横轴为深度（0–170 m），底部标出 2003、1600、226 CE 三个年代界面。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 421
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 15.07cm, height: 5.44cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.4pt, lang: "zh", region: "cn")

#let c-blue = rgb("#2c5fa8")
#let c-brown = rgb("#7a4a20")

#let X(d) = 62 + d * (1130 - 62) / 170.0
#let YB(v) = 105 - (v + 35) * (105 - 62) / 25.0
#let YD(v) = 300 - v * (300 - 62) / 3.2

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(600, 18, [奎尔卡亚冰帽], size: 11.5pt)
  txt(600, 46, [秘鲁], size: 11.5pt)

  // 坐标轴
  ln((62, 62), (62, 320), stroke: st(luma(80), 0.8pt))
  ln((62, 320), (1290 - 160, 320), stroke: st(luma(80), 0.8pt))
  ln((1130, 62), (1130, 320), stroke: st(luma(80), 0.8pt))
  // 左轴 δ18O 刻度
  for v in (-10, -15, -20, -25, -30) {
    txt(52, YB(v), str(v), size: 7.0pt, anchor: "east")
  }
  txt(28, 180, [‰], size: 7.6pt, angle: 90deg)
  // 右轴粉尘刻度
  for v in range(0, 4) {
    ln((1130, YD(v)), (1135, YD(v)), stroke: st(luma(80), 0.6pt))
    txt(1142, YD(v), str(v), size: 7.0pt, anchor: "west")
  }
  txt(1180, 170, [10,000/mL], size: 7.4pt, angle: 90deg)
  // 横轴深度刻度 0..170，每 5 m
  for d in range(0, 171, step: 5) {
    let len = if calc.rem(d, 10) == 0 { 10 } else { 6 }
    ln((X(d), 320), (X(d), 320 + len), stroke: st(luma(90), 0.6pt))
    if calc.rem(d, 10) == 0 { txt(X(d), 344, str(d), size: 7.0pt) }
  }
  txt(600, 360, [深度（m）], size: 8.0pt)

  // δ18O 蓝色曲线：浅部 -13 至 -16，深部高频振荡且约 -17；底部 -22 左右
  let bpts = ()
  for d in range(0, 170, step: 1) {
    let v = -16.5 + 3.2 * calc.sin(d * 0.13 + 0.5) + 2.2 * calc.sin(d * 0.37 + 1.3)
    // 深度 70 m 以后高频振荡增强
    let amp = 0.6 + calc.max(0, (d - 65)) * 0.032
    v += amp * (calc.sin(d * 3.1) + 0.55 * calc.sin(d * 5.7 + 0.8))
    // 若干大幅负偏/正偏
    for e in ((3, -13), (7, 8), (14, 5), (77, -7), (97, -6), (106, 4), (122, 3), (163, -4), (166, -5)) {
      v += e.at(1) * 0.25 * calc.exp(-0.5 * calc.pow((d - e.at(0)) / 0.6, 2))
    }
    v = calc.max(-34, calc.min(-11, v))
    bpts.push((X(d), YB(v)))
  }
  pl(bpts, stroke: st(c-blue, 1.0pt))
  txt(190, 76, [δ¹⁸O], size: 9.0pt)

  // 粉尘浓度棕色曲线：低基线 + 密集尖峰
  let dpts = ()
  for i in range(0, 340) {
    let d = i * 0.5
    let v = 0.16 + 0.1 * calc.sin(d * 2.3) + 0.07 * calc.sin(d * 5.1 + 0.4)
    v += calc.max(0, 0.35 * calc.sin(d * 7.3 + 1.2) * calc.sin(d * 3.1))
    for e in ((11, 1.6, 0.35), (20, 0.9, 0.3), (97, 1.4, 0.4), (121, 2.7, 0.35), (132, 0.7, 0.3), (40, 0.9, 0.25), (57, 0.7, 0.3), (83, 0.6, 0.3), (105, 0.7, 0.25), (168, 0.7, 0.3)) {
      v += e.at(1) * calc.exp(-0.5 * calc.pow((d - e.at(0)) / e.at(2), 2) / 0.12)
    }
    v = calc.min(3.1, v)
    dpts.push((X(d), YD(v)))
  }
  pl(dpts, stroke: st(c-brown, 1.0pt))
  txt(210, 230, [粉尘浓度], size: 9.0pt)

  // 1600 CE 火山事件注释
  txt(X(121) + 14, 128, [公元 1600 年喷发], size: 8.4pt, anchor: "west")
  txt(X(121) + 14, 148, [瓦伊纳普蒂纳火山], size: 8.4pt, anchor: "west")
  ln((X(121) + 4, 170), (X(121) + 4, YD(2.7) - 8), stroke: st(luma(100), 0.6pt))

  // 底部年代标注（竖排）
  txt(X(0) - 8, 390, [公元 2003 年], size: 8.0pt, angle: 90deg)
  txt(X(122) - 8, 390, [公元 1600 年], size: 8.0pt, angle: 90deg)
  txt(X(170) + 8, 390, [公元 226 年], size: 8.0pt, angle: 90deg)
  // 时间跨度箭头
  ln((X(0), 406), (X(122), 406), stroke: st(luma(80), 0.9pt), mark: (start: "stealth", end: "stealth", scale: 0.6, fill: luma(80)))
  txt((X(0) + X(122)) / 2, 398, [122 米含 403 年], size: 8.0pt)
  ln((X(122), 406), (X(170), 406), stroke: st(luma(80), 0.9pt), mark: (start: "stealth", end: "stealth", scale: 0.6, fill: luma(80)))
  txt((X(122) + X(170)) / 2, 398, [48 米含 1374 年], size: 8.0pt)
})
