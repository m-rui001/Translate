// =====================================================================
//  图 ch09_fig07 —— 银纳米线网络忆阻器：(a)(b) SEM 显微形貌（矢量示意近似）；
//  (c)(d) 多循环与单循环 I–V 特性；(e) SET/READ/保持 的脉冲响应与读取保持曲线
//  原图：figures/ch09_fig07.png（685×829），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 829, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 829 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let rnd(i) = calc.abs(calc.fract(calc.sin(i * 12.9898 + 4.1) * 43758.5453))
#let red = rgb("#d02020")
#let blue = rgb("#1f3f9f")

#context canvas({
  draw.rect(P(0, 0), P(W, 829), fill: white, stroke: none)

  // ================= (a) 低倍 SEM =================
  txt(38, 22, [(a)], size: 17pt, fill: white)
  draw.rect(P(4, 4), P(330, 280), fill: rgb("#3a3a3a"), stroke: st(ink, 0.6pt))
  // 纳米线（白色弯曲线段 + 亮斑）
  for k in range(34) {
    let x0 = 14 + rnd(k * 3.1) * 300
    let y0 = 16 + rnd(k * 5.7) * 245
    let len = 24 + rnd(k * 7.3) * 36
    let a = rnd(k * 9.9) * 360deg
    let pts = ((x0, y0),)
    for j in range(1, 5) {
      let aa = a + j * 24deg * (if rnd(k + j) > 0.5 { 1 } else { -1 })
      let px = pts.at(-1).at(0) + len / 4 * calc.cos(aa)
      let py = pts.at(-1).at(1) + len /4 * calc.sin(aa)
      if px > 8 and px < 326 and py > 8 and py < 276 { pts.push((px, py)) }
    }
    if pts.len() > 2 {
      draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#e8e8e8"), 1.2pt))
    }
  }
  // 少量亮节点
  for k in range(40) { circle(10 + rnd(k * 11.3) * 310, 10 + rnd(k * 13.7) * 260, 1.4, fill: rgb("#f4f4f4"), stroke: none) }
  // 标尺 1 μm
  draw.rect(P(18, 240), P(90, 262), fill: rgb("#4a4a4a"), stroke: none)
  ln((20, 256), (88, 256), stroke: st(white, 3.0pt))
  txt(54, 234, [1 $μ$m], size: 16pt, fill: white)

  // ================= (b) 高倍 SEM =================
  txt(398, 22, [(b)], size: 17pt, fill: white)
  draw.rect(P(375, 4), P(684, 280), fill: rgb("#2e2e2e"), stroke: st(ink, 0.6pt))
  // 噪点颗粒
  for k in range(520) {
    let x = 380 + rnd(k * 2.3) * 300
    let y = 8 + rnd(k * 6.1) * 268
    let s = 0.8 + rnd(k * 8.9) * 1.6
    let g = 60 + rnd(k * 4.4) * 90
    draw.rect(P(x, y), P(x + s, y + s), fill: rgb(calc.clamp(int(g), 0, 255), calc.clamp(int(g), 0, 255), calc.clamp(int(g), 0, 255)), stroke: none)
  }
  // 粗亮带（弯曲的纳米线片段）
  draw.catmull(P(392, 28), P(420, 30), P(448, 48), P(462, 74), stroke: st(rgb("#e8e8e8"), 7pt))
  draw.catmull(P(480, 130), P(520, 108), P(560, 112), P(610, 140), P(648, 112), stroke: st(rgb("#dcdcdc"), 6pt))
  draw.catmull(P(600, 168), P(620, 196), P(628, 222), P(610, 240), P(590, 230), stroke: st(rgb("#e8e8e8"), 6pt))
  draw.catmull(P(500, 216), P(520, 226), P(545, 230), stroke: st(rgb("#dcdcdc"), 5pt))
  draw.catmull(P(392, 204), P(420, 210), P(444, 222), stroke: st(rgb("#dcdcdc"), 5pt))
  // 标尺 100 nm
  ln((402, 258), (432, 258), stroke: st(white, 3.0pt))
  txt(418, 236, [100 nm], size: 16pt, fill: white)

  // ================= (c) 多循环 I–V =================
  txt(8, 296, [(c)], size: 15pt)
  let cx0 = 58
  let cx1 = 326
  let cy0 = 312
  let cy1 = 562
  rect(cx0, cy0, cx1, cy1, fill: white, stroke: st(ink, 1.0pt))
  let Xc(v) = cx0 + (cx1 - cx0) * v / 2.6
  // log I: 10^-11.5 .. 10^-7.2
  let Yc(l) = cy1 - (cy1 - cy0) * (l + 11.5) / 4.5
  for v in (0, 0.5, 1.0, 1.5, 2.0, 2.5) {
    ln((Xc(v), cy1), (Xc(v), cy1 + 5), stroke: st(ink, 0.8pt))
    txt(Xc(v), cy1 + 16, str(v), size: 11pt)
  }
  for e in (-11, -10, -9, -8) {
    ln((cx0, Yc(e)), (cx0 - 5, Yc(e)), stroke: st(ink, 0.8pt))
    ln((cx1, Yc(e)), (cx1 + 5, Yc(e)), stroke: st(ink, 0.8pt))
    txt(cx0 - 8, Yc(e), text(size: 8.5pt)[10#super[#(e)]], anchor: "east")
  }
  txt(30, (cy0 + cy1) / 2, [电流 / A], size: 12pt, angle: 90deg)
  txt((cx0 + cx1) / 2, cy1 + 38, [电压 / V], size: 12pt)
  // 灰色多次循环
  for k in range(14) {
    let pts = ()
    let jump = 0.45 + 0.05 * rnd(k * 3.7)
    for j in range(41) {
      let v = j / 40 * 2.5
      let l = -11.2 + 3.0 * (1 - calc.exp(-v * 1.3)) + (if v > jump { 1.3 } else { 0 }) + (rnd(k * 7 + j) - 0.5) * 0.5
      pts.push((Xc(v), Yc(l)))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(rgb(180, 180, 180, 160), 0.9pt))
  }
  // 红色曲线
  let reds = ((-11.4, -11.2, -11.0, 0.0),)
  let r1 = ()
  let r2 = ()
  for j in range(61) {
    let v = j / 60 * 2.5
    let l1 = -11.1 + 3.6 * (1 - calc.exp(-v * 1.4)) + (if v > 0.72 { 1.6 } else { 0 }) + (if v > 1.85 { 1.4 } else { 0 }) + (rnd(j * 1.9) - 0.5) * 0.35
    let l2 = -11.1 + 3.6 * (1 - calc.exp(-v * 1.4)) + (if v > 0.62 { 1.6 } else { 0 }) + (if v > 1.72 { 1.4 } else { 0 }) + (rnd(j * 2.7 + 5) - 0.5) * 0.35
    r1.push((Xc(v), Yc(l1)))
    r2.push((Xc(v), Yc(l2)))
  }
  draw.line(..r1.map(p => P(p.at(0), p.at(1))), stroke: st(red, 1.6pt))
  draw.line(..r2.map(p => P(p.at(0), p.at(1))), stroke: st(red, 1.6pt))

  // ================= (d) 单循环 I–V =================
  txt(370, 296, [(d)], size: 15pt)
  let dx0 = 442
  let dx1 = 684
  let dy0 = 300
  let dy1 = 560
  rect(dx0, dy0, dx1, dy1, fill: white, stroke: st(ink, 1.0pt))
  let Xd(v) = dx0 + (dx1 - dx0) * (v + 2.6) / 5.2
  let Yd(l) = dy1 - (dy1 - dy0) * (l + 12.2) / 6.4
  for v in (-2, -1, 0, 1, 2) {
    ln((Xd(v), dy1), (Xd(v), dy1 + 5), stroke: st(ink, 0.8pt))
    txt(Xd(v), dy1 + 16, str(v).replace("-", "−"), size: 11pt)
  }
  for e in (-12, -10, -8, -6) {
    ln((dx0, Yd(e)), (dx0 - 5, Yd(e)), stroke: st(ink, 0.8pt))
    ln((dx1, Yd(e)), (dx1 + 5, Yd(e)), stroke: st(ink, 0.8pt))
    txt(dx0 - 8, Yd(e), text(size: 8.5pt)[10#super[#(e)]], anchor: "east")
  }
  txt(412, (dy0 + dy1) / 2, [|电流| / A], size: 12pt, angle: 90deg)
  txt((dx0 + dx1) / 2, dy1 + 38, [电压 / V], size: 12pt)
  // 蓝色 I-V 曲线（正负两支）
  let pos = ()
  let neg = ()
  for j in range(81) {
    let v = j / 80 * 2.5
    let l = -12.0 + 4.6 * (1 - calc.exp(-v * 2.8)) + (rnd(j * 1.3) - 0.5) * 0.5
    if v > 1.85 { l = 0.5 * l - 2.2 }
    pos.push((Xd(v), Yd(l)))
  }
  for j in range(81) {
    let v = -j / 80 * 2.5
    let l = -11.5 + 4.2 * (1 - calc.exp(v * 2.2)) + (rnd(j * 1.7 + 9) - 0.5) * 0.55
    if v < -0.7 { l = l + 1.4 }
    if v < -1.9 { l = l + 0.8 }
    neg.push((Xd(v), Yd(l)))
  }
  draw.line(..pos.map(p => P(p.at(0), p.at(1))), stroke: st(blue, 1.8pt))
  draw.line(..neg.map(p => P(p.at(0), p.at(1))), stroke: st(blue, 1.8pt))
  // 编号箭头 1–6
  let no(x, y, s, ax, ay, bx, by) = {
    txt(x, y, s, size: 13pt, weight: "bold")
    arr((ax, ay), (bx, by), col: ink, t: 1.6pt, scale: 0.35)
  }
  no(594, 520, [1], 570, 514, 610, 486)
  no(660, 486, [2], 642, 494, 642, 430)
  no(540, 340, [3], 548, 350, 576, 366)
  no(496, 378, [4], 492, 372, 492, 404)
  no(478, 348, [5], 478, 360, 478, 392)
  no(542, 316, [6], 552, 320, 512, 326)

  // ================= (e) 脉冲与保持 =================
  txt(8, 592, [(e)], size: 15pt)
  // 上图：Voltage 0..6 对时间 0..70
  let ex0 = 84
  let ex1 = 664
  let ey0 = 604
  let ey1 = 672
  let Xt(t) = ex0 + (ex1 - ex0) * t / 70
  rect(ex0, ey0, ex1, ey1, stroke: st(ink, 1.2pt))
  let Yv(v) = ey1 - (ey1 - ey0) * v / 6.4
  for v in (0, 2, 4, 6) {
    ln((ex0, Yv(v)), (ex0 - 5, Yv(v)), stroke: st(ink, 0.9pt))
    txt(ex0 - 10, Yv(v), str(v), size: 12pt, anchor: "east")
  }
  txt(30, (ey0 + ey1) / 2, [电压 / V], size: 12pt, angle: 90deg)
  // 红色电压脉冲
  let vp = ((0, 0.45), (5, 0.45), (5, 0.6), (11, 0.6), (11, 0.45), (19, 0.45), (19, 5.5), (22, 5.5), (22, 0.45),
    (29, 0.45), (29, 0.15), (59, 0.15), (59, 0.5), (60, 0.5), (60, 0.15), (63, 0.15), (63, 0.5), (64, 0.5), (64, 0.15), (70, 0.15))
  draw.line(..vp.map(p => P(Xt(p.at(0)), Yv(p.at(1)))), stroke: st(red, 1.6pt))
  txt(Xt(8), Yv(1.8), [读], size: 12pt)
  txt(Xt(18), Yv(6.4), [置位], size: 12pt)
  txt(Xt(48), Yv(0.55), [读], size: 12pt)

  // 下图：Current 对数 对时间
  let fy0 = 684
  let fy1 = 782
  rect(ex0, fy0, ex1, fy1, stroke: st(ink, 1.2pt))
  let Yc2(l) = fy1 - (fy1 - fy0) * (l + 11.2) / 6.0
  for e in (-11, -10, -9, -8, -7, -6) {
    ln((ex0, Yc2(e)), (ex0 - 5, Yc2(e)), stroke: st(ink, 0.9pt))
    txt(ex0 - 10, Yc2(e), text(size: 9pt)[10#super[#(e)]], size: 9pt, anchor: "east")
  }
  txt(30, (fy0 + fy1) / 2, [电流 / A], size: 12pt, angle: 90deg)
  txt((ex0 + ex1) / 2, fy1 + 28, [时间 / s], size: 15pt)
  for t in (0, 10, 20, 30, 40, 50, 60, 70) {
    ln((Xt(t), fy1), (Xt(t), fy1 + 5), stroke: st(ink, 0.9pt))
    txt(Xt(t), fy1 + 15, str(t), size: 12pt)
  }
  // 蓝色电流曲线
  let cur = ()
  for k in range(281) {
    let t = k / 280 * 70
    let l = -11.0 + (rnd(k * 1.7) - 0.5) * 0.35
    if t > 13 and t < 19 { l = -10.7 + (rnd(k * 2.3) - 0.5) * 0.25 }
    if t >= 19 and t < 20.3 { l = -6.6 }
    if t >= 20.3 and t < 21 { l = -7.3 }
    if t >= 21 and t < 27 { l = -7.2 + (rnd(k * 1.1) - 0.5) * 0.2 }
    if t >= 27 and t < 29.5 { l = -9.4 }
    if t >= 29.5 and t < 33 { l = -10.1 - (t - 29.5) * 0.5 }
    cur.push((Xt(t), Yc2(l)))
  }
  draw.line(..cur.map(p => P(p.at(0), p.at(1))), stroke: st(blue, 1.2pt))
  // 竖直虚线
  draw.line(P(Xt(20), fy0), P(Xt(20), fy1), stroke: st(ink, 1.2pt, dash: "dashed"))
  draw.line(P(Xt(29), fy0), P(Xt(29), fy1), stroke: st(ink, 1.2pt, dash: "dashed"))
  // 标注
  txt(Xt(16), Yc2(-8.6), [置位], size: 13pt)
  arr((Xt(22.5), Yc2(-8.0)), (Xt(20.5), Yc2(-7.2)), col: ink, t: 1.4pt, scale: 0.35)
  txt(Xt(12), Yc2(-10.2), [HRS], size: 13pt)
  txt(Xt(30), Yc2(-7.8), [LRS], size: 13pt)
  arr((Xt(27.5), Yc2(-7.8)), (Xt(24), Yc2(-7.4)), col: ink, t: 1.4pt, scale: 0.35)
  txt(Xt(34), Yc2(-10.2), [保持性], size: 13pt)
  arr((Xt(29), Yc2(-10.5)), (Xt(35), Yc2(-10.5)), col: ink, t: 1.4pt, scale: 0.35, both: true)
})
