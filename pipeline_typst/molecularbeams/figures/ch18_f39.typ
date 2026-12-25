// 图 18.39　双光子双电离的电子角分布（极坐标，左右两组）
// 左：实验点（黑方块 + 径向误差棒）与拟合红虚线；右：另一组实验数据（黑方块）。
// 极坐标 0° 在右；原图顶部将 270°/90° 叠排，底部另标 270°；下方为两电子球与键合条示意。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1369
#let H = 850
#let w-cm = 15
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#111111")
  let grid = luma(175)
  let red = rgb("#cc1f1f")
  let gstroke = (paint: grid, thickness: 0.55pt, dash: "dotted")

  // ── 极坐标网格与角度标注 ──
  let polar(cx, cy) = {
    // 10 圈同心圆，间距 27 px
    for k in range(1, 11) {
      draw.circle(P(cx, cy), radius: k * 27 * u, stroke: gstroke, fill: none)
    }
    // 12 条辐条（每 30°）
    for a in range(0, 12) {
      let th = a * 30 * 1deg
      let x1 = cx + 270 * calc.cos(th)
      let y1 = cy - 270 * calc.sin(th)
      draw.line(P(cx, cy), P(x1, y1), stroke: gstroke)
    }
  }
  polar(326, 359)
  polar(1047, 359)

  // 角标注（左右两面板各自量取的像素位置）
  let labsL = (
    (0, 626, 358), (30, 593, 216), (60, 488, 111), (120, 168, 112),
    (150, 64, 216), (180, 26, 359), (210, 63, 501), (240, 173, 605),
    (300, 488, 605), (330, 598, 501),
  )
  let labsR = (
    (0, 1348, 359), (30, 1316, 216), (60, 1212, 112), (120, 892, 112),
    (150, 792, 216), (180, 746, 359), (210, 793, 501), (240, 896, 605),
    (300, 1218, 605), (330, 1322, 502),
  )
  for (ang, x, y) in labsL {
    draw.content(P(x, y), text(size: 8.6pt)[#ang#super[°]])
  }
  for (ang, x, y) in labsR {
    draw.content(P(x, y), text(size: 8.6pt)[#ang#super[°]])
  }
  // 顶部叠排的 270° 与 90°，以及底部 270°
  draw.content(P(331, 25), text(size: 8.6pt)[270#super[°]])
  draw.content(P(330, 64), text(size: 8.6pt)[90#super[°]])
  draw.content(P(1054, 25), text(size: 8.6pt)[270#super[°]])
  draw.content(P(1054, 64), text(size: 8.6pt)[90#super[°]])
  draw.content(P(331, 652), text(size: 8.6pt)[270#super[°]])
  draw.content(P(1054, 652), text(size: 8.6pt)[270#super[°]])

  // ── 左面板：实验点（黑方块 + 径向误差棒）──
  let Ldots = (
    (528.5,160.5), (371.5,183.5), (446.9,193.5), (374.5,204.5), (346.5,206.5),
    (289.5,227.5), (514.1,229.5), (299.8,232.3), (169.5,239.5), (523.8,266.7),
    (293.5,271.5), (282.7,285.2), (266.5,290.5), (252.5,300.5), (530.5,303.5),
    (253.7,319.7), (230.5,328.5), (512.5,340.5), (239.5,347.5), (246.5,363.5),
    (496.5,370.5), (227.2,384.3), (254.5,392.5), (474.3,393.8), (275.5,413.5),
    (467.5,418.1), (280.2,432.2), (220.5,434.5), (340.8,448.2), (398.5,450.5),
    (376.7,451.2), (471.2,452.7), (324.9,453.5), (430.5,454.5), (286.3,457.2),
    (304.5,464.5), (362.5,464.5), (417.5,477.5), (406.2,536.2), (396.5,543.5),
  )
  for (x, y) in Ldots {
    let th = calc.atan2(359 - y, x - 326)
    let ex = 9 * calc.cos(th)
    let ey = -9 * calc.sin(th)
    draw.line(P(x - ex, y - ey), P(x + ex, y + ey), stroke: 0.7pt + ink)
    draw.rect(P(x - 3.2, y - 3.2), P(x + 3.2, y + 3.2), fill: ink, stroke: none)
  }

  // ── 左面板：红色虚线拟合曲线（按原图每 10° 量取的 r(θ) 闭合曲线）──
  let redprof = (
    (5, 113), (15, 117), (25, 124), (35, 138), (45, 156), (55, 202), (65, 199),
    (75, 178), (85, 161), (95, 144), (105, 136), (115, 141), (125, 154),
    (135, 177), (145, 201), (155, 219), (165, 221), (175, 230), (185, 243),
    (195, 252), (205, 262), (215, 252), (225, 223), (235, 199), (245, 167),
    (255, 162), (265, 176), (275, 186), (285, 194), (295, 194), (305, 157),
    (315, 134), (325, 118), (335, 112), (345, 110), (355, 110),
  )
  let rp = ()
  for (a, r) in redprof {
    let t = a * 1deg
    rp.push((326 + r * calc.cos(t), 359 - r * calc.sin(t)))
  }
  rp.push(rp.at(0))
  let N = rp.len()
  let sm = ()
  for i in range(1, N - 2) {
    let p0 = rp.at(i - 1)
    let p1 = rp.at(i)
    let p2 = rp.at(i + 1)
    let p3 = rp.at(i + 2)
    for j in range(0, 4) {
      let t = j / 4
      let t2 = t * t
      let t3 = t2 * t
      let f(k) = 0.5 * ((2 * p1.at(k)) + (-p0.at(k) + p2.at(k)) * t + (2 * p0.at(k) - 5 * p1.at(k) + 4 * p2.at(k) - p3.at(k)) * t2 + (-p0.at(k) + 3 * p1.at(k) - 3 * p2.at(k) + p3.at(k)) * t3)
      sm.push((f(0), f(1)))
    }
  }
  sm.push(rp.at(N - 2))
  let on = true
  let acc = 0.0
  for i in range(1, sm.len()) {
    let a = sm.at(i - 1)
    let b = sm.at(i)
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let L = calc.sqrt(dx * dx + dy * dy)
    let pos = 0.0
    while pos < L {
      let lim = if on { 11.0 - acc } else { 6.0 - acc }
      let e = calc.min(L, pos + lim)
      if on {
        let pa = (a.at(0) + dx * pos / L, a.at(1) + dy * pos / L)
        let pb = (a.at(0) + dx * e / L, a.at(1) + dy * e / L)
        draw.line(P(pa.at(0), pa.at(1)), P(pb.at(0), pb.at(1)), stroke: (paint: red, thickness: 1.7pt, cap: "round"))
      }
      if e - pos > lim - 0.01 {
        pos = e
        acc = 0.0
        on = not on
      } else {
        acc = acc + (e - pos)
        pos = e
      }
    }
  }

  // ── 右面板：实验点（黑方块，无误差棒）──
  let Rdots = (
    (1143.5,170.5), (1104.5,179.5), (1071.5,187.5), (1167.7,197.8),
    (1043.8,208.2), (1020.5,222.1), (935.5,234.5), (971.5,234.5),
    (1000.5,235.5), (890.8,240.3), (1159.5,254.5), (855.5,262.5),
    (1171.5,276.5), (839.5,298.5), (1165.9,305.5), (1171.2,326.2),
    (813.5,334.5), (1161.5,346.5), (1161.5,364.5), (808.5,378.1),
    (1175.8,388.2), (1179.5,412.5), (1153.5,423.5), (802.5,424.1),
    (1143.9,443.5), (805.8,472.8), (1150.1,489.5), (802.5,500.5),
    (987.5,504.5), (840.5,508.1), (943.5,518.5), (1013.5,520.5),
    (891.5,522.5), (1040.5,539.5), (1143.9,543.5), (1108.5,549.5),
    (1073.5,550.5),
  )
  for (x, y) in Rdots {
    draw.circle(P(x, y), radius: 4.2 * u, fill: ink, stroke: none)
  }

  // ── 下方两个电子球示意（左组 + 右组偏移 724 px）──
  let sphere-pair(dx) = {
    // 两球之间的红色光晕
    draw.rect(P(296 + dx, 694), P(462 + dx, 784), fill: rgb("#f2c0c0"), stroke: none)
    // 黑球与红球
    draw.circle(P(197 + dx, 738), radius: 95 * u, fill: rgb("#111111"), stroke: none)
    draw.circle(P(430 + dx, 738), radius: 95 * u, fill: red, stroke: none)
    // 三根键合条：左侧深色、右侧红色
    for yb in (720.5, 749.5, 777.5) {
      draw.line(P(300 + dx, yb), P(378 + dx, yb), stroke: (paint: rgb("#222222"), thickness: 1.4pt))
      draw.line(P(378 + dx, yb), P(470 + dx, yb), stroke: (paint: rgb("#b81c1c"), thickness: 1.4pt))
    }
  }
  sphere-pair(0)
  sphere-pair(724)
})
