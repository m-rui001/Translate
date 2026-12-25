// =====================================================================
// 图 38.2 —— 六状态、两动作的马尔可夫决策过程
// 原图：figures/fig-38-2.png（1109×505）
// 蓝色实线动作（状态序号大致递增）、黑色虚线动作（状态序号大致递减）；
// 每个箭头旁数字为转移概率与奖励；状态 1 为陷阱状态，状态 6 为高奖励状态。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1109
#let H = 505
#let WCM = 15.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let cblue = rgb("#1f35d8")
#let cr = 46

// 蓝色实线弧（末端带箭头）
#let bluearc(pts) = {
  draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(cblue, 1.9pt))
  let a = pts.at(pts.len() - 2)
  let b = pts.last()
  let ang = calc.atan2(b.at(1) - a.at(1), b.at(0) - a.at(0))
  for da in (-26deg, 26deg) {
    draw.line(P(b.at(0), b.at(1)), P(b.at(0) - calc.cos(ang + da) * 12, b.at(1) - calc.sin(ang + da) * 12), stroke: st(cblue, 1.9pt))
  }
}

// 黑色点线弧（末端带箭头）
#let dotarc(pts) = {
  draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 2.1pt, dash: (1.3pt, 3.8pt)))
  let a = pts.at(pts.len() - 2)
  let b = pts.last()
  let ang = calc.atan2(b.at(1) - a.at(1), b.at(0) - a.at(0))
  for da in (-26deg, 26deg) {
    draw.line(P(b.at(0), b.at(1)), P(b.at(0) - calc.cos(ang + da) * 11, b.at(1) - calc.sin(ang + da) * 11), stroke: st(ink, 2.1pt))
  }
}

#let blab(x, y, body, size: 9.8pt) = txt(x, y, body, size: size, fill: cblue)
#let klab(x, y, body, size: 9.4pt) = txt(x, y, body, size: size, fill: ink)

// 平滑拱形弧线：从 a 到 b，sag 为拱高（正向下、负向上）
#let arcpts(a, b, sag, n: 28) = {
  let (ax, ay) = a
  let (bx, by) = b
  range(n + 1).map(k => {
    let t = k / n
    (ax + (bx - ax) * t, ay + (by - ay) * t + sag * calc.sin(calc.pi * t))
  })
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 状态节点 ----
  let nodes = ((113, 145), (113, 360), (333, 360), (553, 360), (773, 360), (993, 360))
  for (i, c) in nodes.enumerate() {
    draw.circle(P(c.at(0), c.at(1)), radius: cr * u, fill: white, stroke: st(ink, 3.0pt))
    txt(c.at(0), c.at(1), str(i + 1), size: 12pt)
  }

  // ---- 状态 1：蓝色自环与黑色点线自环 ----
  bluearc(((84, 111), (61, 84), (55, 55), (72, 35), (97, 38), (112, 60), (105, 96)))
  blab(67, 23, [$1, 1$], size: 10pt)
  dotarc(((141, 109), (163, 82), (193, 74), (216, 90), (207, 115), (149, 120)))
  klab(205, 59, [$1, 1$], size: 10pt)

  // 状态 1 ↔ 2：蓝色向上箭头 2/5, 0
  draw.line(P(113, 314), P(113, 198), stroke: st(cblue, 1.9pt))
  draw.line(P(113, 195), P(106, 208), P(120, 208), fill: cblue, stroke: none, close: true)
  txt(76, 253, [$2\/5, 0$], size: 9.8pt, fill: cblue, angle: 90deg)

  // ---- 状态 2..6 间蓝色转移 ----
  // 相邻状态间的“前进”蓝弧：3/5，0
  for i in range(1, 5) {
    let (x0, y0) = nodes.at(i)
    let (x1, y1) = nodes.at(i + 1)
    let sx = x0 + 32
    let ex = x1 - 32
    let mid = (sx + ex) / 2
    bluearc(arcpts((sx, y0 - 33), (ex, y1 - 33), -42))
    blab(mid, y0 - 92, [$3\/5, 0$], size: 9.5pt)
  }
  // 状态 3..6 向左的蓝弧（2/5；状态 6→5 奖励 10）
  for i in range(1, 5) {
    let (x0, y0) = nodes.at(i)   // 右状态
    let (x1, y1) = nodes.at(i - 1) // 左状态
    let sx = x0 - 31
    let ex = x1 + 31
    let mid = (sx + ex) / 2
    bluearc(arcpts((sx, y0 - 34), (ex, y1 - 34), -142))
    let lab = if i == 4 { [$2\/5, 10$] } else { [$2\/5, 0$] }
    blab(mid, y0 - 192, lab, size: 9.5pt)
  }
  // 状态 6 右侧蓝色自环：3/5，10
  bluearc(((1021, 330), (1052, 294), (1084, 294), (1092, 326), (1078, 357), (1038, 347)))
  blab(1071, 260, [$3\/5, 10$], size: 9.5pt)

  // ---- 状态 2 左侧黑色点线自环（4/5，1）----
  dotarc(((83, 391), (53, 402), (35, 430), (46, 456), (74, 463), (100, 443), (96, 402)))
  klab(40, 478, [$4\/5, 1$], size: 9.4pt)

  // ---- 相邻状态间黑色点线转移 ----
  for i in range(1, 5) {
    let (x0, y0) = nodes.at(i)
    let (x1, y1) = nodes.at(i + 1)
    let sx = x0 + 32
    let ex = x1 - 32
    let mid = (sx + ex) / 2
    // 浅弧：左→右 1/5，1
    dotarc(arcpts((sx, y0 + 35), (ex, y1 + 35), 26))
    klab(mid, y0 + 80, [$1\/5, 1$], size: 9.4pt)
    // 深弧：右→左 4/5，1（5→6 间为 4/5，12）
    dotarc(arcpts((ex, y1 + 35), (sx, y0 + 35), 72))
    let dlab = if i == 4 { [$4\/5, 12$] } else { [$4\/5, 1$] }
    klab(mid, y0 + 126, dlab, size: 9.4pt)
  }
  // 状态 6 右侧黑色点线自环：1/5，12
  dotarc(((1029, 392), (1058, 409), (1074, 435), (1062, 460), (1034, 463), (1010, 442), (1018, 402)))
  klab(1064, 478, [$1\/5, 12$], size: 9.4pt)

  // ---- 状态标注 ----
  // 陷阱状态
  draw.line(P(286, 145), P(176, 145), stroke: st(ink, 1.4pt))
  draw.line(P(171, 145), P(185, 139), P(185, 151), fill: ink, stroke: none, close: true)
  txt(300, 145, [陷阱状态], size: 11pt, anchor: "west")
  // 高奖励状态
  txt(975, 65, [高奖励状态], size: 11pt)
  draw.line(P(965, 94), P(965, 302), stroke: st(ink, 1.4pt))
  draw.line(P(965, 307), P(959, 293), P(971, 293), fill: ink, stroke: none, close: true)

})
