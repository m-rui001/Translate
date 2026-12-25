// =====================================================================
// 图 2.6 —— 呼吸周期（CeTZ 手绘矢量重绘）
// 原图：figures/fig2.6.png（1500×1403 px）
// 左侧：受试者经口含器连接肺量计，胸膜腔压力 P1（肺尖侧）与 P2（肺底侧）；
// 右侧自上而下四幅同步曲线：肺容积、胸膜腔内压、气流、肺泡压。
// 竖直虚线划分吸气（Inspiration）与呼气（Expiration）两相；
// 胸膜腔内压面板中阴影区表示吸气/呼气两相的滞后，标出 A、B、B′、C 四点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1403
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#f0f0f0")
#let INK = rgb("#111111")
#let MAR = rgb("#662022")
#let SHADE = rgb("#dcc6c4")
#let GRAY = rgb("#9a9a9a")

#let t(x, y, body, size: 10pt, fill: INK, anchor: "center", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}
#let pl(pts, col: INK, th: 1pt, dash: none) = {
  let st = if dash == none { (paint: col, thickness: th) } else { (paint: col, thickness: th, dash: dash) }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
}
#let cr(pts, n: 14) = {
  let out = ()
  for i in range(pts.len() - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = if i + 2 < pts.len() { pts.at(i + 2) } else { pts.at(i + 1) }
    for k in range(n) {
      let s = k / n
      let s2 = s * s
      let s3 = s2 * s
      let f(a0, a1, a2, a3) = 0.5 * (2 * a1 + (-a0 + a2) * s + (2 * a0 - 5 * a1 + 4 * a2 - a3) * s2 + (-a0 + 3 * a1 - 3 * a2 + a3) * s3)
      out.push((f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  out.push(pts.at(pts.len() - 1))
  out
}
#let arrow(a, b, col: MAR, th: 4pt) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: col, thickness: th), mark: (end: (symbol: ">", fill: col)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 左侧人体与肺量计示意 ----------
  // 头部（侧面轮廓的简化闭合曲线）
  let head = ((235, 215), (200, 250), (195, 310), (215, 360), (255, 385), (300, 380), (345, 370), (368, 350), (350, 320), (360, 295), (400, 285), (395, 260), (350, 245), (330, 215), (290, 200))
  draw.line(..cr(head, n: 10).map(p => P(p.at(0), p.at(1))), close: true, stroke: (paint: INK, thickness: 3pt))
  // 颈部与躯干
  pl(((260, 385), (245, 425), (225, 470)), col: INK, th: 3pt)
  pl(((330, 375), (345, 430), (365, 470)), col: INK, th: 3pt)
  pl(((225, 470), (175, 560), (160, 680), (168, 760), (190, 785), (300, 785), (395, 765), (410, 680), (400, 560), (365, 470)), col: INK, th: 3pt)
  // 膈肌
  pl(((190, 700), (240, 675), (300, 670), (370, 690), (405, 710)), col: INK, th: 2.4pt)
  // 气管与支气管
  pl(((385, 290), (310, 300), (275, 330), (262, 420), (262, 520)), col: INK, th: 3pt)
  draw.line(P(262, 520), P(230, 565), P(215, 590), stroke: (paint: INK, thickness: 2.6pt))
  draw.line(P(262, 520), P(285, 560), P(310, 585), stroke: (paint: INK, thickness: 2.6pt))
  // 虚线：气道 → 肺底肺泡
  pl(((288, 565), (325, 705)), col: INK, th: 1.6pt, dash: (5pt, 5pt))
  draw.circle(P(332, 728), radius: 24 * u, fill: rgb("#e8e2e2"), stroke: 2.4pt + INK)
  // 口含器与肺量计
  pl(((385, 285), (470, 290), (520, 290), (520, 215)), col: INK, th: 3pt)
  // 肺量计（钟罩 + 水槽）
  let dome = ((480, 270), (490, 235), (520, 218), (552, 222), (575, 250), (580, 300), (580, 370), (478, 370))
  draw.line(..cr(dome, n: 8).map(p => P(p.at(0), p.at(1))), close: true, stroke: (paint: INK, thickness: 3pt))
  pl(((478, 300), (580, 300)), col: INK, th: 2.4pt)
  // 水波（浅蓝灰）
  let wave = ()
  for i in range(21) {
    let x = 480 + i * 5
    wave.push((x, 292 + 8 * calc.sin(i * 1.2)))
  }
  pl(wave, col: rgb("#9aa4ae"), th: 2.4pt)
  // 钟罩上方小管与指示箭头
  pl(((500, 220), (500, 165), (540, 165)), col: INK, th: 2.6pt)
  draw.circle(P(540, 165), radius: 12 * u, fill: BG, stroke: 2.4pt + INK)
  arrow((600, 225), (680, 190), col: MAR, th: 5pt)

  // 左侧 P1/P2 括号与向下箭头
  t(35, 405, [P#sub[1]], size: 15pt, anchor: "east")
  t(35, 690, [P#sub[2]], size: 15pt, anchor: "east")
  pl(((60, 385), (95, 385), (95, 370)), col: INK, th: 2pt)
  pl(((60, 425), (95, 425), (95, 410)), col: INK, th: 2pt)
  pl(((95, 370), (95, 710)), col: INK, th: 2.4pt)
  pl(((60, 670), (95, 670), (95, 655)), col: INK, th: 2pt)
  pl(((60, 710), (95, 710), (95, 695)), col: INK, th: 2pt)
  // 灰色向下箭头（示压力梯度方向）
  pl(((118, 350), (118, 540)), col: GRAY, th: 5pt)
  draw.line(P(104, 510), P(118, 552), P(132, 510), stroke: (paint: GRAY, thickness: 5pt))

  // 由人体指向右侧曲线的三条箭头
  arrow((415, 560), (690, 610), col: MAR, th: 5pt)
  arrow((345, 760), (700, 1090), col: MAR, th: 5pt)
  arrow((395, 300), (710, 300), col: MAR, th: 5pt)

  // ---------- 右侧四联图框架 ----------
  let xl = 755
  let xr = 1192
  let y0 = 98
  let y1 = 415
  let y2 = 752
  let y3 = 1068
  let y4 = 1400
  pl(((xl, y0), (xl, y4)), col: INK, th: 3pt)
  pl(((xr, y0), (xr, y4)), col: INK, th: 3pt)
  pl(((xl, y0), (xr, y0)), col: INK, th: 3pt)
  pl(((xl, y1), (xr, y1)), col: INK, th: 3pt)
  pl(((xl, y2), (xr, y2)), col: INK, th: 3pt)
  pl(((xl, y3), (xr, y3)), col: INK, th: 3pt)
  // 吸/呼气分界竖虚线
  pl(((970, 85), (970, 1400)), col: INK, th: 2.6pt, dash: (14pt, 10pt))
  t(865, 55, [吸气], size: 10.5pt)
  t(1100, 55, [呼气], size: 10.5pt)

  // ---------- 第 1 面板：肺容积 ----------
  let vol = ()
  for i in range(81) {
    let x = xl + (xr - xl) * i / 80
    let s = calc.sin(calc.pi * (x - xl) / (xr - xl))
    vol.push((x, 98 + 269 * s * s))
  }
  pl(vol, col: MAR, th: 4pt)
  for (y, s) in ((98, "0"), (160, "0.1"), (222, "0.2"), (285, "0.3"), (345, "0.4")) {
    pl(((xl - 14, y), (xl, y)), col: INK, th: 2.4pt)
    t(xl - 30, y + 2, s, size: 9pt, anchor: "east")
  }
  t(1330, 268, [容积], size: 11pt, weight: "bold")
  t(1330, 322, [(L)], size: 11pt, weight: "bold")

  // ---------- 第 2 面板：胸膜腔内压 ----------
  // 吸气相两条曲线之间的阴影（滞后）
  let ins-solid = cr(((755, 452), (800, 655), (850, 722), (905, 742), (968, 747)), n: 14)
  let ins-dash = cr(((755, 452), (815, 590), (868, 690), (920, 735), (968, 747)), n: 14)
  let poly = ins-solid + ins-dash.slice(0, ins-dash.len() - 1).rev()
  draw.line(..poly.map(p => P(p.at(0), p.at(1))), close: true, fill: SHADE, stroke: none)
  pl(ins-solid, col: MAR, th: 3.6pt)
  pl(ins-dash, col: MAR, th: 3.6pt, dash: (12pt, 9pt))
  // 呼气相两条曲线之间的阴影
  let exp-solid = cr(((968, 747), (1020, 700), (1080, 585), (1145, 490), (1192, 455)), n: 14)
  let exp-dash = cr(((968, 747), (1035, 720), (1105, 645), (1160, 550), (1192, 455)), n: 14)
  let poly2 = exp-solid + exp-dash.slice(0, exp-dash.len() - 1).rev()
  draw.line(..poly2.map(p => P(p.at(0), p.at(1))), close: true, fill: SHADE, stroke: none)
  pl(exp-solid, col: MAR, th: 3.6pt)
  pl(exp-dash, col: MAR, th: 3.6pt, dash: (12pt, 9pt))
  // 刻度与标注点
  for (y, s) in ((450, "−5"), (525, "−6"), (600, "−7"), (675, "−8")) {
    pl(((xl - 14, y), (xl, y)), col: INK, th: 2.4pt)
    t(xl - 30, y + 2, s, size: 9pt, anchor: "east")
  }
  for (x, y, lab, dx, dy) in ((755, 450, "一个", 28, -30), (838, 632, "B", 28, 2), (797, 713, "B'", -32, 24), (968, 747, "C", -32, -32)) {
    draw.circle(P(x, y), radius: 10 * u, fill: INK, stroke: none)
    t(x + dx, y + dy, lab, size: 11.5pt)
  }
  t(1335, 510, [胸膜腔内], size: 11pt, weight: "bold")
  t(1335, 566, [压力], size: 11pt, weight: "bold")
  t(1335, 624, [(cm H#sub[2]O)], size: 10.5pt, weight: "bold")

  // ---------- 第 3 面板：气流 ----------
  pl(((xl, 855), (xr, 855)), col: INK, th: 2.2pt, dash: (6pt, 7pt))
  let flow = ()
  for i in range(81) {
    let x = xl + (xr - xl) * i / 80
    let a = 2 * calc.pi * (x - xl) / (xr - xl)
    flow.push((x, 855 + 92 * calc.sin(a)))
  }
  pl(flow, col: MAR, th: 4pt)
  for (y, s) in ((855, "0"), (776, "0.5"), (950, "−0.5")) {
    pl(((xl - 14, y), (xl, y)), col: INK, th: 2.4pt)
    t(xl - 30, y + 2, s, size: 9pt, anchor: "east")
  }
  t(1335, 860, [流量], size: 11pt, weight: "bold")
  t(1335, 918, [(L/秒)], size: 11pt, weight: "bold")

  // ---------- 第 4 面板：肺泡压 ----------
  pl(((xl, 1238), (xr, 1238)), col: INK, th: 2.2pt, dash: (6pt, 7pt))
  let palv = ()
  for i in range(81) {
    let x = xl + (xr - xl) * i / 80
    let a = 2 * calc.pi * (x - xl) / (xr - xl)
    palv.push((x, 1238 + 90 * calc.sin(a)))
  }
  pl(palv, col: MAR, th: 4pt)
  for (y, s) in ((1238, "0"), (1148, "1"), (1328, "−1")) {
    pl(((xl - 14, y), (xl, y)), col: INK, th: 2.4pt)
    t(xl - 30, y + 2, s, size: 9pt, anchor: "east")
  }
  t(1335, 1112, [肺泡], size: 11pt, weight: "bold")
  t(1335, 1168, [压力], size: 11pt, weight: "bold")
  t(1335, 1226, [(cm H#sub[2]O)], size: 10.5pt, weight: "bold")
})
