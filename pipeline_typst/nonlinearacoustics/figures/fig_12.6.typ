// =====================================================================
// 图 12.6 —— 海洋声波导中的射线轨迹与增益函数：(a) z₀=200 m (b) z₀=1200 m
// 原图：figures/fig_12.6.png（1043×793 px）
//   每行：左为增益 G 随 RANGE（压力释放面/参考深度）；右为 DEPTH–RANGE 射线图
//   出射角 0°、7.5°、15°、22.5°；左图标注 CAUSTIC；右图横轴 RANGE–km（0–100）
// 坐标沿用原图像素（左上原点，y 向下）；曲线按解析近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1043
#let H = 793
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

// 左图 (a)：range 0..75 → px 70..450；G 0..4 → px 345..15
#let LA(r) = 70 + (450 - 70) * r / 75
#let LAY(g) = 345 - (345 - 15) * g / 4
// 左图 (b)：y 范围 0.88..1.13 → px 690..430
#let LB(r) = 70 + (450 - 70) * r / 75
#let LBY(g) = 690 - (690 - 430) * (g - 0.88) / 0.25
// 右图：range 0..100 → px 575..1005；depth 0..10000 → 顶部到底部
#let R(r) = 575 + (1005 - 575) * r / 100
#let RA(d) = 35 + 265 * d / 10000 // 上排深度
#let RB(d) = 447 + 260 * d / 10000 // 下排深度

