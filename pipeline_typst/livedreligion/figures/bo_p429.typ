// =====================================================================
// 图（第 19 章 图 5）—— via Appia 上的犹太“Randanini”地下墓穴
// 原图：pipeline_typst/livedreligion/figures/bo_p429.jpg（785×525）
// 平面图：各独立地下墓室与扩展阶段（A–M 区），带装饰的 cubicula
// （14 dei Pegasi、13 delle Palme、2 della menorah），via Appia Antica / Pignatelli。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 785
#set page(width: W * 1cm, height: 525 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let wall = rgb("#333333")
#let gal = rgb("#b0b0b0")

#let corridor(pts, w: 5) = {
  for i in range(pts.len() - 1) {
    draw.line(P(..pts.at(i)), P(..pts.at(i + 1)), stroke: w * 1pt + gal)
    draw.line(P(..pts.at(i)), P(..pts.at(i + 1)), stroke: 0.7pt + wall)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(785, 525), fill: white, stroke: none)

  // 道路：via Appia Antica（左上）
  for off in (0, 16) {
    draw.line(P(6, 154 - off), P(84, 10 - off), stroke: 1.1pt + wall)
  }
  for k in range(18) {
    let t = k / 17
    let x = 8 + t * 72
    let y = 150 - t * 138
    draw.circle(P(x + 8, y), radius: 2.4pt, fill: white, stroke: 0.5pt + wall)
  }
  draw.content(P(46, 78), text(size: 10pt, rotate(-58deg, reflow: true)[阿皮亚古道]), anchor: "center")
  // 右侧 via Appia Pignatelli
  draw.line(P(716, 180), P(744, 400), stroke: 1.1pt + wall)
  draw.line(P(730, 180), P(758, 400), stroke: 1.1pt + wall)
  for k in range(12) {
    let t = k / 11
    draw.circle(P(722 + t * 30, 196 + t * 196), radius: 2.4pt, fill: white, stroke: 0.5pt + wall)
  }
  draw.content(P(744, 300), text(size: 10pt, rotate(-78deg, reflow: true)[阿皮亚皮尼亚泰利路]), anchor: "center")

  // 上部 B 区
  corridor(((168, 88), (206, 118)), w: 4)
  corridor(((180, 60), (196, 132)), w: 5)
  corridor(((180, 86), (226, 92)), w: 5)
  draw.rect(P(186, 62), P(214, 82), fill: rgb("#bdbdbd"), stroke: 0.6pt + wall)
  draw.rect(P(176, 100), P(206, 112), fill: rgb("#bdbdbd"), stroke: 0.6pt + wall)
  draw.content(P(184, 58), text(size: 10pt, weight: "bold")[B], anchor: "center")

  // A 区
  corridor(((120, 130), (140, 200)), w: 5)
  corridor(((120, 190), (170, 196)), w: 5)
  corridor(((90, 208), (150, 202), (190, 260)), w: 5)
  draw.content(P(130, 174), text(size: 10pt, weight: "bold")[A], anchor: "center")
  // C 区
  corridor(((40, 240), (96, 226), (130, 252)), w: 5)
  corridor(((60, 260), (96, 290)), w: 5)
  draw.content(P(56, 226), text(size: 10pt, weight: "bold")[C], anchor: "center")
  // D 区
  corridor(((150, 292), (210, 320), (254, 316)), w: 5)
  corridor(((180, 330), (254, 336)), w: 5)
  draw.content(P(176, 330), text(size: 10pt, weight: "bold")[D], anchor: "center")

  // E 区（中央大环）
  let prev = none
  for i in range(0, 61) {
    let t = i / 60
    let ang = (200 + t * 140) * 1deg
    let xx = 380 + 130 * calc.cos(ang)
    let yy = 290 - 94 * calc.sin(ang)
    if prev != none { draw.line(P(..prev), P(xx, yy), stroke: 15pt + gal) }
    prev = (xx, yy)
  }
  let prev = none
  for i in range(0, 61) {
    let t = i / 60
    let ang = (200 + t * 140) * 1deg
    let xx = 380 + 130 * calc.cos(ang)
    let yy = 290 - 94 * calc.sin(ang)
    if prev != none { draw.line(P(..prev), P(xx, yy), stroke: 0.8pt + wall) }
    prev = (xx, yy)
  }
  draw.content(P(362, 226), text(size: 10pt, weight: "bold")[E], anchor: "center")
  // F 区
  corridor(((300, 350), (360, 400), (480, 420)), w: 5)
  corridor(((380, 390), (400, 450), (420, 470)), w: 5)
  draw.content(P(408, 404), text(size: 10pt, weight: "bold")[F], anchor: "center")
  // G/H 区
  corridor(((500, 430), (560, 450), (610, 470)), w: 5)
  corridor(((560, 420), (640, 448)), w: 5)
  draw.content(P(590, 456), text(size: 10pt, weight: "bold")[G], anchor: "center")
  draw.content(P(596, 418), text(size: 10pt, weight: "bold")[H], anchor: "center")
  // M 区（右端斜线阴影区）
  draw.line(P(640, 448), P(690, 470), P(650, 490), P(604, 468), close: true, fill: rgb("#e8e8e8"), stroke: 0.8pt + wall)
  for k in range(8) {
    draw.line(P(636 + k * 6, 452), P(650 + k * 6, 486), stroke: 0.5pt + wall)
  }
  draw.content(P(660, 444), text(size: 10pt, weight: "bold")[M], anchor: "center")
  // L 区（小廊道）
  draw.line(P(580, 390), P(606, 406), stroke: 1pt + wall)
  draw.line(P(588, 384), P(614, 400), stroke: 1pt + wall)
  draw.content(P(602, 378), text(size: 10pt, weight: "bold")[L], anchor: "center")
  // 编号 14, 13, 2
  draw.content(P(238, 100), text(size: 8.5pt)[14], anchor: "west")
  draw.content(P(252, 262), text(size: 8.5pt)[13], anchor: "west")
  draw.content(P(542, 430), text(size: 8.5pt)[2], anchor: "west")

  // 右上图例框
  draw.rect(P(430, 8), P(776, 148), fill: white, stroke: 0.7pt + wall)
  draw.content(P(444, 26), text(size: 10pt, weight: "bold")[装饰墓室], anchor: "west")
  draw.content(P(444, 56), text(size: 9pt)[14  墓室“飞马”], anchor: "west")
  draw.content(P(444, 84), text(size: 9pt)[13  墓室“棕榈”], anchor: "west")
  draw.content(P(444, 112), text(size: 9pt)[2   墓室“灯台”], anchor: "west")

  // 指北针
  draw.content(P(350, 58), text(size: 9pt, weight: "bold")[N], anchor: "center")
  draw.line(P(336, 74), P(360, 42), stroke: 1pt + wall)
  draw.line(P(336, 74), P(360, 42), P(352, 66), close: true, fill: wall, stroke: none)

  // 比例尺
  draw.line(P(8, 508), P(250, 508), stroke: 1.4pt)
  for (k, lab) in ((0, "0"), (1, "10"), (2, "20"), (3, "30"), (4, "40"), (5, "50m")) {
    let xx = 8 + k * 48
    draw.line(P(xx, 500), P(xx, 516), stroke: 1pt)
    draw.content(P(xx, 492), text(size: 8pt)[#lab], anchor: "center")
  }
})
