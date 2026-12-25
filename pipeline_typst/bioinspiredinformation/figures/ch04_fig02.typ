// =====================================================================
//  图 ch04_fig02 —— (a) 浮栅器件剖面与寄生电容（C_a,C_b,C_c,C_d,C_g，NMOS 读出）；
//  (b) Fowler–Nordheim 隧穿与热电子注入的能带示意；
//  (c) I_D–V_D 实验与仿真迟滞回线；(d) 编程/擦除脉冲 V_FG、V_D 随时间波形
//  原图：figures/ch04_fig02.png（685×367），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 367, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 367 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let gdark = rgb("#3f6b2a")
#let gmid = rgb("#5f9a48")
#let glight = rgb("#cfe6c2")
#let gsub = rgb("#9cc886")
#let red = rgb("#d02020")

#context canvas({
  draw.rect(P(0, 0), P(W, 367), fill: white, stroke: none)

  // ================= (a) 剖面 =================
  txt(6, 12, [(a)], size: 11pt)
  // 衬底
  draw.rect(P(2, 88), P(406, 122), fill: gsub, stroke: none)
  // 隧穿介质层（浅绿）
  draw.rect(P(2, 66), P(406, 88), fill: glight, stroke: none)
  // 控制栅与浮栅
  draw.rect(P(118, 24), P(336, 46), fill: gdark, stroke: none)
  txt(248, 36, [控制栅], size: 8.5pt, anchor: "west", fill: white)
  draw.rect(P(92, 50), P(356, 68), fill: gmid, stroke: none)
  txt(224, 59, [浮栅], size: 9pt, fill: white)
  // 浮栅内黑色电子
  for x in (120, 140, 160, 180, 200, 220, 240, 260, 280, 300, 320) { circle(x, 64, 1.8, fill: ink) }
  // 底部有源区 / NMOS
  draw.rect(P(30, 90), P(72, 108), fill: gmid, stroke: none)
  draw.rect(P(92, 90), P(140, 108), fill: gmid, stroke: none)
  draw.rect(P(300, 90), P(400, 108), fill: gmid, stroke: none)
  // 接触电极（黑色）
  draw.rect(P(38, 84), P(70, 90), fill: ink, stroke: none)
  draw.rect(P(104, 84), P(130, 90), fill: ink, stroke: none)
  draw.rect(P(190, 24), P(230, 30), fill: ink, stroke: none)
  draw.rect(P(194, 86), P(226, 94), fill: ink, stroke: none)
  draw.rect(P(244, 86), P(280, 94), fill: ink, stroke: none)
  draw.rect(P(356, 84), P(390, 90), fill: ink, stroke: none)
  ln((192, 94), (192, 104), stroke: st(ink, 2pt))
  ln((228, 94), (228, 104), stroke: st(ink, 2pt))
  ln((246, 94), (246, 104), stroke: st(ink, 2pt))
  ln((282, 94), (282, 104), stroke: st(ink, 2pt))
  // 栅极连线与端子
  circle(210, 8, 3.5, fill: white, stroke: st(ink, 1pt))
  ln((210, 11), (210, 24), stroke: st(ink, 1pt))
  txt(196, 10, [$V_C$], size: 9pt)
  ln((54, 84), (54, 62), stroke: st(ink, 1pt))
  ln((54, 62), (18, 62), stroke: st(ink, 1pt))
  circle(14, 62, 3.5, fill: white, stroke: st(ink, 1pt))
  txt(4, 52, [$V_B$], size: 9pt)
  ln((116, 84), (116, 44), stroke: st(ink, 1pt))
  ln((116, 44), (88, 44), stroke: st(ink, 1pt))
  circle(84, 44, 3.5, fill: white, stroke: st(ink, 1pt))
  txt(72, 36, [$V_S$], size: 9pt)
  ln((372, 84), (372, 62), stroke: st(ink, 1pt))
  ln((372,62), (392, 62), stroke: st(ink, 1pt))
  circle(396, 62, 3.5, fill: white, stroke: st(ink, 1pt))
  txt(392, 52, [$V_D$], size: 9pt)
  // 电容标注（红色）
  txt(46, 96, [$C_a$], size: 8.5pt, fill: red)
  txt(162, 96, [$C_b$], size: 8.5pt, fill: red)
  txt(236, 80, [$C_g$], size: 8.5pt, fill: red)
  txt(310, 96, [$C_c$], size: 8.5pt, fill: red)
  txt(338, 98, [$C_d$], size: 8.5pt, fill: red)
  txt(232, 110, [NMOS], size: 8.5pt, fill: red)
  // 节点黑点
  for (x, y) in ((54, 62), (116, 44), (210, 62), (372, 62)) { circle(x, y, 2.6, fill: ink) }
  ln((416, 6), (416, 144), stroke: st(rgb("#b9b9b9"), 2pt))

  // ================= (b) 两类注入机制 =================
  txt(6, 150, [(b)], size: 11pt)
  // --- 左：Fowler-Nordheim tunnelling ---
  pl(((108, 190), (160, 162), (160, 338), (108, 366)), fill: rgb("#cfe6c2"), stroke: st(rgb("#6aa84f"), 0.8pt), close: true)
  ln((26, 214), (108, 214), stroke: st(ink, 0.9pt))
  circle(58, 206, 6, fill: gmid, stroke: st(ink, 0.5pt))
  txt(41, 206, [−], size: 9pt, fill: white)
  txt(30, 232, [漏极], size: 9pt, anchor: "west")
  arr((70, 206), (106, 206), col: gdark, t: 2.4pt, scale: 0.45)
  txt(88, 195, [$I_t$], size: 10pt)
  ln((160, 276), (192, 276), stroke: st(ink, 0.9pt))
  txt(198, 276, [浮栅], size: 9pt, anchor: "west")
  txt(4, 302, [Fowler], size: 10pt, fill: gdark)
  txt(32, 318, [–Nordheim], size: 10pt, fill: gdark)
  txt(52, 334, [隧穿], size: 10pt, fill: gdark)

  // --- 右：Hot electron injection ---
  pl(((362, 196), (448, 172), (448, 330), (362, 354)), fill: rgb("#cfe6c2"), stroke: st(rgb("#6aa84f"), 0.8pt), close: true)
  ln((302, 232), (362, 232), stroke: st(ink, 0.9pt))
  circle(344, 168, 7, fill: gmid, stroke: st(ink, 0.5pt))
  txt(326, 168, [−], size: 9pt, fill: white)
  txt(332, 216, [漏极], size: 9pt, anchor: "west")
  // 粗绿色弯箭头（热电子越顶注入）
  draw.catmull(P(358, 168), P(366, 148), P(390, 138), P(410, 150), P(416, 172),
    stroke: st(gdark, 3.5pt), mark: (end: "stealth", scale: 0.4, fill: gdark))
  txt(428, 184, [$I_t$], size: 10.5pt, angle: 90deg)
  ln((404, 300), (458, 300), stroke: st(ink, 0.9pt))
  txt(462, 300, [浮栅], size: 8.5pt, anchor: "west")
  txt(318, 304, [热], size: 10pt, fill: gdark)
  txt(308, 320, [电子], size: 10pt, fill: gdark)
  txt(316, 336, [注入], size: 10pt, fill: gdark)
  ln((516, 150), (516, 366), stroke: st(rgb("#b9b9b9"), 2pt))

  // ================= (c) I_D–V_D 回线 =================
  txt(528, 12, [(c)], size: 11pt)
  let cx0 = 568
  let cx1 = 676
  let cy0 = 14
  let cy1 = 142
  rect(cx0, cy0, cx1, cy1, stroke: st(ink, 1.0pt))
  let Xc(v) = cx0 + (cx1 - cx0) * (v + 13) / 27
  let Yc(i) = cy1 - (cy1 - cy0) * (i + 2.1) / 2.75
  for v in (-10, -5, 0, 5, 10, 15) {
    ln((Xc(v), cy1), (Xc(v), cy1 + 4), stroke: st(ink, 0.8pt))
    txt(Xc(v), cy1 + 12, if v == -10 { "−10" } else { str(v) }, size: 7.5pt, anchor: if v == 15 { "east" } else { "center" })
  }
  for i in (-2, -1.5, -1, -0.5, 0, 0.5) {
    ln((cx0, Yc(i)), (cx0 - 4, Yc(i)), stroke: st(ink, 0.8pt))
    ln((cx1, Yc(i)), (cx1 + 4, Yc(i)), stroke: st(ink, 0.8pt))
    txt(cx0 - 6, Yc(i), if i == -10 { "" } else { str(i) }, size: 7.5pt, anchor: "east")
  }
  txt(cx0 + 34, cy1 + 25, [$V_D$ (V)], size: 8.5pt)
  txt(cx0 - 40, (cy0 + cy1) / 2, [$I_D$ (mA)], size: 9pt, angle: 90deg)
  // 仿真回线（黑）
  let sim1 = ()
  let sim2 = ()
  for k in range(51) {
    let t = k / 50
    let v = -12 + t * 26
    let i1 = 0.42 * calc.tanh((v + 1.0) / 2.2) - 1.62 * calc.exp(-(calc.max(0, v + 12)) / 3.2)
    let i2 = 0.42 * calc.tanh((v + 2.0) / 2.4) - 1.62 * calc.exp(-(calc.max(0, v + 12)) / 4.2)
    sim1.push((Xc(v), Yc(i1)))
    sim2.push((Xc(v), Yc(i2)))
  }
  draw.line(..sim1.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.6pt))
  draw.line(..sim2.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.6pt))
  // 实验点（灰色空心圆，沿回线分布）
  for k in range(34) {
    let t = k / 33
    let v = -11 + t * 24
    let i = 0.42 * calc.tanh((v + 1.5) / 2.3) - 1.62 * calc.exp(-(calc.max(0, v + 12)) / 3.7) + (calc.rem(k, 3) - 1) * 0.06
    circle(Xc(v), Yc(i), 2.6, fill: white, stroke: st(rgb("#777777"), 1.0pt))
  }
  // 图例
  circle(cx0 + 8, cy0 + 12, 2.2, fill: white, stroke: st(rgb("#777777"), 0.8pt))
  txt(cx0 + 13, cy0 + 12, [实验], size: 5.5pt, anchor: "west")
  draw.line(P(cx0 + 4, cy0 + 28), P(cx0 + 18, cy0 + 28), stroke: st(ink, 1.4pt))
  txt(cx0 + 22, cy0 + 28, [模拟], size: 5.5pt, anchor: "west")

  // ================= (d) 脉冲波形 =================
  txt(528, 170, [(d)], size: 11pt)
  let dx0 = 568
  let dx1 = 676
  let dy0 = 176
  let dy1 = 300
  rect(dx0, dy0, dx1, dy1, stroke: st(ink, 1.0pt))
  let Xd(t) = dx0 + (dx1 - dx0) * t / 250
  let Yd(v) = dy1 - (dy1 - dy0) * (v + 14) / 28
  for v in (-10, -5, 0, 5, 10) {
    ln((dx0, Yd(v)), (dx0 - 4, Yd(v)), stroke: st(ink, 0.8pt))
    txt(dx0 - 8, Yd(v), if v == -10 { "−10" } else { str(v) }, size: 8pt, anchor: "east")
  }
  for t in (0, 50, 100, 150, 200, 250) {
    ln((Xd(t), dy1), (Xd(t), dy1 + 4), stroke: st(ink, 0.8pt))
    txt(Xd(t), dy1 + 14, str(t), size: 6.2pt, anchor: if t == 250 { "east" } else { "center" })
  }
  txt(dx0 - 42, (dy0 + dy1) / 2, [电压（V）], size: 8.5pt, angle: 90deg)
  txt(dx0 + 42, dy1 + 32, [时间（s）], size: 9pt)

  // V_FG 梯形波（粗黑）
  let vfg = ((0, 0), (30, 0), (55, 12), (100, 8), (145, -3), (195, -13), (210, -6), (250, 0))
  draw.line(..vfg.map(p => P(Xd(p.at(0)), Yd(p.at(1)))), stroke: st(ink, 2.4pt))
  // V_D 梯形波（细黑）
  let vd = ((0, 0), (55, 10), (125, 10), (160, -5), (195, -13), (225, -8), (250, 0))
  draw.line(..vd.map(p => P(Xd(p.at(0)), Yd(p.at(1)))), stroke: st(ink, 1.2pt))
  txt(620, 208, [$V_"FG"$], size: 10pt)
  txt(612, 252, [$V_D$], size: 10pt)
  arr((606, 210), (596, 214), col: ink, t: 0.6pt, scale: 0.25)
})
