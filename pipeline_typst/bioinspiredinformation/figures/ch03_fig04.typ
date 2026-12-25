// =====================================================================
//  图 ch03_fig04 —— (a) 半对数 I–V 测量与仿真；(b) HfOx/TiOx 双层器件三维结构及
//  氧空位/离子分布；(c) 含肖特基二极管与 RC 并联支路的等效电路；
//  (d) R_on/R_off 随时间演化（Type R ~ t^0.3，Type F ~ t^0.02）
//  原图：figures/ch03_fig04.png（685×1085），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 1085, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 1085 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let orange = rgb("#e07020")
#let red = rgb("#c82020")

#context canvas({
  draw.rect(P(0, 0), P(W, 1085), fill: white, stroke: none)

  // ================= (a) I–V 曲线 =================
  txt(8, 22, [(a)], size: 14pt)
  let ax0 = 86
  let ax1 = 336
  let ay0 = 30
  let ay1 = 332
  rect(ax0, ay0, ax1, ay1, stroke: st(ink, 1.0pt))
  // x 轴 -1.5..2 映射
  let Xa(v) = ax0 + (ax1 - ax0) * (v + 1.5) / 3.5
  // y 轴 log10 从 -12.5 到 -4.5
  let Ya(l) = ay1 - (ay1 - ay0) * (l + 12.5) / 8.0
  for v in (-1, 0, 1, 2) {
    ln((Xa(v), ay1), (Xa(v), ay1 + 6), stroke: st(ink, 0.9pt))
    txt(Xa(v), ay1 + 20, str(v), size: 9.5pt)
  }
  for e in (-12, -11, -10, -9, -8, -7, -6, -5) {
    ln((ax0, Ya(e)), (ax0 + 5, Ya(e)), stroke: st(ink, 0.9pt))
    ln((ax1, Ya(e)), (ax1 - 5, Ya(e)), stroke: st(ink, 0.9pt))
    txt(ax0 - 8, Ya(e), text(size: 8pt)[10#super[#(e)]], anchor: "east")
  }
  txt(30, (ay0 + ay1) / 2, [|电流|（A）], size: 10.5pt, angle: 90deg)
  txt((ax0 + ax1) / 2, ay1 + 44, [电压（V）], size: 10.5pt)
  // 灰色散点云（measurement）
  for k in range(220) {
    let r1 = calc.fract(calc.sin(k * 12.9898) * 43758.5453)
    let r2 = calc.fract(calc.sin(k * 78.233 + 1.7) * 43758.5453)
    let v = -1.05 + r1 * 0.9
    // 在低电流区形成 U 形谷底
    let base = -11.4 + 0.5 * (v + 0.38) * (v + 0.38) * 4 + r2 * 1.5
    let l = calc.min(-6.5, base)
    draw.rect(P(Xa(v) - 1.5, Ya(l) - 1.5), P(Xa(v) + 1.5, Ya(l) + 1.5), fill: rgb("#555555"), stroke: none)
  }
  // 仿真曲线（红）与测量曲线（灰）：正负偏压两支
  let cpos = ()
  let cneg = ()
  for k in range(61) {
    let t = k / 60
    let v = t * 2.0
    let l1 = -4.9 - 7.6 * calc.exp(-v * 2.6)
    cpos.push((Xa(v), Ya(l1)))
    let v2 = -t * 1.4
    let l2 = -10.6 - 1.1 * calc.exp(v2 * 1.6)
    cneg.push((Xa(v2), Ya(l2)))
  }
  draw.line(..cpos.map(p => P(p.at(0), p.at(1))), stroke: st(red, 2.4pt))
  draw.line(..cneg.map(p => P(p.at(0), p.at(1))), stroke: st(red, 2.4pt))
  let gpos = ()
  let gneg = ()
  for k in range(61) {
    let t = k / 60
    let v = t * 1.8
    gpos.push((Xa(v), Ya(-4.95 - 7.0 * calc.exp(-v * 2.9))))
    let v2 = -t * 1.2
    gneg.push((Xa(v2), Ya(-11.0 - 0.9 * calc.exp(v2 * 1.8))))
  }
  draw.line(..gpos.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#777777"), 2.0pt))
  draw.line(..gneg.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#777777"), 2.0pt))
  // 箭头注释 "1."
  arr((236, 176), (218, 150), col: ink, t: 1.6pt, scale: 0.45)
  txt(252, 164, [1.], size: 10pt)
  // 图例
  circle(258, 292, 4, fill: rgb("#666666"))
  txt(266, 292, [测量], size: 9pt, anchor: "west")
  draw.line(P(256, 314), P(284, 314), stroke: st(red, 2.0pt))
  txt(288, 314, [模拟], size: 9pt, anchor: "west")

  // ================= (b) 三维层堆叠 =================
  txt(356, 22, [(b)], size: 14pt)
  // 顶面（斜四边形）
  pl(((430, 62), (578, 40), (676, 74), (530, 100)), stroke: st(rgb("#666666"), 0.8pt), fill: rgb("#f4d3c4"), close: true)
  // 左前面（HfOx 上半 + TiOx 下半）
  pl(((430, 62), (530, 100), (530, 240), (430, 200)), stroke: st(rgb("#666666"), 0.8pt), fill: rgb("#eec4b4"), close: true)
  pl(((430, 138), (530, 176)), stroke: st(orange, 1.2pt, dash: "dashed"))
  // 右前面
  pl(((530, 100), (676, 74), (676, 214), (530, 240)), stroke: st(rgb("#666666"), 0.8pt), fill: rgb("#f0d8cc"), close: true)
  pl(((530, 176), (676, 152)), stroke: st(orange, 1.2pt, dash: "dashed"))
  txt(420, 44, [$A_"device"$], size: 13pt)
  // 层内粒子（HfOx 中红/蓝球，TiOx 上界面附近红/蓝球）
  for (x, y, c) in ((470, 92, red), (492, 88, blue), (512, 84, red), (556, 82, blue), (576, 78, red), (604, 86, blue),
    (622, 82, red), (648, 88, blue), (664, 96, red), (460, 118, blue), (484, 112, red), (506, 108, blue),
    (560, 106, red), (586, 110, blue), (612, 104, red), (640, 112, blue), (482, 148, blue), (508, 140, red),
    (548, 136, blue), (576, 142, red), (600, 140, blue), (630, 146, red)) {
    circle(x, y, 5, fill: c, stroke: none)
  }
  // 层标签
  txt(640, 96, [$"HfO"_x$], size: 13pt, fill: orange)
  txt(650, 192, [$"TiO"_x$], size: 13pt, fill: orange)
  // 尺寸标注（左侧）
  arr((390, 70), (390, 126), col: ink, t: 1.4pt, scale: 0.35, both: true)
  txt(376, 98, [$d_"HfOx"$], size: 11pt, anchor: "east")
  arr((410, 104), (410, 146), col: ink, t: 1.4pt, scale: 0.35, both: true)
  txt(418, 126, [x], size: 11pt)
  arr((390, 160), (390, 232), col: ink, t: 1.4pt, scale: 0.35, both: true)
  txt(376, 196, [$d_"TiOx"$], size: 11pt, anchor: "east")
  // 橙色点线分界
  draw.line(P(372, 96), P(530, 96), stroke: st(orange, 1.2pt, dash: "dotted"))
  draw.line(P(372, 150), P(530, 150), stroke: st(orange, 1.2pt, dash: "dotted"))
  draw.line(P(372, 238), P(530, 238), stroke: st(orange, 1.2pt, dash: "dotted"))

  // ================= (c) 等效电路 =================
  txt(8, 356, [(c)], size: 14pt)
  let xc = 155
  // 端口 V
  txt(xc, 372, [V], size: 13pt)
  circle(xc, 406, 6, fill: white, stroke: st(ink, 1.4pt))
  ln((xc, 412), (xc, 444), stroke: st(ink, 1.2pt))
  // 肖特基二极管
  pl(((xc - 14, 444), (xc + 14, 444)), stroke: st(ink, 1.2pt))
  pl(((xc - 11, 444), (xc + 11, 468), (xc - 11, 468)), close: true, stroke: st(ink, 1.2pt), fill: white)
  ln((xc - 14, 468), (xc + 14, 468), stroke: st(ink, 1.2pt))
  txt(xc + 20, 452, [$D_"肖特基"$], size: 10pt)
  ln((xc, 468), (xc, 512), stroke: st(ink, 1.2pt))
  // HfOx 并联：左电容，右可变电阻
  ln((xc, 512), (xc - 44, 512), stroke: st(ink, 1.2pt))
  ln((xc - 44, 512), (xc - 44, 532), stroke: st(ink, 1.2pt))
  ln((xc - 64, 532), (xc - 24, 532), stroke: st(ink, 1.2pt))
  ln((xc - 64, 552), (xc - 24, 552), stroke: st(ink, 1.2pt))
  ln((xc - 44, 552), (xc - 44, 582), stroke: st(ink, 1.2pt))
  txt(xc - 104, 544, [$C_"HfOx"$], size: 10pt)
  ln((xc, 512), (xc + 44, 512), stroke: st(ink, 1.2pt))
  ln((xc + 44, 512), (xc + 44, 525), stroke: st(ink, 1.2pt))
  rect(xc + 28, 525, xc + 60, 572, fill: white, stroke: st(ink, 1.2pt))
  ln((xc + 28, 572), (xc + 60, 525), stroke: st(ink, 1.2pt), mark: (end: "stealth", scale: 0.3, fill: ink))
  ln((xc + 44, 572), (xc + 44, 582), stroke: st(ink, 1.2pt))
  txt(xc + 52, 544, [$R_"HfOx"$], size: 10pt)
  ln((xc - 44, 582), (xc + 44, 582), stroke: st(ink, 1.2pt))
  ln((xc, 582), (xc, 612), stroke: st(ink, 1.2pt))
  // TiOx 并联：左电容，右电阻
  ln((xc, 612), (xc - 44, 612), stroke: st(ink, 1.2pt))
  ln((xc - 44, 612), (xc - 44, 632), stroke: st(ink, 1.2pt))
  ln((xc - 64, 632), (xc - 24, 632), stroke: st(ink, 1.2pt))
  ln((xc - 64, 652), (xc - 24, 652), stroke: st(ink, 1.2pt))
  ln((xc - 44, 652), (xc - 44, 678), stroke: st(ink, 1.2pt))
  txt(xc - 100, 644, [$C_"TiOx"$], size: 10pt)
  ln((xc, 612), (xc + 44, 612), stroke: st(ink, 1.2pt))
  ln((xc + 44, 612), (xc + 44, 626), stroke: st(ink, 1.2pt))
  rect(xc + 28, 626, xc + 60, 660, fill: white, stroke: st(ink, 1.2pt))
  ln((xc + 44, 660), (xc + 44, 678), stroke: st(ink, 1.2pt))
  txt(xc + 52, 644, [$R_"TiOx"$], size: 10pt)
  ln((xc - 44, 678), (xc + 44, 678), stroke: st(ink, 1.2pt))
  ln((xc, 678), (xc, 698), stroke: st(ink, 1.2pt))
  // 接地
  ln((xc - 18, 698), (xc + 18, 698), stroke: st(ink, 1.4pt))
  ln((xc - 11, 705), (xc + 11, 705), stroke: st(ink, 1.4pt))
  ln((xc - 4, 712), (xc + 4, 712), stroke: st(ink, 1.4pt))

  // 橙色虚线电极边界与标签
  for (y, lab) in ((400, [Au]), (490, [$"HfO"_x$]), (598, [$"TiO"_x$]), (712, [TiN])) {
    draw.line(P(72, y), P(292, y), stroke: st(orange, 1.4pt, dash: "dotted"))
    txt(74, y - 14, lab, size: 12pt, fill: orange, anchor: "west")
  }
  // 右侧电压箭头
  arr((320, 408), (320, 490), col: ink, t: 1.4pt, scale: 0.35, both: true)
  txt(330, 438, [$V_"肖特基"$], size: 11pt)
  arr((320, 490), (320, 598), col: ink, t: 1.4pt, scale: 0.35, both: true)
  txt(330, 542, [$V_"HfOx"$], size: 11pt)
  arr((320, 598), (320, 712), col: ink, t: 1.4pt, scale: 0.35, both: true)
  txt(330, 650, [$V_"TiOx"$], size: 11pt)

  // ================= (d) R_on/R_off vs Time =================
  txt(8, 758, [(d)], size: 14pt)
  let dx0 = 100
  let dx1 = 668
  let dy0 = 786
  let dy1 = 1032
  rect(dx0, dy0, dx1, dy1, stroke: st(ink, 1.0pt))
  // y 0..1
  let Yd(v) = dy1 - (dy1 - dy0) * v
  for k in range(5) {
    let v = k / 4
    ln((dx0 - 6, Yd(v)), (dx0, Yd(v)), stroke: st(ink, 0.9pt))
    ln((dx1, Yd(v)), (dx1 + 6, Yd(v)), stroke: st(ink, 0.9pt))
    txt(dx0 - 14, Yd(v), str(v), size: 9pt)
  }
  txt(36, (dy0 + dy1) / 2, [$R_"on" / R_"off"$], size: 12pt, angle: 90deg)
  // x 对数 10^1..10^5
  let Xd(t) = dx0 + (dx1 - dx0) * (calc.log(t / 10) / calc.log(10000))
  for e in (1, 2, 3, 4, 5) {
    let xx = dx0 + (dx1 - dx0) * (e - 1) / 4
    ln((xx, dy1), (xx, dy1 + 6), stroke: st(ink, 0.9pt))
    ln((xx, dy0), (xx, dy0 + 5), stroke: st(ink, 0.9pt))
    txt(xx, dy1 + 20, text(size: 9pt)[10#super[#e]], size: 9pt)
  }
  txt((dx0 + dx1) / 2, dy1 + 48, [时间（s）], size: 12pt)
  // 顶部/底部参考虚线
  draw.line(P(dx0, Yd(1.0)), P(dx1, Yd(1.0)), stroke: st(rgb("#b06060"), 1.2pt, dash: "dashed"))
  draw.line(P(dx0, Yd(0.03)), P(dx1, Yd(0.03)), stroke: st(rgb("#333333"), 1.2pt, dash: "dashed"))
  // 红色 Type R 数据
  for k in range(120) {
    let r = calc.fract(calc.sin(k * 12.9898 + 2.3) * 43758.5453)
    let t = calc.pow(10, 1.0 + r * 3.05)
    let v = calc.min(1.0, 0.2 * calc.pow(t / 11.5, 0.3) + (calc.fract(calc.sin(k * 5.1) * 43758.5453) - 0.5) * 0.05)
    draw.rect(P(Xd(t) - 1.4, Yd(v) - 1.4), P(Xd(t) + 1.4, Yd(v) + 1.4), fill: red, stroke: none)
  }
  let cr = ()
  for k in range(31) {
    let t = calc.pow(10, 1.05 + k / 30 * 2.95)
    let v = 0.2 * calc.pow(t / 11.5, 0.3)
    cr.push((Xd(t), Yd(calc.min(1, v))))
  }
  draw.line(..cr.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#5a2a2a"), 1.8pt, dash: "dashed"))
  // 蓝色 Type F 数据
  for k in range(70) {
    let r = calc.fract(calc.sin(k * 9.7 + 0.6) * 43758.5453)
    let t = calc.pow(10, 1.0 + r * 2.8)
    let v = 0.032 + (calc.fract(calc.sin(k * 3.3 + 4) * 43758.5453) - 0.5) * 0.02
    draw.rect(P(Xd(t) - 1.4, Yd(v) - 1.4), P(Xd(t) + 1.4, Yd(v) + 1.4), fill: rgb("#1f4ea8"), stroke: none)
  }
  let cb = ()
  for k in range(21) {
    let t = calc.pow(10, 1.05 + k / 20 * 2.9)
    cb.push((Xd(t), Yd(0.03 * calc.pow(t / 11.5, 0.02))))
  }
  draw.line(..cb.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#1f4ea8"), 1.6pt, dash: "dashed"))
  // 标注文字
  txt(520, Yd(0.56), [Type R ≈ $t^0.3$], size: 12pt, fill: red)
  txt(520, Yd(0.07), [Type F ≈ $t^0.02$], size: 12pt, fill: rgb("#1f4ea8"))
})
