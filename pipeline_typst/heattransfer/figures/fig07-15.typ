// 图 7.15 管束中的顺排与叉排管列
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.55cm, height: 17.08cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1670
#let ph = 2104
#let u = 13.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.8pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // ============ 顺排管列 ============
  L(850, 68, [顺列管束], size: 15pt)
  // 圆柱列：中心 x = 470, 885, 1300, 1640（截断）；行 y = 195, 330, 470, 635(半圆)
  let r = 78.0
  let xs = (470.0, 885.0, 1300.0)
  let ys = (195.0, 455.0)
  for yy in ys {
    for xx in xs {
      draw.circle(P(xx, yy), radius: r * u, stroke: 4.6pt, fill: white)
      // 圆心十字虚线
      draw.line(P(xx - 12, yy), P(xx + 12, yy), stroke: 1.8pt)
      draw.line(P(xx, yy - 12), P(xx, yy + 12), stroke: 1.8pt)
    }
    // 右端截断圆
    draw.arc(P(1640, yy), radius: r * u, start: 90deg, stop: 270deg, stroke: 4.6pt, fill: white)
  }
  // 上边界半圆（y=30）
  for xx in xs {
    draw.arc(P(xx, 18), radius: r * u, start: 0deg, stop: 180deg, stroke: 4.6pt)
  }
  // 下边界半圆（y=640）
  for xx in xs {
    draw.arc(P(xx, 668), radius: r * u, start: 180deg, stop: 360deg, stroke: 4.6pt)
  }
  // D 尺寸箭头（第一个圆）
  draw.line(P(432, 128), P(555, 240), stroke: 2.2pt)
  arrow((432, 128), (555, 240), stroke: 2.2pt)
  arrow((555, 240), (432, 128), stroke: 2.2pt)
  L(490, 185, [D], size: 14pt)
  // 入口速度箭头与 u∞
  L(115, 150, $u_infinity$, size: 13pt)
  for k in range(0, 5) {
    let yy = 115 + k * 125
    arrow((55, yy), (165, yy), stroke: 3.0pt)
  }
  // 流线与涡卷（行间绘制波浪线与小螺旋）
  let wavy(ybase, xstart, xend, amp, ph, n: 80) = {
    let pts = ()
    for j in range(0, n + 1) {
      let x = xstart + (xend - xstart) * j / n
      let y = ybase + amp * calc.sin((x - xstart) / 55.0 + ph) + 4 * calc.sin((x - xstart) / 21.0 + ph * 2)
      pts.push(P(x, y))
    }
    pts
  }
  draw.line(..wavy(95, 250, 1620, 10, 0.0), stroke: 2.2pt)
  draw.line(..wavy(320, 250, 1620, 9, 1.2), stroke: 2.2pt)
  draw.line(..wavy(335, 250, 1620, 7, 0.4), stroke: 1.8pt)
  draw.line(..wavy(580, 250, 1620, 9, 0.5), stroke: 2.2pt)
  draw.line(..wavy(595, 250, 1620, 7, 1.5), stroke: 1.8pt)
  // 小涡卷（螺旋）
  let spiral(cx, cy, rr, dir: 1) = {
    let pts = ()
    for j in range(0, 16) {
      let a = dir * (0.4 + 1.8 * j / 15.0)
      let rad = rr * (1 - 0.5 * j / 15.0)
      pts.push(P(cx + rad * calc.cos(a), cy + rad * calc.sin(a)))
    }
    draw.line(..pts, stroke: 2.2pt)
  }
  for c in ((300, 250), (600, 260), (745, 250), (1015, 262), (1160, 252), (1445, 262), (1585, 255), (330, 520), (600, 515), (750, 525), (1010, 518), (1200, 520), (1450, 522), (1610, 520)) {
    spiral(c.at(0), c.at(1), 18, dir: if calc.even(int(c.at(0) / 50)) { 1 } else { -1 })
  }
  // 排号引线
  draw.line(P(475, 598), P(475, 830), stroke: 2.0pt)
  draw.line(P(890, 655), P(890, 830), stroke: 2.0pt)
  draw.line(P(1300, 660), P(1300, 760), stroke: 2.0pt)
  L(475, 860, [第 1 排], size: 14pt)
  L(890, 860, [第 2 排], size: 14pt)
  L(1210, 850, [……等], size: 15pt)
  draw.line(P(1160, 870), P(1310, 870), stroke: 2.0pt)
  // S_T 标注（右侧）
  draw.line(P(1640, 195), P(1840, 195), stroke: 2.2pt)
  arrow((1815, 195), (1815, 455), stroke: 2.2pt)
  arrow((1815, 455), (1815, 195), stroke: 2.2pt)
  L(1835, 325, $S_T$, size: 15pt)
  // S_L 标注（底部，行距）
  draw.line(P(885, 660), P(885, 735), stroke: 2.2pt)
  draw.line(P(1300, 660), P(1300, 735), stroke: 2.2pt)
  arrow((885, 718), (1300, 718), stroke: 2.2pt)
  arrow((1300, 718), (885, 718), stroke: 2.2pt)
  L(1092, 690, $S_L$, size: 15pt)

  // ============ 叉排管列 ============
  L(1065, 955, [错列管束], size: 15pt)
  // x 列：第 1 列 440，第 2 列 800/1150，第 3 列 1240/1500 交错；简化交错排列
  let stag = (
    (400, 1130), (790, 1190), (1180, 1150), (1550, 1180),
    (590, 1345), (990, 1350), (1380, 1345),
    (400, 1565), (790, 1560), (1180, 1565), (1550, 1560),
    (590, 1770), (990, 1765), (1380, 1770),
    (400, 1975), (790, 1975), (1180, 1975), (1550, 1975),
  )
  for i in range(0, stag.len()) {
    let c = stag.at(i)
    draw.circle(P(c.at(0), c.at(1)), radius: 72 * u, stroke: 4.6pt, fill: white)
  }
  // 上下边界半圆
  for xx in (400, 790, 1180, 1550) {
    draw.arc(P(xx, 1042), radius: 72 * u, start: 0deg, stop: 180deg, stroke: 4.6pt)
    draw.arc(P(xx, 2060), radius: 72 * u, start: 180deg, stop: 360deg, stroke: 4.6pt)
  }
  // 入口箭头
  L(70, 1120, $u_infinity$, size: 13pt)
  for k in range(0, 5) {
    let yy = 1090 + k * 120
    arrow((30, yy), (140, yy), stroke: 3.0pt)
  }
  // 流线（波浪）
  for yb in (1090, 1350, 1615, 1880, 2030) {
    let pts = ()
    for j in range(0, 81) {
      let x = 200 + 1400 * j / 80.0
      let y = yb + 16 * calc.sin(x / 85.0 + yb)
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: 2.0pt)
  }
  // 涡卷
  for c in ((560, 1230), (700, 1450), (960, 1220), (1100, 1450), (1320, 1220), (1470, 1450), (480, 1700), (720, 1900), (900, 1700), (1120, 1900), (1300, 1700), (1500, 1900)) {
    spiral(c.at(0), c.at(1), 18, dir: 1)
  }
  // D 标注（左侧圆）
  draw.line(P(365, 1522), P(485, 1640), stroke: 2.2pt)
  arrow((365, 1522), (485, 1640), stroke: 2.2pt)
  L(420, 1580, [D], size: 13pt)
  // S_T 标注（右侧）
  draw.line(P(1500, 1560), P(1790, 1560), stroke: 2.2pt)
  arrow((1765, 1560), (1765, 1975), stroke: 2.2pt)
  arrow((1765, 1975), (1765, 1560), stroke: 2.2pt)
  L(1785, 1765, $S_T$, size: 15pt)
  // S_L 标注（底部）
  draw.line(P(400, 1637), P(400, 2070), stroke: 2.2pt)
  draw.line(P(790, 1637), P(790, 2070), stroke: 2.2pt)
  arrow((400, 2055), (790, 2055), stroke: 2.2pt)
  arrow((790, 2055), (400, 2055), stroke: 2.2pt)
  L(595, 2025, $S_L$, size: 15pt)
})
