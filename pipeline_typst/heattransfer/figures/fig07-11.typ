// 图 7.11 横掠圆柱的流体流动区域（六个 Re_D 范围）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13cm, height: 17.31cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1521
#let ph = 2027
#let u = 13.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.5pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
// 圆柱（斜剖面线）
#let cyl(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, stroke: 3.6pt, fill: white)
  for k in range(-20, 21) {
    let d = k * 8.0
    let seg = ()
    for j in range(0, 61) {
      let t = -r * 1.5 + j * (3 * r / 60.0)
      let x = cx + t
      let y = cy + t - d
      let rr = calc.sqrt((x - cx) * (x - cx) + (y - cy) * (y - cy))
      if rr < r - 4 { seg.push((x, y)) }
    }
    if seg.len() > 1 {
      let pts = ()
      for p in seg { pts.push(P(p.at(0), p.at(1))) }
      draw.line(..pts, stroke: 1.6pt)
    }
  }
}
// 右侧正文
#let desc(x, y, lines, size: 10pt) = {
  for i in range(0, lines.len()) {
    L(x, y + i * 30, lines.at(i), size: size, anchor: "start")
  }
}
// 带下划线的 Re 范围
#let rng(x, y, s, w) = {
  L(x, y, s, size: 11pt)
  draw.line(P(x - w, y + 18), P(x + w, y + 18), stroke: 2.0pt)
}
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // ============ 第 1 行：Re < 5 ============
  cyl(270, 130, 92)
  // 流线
  draw.line(P(40, 130), P(150, 130), P(190, 90), P(250, 45), P(330, 55), P(430, 110), P(540, 130), stroke: 2.6pt)
  draw.line(P(40, 130), P(150, 130), P(190, 170), P(250, 215), P(330, 205), P(430, 150), P(540, 130), stroke: 2.6pt)
  arrow((60, 130), (150, 130), stroke: 3.0pt)
  arrow((430, 110), (520, 128), stroke: 2.6pt)
  arrow((430, 150), (520, 132), stroke: 2.6pt)
  rng(790, 122, $"Re"_D < 5$, 55)
  desc(900, 110, ([未分离流动区。],))

  // ============ 第 2 行：5–15 < Re < 40 ============
  cyl(270, 400, 92)
  draw.line(P(40, 400), P(150, 400), P(190, 360), P(245, 320), P(300, 328), P(345, 355), P(400, 310), P(480, 305), P(560, 372), stroke: 2.6pt)
  draw.line(P(40, 400), P(150, 400), P(190, 440), P(245, 480), P(300, 472), P(345, 445), P(400, 490), P(480, 495), P(560, 428), stroke: 2.6pt)
  // 尾部一对涡
  draw.line(P(380, 378), P(408, 362), P(425, 380), P(400, 398), P(380, 378), stroke: 2.4pt)
  draw.line(P(380, 422), P(408, 438), P(425, 420), P(400, 402), P(380, 422), stroke: 2.4pt)
  arrow((60, 400), (150, 400), stroke: 3.0pt)
  arrow((490, 305), (560, 372), stroke: 2.4pt)
  arrow((490, 495), (560, 428), stroke: 2.4pt)
  rng(810, 392, [$5 " to " 15 <= "Re"_D < 40$], 105)
  desc(960, 380, ([A fixed pair of Föppl], [尾迹中的涡],))

  // ============ 第 3 行：40–150 层流涡街 ============
  cyl(270, 690, 92)
  draw.line(P(40, 690), P(150, 690), P(190, 650), P(250, 612), P(330, 640), P(380, 730), P(450, 780), P(520, 760), P(580, 650), P(650, 620), P(720, 660), P(780, 760), P(850, 790), P(920, 760), P(980, 650), P(1050, 625), P(1110, 665), P(1150, 740), stroke: 2.6pt)
  // 分离剪切层（下侧）
  draw.line(P(190, 730), P(300, 760), P(420, 770), P(520, 760), stroke: 2.4pt)
  // 涡旋（旋转箭头小圈）
  let vort(x, y, r, dir: 1) = {
    let pts = ()
    for j in range(0, 17) {
      let a = dir * (calc.pi * 0.2 + 1.6 * calc.pi * j / 16.0)
      pts.push(P(x + r * calc.cos(a), y + r * calc.sin(a)))
    }
    draw.line(..pts, stroke: 2.4pt)
  }
  vort(380, 650, 20, dir: 1)
  vort(520, 700, 22, dir: -1)
  vort(680, 700, 24, dir: 1)
  vort(850, 700, 24, dir: -1)
  vort(1000, 700, 22, dir: 1)
  vort(1130, 700, 20, dir: -1)
  arrow((60, 690), (150, 690), stroke: 3.0pt)
  rng(800, 660, [$40 <= "Re"_D < 90 " and " 90 <= "Re"_D < 150$], 200)
  desc(815, 730, (
    [涡街为层流的],
    [两种流态：],
    [   低 $"Re"_D$ 范围周期性],
    [   由尾迹不稳定性控制],
    [   高 $"Re"_D$ 范围周期性],
    [   由涡脱落控制。],
  ))

  // ============ 第 4 行：150–300 与 300–3e5 ============
  cyl(270, 1015, 92)
  draw.line(P(40, 1015), P(150, 1015), P(190, 975), P(250, 938), P(330, 965), P(360, 1040), P(420, 1090), P(470, 1080), P(490, 1000), P(520, 1020), stroke: 2.6pt)
  draw.line(P(190, 1055), P(300, 1080), P(400, 1100), P(445, 1105), stroke: 2.4pt)
  vort(370, 975, 20, dir: 1)
  vort(435, 1085, 18, dir: -1)
  arrow((60, 1015), (150, 1015), stroke: 3.0pt)
  rng(790, 985, [$150 <= "Re"_D < 300$], 85)
  desc(900, 975, ([向湍流过渡区], [涡中。],))
  rng(790, 1070, [$300 <= "Re"_D <= 3 times 10^5$], 110)
  desc(945, 1060, ([涡街完全], [湍流，流场], [日益呈现], [三维性。],))

  // ============ 第 5 行：3e5–3.5e6 ============
  cyl(270, 1430, 92)
  // 波浪形湍流边界层与尾迹
  let wave_line(x0, x1, ybase, amp, ph, n: 70) = {
    let pts = ()
    for j in range(0, n + 1) {
      let x = x0 + (x1 - x0) * j / n
      let y = ybase + amp * calc.sin((x - x0) / 45.0 + ph) * 0.7
      pts.push(P(x, y))
    }
    pts
  }
  draw.line(..wave_line(40, 160, 1430, 5, 0), stroke: 2.6pt)
  draw.line(..wave_line(180, 360, 1370, 7, 0.5), stroke: 2.4pt)
  draw.line(..wave_line(180, 360, 1495, 7, 1.5), stroke: 2.4pt)
  draw.line(..wave_line(330, 620, 1340, 9, 0.2), stroke: 2.4pt)
  draw.line(..wave_line(330, 620, 1520, 9, 1.2), stroke: 2.4pt)
  // 尾迹内部的小涡卷
  for k in range(0, 12) {
    let x = 395 + k * 19
    let y = 1430 + (if calc.even(k) { -22 } else { 24 })
    draw.line(P(x, y), P(x + 10, y - 10), P(x + 20, y), P(x + 10, y + 10), P(x, y), stroke: 1.8pt)
  }
  arrow((60, 1430), (150, 1430), stroke: 3.0pt)
  rng(720, 1320, [$3 times 10^5 <= "Re"_D < 3.5 times 10^6$], 130)
  desc(820, 1395, (
    [层流边界层已转捩],
    [为湍流。尾迹],
    [更窄且杂乱。无],
    [明显涡街。],
  ))

  // ============ 第 6 行：3.5e6–无穷 ============
  cyl(270, 1790, 92)
  draw.line(P(40, 1790), P(150, 1790), P(190, 1750), P(250, 1712), P(330, 1740), P(380, 1820), P(440, 1870), P(500, 1845), P(560, 1740), P(630, 1720), P(690, 1770), P(750, 1850), P(820, 1860), P(880, 1770), P(940, 1745), P(1000, 1800), P(1060, 1845), stroke: 2.6pt)
  draw.line(P(190, 1832), P(300, 1860), P(430, 1870), P(500, 1845), stroke: 2.4pt)
  // 粗糙湍流边界层（圆柱表面波浪）
  let cp = ()
  for j in range(0, 81) {
    let a = 0.55 * calc.pi + 1.9 * calc.pi * j / 80.0
    let rr = 96 + 5 * calc.sin(j * 1.7)
    cp.push(P(270 + rr * calc.cos(a), 1790 + rr * calc.sin(a)))
  }
  draw.line(..cp, stroke: 2.4pt)
  vort(380, 1740, 20, dir: 1)
  vort(520, 1785, 20, dir: -1)
  vort(680, 1785, 22, dir: 1)
  vort(850, 1790, 22, dir: -1)
  vort(1000, 1790, 20, dir: 1)
  arrow((60, 1790), (150, 1790), stroke: 3.0pt)
  rng(780, 1640, [$3.5 times 10^6 <= "Re"_D < infinity ( ? )$], 190)
  desc(805, 1710, (
    [湍流涡街重新建立，],
    [其曾在],
    [$300 <= "Re"_D <= 3 times 10^5$ 出现。此时],
    [边界层为湍流],
    [且尾迹更薄。],
  ))
})
