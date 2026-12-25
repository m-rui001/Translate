// 图：威尔科克斯盐沼（Willcox Playa）流域图（盆地与山岭省）
// 原图：figures/p274_1.jpg（316×344 px）
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9
#let PW = 316
#let PH = 344
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.8pt, lang: "en")
#let ink = rgb(20, 20, 20)
// 山岭多边形：浅灰底 + 斜线阴影 + 标注
#let mountain(pts, lab, lx, ly, rot: 0deg) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb(225, 225, 220), stroke: 0.8pt + ink)
  draw.clip({ draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true) }, {
    for k in range(0, 40) {
      let x = -180 + k * 12
      draw.line(P(x, 0), P(x + 300, 300), stroke: 0.45pt + rgb(120, 120, 115))
    }
  })
  if rot == 0deg {
    draw.content(P(lx, ly), text(size: 5.8pt, fill: ink, weight: "bold")[#lab], anchor: "center")
  } else {
    draw.content(P(lx, ly), rotate(rot, reflow: true, text(size: 5.8pt, fill: ink, weight: "bold")[#lab]), anchor: "center")
  }
}
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  // 流域边界（浅灰虚线）
  draw.line(P(20, 35), P(120, 12), P(240, 20), P(300, 95), P(305, 220), P(280, 320), P(150, 335), P(30, 280), P(12, 170), close: true, stroke: (paint: rgb(140, 140, 140), thickness: 0.7pt, dash: (2pt, 1.5pt)))
  // 山岭
  mountain(((75, 65), (95, 18), (195, 10), (255, 30), (245, 65), (155, 62)), "PINALENO MTS", 170, 40)
  mountain(((20, 80), (48, 42), (78, 62), (72, 155), (45, 185), (20, 160)), "GALIURO MTS", 48, 118, rot: -82deg)
  mountain(((55, 200), (88, 168), (112, 205), (105, 255), (70, 270), (50, 240)), "LITTLE DRAGOON MTS", 80, 220, rot: -78deg)
  mountain(((125, 285), (172, 262), (205, 292), (190, 332), (135, 335), (112, 315)), "DRAGOON MTS", 162, 308)
  mountain(((262, 150), (292, 132), (305, 170), (295, 215), (268, 205)), "DOS CABEZAS MTS", 283, 176, rot: -80deg)
  mountain(((205, 235), (250, 212), (288, 245), (282, 300), (232, 312), (200, 280)), "CHIRICAHUA MTS", 245, 268, rot: -22deg)
  // 盐沼（中心）
  draw.circle(P(178, 198), radius: (58 * u, 30 * u), fill: rgb(240, 240, 235), stroke: 0.9pt + ink)
  draw.content(P(178, 196), text(size: 6.5pt, fill: ink, weight: "bold")[WILLCOX PLAYA], anchor: "center")
  // 向盐沼的径流箭头
  for (a, b) in (((100, 70), (135, 168)), ((60, 190), (120, 195)), ((165, 252), (172, 230)), ((262, 185), (238, 198)), ((80, 285), (122, 215)), ((238, 300), (205, 225))) {
    draw.line(P(..a), P(..b), stroke: 1pt + ink)
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let l = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / l
    let uy = dy / l
    draw.line(P(..b), P(b.at(0) - ux * 8 - uy * 4, b.at(1) - uy * 8 + ux * 4), stroke: 1pt + ink)
    draw.line(P(..b), P(b.at(0) - ux * 8 + uy * 4, b.at(1) - uy * 8 - ux * 4), stroke: 1pt + ink)
  }
  // 沉积物输运方向说明
  draw.content(P(226, 136), text(size: 5.2pt, fill: ink)[箭头表示沉积物#linebreak()输运方向], anchor: "west")
  // 指北针
  draw.line(P(18, 45), P(18, 18), stroke: 1pt + ink)
  draw.line(P(18, 18), P(13, 28), stroke: 1pt + ink)
  draw.line(P(18, 18), P(23, 28), stroke: 1pt + ink)
  draw.content(P(18, 10), text(size: 7pt, fill: ink, weight: "bold")[N], anchor: "center")
  // 比例尺 0–15 miles
  let sx = 22
  let sy = 330
  for k in range(0, 4) {
    draw.rect(P(sx + k * 25, sy), P(sx + (k + 1) * 25, sy + 4), fill: (if calc.rem(k, 2) == 0 { ink } else { white }), stroke: 0.5pt + ink)
  }
  for (k, lab) in ((0, "0"), (1, "5"), (2, "10"), (3, "15")) {
    draw.content(P(sx + k * 25, sy - 6), text(size: 5pt, fill: ink)[#lab], anchor: "center")
  }
  draw.content(P(sx + 40, sy + 12), text(size: 5pt, fill: ink)[英里], anchor: "west")
})
