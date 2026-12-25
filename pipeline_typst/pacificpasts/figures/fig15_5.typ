// 图 15.5　瓦托姆岛三处陶器出土地点的地层剖面手稿（原图 948×738 px）
// 语义：神父手绘三列地层柱状图 a) Maravot、b) Kanapasina、c) Vinunotugai，
// 标注土层名称（黑土、黄壤、浮石、珊瑚碎屑等）与深度；红色虚线框表示陶器出土层位。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 9.48cm, height: 7.38cm, margin: 0pt)
#set text(font: ("Segoe Script", "Noto Serif SC"), size: 5pt, lang: "zh", region: "cn")

#let W = 948
#let H = 738
#let u = 0.01cm
#let P(x, y) = (x * u, -y * u)

// 纸面、蓝墨、黑墨与红墨
#let paper = rgb(233, 223, 200)
#let blue = rgb(42, 66, 128)
#let ink = rgb(18, 18, 18)
#let red = rgb(190, 55, 45)
#let yellow = rgb(176, 146, 58)

// 手写体辅助
#let hand(x, y, txt, sz: 3.41pt, col: blue, anchor: "center", angle: 0deg) = {
  let body = text(font: "Segoe Script", size: sz, fill: col, txt)
  if angle != 0deg { body = rotate(angle, reflow: true, body) }
  draw.content(P(x, y), body, anchor: anchor)
}

// 点状填充（伪随机抖动，按原图密度近似）
#let stipple(x0, y0, x1, y1, step: 6.2, col: ink, r: 0.45, prob: 0.55) = {
  let nx = int((x1 - x0) / step)
  let ny = int((y1 - y0) / step)
  for i in range(nx) {
    for j in range(ny) {
      let h = calc.sin(i * 12.9898 + j * 78.233) * 43758.5453
      let f = h - calc.floor(h)
      if f < prob {
        let jx = (calc.sin(i * 3.7 + j * 1.3) * 0.5 + 0.5) * 3.0
        let jy = (calc.sin(i * 1.9 + j * 4.1) * 0.5 + 0.5) * 3.0
        let px = x0 + i * step + jx
        let py = y0 + j * step + jy
        if px < x1 and py < y1 {
          draw.circle(P(px, py), radius: r * u, fill: col, stroke: none)
        }
      }
    }
  }
}

// 红色虚线陶器层位框
#let pot(x0, y0, x1, y1) = draw.rect(
  P(x0, y0), P(x1, y1), fill: none,
  stroke: (paint: red, thickness: 0.7pt, dash: (3pt, 2pt)),
)

