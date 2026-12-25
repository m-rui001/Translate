// 图 9.1 Nukiyama 的沸腾滞后环与实验装置
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.52cm, height: 18.67cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1401
#let ph = 1802
#let u = 14.5 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 2.2pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#let ell(cx, cy, rx, ry, n: 40) = {
  let pts = ()
  for i in range(0, n + 1) {
    let a = 2 * calc.pi * i / n
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  pts
}
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // ============ 上半：Nukiyama 实验装置 ============
  // 水槽（粗 U 形）
  draw.line(P(25, 140), P(25, 795), P(860, 795), P(860, 140), stroke: 12pt + rgb("#222"))
  // 液面
  draw.line(P(30, 300), P(840, 300), stroke: 3.6pt)
  // 水位符号（倒三角）
  draw.line(P(640, 290), P(670, 290), P(655, 310), close: true, fill: rgb("#222"), stroke: none)
  draw.line(P(625, 320), P(685, 320), stroke: 2.4pt)
  // 左侧温度计
  draw.line(P(115, 180), P(115, 640), stroke: 4.0pt)
  draw.line(P(102, 180), P(102, 610), stroke: 2.4pt)
  draw.line(P(128, 180), P(128, 610), stroke: 2.4pt)
  draw.line(P(102, 180), P(128, 180), stroke: 2.4pt)
  for k in range(0, 14) {
    draw.line(P(128, 200 + k * 28), P(146, 200 + k * 28), stroke: 2.0pt)
  }
  draw.circle(P(115, 650), radius: 22 * u, fill: rgb("#222"), stroke: rgb("#222"))
  L(55, 155, $T_"sat"$, size: 10.5pt)
  // 两侧电极/夹板（竖直阴影柱）
  for x in (165, 735) {
    draw.rect(P(x, 135), P(x + 42, 780), stroke: 3.4pt, fill: rgb("#d0d0d0"))
    for k in range(0, 22) {
      draw.line(P(x + 4, 150 + k * 28), P(x + 38, 172 + k * 28), stroke: 1.6pt)
    }
  }
  // 顶部导线与电源/电表
  draw.line(P(185, 135), P(185, 82), P(310, 82), stroke: 3.2pt)
  // 电池符号
  draw.line(P(310, 60), P(310, 104), stroke: 3.0pt)
  draw.line(P(330, 70), P(330, 94), stroke: 5.0pt)
  draw.line(P(342, 60), P(342, 104), stroke: 3.0pt)
  draw.line(P(362, 70), P(362, 94), stroke: 5.0pt)
  draw.line(P(362, 82), P(450, 82), stroke: 3.2pt)
  // 电流表 I
  draw.circle(P(485, 82), radius: 38 * u, stroke: 3.2pt, fill: white)
  L(485, 82, [I], size: 11pt)
  draw.line(P(523, 82), P(755, 82), P(755, 135), stroke: 3.2pt)
  // 电压表 E（并联）
  draw.line(P(215, 135), P(215, 165), P(640, 165), P(640, 135), stroke: 3.2pt)
  draw.circle(P(580, 165), radius: 38 * u, stroke: 3.2pt, fill: white)
  L(580, 165, [E], size: 11pt)
  // 底部加热丝
  draw.line(P(210, 610), P(735, 610), stroke: 3.2pt)
  draw.line(P(210, 595), P(210, 625), stroke: 3.2pt)
  draw.line(P(735, 595), P(735, 625), stroke: 3.2pt)
  // 水中气泡（各种形状，用多边形近似）
  let blobs = (
    (280, 330, 22, 26), (300, 480, 18, 20), (310, 560, 20, 16), (400, 340, 26, 18),
    (430, 440, 22, 26), (450, 540, 24, 20), (470, 650, 28, 24), (530, 360, 20, 24),
    (560, 470, 30, 22), (590, 560, 22, 18), (360, 690, 26, 18), (560, 680, 24, 20),
    (660, 380, 20, 24), (675, 500, 22, 16), (690, 600, 18, 20), (620, 310, 20, 16),
  )
  for b in blobs {
    let cx = b.at(0)
    let cy = b.at(1)
    let rx = b.at(2)
    let ry = b.at(3)
    let pts = ()
    for j in range(0, 13) {
      let a = 2 * calc.pi * j / 12.0
      let rr = 1 + 0.18 * calc.sin(3 * a + cx)
      pts.push(P(cx + rx * rr * calc.cos(a), cy + ry * rr * calc.sin(a)))
    }
    draw.line(..pts, close: true, stroke: 2.6pt)
  }
  // 竖直小气泡列
  for k in range(0, 10) {
    draw.circle(P(245, 360 + k * 42), radius: 5 * u, stroke: 2.2pt)
    draw.circle(P(330, 380 + k * 40), radius: 6 * u, stroke: 2.2pt)
    draw.circle(P(515, 370 + k * 44), radius: 5 * u, stroke: 2.2pt)
    draw.circle(P(700, 350 + k * 42), radius: 5 * u, stroke: 2.2pt)
  }
  // Heater wire 标注
  draw.line(P(335, 650), P(300, 700), P(290, 735), stroke: 2.6pt)
  arrow((335, 650), (330, 667), stroke: 2.6pt)
  L(360, 690, [加热丝], size: 11pt, anchor: "start")
  L(360, 735, [$q = E I \/ "加热丝面积"$], size: 11pt, anchor: "start")
  L(440, 850, [Nukiyama 实验], size: 11pt)

  // ============ 右上：校准曲线 ============
  arrow((975, 360), (975, 35), stroke: 3.0pt)
  arrow((975, 360), (1300, 360), stroke: 3.0pt)
  L(935, 55, [$E \/ I = R(T)$], size: 11pt)
  L(1295, 395, [T], size: 10.5pt)
  let cal = ()
  for i in range(0, 31) {
    let s = i / 30.0
    let x = 985 + 260 * s
    let y = 320 - 220 * calc.pow(s, 0.7)
    cal.push((P(x, y)))
  }
  draw.line(..cal, stroke: 3.4pt)
  L(1010, 470, [标定曲线], size: 11pt, anchor: "start")
  L(1010, 515, [由 $E$ 与 $I$ 确定], size: 11pt, anchor: "start")
  L(1010, 560, [$T_"wire"$。], size: 11pt, anchor: "start")

  // ============ 下半：滞后环曲线 ============
  let ox = 115.0
  let oy = 1560.0
  arrow((ox, oy), (ox, 880), stroke: 3.8pt)
  arrow((ox, oy), (1110, oy), stroke: 3.8pt)
  L(48, 1150, [$Delta T = T_"wire" - T_"sat"$], size: 11pt, rot: -90deg)
  L(1070, 1605, [q], size: 12pt)
  L(105, 1600, [0], size: 10.5pt)
  // 主要曲线（带方向箭头）
  // 下支（Nu 沸腾段）：从原点附近向 qmax 方向上升（虚线）→ 回落至 qmin（虚线）
  // 实际形状：
  // 1) 原点 → (240, 1530) → (660, 1510) → 继续到 qmax=(755, 1495)（低过热分支，实线）
  draw.line(P(120, 1550), P(300, 1525), P(650, 1510), P(755, 1485), stroke: 3.4pt)
  arrow((400, 1520), (500, 1515), stroke: 3.6pt)
  // 2) qmax 之后向上弯曲（虚线）到 (250, 1050) 转折
  let das = ()
  for i in range(0, 26) {
    let s = i / 25.0
    let x = 755 - 505 * calc.pow(s, 0.75)
    let y = 1485 - 430 * calc.pow(s, 1.4)
    das.push((P(x, y)))
  }
  draw.line(..das, stroke: 3.4pt, dash: (22pt, 12pt))
  // 转折点 (250, 1055) 向上到 (230, 900)，再向右上到 (960, 980)
  let up = ()
  for i in range(0, 31) {
    let s = i / 30.0
    let x = 250 - 30 * calc.sin(s * calc.pi) + 700 * calc.pow(s, 1.35)
    let y = 1055 - 140 * calc.pow(s, 0.5) * 0.45 + 90 * calc.pow(s, 1.2)
    // 先轻微上升到顶点再缓降
    up.push((P(x, 1035 - 95 * calc.sin(s * calc.pi * 0.9) + 25 * s)))
  }
  draw.line(..up, stroke: 3.4pt)
  // 顶部两支分叉（滞后上升与下降）
  draw.line(P(860, 950), P(1010, 915), stroke: 3.4pt)
  draw.line(P(920, 930), P(1060, 975), stroke: 3.4pt)
  // 方向箭头
  arrow((210, 960), (320, 930), stroke: 3.6pt)
  arrow((330, 925), (480, 945), stroke: 3.6pt)
  arrow((450, 950), (390, 935), stroke: 3.6pt)
  // 竖直辅助虚线与 qmin、qmax 标注
  draw.line(P(235, 1040), P(235, 1560), stroke: 2.6pt, dash: (18pt, 12pt))
  draw.line(P(755, 1485), P(755, 1560), stroke: 2.6pt, dash: (18pt, 12pt))
  L(235, 1610, $q_"min"$, size: 12pt)
  L(755, 1610, $q_"max"$, size: 12pt)
  L(755, 1690, [或], size: 11pt)
  L(755, 1755, $q_"burnout"$, size: 12pt)
  // 竖直长箭头（Nukiyama's experimental result）
  draw.line(P(770, 850), P(770, 1070), stroke: 2.8pt)
  arrow((770, 1060), (770, 850), stroke: 2.8pt)
  draw.line(P(620, 1150), P(770, 1150), stroke: 2.6pt)
  arrow((765, 1150), (770, 1150), stroke: 2.6pt)
  L(820, 1140, [Nukiyama 的], size: 11pt, anchor: "start")
  L(820, 1185, [实验], size: 11pt, anchor: "start")
  L(820, 1230, [结果], size: 11pt, anchor: "start")
  // 猜想虚线分支标注
  draw.line(P(680, 1370), P(600, 1370), P(490, 1320), stroke: 2.8pt)
  arrow((490, 1320), (470, 1310), stroke: 2.8pt)
  L(700, 1360, [其对 $q (Delta T)$ 的猜想，], size: 11pt, anchor: "start")
  L(700, 1405, [当 $Delta T$], size: 11pt, anchor: "start")
  L(700, 1450, [无关时。], size: 11pt, anchor: "start")
})
