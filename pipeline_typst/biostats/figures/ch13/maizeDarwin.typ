#import "../_vec_common.typ": *
// 玉米植株示意图：高株标 H、矮株标 A，绿色背景与褐色土壤
#fig(943, 1128, 10.5 / 943, P => {
  draw.rect(P(0, 0), P(943, 1128), fill: rgb("#4a6741"), stroke: none)
  // 土壤
  let soil = ((210, 980), (520, 920), (830, 990), (900, 1080), (500, 1120), (120, 1080))
  draw.line(..soil.map(((x, y)) => P(x, y)), closed: true, fill: rgb("#9a6a3a"), stroke: (paint: rgb("#6a4a2a"), thickness: 4pt))
  for (x, y, w) in ((300, 1000, 90), (480, 1040, 110), (650, 1010, 80), (750, 1060, 70)) {
    draw.line(P(x, y), P(x + w, y), stroke: (paint: rgb("#6a4a2a"), thickness: 8pt))
  }
  // 高株 H（左）
  draw.line(P(390, 1000), P(390, 200), stroke: (paint: rgb("#2a8a3a"), thickness: 26pt, cap: "round"))
  for (y, dir, len) in ((830, -1, 220), (700, 1, 200), (580, -1, 190), (450, 1, 170), (330, -1, 150)) {
    draw.line(P(390, y), P(390 + dir * len, y - 90), stroke: (paint: rgb("#2a8a3a"), thickness: 20pt, cap: "round"))
    // 叶片下垂
    draw.line(P(390 + dir * len * 0.6, y - 55), P(390 + dir * len * 0.9, y - 20), stroke: (paint: rgb("#2a8a3a"), thickness: 14pt, cap: "round"))
  }
  // 高株雄穗（黄色）
  for (x, y, dx) in ((380, 110, -30), (390, 90, 0), (400, 120, 30), (370, 140, -40), (410, 150, 40)) {
    draw.line(P(390, 230), P(x + dx, y), stroke: (paint: rgb("#d8b830"), thickness: 10pt, cap: "round"))
  }
  // 高株果穗
  draw.circle(P(410, 430), radius: 22pt, fill: rgb("#e8d060"), stroke: (paint: rgb("#8a7a2a"), thickness: 4pt))
  // 矮株 A（右）
  draw.line(P(660, 1010), P(660, 380), stroke: (paint: rgb("#2a8a3a"), thickness: 22pt, cap: "round"))
  for (y, dir, len) in ((900, 1, 170), (780, -1, 160), (640, 1, 150), (540, -1, 130)) {
    draw.line(P(660, y), P(660 + dir * len, y - 80), stroke: (paint: rgb("#2a8a3a"), thickness: 18pt, cap: "round"))
  }
  for (x, y) in ((650, 310), (660, 290), (670, 330), (640, 340), (680, 360)) {
    draw.line(P(660, 420), P(x, y), stroke: (paint: rgb("#d8b830"), thickness: 9pt, cap: "round"))
  }
  draw.circle(P(680, 800), radius: 16pt, fill: rgb("#e8d060"), stroke: (paint: rgb("#8a7a2a"), thickness: 3pt))
  // H / A 标签牌
  draw.line(P(230, 1000), P(230, 900), stroke: (paint: rgb("#333333"), thickness: 6pt))
  draw.rect(P(190, 880), P(280, 960), fill: white, stroke: (paint: black, thickness: 5pt))
  draw.content(P(235, 900), anchor: "center", text(size: 24pt)[H])
  draw.line(P(500, 1010), P(500, 920), stroke: (paint: rgb("#333333"), thickness: 6pt))
  draw.rect(P(460, 900), P(550, 980), fill: white, stroke: (paint: black, thickness: 5pt))
  draw.content(P(505, 920), anchor: "center", text(size: 24pt)[A])
})