// 深度刻线与标注
#let tick(x, y, txt, side: "left") = {
  draw.line(P(x - 7, y), P(x + 6, y), stroke: (paint: blue, thickness: 0.5pt))
  hand(x - 10, y - 2, txt, sz: 2.97pt, anchor: if side == "left" { "east" } else { "west" })
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: paper, stroke: none)

  // ---------------- a) Maravot ----------------
  // 顶部斜线表土带
  for k in range(0, 27) {
    let bx = 156 + k * 9.6
    draw.line(P(bx, 104), P(bx + 8, 118), stroke: (paint: blue, thickness: 0.45pt))
  }
  draw.rect(P(148, 118), P(410, 562), fill: none, stroke: (paint: blue, thickness: 0.9pt))
  stipple(150, 120, 408, 243, step: 6.0, prob: 0.62, r: 0.34)
  stipple(150, 246, 408, 372, step: 6.0, col: yellow, prob: 0.45, r: 0.345)
  stipple(150, 376, 408, 560, step: 6.0, prob: 0.55, r: 0.34)
  // 分层界线
  draw.line(P(150, 246), P(408, 246), stroke: (paint: blue, thickness: 0.55pt))
  draw.line(P(160, 372), P(365, 372), stroke: (paint: blue, thickness: 0.5pt))
  draw.line(P(150, 410), P(408, 410), stroke: (paint: blue, thickness: 0.45pt))
  for y in (510, 514, 520, 528, 536) {
    draw.line(P(152, y), P(405, y), stroke: (paint: blue, thickness: 0.35pt))
  }
  // 单元内手写说明
  hand(215, 147, "terre noire", sz: 3.85pt)
  draw.line(P(172, 157), P(255, 157), stroke: (paint: blue, thickness: 0.6pt))
  hand(240, 172, "alluviale", sz: 3.52pt)
  hand(285, 183, "avec des pierres", sz: 3.08pt)
  hand(310, 198, "coralliennes", sz: 3.08pt)
  hand(235, 285, "terre jaunâtre", sz: 3.85pt)
  draw.line(P(182, 296), P(290, 296), stroke: (paint: blue, thickness: 0.6pt))
  hand(285, 318, "avec des pièces de", sz: 2.97pt)
  hand(305, 336, "pierre ponce", sz: 2.97pt)
  hand(360, 365, "coquillages", sz: 2.97pt)
  hand(250, 386, "pierres sans dessus", sz: 2.86pt)
  hand(215, 420, "terre noire", sz: 3.63pt)
  draw.line(P(180, 430), P(252, 430), stroke: (paint: blue, thickness: 0.55pt))
  hand(190, 455, "poteries", sz: 2.86pt)
  hand(205, 472, "avec ...", sz: 2.64pt)
  pot(160, 446, 222, 470)
  hand(335, 452, "débris de", sz: 2.75pt)
  hand(335, 470, "coraux", sz: 2.75pt)
  hand(340, 488, "coquillages", sz: 2.75pt)
  hand(335, 506, "os etc", sz: 2.75pt)
  hand(250, 528, "terre très noire", sz: 3.41pt)
  hand(345, 545, "sable fin...", sz: 2.53pt)
  hand(260, 574, "eau douce", sz: 3.08pt)
  // 左侧深度标注
  hand(225, 72, "a) Maravot", sz: 4.4pt)
  tick(148, 112, "0,00m")
  tick(148, 180, "(0,80m)")
  tick(148, 248, "0,90m")
  tick(148, 314, "(0,70m)")
  tick(148, 378, "1,60m")
  tick(148, 462, "(1,10m)")
  tick(148, 550, "(2,60m)")

  // ---------------- b) Kanapasina ----------------
  for k in range(0, 19) {
    let bx = 418 + k * 9.6
    draw.line(P(bx, 92), P(bx + 8, 106), stroke: (paint: blue, thickness: 0.45pt))
  }
  draw.rect(P(415, 106), P(600, 562), fill: none, stroke: (paint: blue, thickness: 0.9pt))
  stipple(417, 108, 598, 168, step: 6.0, prob: 0.62, r: 0.34)
  stipple(417, 170, 598, 345, step: 6.0, col: yellow, prob: 0.42, r: 0.345)
  stipple(417, 348, 598, 560, step: 6.0, prob: 0.55, r: 0.34)
  draw.line(P(417, 169), P(598, 169), stroke: (paint: blue, thickness: 0.5pt))
  draw.line(P(417, 346), P(598, 346), stroke: (paint: blue, thickness: 0.5pt))
  draw.line(P(420, 516), P(597, 516), stroke: (paint: blue, thickness: 0.45pt))
  hand(506, 72, "b) Kanapasina", sz: 4.4pt)
  hand(505, 138, "terre noire", sz: 3.52pt)
  draw.line(P(470, 148), P(545, 148), stroke: (paint: blue, thickness: 0.55pt))
  hand(512, 156, "alluviale", sz: 3.3pt)
  hand(508, 228, "terre jaunâtre", sz: 3.85pt)
  draw.line(P(452, 240), P(562, 240), stroke: (paint: blue, thickness: 0.6pt))
  hand(512, 258, "avec des traits de", sz: 2.86pt)
  hand(525, 278, "pierre ponce", sz: 2.86pt)
  hand(555, 362, "coquillages", sz: 2.64pt, angle: -52deg)
  hand(575, 392, "etc", sz: 2.64pt, angle: -52deg)
  hand(505, 396, "terre noire", sz: 3.52pt)
  draw.line(P(462, 406), P(542, 406), stroke: (paint: blue, thickness: 0.55pt))
  hand(462, 434, "poteries", sz: 2.64pt)
  pot(428, 432, 487, 450)
  hand(478, 478, "poteries", sz: 2.64pt)
  pot(452, 462, 520, 486)
  hand(502, 534, "débris de coraux", sz: 2.64pt)
  hand(512, 550, "sable", sz: 2.64pt)
  tick(415, 168, "0,30m", side: "right")
  tick(415, 252, "(1,10m)", side: "right")
  tick(415, 350, "1,40m", side: "right")
  tick(415, 460, "(1,20m", side: "right")

  // ---------------- c) Vinunotugai ----------------
  for k in range(0, 16) {
    let bx = 610 + k * 9.4
    draw.line(P(bx, 203), P(bx + 8, 216), stroke: (paint: blue, thickness: 0.45pt))
  }
  draw.rect(P(608, 216), P(755, 562), fill: none, stroke: (paint: blue, thickness: 0.9pt))
  // 右侧附加定位线
  draw.line(P(762, 200), P(762, 560), stroke: (paint: blue, thickness: 0.5pt))
  stipple(610, 218, 753, 290, step: 6.0, prob: 0.62, r: 0.34)
  stipple(610, 292, 753, 430, step: 6.0, col: yellow, prob: 0.42, r: 0.345)
  stipple(610, 432, 753, 560, step: 6.0, prob: 0.55, r: 0.34)
  draw.line(P(610, 292), P(753, 292), stroke: (paint: blue, thickness: 0.5pt))
  draw.line(P(610, 430), P(753, 430), stroke: (paint: blue, thickness: 0.5pt))
  hand(695, 188, "c) Vinunotugai", sz: 4.4pt)
  hand(690, 250, "terre noire", sz: 3.52pt)
  draw.line(P(645, 260), P(725, 260), stroke: (paint: blue, thickness: 0.55pt))
  hand(693, 322, "terre jaunâtre", sz: 3.74pt)
  draw.line(P(640, 333), P(742, 333), stroke: (paint: blue, thickness: 0.55pt))
  hand(692, 344, "pierres ponce", sz: 2.75pt)
  hand(700, 398, "coquillages", sz: 2.64pt, angle: -48deg)
  hand(725, 424, "etc", sz: 2.64pt, angle: -48deg)
  hand(690, 440, "terre noire", sz: 3.52pt)
  draw.line(P(650, 450), P(725, 450), stroke: (paint: blue, thickness: 0.55pt))
  hand(690, 474, "poteries", sz: 2.64pt)
  pot(648, 462, 722, 486)
  hand(688, 538, "débris de coraux", sz: 2.53pt)
  hand(700, 556, "sable", sz: 2.64pt)
  tick(608, 208, "0,00m", side: "right")
  tick(608, 262, "(0,30m", side: "right")
  tick(608, 368, "(0,70m", side: "right")
  tick(608, 497, "(1,90m", side: "right")

  // ---------------- 底部说明 ----------------
  hand(450, 612, "Trois coupes des terrains des fosses où les poteries ont été trouvées.", sz: 3.85pt)
  draw.line(P(215, 622), P(690, 622), stroke: (paint: blue, thickness: 0.7pt))
  hand(480, 657, "Poterie, Île de Tuatoum (Watom)", sz: 3.85pt)
  draw.line(P(410, 668), P(610, 668), stroke: (paint: blue, thickness: 0.6pt))
  hand(120, 700, "Carte R. P. Otto Meyer", sz: 3.3pt)
})