#let pl(pts, stroke: 1.5pt, dash: ()) = {
  if dash.len() > 0 {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.4pt, dash: dash))
  } else {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上排左图 (a) =================
  draw.line(P(70, 15), P(70, 345), stroke: 1.2pt)
  draw.line(P(70, 345), P(455, 345), stroke: 1.2pt)
  draw.content(P(30, 28), text(size: 11pt)[G], anchor: "center")
  for (lab, g) in (("0", 0), ("1", 1), ("2", 2), ("3", 3), ("4", 4)) {
    draw.line(P(70, LAY(g)), P(60, LAY(g)), stroke: 1pt)
    draw.content(P(53, LAY(g)), text(size: 9.5pt)[#lab], anchor: "east")
  }
  for (lab, r) in (("10", 10), ("20", 20), ("30", 30), ("40", 40), ("50", 50), ("60", 60), ("70", 70)) {
    draw.line(P(LA(r), 345), P(LA(r), 354), stroke: 1pt)
    draw.content(P(LA(r), 370), text(size: 9.5pt)[#lab], anchor: "center")
  }
  draw.content(P(265, 392), text(size: 10pt)[距离 – km], anchor: "center")
  // 曲线：7.5° solid, 15° dashed, 22.5° dotted
  let g75 = ()
  let g15 = ()
  let g225 = ()
  for i in range(0, 201) {
    let r = 75 * i / 200
    let t = r / 75
    g75.push((LA(r), LAY(1 + 0.4 * calc.pow(t, 0.6) + 1.7 * calc.pow(t, 2.2))))
    g15.push((LA(r), LAY(1 + 0.55 * calc.pow(r / 40, 0.9) + 0.12 * calc.pow(r / 40, 3))))
    g225.push((LA(r), LAY(1 + 0.33 * calc.pow(r / 70, 0.85))))
  }
  pl(g75, stroke: 1.7pt)
  pl(g15, stroke: 1.4pt, dash: (7pt, 4pt))
  pl(g225, stroke: 1.5pt, dash: (2pt, 3.5pt))
  draw.content(P(240, 128), text(size: 9.5pt)[7.5°], anchor: "center")
  draw.content(P(245, 205), text(size: 9.5pt)[15°], anchor: "center")
  draw.content(P(255, 238), text(size: 9.5pt)[22.5°], anchor: "center")

  // ================= 上排右图 =================
  draw.line(P(575, 35), P(575, 300), stroke: 1.2pt)
  draw.line(P(575, 35), P(1005, 35), stroke: 1.2pt)
  draw.line(P(575, 300), P(1005, 300), stroke: 1.2pt)
  for i in range(0, 11) {
    let rr = i * 10
    draw.line(P(R(rr), 300), P(R(rr), 309), stroke: 0.9pt)
    draw.content(P(R(rr), 324), text(size: 9.5pt)[#rr], anchor: "center")
  }
  draw.content(P(790, 348), text(size: 10pt)[距离 – km], anchor: "center")
  for i in range(0, 6) {
    let d = i * 2000
    draw.line(P(575, RA(d)), P(566, RA(d)), stroke: 0.9pt)
    draw.content(P(560, RA(d)), text(size: 9.5pt)[#d], anchor: "east")
  }
  draw.content(P(530, 165), rotate(-90deg, reflow: true, text(size: 10pt)[深度 – m]), anchor: "center")

  // 射线：7.5° 抛物线（底 3000m, 半宽 35km）；15°（底 5500, 半宽 36）；22.5°（底 9300, 半宽 35）
  let ray1 = ()
  let ray2 = ()
  let ray3 = ()
  let rayd = ()
  for i in range(0, 201) {
    let r = 100 * i / 200
    let z1 = 35 + 265 * (0.78 * (r / 35 - 1) * (r / 35 - 1) * 0.28) // 简化抛物线（像素）
    // 直接用深度抛物线：d = dmax * ((r-rm)/rm)^2，到深度 0 截断
    let d1 = 3000 * calc.pow((r - 30) / 30, 2)
    let d2 = 5500 * calc.pow((r - 36) / 36, 2)
    let d3 = 9300 * calc.pow((r - 35) / 35, 2)
    if d1 <= 10000 { ray1.push((R(r), 35 + 265 * d1 / 10000)) }
    if d2 <= 10000 { ray2.push((R(r), 35 + 265 * d2 / 10000)) }
    if d3 <= 10000 { ray3.push((R(r), 35 + 265 * d3 / 10000)) }
  }
  // 额外陡射线（小角度直达 10000m）
  draw.line(P(R(4), 35), P(R(8), 300), stroke: 1.3pt)
  pl(ray1, stroke: 1.8pt)
  pl(ray2, stroke: 1.8pt)
  pl(ray3, stroke: 1.8pt)
  draw.content(P(645, 102), text(size: 9.5pt)[7.5°], anchor: "center")
  draw.content(P(715, 88), text(size: 9.5pt)[15°], anchor: "center")
  draw.content(P(800, 78), text(size: 9.5pt)[22.5°], anchor: "center")
  draw.content(P(548, 388), text(size: 10.5pt)[(a) #h(8pt) z#sub[0] = 200 m], anchor: "center")

  // ================= 下排左图 (b) =================
  draw.line(P(70, 430), P(70, 690), stroke: 1.2pt)
  draw.line(P(70, 558), P(455, 558), stroke: 1.2pt)
  for (lab, g) in (("1.10", 1.10), ("1.05", 1.05), ("1.00", 1.00), ("0.95", 0.95), ("0.90", 0.90)) {
    draw.line(P(70, LBY(g)), P(60, LBY(g)), stroke: 1pt)
    draw.content(P(53, LBY(g)), text(size: 9.5pt)[#lab], anchor: "east")
  }
  for (lab, r) in (("10", 10), ("20", 20), ("30", 30), ("40", 40), ("50", 50), ("60", 60), ("70", 70)) {
    draw.line(P(LB(r), 558), P(LB(r), 567), stroke: 1pt)
    draw.content(P(LB(r), 583), text(size: 9.5pt)[#lab], anchor: "center")
  }
  draw.content(P(265, 605), text(size: 10pt)[距离 – km], anchor: "center")
  // 曲线
  let b0 = ()
  let b75 = ()
  let b15 = ()
  let b225 = ()
  for i in range(0, 201) {
    let r = 75 * i / 200
    // 0°：r<11 为 1，随后竖直升至 1.12
    let v0 = if r < 10.8 { 1.0 } else if r < 11.2 { 1.0 + 0.12 * (r - 10.8) / 0.4 } else { 1.12 }
    b0.push((LB(r), LBY(v0)))
    // 7.5°：缓慢上升，约 r=36 处陡升至 1.12
    let v75 = 1.0 + 0.03 * calc.pow(r / 36, 2) + 0.10 * calc.exp(-calc.pow((r - 38) / 1.4, 2))
    b75.push((LB(r), LBY(calc.min(v75, 1.13))))
    // 15°：下凹 0.97 后回升到 1.03
    let v15 = 1.0 - 0.04 * calc.exp(-calc.pow((r - 26) / 12, 2)) + 0.03 * calc.max(r - 35, 0) / 20
    b15.push((LB(r), LBY(v15)))
    // 22.5°：下降到 0.87 后趋平
    let v225 = 1.0 - 0.135 * calc.pow(r / 55, 1.15)
    b225.push((LB(r), LBY(v225)))
  }
  pl(b0, stroke: 1.8pt)
  pl(b75, stroke: 1.4pt, dash: (7pt, 4pt))
  pl(b15, stroke: 1.5pt, dash: (2pt, 3.5pt))
  pl(b225, stroke: 1.5pt, dash: (9pt, 4pt, 2pt, 4pt))
  draw.content(P(152, 462), text(size: 9.5pt)[0°], anchor: "center")
  draw.content(P(270, 505), text(size: 9.5pt)[7.5°], anchor: "center")
  draw.content(P(292, 598), text(size: 9.5pt)[15°], anchor: "center")
  draw.content(P(290, 650), text(size: 9.5pt)[22.5°], anchor: "center")
  draw.content(P(330, 452), text(size: 9.5pt)[焦散], anchor: "center")
  draw.line(P(250, 462), P(298, 452), stroke: 1pt)
  draw.line(P(298, 452), P(286, 448), stroke: 1pt)
  draw.line(P(298, 452), P(288, 458), stroke: 1pt)

  // ================= 下排右图 =================
  draw.line(P(575, 447), P(575, 707), stroke: 1.2pt)
  draw.line(P(575, 447), P(1005, 447), stroke: 1.2pt)
  draw.line(P(575, 707), P(1005, 707), stroke: 1.2pt)
  for i in range(0, 11) {
    let rr = i * 10
    draw.line(P(R(rr), 707), P(R(rr), 716), stroke: 0.9pt)
    draw.content(P(R(rr), 731), text(size: 9.5pt)[#rr], anchor: "center")
  }
  draw.content(P(790, 755), text(size: 10pt)[距离 – km], anchor: "center")
  for i in range(0, 6) {
    let d = i * 2000
    draw.line(P(575, RB(d)), P(566, RB(d)), stroke: 0.9pt)
    draw.content(P(560, RB(d)), text(size: 9.5pt)[#d], anchor: "east")
  }
  draw.content(P(530, 577), rotate(-90deg, reflow: true, text(size: 10pt)[深度 – m]), anchor: "center")
  // 15° / 22.5° 深射线
  let dr15 = ()
  let dr225 = ()
  for i in range(0, 201) {
    let r = 100 * i / 200
    let d1 = 4500 * calc.pow((r - 35) / 35, 2)
    let d2 = 8500 * calc.pow((r - 35) / 35, 2)
    if d1 <= 10000 { dr15.push((R(r), 447 + 260 * d1 / 10000)) }
    if d2 <= 10000 { dr225.push((R(r), 447 + 260 * d2 / 10000)) }
  }
  draw.line(P(R(3), 447), P(R(8), 707), stroke: 1.3pt)
  pl(dr15, stroke: 1.8pt)
  pl(dr225, stroke: 1.8pt)
  draw.content(P(700, 548), text(size: 9.5pt)[15°], anchor: "center")
  draw.content(P(805, 525), text(size: 9.5pt)[22.5°], anchor: "center")
  // 表面附近的多条折射波（正弦调制）
  for (k, amp, off) in ((0, 25, 490), (1, 34, 470), (2, 22, 505), (3, 30, 480)) {
    let wv = ()
    for i in range(0, 181) {
      let r = 100 * i / 180
      let y = off + amp * calc.sin(2 * calc.pi * r / 62 + k * 1.3) + 0.07 * r
      wv.push((R(r), 447 + 260 * y / 10000 + 0))
    }
    // 用相对深度尺度重画：y 偏移以像素直接给定更接近原图
    wv = ()
    for i in range(0, 181) {
      let r = 100 * i / 180
      let yy = 465 + 0.25 * r + (18 + 6 * k) * calc.sin(2 * calc.pi * r / 58 + k * 1.4)
      wv.push((R(r), yy))
    }
    pl(wv, stroke: 1.5pt)
  }
  draw.content(P(548, 780), text(size: 10.5pt)[(b) #h(8pt) z#sub[0] = 1200 m], anchor: "center")
})
