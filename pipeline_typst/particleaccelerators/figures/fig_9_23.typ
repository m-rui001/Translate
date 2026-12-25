// 图 9.20  SATURNE 2 同步加速器及实验区平面图（含质谱仪 SPES I–IV、注入器、束线）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 10.0cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt)
#let W = 1358
#let H = 906
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
// 粗黑束线块
#let rrect(cx, cy, w, h, ang: 0deg, fill: black, stroke: none) = {
  let cs = calc.cos(ang); let sn = calc.sin(ang)
  let pts = ((-w/2, -h/2), (w/2, -h/2), (w/2, h/2), (-w/2, h/2))
  draw.line(..pts.map(p => P(cx + p.at(0) * cs - p.at(1) * sn, cy + p.at(0) * sn + p.at(1) * cs)), close: true, fill: fill, stroke: stroke)
}
#let blk(x, y, w, h, ang: 0deg) = rrect(x, y, w, h, ang: ang, fill: black, stroke: none)
#let lab(x, y, t, size: 6.5pt) = draw.content(P(x, y), anchor: "center", text(size, weight: "bold")[#t])
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ============ 大厅建筑轮廓（浅灰细线） ============
  let wall = rgb("#9a9a9a")
  // 上部主环大厅
  draw.line(P(230, 120), P(700, 120), P(760, 180), P(820, 180), P(820, 330), P(1000, 380), P(1120, 420),
    P(1140, 560), P(1140, 700), P(1050, 760), P(900, 760), P(880, 680), P(820, 640), P(820, 560),
    P(760, 520), P(760, 420), P(700, 420), P(640, 480), P(560, 480), P(520, 420), P(430, 380),
    P(430, 340), P(300, 340), P(250, 300), P(230, 240), P(230, 120), stroke: (paint: wall, thickness: 0.6pt))
  // 五边形/多边形外围建筑
  draw.line(P(880, 700), P(1000, 860), P(1350, 860), P(1350, 640), P(1140, 640), stroke: (paint: wall, thickness: 0.6pt))
  draw.line(P(100, 380), P(100, 760), P(260, 780), P(500, 780), P(520, 700), P(430, 620), P(430, 380),
    stroke: (paint: wall, thickness: 0.6pt))
  // 局部斜线填充块（屏蔽墙）
  draw.line(P(430, 520), P(540, 470), P(600, 560), P(540, 640), P(430, 620), close: true, fill: rgb("#d6d6d6"), stroke: (paint: wall, thickness: 0.5pt))
  draw.line(P(960, 640), P(1040, 700), P(1010, 800), P(900, 780), close: true, fill: rgb("#d6d6d6"), stroke: (paint: wall, thickness: 0.5pt))
  // ============ 主环（上部，双同心圆 + 扇形磁铁） ============
  let cx = 600
  let cy = 200
  draw.circle(P(cx, cy), radius: 172 * u, stroke: (paint: black, thickness: 1pt), fill: none)
  draw.circle(P(cx, cy), radius: 166 * u, stroke: (paint: black, thickness: 0.5pt), fill: none)
  // 内环（带斜线填充）
  draw.circle(P(cx, cy), radius: 128 * u, stroke: (paint: black, thickness: 1pt), fill: rgb("#ececec"))
  draw.circle(P(cx, cy), radius: 100 * u, stroke: (paint: black, thickness: 0.8pt), fill: white)
  // 环内扇形磁铁与小块（12 个 FODO 周期的小矩形沿外环分布）
  for k in range(24) {
    let a = k * 15deg
    let px = cx + 148 * calc.cos(a)
    let py = cy + 148 * calc.sin(a)
    let w = if calc.even(k) { 20 } else { 9 }
    let h = if calc.even(k) { 8 } else { 5 }
    rrect(px, py, w, h, ang: -k * 15deg, fill: black, stroke: none)
  }
  // 环顶部缺口/直节
  draw.rect(P(572, 22), P(628, 52), fill: white, stroke: (paint: black, thickness: 0.6pt))
  // ============ 注入器（左上）：C、INJ. 与注入束线 ============
  draw.rect(P(84, 98), P(152, 140), fill: black, stroke: none)
  lab(36, 112, [C])
  draw.rect(P(132, 190), P(184, 214), fill: black, stroke: none)
  lab(104, 222, [INJ.])
  // 注入束线（黑色粗段 + 虚线）
  draw.line(P(184, 200), P(330, 178), stroke: (paint: black, thickness: 2.2pt))
  draw.line(P(330, 178), P(440, 168), stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  draw.rect(P(252, 178), P(280, 192), fill: black, stroke: none)
  draw.rect(P(206, 222), P(232, 260), fill: rgb("#b5b5b5"), stroke: (paint: black, thickness: 0.5pt))
  // 比例尺（左中）
  draw.line(P(0, 305), P(368, 305), stroke: (paint: black, thickness: 1pt))
  for k in range(7) {
    let x = k * 60
    draw.line(P(x, 298), P(x, 312), stroke: (paint: black, thickness: 0.7pt))
    draw.content(P(x, 285), anchor: "center", text(6pt)[#(k * 5)])
  }
  draw.content(P(380, 302), anchor: "west", text(8pt)[m])
  // 指北针
  draw.line(P(1208, 190), P(1198, 300), P(1208, 282), P(1218, 300), close: true, fill: white, stroke: (paint: black, thickness: 0.8pt))
  draw.content(P(1208, 160), anchor: "center", text(13pt, weight: "bold")[N])
  // ============ 束线走廊：黑色磁铁块沿各方向排列 ============
  // SPES I 线（自环底向下偏左）
  for k in range(8) {
    blk(700 - k * 12, 360 + k * 28, 22, 10, ang: -60deg)
  }
  lab(560, 398, [6])
  lab(700, 362, [SPES I], size: 10pt)
  draw.line(P(560, 440), P(560, 560), stroke: (paint: black, thickness: 0.7pt, dash: "dashed"))
  // SPES IV 线（左下，长束线）
  for k in range(9) {
    blk(505 - k * 30, 500 + k * 26, 26, 11, ang: 42deg)
  }
  lab(282, 540, [SPES IV], size: 12pt)
  lab(222, 692, [4GeV], size: 8pt)
  lab(56, 692, [4Gev/c], size: 8pt)
  lab(320, 790, [NUCLEON-NUCLEON], size: 9pt)
  lab(470, 700, [TEST 8], size: 8pt)
  lab(250, 410, [Elec 9 TEST], size: 7pt)
  // SPES III / SPES II 线（右下）
  for k in range(10) {
    blk(870 + k * 18, 480 + k * 20, 24, 11, ang: -45deg)
  }
  lab(1110, 692, [SPES III], size: 8.5pt)
  lab(1094, 790, [SPES II], size: 7.5pt)
  lab(1200, 745, [3])
  draw.rect(P(1140, 692), P(1218, 720), fill: black, stroke: none)
  lab(1050, 738, [H.E], size: 9pt)
  lab(1046, 790, [4])
  lab(980, 448, [SPES V], size: 8pt)
  lab(1172, 400, [Elec B.E], size: 7.5pt)
  lab(966, 470, [B.E], size: 10pt)
  lab(1150, 590, [Elec SPES], size: 8pt)
  lab(836, 560, [B.E], size: 10pt)
  lab(560, 590, [2])
  lab(500, 560, [SPES I], size: 10pt)
  lab(500, 760, [Elec SPES I], size: 8pt)
  lab(596, 800, [Elec], size: 8pt)
  lab(604, 750, [SPES I], size: 8pt)
  // 环右侧引出通道黑块
  for k in range(4) {
    blk(820 - k * 4, 370 + k * 26, 24, 14, ang: 55deg)
  }
  // 左中 SPES V 束线
  for k in range(5) {
    blk(790 - k * 28, 490 + k * 12, 22, 10, ang: -25deg)
  }
})
