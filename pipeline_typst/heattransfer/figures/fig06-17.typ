// 图 6.17 湍流管流中 u 等量的脉动（时均量 + 脉动量的定义）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 10.01cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1711
#let ph = 1142
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // ===== 左上：管壁与湍流涡系示意 =====
  // 竖管（弧形壁面）
  let wall = ((65, 330), (75, 200), (100, 120), (150, 80), (220, 55), (300, 45), (450, 42))
  let wl = ()
  for p in wall { wl = wl + (P(p.at(0), p.at(1)),) }
  draw.line(..wl, stroke: 2.4pt)
  draw.line(P(300, 45), P(300, 480), stroke: 2.4pt)
  draw.line(P(300, 45), P(760, 45), stroke: 2.4pt)
  // 外壁与管顶剖面线
  let w2 = ((95, 500), (72, 400), (65, 330), (78, 200), (108, 120), (160, 82))
  let wl2 = ()
  for p in w2 { wl2 = wl2 + (P(p.at(0), p.at(1)),) }
  draw.line(..wl2, stroke: 2.4pt)
  // 顶部水平管壁与剖面线
  draw.line(P(310, 47), P(760, 47), stroke: 4.0pt)
  for k in range(0, 34) {
    let x = 330 + k * 13
    draw.line(P(x, 74), P(x + 12, 48), stroke: 1.2pt)
  }
  draw.line(P(310, 75), P(760, 75), stroke: 2.2pt)
  // 管内湍流涡块（随机卷曲线示意）
  let curls = (
    ((400, 130), (420, 95), (455, 115), (430, 145)),
    ((500, 120), (530, 88), (565, 112), (532, 140)),
    ((630, 110), (665, 85), (705, 118), (672, 150)),
    ((360, 210), (400, 188), (420, 225), (378, 245)),
    ((470, 215), (515, 185), (548, 225), (500, 252)),
    ((610, 208), (660, 180), (690, 222), (640, 255)),
    ((380, 310), (430, 282), (455, 322), (405, 345)),
    ((500, 318), (555, 285), (590, 328), (530, 360)),
    ((640, 310), (690, 280), (725, 320), (675, 350)),
    ((410, 420), (465, 392), (495, 432), (445, 458)),
    ((540, 430), (595, 398), (630, 440), (570, 472)),
    ((680, 420), (740, 390), (760, 435), (700, 468)),
    ((370, 490), (420, 468), (450, 505), (400, 520)),
    ((520, 505), (575, 478), (610, 518), (552, 540)),
    ((670, 500), (725, 478), (760, 520), (702, 540)),
  )
  for c in curls {
    draw.line(P(c.at(0).at(0), c.at(0).at(1)), P(c.at(1).at(0), c.at(1).at(1)), P(c.at(2).at(0), c.at(2).at(1)), P(c.at(3).at(0), c.at(3).at(1)), P(c.at(0).at(0) + 12, c.at(0).at(1) - 6), stroke: 1.6pt)
  }
  // 轴向中心线
  draw.line(P(50, 430), P(1350, 430), stroke: 2.0pt, dash: (34pt, 14pt))
  L(1665, 425, [ℓ], size: 18pt)
  // 左侧流向小箭头（离开管壁的分布）
  // 三个展开示意箭头（简化）
  arrow((150, 550), (120, 640), stroke: 2.2pt)
  arrow((185, 545), (190, 660), stroke: 2.2pt)
  draw.line(P(175, 555), P(200, 605), P(195, 635), stroke: 2.2pt)

  // ===== 右上：u 与 ū 剖面沿径向分布 =====
  // 曲线坐标系：横轴 u，纵轴 r 向下
  arrow((902, 82), (1450, 82), stroke: 3.4pt)
  L(1490, 80, $u " 与 " overline(u)$, size: 16pt)
  draw.line(P(950, 42), P(950, 560), stroke: 3.4pt)
  arrow((950, 470), (950, 610), stroke: 3.4pt)
  L(930, 650, [r], size: 15pt)
  // 实线脉动剖面（自底部中心开始，向上向右）
  let turb = ()
  let base = ((954, 530), (980, 470), (1040, 430), (1090, 405), (1120, 380), (1140, 350), (1160, 320), (1155, 295), (1170, 272), (1158, 250), (1180, 230), (1165, 208), (1190, 190), (1175, 172), (1200, 158), (1225, 145), (1280, 130), (1305, 118), (1230, 112), (1160, 102), (1060, 90), (975, 82))
  for p in base { turb = turb + (P(p.at(0), p.at(1)),) }
  draw.line(..turb, stroke: 2.2pt)
  // 时均剖面 ū（虚线）：光滑曲线
  let mean = ()
  let mpts = ((950, 530), (1000, 480), (1060, 445), (1130, 420), (1180, 400), (1205, 375), (1215, 350), (1215, 320), (1220, 290), (1220, 250), (1235, 220), (1260, 195), (1285, 170), (1275, 140), (1180, 118), (1040, 95), (960, 85))
  for p in mpts { mean = mean + (P(p.at(0), p.at(1)),) }
  draw.line(..mean, stroke: 2.0pt, dash: (12pt, 8pt))
  // 图例：u 与 ū
  draw.line(P(1045, 268), P(1180, 268), stroke: 2.0pt)
  L(1200, 268, [u], size: 13pt, anchor: "start")
  draw.line(P(1045, 330), P(1180, 330), stroke: 2.0pt, dash: (10pt, 7pt))
  L(1200, 330, $overline(u)$, size: 13pt, anchor: "start")

  // ===== 左下：雷诺分解定义 =====
  let eqs = (
    $u = overline(u) + u'$,
    $v = overline(v) + v'$,
    $w = overline(w) + w'$,
    $T = overline(T) + T'$,
    $rho = overline(rho) + rho'$,
  )
  for i in range(0, eqs.len()) {
    L(90, 690 + i * 72, eqs.at(i), size: 16pt, anchor: "start")
  }
  L(150, 1085, [等], size: 15pt)
  draw.line(P(120, 1100), P(190, 1100), stroke: 2.4pt)

  // ===== 右下：u 随 t 的脉动曲线 =====
  // 坐标轴
  arrow((650, 1035), (650, 630), stroke: 3.2pt)
  L(630, 625, [u], size: 15pt)
  arrow((640, 1035), (1510, 1035), stroke: 3.2pt)
  L(1510, 1065, [t], size: 15pt)
  // 时均线 ū
  draw.line(P(650, 755), P(1450, 755), stroke: 2.4pt)
  L(620, 755, $overline(u)$, size: 15pt)
  // 脉动曲线（围绕时均线起伏）
  let fluct = ()
  for i in range(0, 161) {
    let s = i / 160.0
    let x = 660 + 780 * s
    let y = 755 + 28 * calc.sin(s * 13.0) + 16 * calc.sin(s * 31.0 + 0.7) + 22 * calc.sin(s * 53.0 + 1.3) + 30 * calc.sin(s * 5.0 + 0.4)
    // 保证某些区段低于/高于均值
    fluct = fluct + (P(x, calc.max(668, calc.min(1010, y))),)
  }
  draw.line(..fluct, stroke: 2.2pt)
  // u′ 标注与双向箭头
  draw.line(P(1065, 660), P(1065, 690), P(1140, 690), stroke: 1.8pt)
  arrow((1140, 690), (1140, 795), stroke: 2.6pt)
  L(1170, 680, $u'$, size: 15pt)
  arrow((1140, 940), (1140, 820), stroke: 2.6pt)
  draw.circle(P(1140, 880), radius: 4 * u, fill: black, stroke: none)
  L(1170, 900, $u = overline(u) + u'$, size: 15pt)
  // 下方双向箭头到 t 轴
  draw.line(P(1140, 960), P(1140, 1030), stroke: 2.4pt)
  arrow((1140, 965), (1140, 1035), stroke: 2.4pt)
  // 方框说明文字
  draw.rect(P(690, 800), P(990, 940), stroke: 2.2pt)
  L(840, 845, [对于管道中], size: 17pt)
  L(840, 895, [某一特定点], size: 17pt)
})
