// 图 8.13 各种物体上的凝结；(a) 竖直板/圆柱 (b) 轴对称物体 (c) 异形柱
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15.00cm, height: 18.28cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1668
#let ph = 2149
#let u = 14.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 2.2pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // ============ (a) 竖直平板或竖直圆柱 ============
  // 竖轴虚线
  draw.line(P(175, 70), P(175, 880), stroke: 1.8pt, dash: (16pt, 10pt))
  // 壁面竖线 + 剖面线
  draw.line(P(295, 395), P(295, 830), stroke: 4.0pt)
  for k in range(0, 30) {
    let y = 410 + k * 14
    draw.line(P(295, y), P(315, y - 12), stroke: 1.6pt)
  }
  // 凝结液膜：右侧弯曲曲面（扇形展开）
  let film = ((295, 395), (500, 200), (640, 120), (760, 330), (700, 620), (540, 760), (380, 850), (295, 830))
  let fl = ()
  for p in film { fl.push(P(p.at(0), p.at(1))) }
  draw.line(..fl, stroke: 3.2pt)
  // 液膜上的母线
  for k in range(0, 5) {
    let x = 390 + k * 68
    let ytt = 330 - k * 38
    draw.line(P(x, ytt), P(x - 25, 500 + k * 70), P(x - 32, 760), stroke: 2.0pt)
  }
  // R=constant, δ << R 标注
  L(440, 165, [R = 常数], size: 15pt)
  L(390, 210, [$>> delta$], size: 15pt)
  draw.line(P(410, 195), P(480, 230), P(585, 175), stroke: 2.0pt)
  arrow((480, 230), (560, 195), stroke: 2.0pt)
  // 坐标系 x=0, y=0 与箭头
  L(80, 250, [x = 0], size: 14pt)
  draw.line(P(170, 260), P(295, 390), stroke: 2.0pt)
  arrow((250, 350), (330, 400), stroke: 2.2pt)
  L(265, 280, [y = 0], size: 14pt)
  arrow((330, 405), (560, 470), stroke: 2.4pt)
  L(585, 480, [y], size: 15pt)
  // δ(x) 标注
  L(460, 570, [$delta (x)$], size: 15pt)
  draw.line(P(470, 555), P(420, 530), P(420, 480), stroke: 2.0pt)
  arrow((420, 530), (390, 510), stroke: 2.0pt)
  // g_e 与 x 箭头
  arrow((470, 750), (470, 850), stroke: 2.4pt)
  L(510, 835, $g_e$, size: 15pt)
  arrow((225, 720), (225, 880), stroke: 2.4pt)
  L(250, 870, [x], size: 15pt)
  L(360, 1000, [a) 竖直板或竖直圆柱], size: 16pt, anchor: "start")

  // ============ (b) 轴对称物体 ============
  // 轴线（竖直虚线）
  draw.line(P(1040, 85), P(1040, 700), stroke: 1.8pt, dash: (16pt, 10pt))
  // 主体：球头形顶部 + 底部圆柱（简化为卵形轮廓 + 内部虚线液膜层）
  let body = ((1040, 120), (1180, 150), (1280, 280), (1310, 450), (1310, 600), (1290, 700))
  // 外轮廓（粗线，右侧）
  draw.line(P(1040, 120), P(1170, 150), P(1260, 270), P(1290, 430), P(1290, 700), stroke: 4.4pt)
  // 左侧被截开：显示内部剖面
  draw.line(P(1040, 120), P(960, 190), P(915, 340), P(905, 520), P(915, 610), stroke: 3.6pt)
  // 顶部内层（虚线）
  draw.line(P(1040, 145), P(1140, 180), P(1220, 280), P(1240, 420), P(1240, 620), stroke: 2.2pt, dash: (12pt, 8pt))
  // 壁面剖面（左半剖开波纹）
  draw.line(P(915, 340), P(975, 355), P(980, 620), stroke: 2.4pt)
  // 底部开口端椭圆
  let bot = ()
  for i in range(0, 31) {
    let a = 2 * calc.pi * i / 30.0
    bot.push(P(1100 + 190 * calc.cos(a), 690 + 34 * calc.sin(a)))
  }
  draw.line(..bot, stroke: 3.4pt)
  // 底端阴影剖面
  for k in range(0, 12) {
    draw.line(P(980 + k * 16, 670 + (if calc.even(k) { 18 } else { -8 })), P(1040 + k * 16, 705), stroke: 1.8pt)
  }
  // 标注
  L(760, 70, [凝结液], size: 15pt) 
  L(760, 110, [膜], size: 15pt)
  arrow((860, 120), (920, 210), stroke: 2.2pt)
  L(680, 230, [$delta (x)$], size: 15pt)
  arrow((745, 235), (850, 235), stroke: 2.2pt)
  L(960, 50, [x = 0], size: 14pt)
  // x 弧形箭头与 g(x)
  let arc = ()
  for i in range(0, 16) {
    let a = -calc.pi / 3 + calc.pi / 2 * i / 15.0
    arc.push(P(1250 + 180 * calc.cos(a), 130 + 180 * calc.sin(a)))
  }
  draw.line(..arc, stroke: 2.4pt)
  arrow((arc.at(7).at(0), arc.at(7).at(1)), (arc.at(8).at(0), arc.at(8).at(1)), stroke: 2.4pt)
  L(1310, 190, [x], size: 14pt)
  L(1470, 120, $g(x)$, size: 15pt)
  arrow((1420, 120), (1470, 180), stroke: 2.4pt)
  arrow((1470, 180), (1455, 255), stroke: 2.4pt)
  L(1420, 430, [R = R(x)], size: 15pt)
  L(1450, 475, [$>> delta$], size: 15pt)
  L(770, 1000, [b) 轴对称体], size: 16pt, anchor: "start")

  // ============ (c) 异形柱 ============
  // 竖轴虚线
  draw.line(P(205, 1180), P(205, 1830), stroke: 1.8pt, dash: (16pt, 10pt))
  L(80, 1320, [竖直轴], size: 15pt, rot: -90deg)
  // 异形柱：倾斜椭圆头 + 倾斜长圆柱体，外披液膜
  // 前端椭圆（大）与后端椭圆（小，透视）
  let ell(cx, cy, rx, ry, rot: 0deg, n: 48) = {
    let pts = ()
    for i in range(0, n + 1) {
      let a = 2 * calc.pi * i / n
      let xx = rx * calc.cos(a)
      let yy = ry * calc.sin(a)
      let xr = xx * calc.cos(rot) - yy * calc.sin(rot)
      let yr = xx * calc.sin(rot) + yy * calc.cos(rot)
      pts.push(P(cx + xr, cy + yr))
    }
    pts
  }
  // 柱体轮廓（从大椭圆 (660,1560) 到小椭圆 (1280,1240)）
  draw.line(..ell(660, 1560, 195, 290, rot: calc.pi / 2 + 0.2), stroke: 4.2pt)
  draw.line(..ell(1280, 1240, 105, 150, rot: calc.pi / 2 + 0.2), stroke: 4.2pt)
  draw.line(P(520, 1290), P(1170, 1090), stroke: 4.2pt)
  draw.line(P(795, 1730), P(1345, 1380), stroke: 4.2pt)
  // 液膜外轮廓（虚线在外侧）
  draw.line(P(470, 1220), P(1120, 1010), stroke: 2.4pt)
  draw.line(P(450, 1350), P(560, 1790), P(760, 1795), stroke: 2.4pt)
  draw.line(P(750, 1840), P(1320, 1450), P(1420, 1340), stroke: 2.4pt)
  // 膜表面母线
  for k in range(0, 7) {
    let x = 560 + k * 95
    let ytt = 1290 - k * 42
    draw.line(P(x, ytt), P(x - 45, ytt + 160), stroke: 1.8pt)
  }
  // 标注
  L(520, 1180, [R = $infinity$], size: 15pt)
  draw.line(P(420, 1230), P(510, 1250), P(660, 1320), stroke: 2.2pt)
  L(540, 1180, [x = 0], size: 14pt)
  draw.line(P(540, 1220), P(560, 1320), stroke: 1.8pt)
  arrow((580, 1400), (750, 1450), stroke: 2.4pt)
  L(755, 1445, [$g(x)$], size: 15pt)
  L(500, 1610, [$delta (x)$], size: 15pt)
  arrow((505, 1595), (620, 1620), stroke: 2.2pt)
  L(740, 1710, [x], size: 15pt)
  // 竖直向下 g_e
  arrow((1540, 1380), (1540, 1700), stroke: 2.6pt)
  L(1620, 1445, [地面常重力], size: 15pt)
  L(1620, 1495, [重力 $g_e$], size: 15pt)
  L(1050, 1870, [c) 形状不规则的圆柱], size: 16pt, anchor: "start")
})
