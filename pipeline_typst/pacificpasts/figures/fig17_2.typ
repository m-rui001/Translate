// 图 17.2　约翰·F. G. 斯托克斯绘制的卡霍奥拉韦墨线地图（原图 948×620 px）
// 语义：卡霍奥拉韦岛海岸线、沿岸崖壁晕线、测量三角点、马乌纳卡霍奥拉韦火山口，
// 以及卡纳波乌、哈洛纳角、卡乌拉纳角等地名；图面为做旧纸张上的手绘墨线。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 9.48cm, height: 6.20cm, margin: 0pt)
#set text(font: ("Segoe Script", "Times New Roman"), size: 2.6pt, lang: "zh", region: "cn")

#let W = 948
#let H = 620
#let u = 0.01cm
#let P(x, y) = (x * u, -y * u)

#let paper = rgb(222, 207, 176)
#let ink = rgb(55, 48, 38)
#let faint = rgb(120, 105, 82)

// 海岸线（手工量取并简化的多边形，顺时针）
#let coast = (
  (55, 440), (68, 408), (92, 372), (125, 335), (158, 310), (195, 295), (238, 286),
  (272, 280), (305, 276), (340, 262), (372, 244), (405, 222), (438, 198), (470, 182),
  (490, 160), (508, 138), (532, 112), (555, 88), (578, 72), (598, 58), (622, 50),
  (645, 46), (668, 52), (692, 64), (714, 80), (738, 98), (762, 118), (782, 140),
  (800, 168), (822, 196), (843, 228), (845, 252), (836, 280), (820, 308), (803, 335),
  (792, 366), (806, 388), (832, 404), (858, 414), (878, 438), (888, 462), (886, 486),
  (872, 504), (852, 506), (832, 500), (812, 500), (792, 492), (772, 482), (752, 472),
  (736, 476), (722, 488), (710, 482), (700, 500), (684, 501), (668, 512), (642, 521),
  (612, 516), (590, 522), (562, 532), (540, 522), (526, 502), (516, 507), (504, 521),
  (482, 532), (450, 526), (420, 536), (382, 541), (350, 536), (330, 542), (310, 532),
  (300, 520), (280, 516), (290, 554), (270, 561), (254, 550), (240, 546), (220, 556),
  (196, 566), (170, 566), (154, 556), (140, 536), (130, 516), (114, 500), (98, 484),
  (84, 470), (70, 455),
)

// 沿岸崖壁晕线：沿海岸线每隔一定距离向内画短斜线
#let hachures = {
  let n = coast.len()
  let cx = 460.0
  let cy = 330.0
  let acc = 0.0
  for i in range(n) {
    let a = coast.at(i)
    let b = coast.at(calc.rem(i + 1, n))
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let seg = calc.sqrt(dx * dx + dy * dy)
    if seg > 0.01 {
      let nx = -dy / seg
      let ny = dx / seg
      let mx = (a.at(0) + b.at(0)) / 2 - cx
      let my = (a.at(1) + b.at(1)) / 2 - cy
      if nx * mx + ny * my < 0 { nx = -nx; ny = -ny }
      // 主崖壁（东、北、南岸）加密集晕线
      let count = calc.floor(seg / 7.0)
      for k in range(count) {
        if calc.rem(i + k, 2) == 0 {
          let t = (k + 0.5) / calc.max(1, count)
          let px = a.at(0) + dx * t
          let py = a.at(1) + dy * t
          let ln = 7.5 + 2.5 * calc.sin((i * 3 + k) * 0.7)
          draw.line(P(px, py), P(px + nx * ln + 1.5, py + ny * ln), stroke: (paint: ink, thickness: 0.45pt))
        }
      }
    }
  }
}

#context canvas({
  // 白底与做旧纸张
  draw.rect(P(0, 0), P(W, H), fill: rgb(250, 248, 242), stroke: none)
  draw.line(
    P(12, 14), P(300, 6), P(640, 8), P(938, 16), P(942, 250), P(936, 420),
    P(944, 606), P(600, 612), P(280, 606), P(10, 612), P(6, 380), P(14, 200), close: true,
    fill: paper, stroke: none,
  )
  // 纸面旧渍（淡褐色斑块）
  for (x, y, rx, ry, a) in (
    (130, 240, 70, 34, 8%), (300, 160, 90, 40, 6%), (780, 480, 80, 36, 7%),
    (480, 420, 110, 50, 5%), (620, 110, 120, 30, 6%), (220, 500, 90, 34, 5%),
  ) {
    draw.circle(P(x, y), radius: rx * u, fill: rgb(190, 168, 128).transparentize(94%), stroke: none)
  }

  // 海岸线与岸崖晕线
  draw.line(..coast.map(p => P(p.at(0), p.at(1))), close: true, stroke: (paint: ink, thickness: 1.0pt))
  hachures

  // 火山口与晕圈
  draw.line(
    ..range(0, 40).map(i => {
      let a = i * 9deg
      P(682 + 46 * calc.cos(a), 252 + 24 * calc.sin(a))
    }),
    close: true, stroke: (paint: faint, thickness: 0.45pt),
  )
  for i in range(16) {
    let a = -100deg + i * 12deg
    let x0 = 682 + 46 * calc.cos(a)
    let y0 = 252 + 24 * calc.sin(a)
    draw.line(P(x0, y0), P(x0 + 12 * calc.cos(a), y0 + 12 * calc.sin(a)), stroke: (paint: faint, thickness: 0.4pt))
  }

  // 测量控制线（细直线）
  for (x0, y0, x1, y1) in (
    (300, 270, 470, 160), (470, 160, 640, 150), (640, 150, 830, 200),
    (300, 270, 540, 300), (540, 300, 830, 200), (200, 300, 600, 500),
    (540, 320, 740, 470), (640, 150, 688, 280), (470, 160, 300, 430),
    (830, 200, 880, 440), (300, 270, 195, 430), (460, 300, 640, 410),
  ) {
    draw.line(P(x0, y0), P(x1, y1), stroke: (paint: faint, thickness: 0.4pt))
  }

  // 测量三角点
  for (x, y) in (
    (650, 48), (695, 118), (450, 335), (480, 255), (332, 340), (308, 382),
    (330, 375), (175, 385), (195, 430), (290, 435), (515, 372), (640, 412),
    (605, 305), (672, 288), (750, 298), (838, 172), (528, 505), (320, 520),
  ) {
    draw.line(P(x - 6, y + 5), P(x, y - 5), P(x + 6, y + 5), close: true, stroke: (paint: ink, thickness: 0.6pt))
  }

  // 标题与图幅说明（手写体）
  draw.content(P(175, 48), text(size: 3.72pt, fill: rgb(80, 82, 88))[美国海岸与大地测量局], anchor: "center")
  draw.line(P(48, 55), P(300, 52), stroke: (paint: rgb(80, 82, 88), thickness: 0.5pt))
  draw.content(P(190, 76), text(size: 5.83pt, fill: ink)[KAHOOLAWE], anchor: "center")
  draw.line(P(95, 86), P(285, 83), stroke: (paint: ink, thickness: 0.6pt))
  draw.content(P(190, 99), text(size: 3.72pt, fill: ink)[比例尺 1:5000], anchor: "center")
  draw.content(P(150, 130), text(size: 2.85pt, fill: ink)[海岸线：美国海岸与大地测量局], anchor: "west")
  draw.content(P(150, 150), text(size: 2.85pt, fill: ink)[Topography: T. F. T.], anchor: "west")

  // 地名与山名（手写斜体）
  draw.content(P(700, 35), text(size: 2.85pt, fill: ink)[Kaulana Pt], anchor: "center")
  draw.content(P(600, 55), text(size: 2.73pt, fill: ink)[Kaiwaloa], anchor: "center")
  draw.content(P(640, 183), text(size: 2.98pt, fill: ink)[Kaioloa], anchor: "center")
  draw.content(P(672, 240), text(size: 2.85pt, fill: ink)[Mauna], anchor: "center")
  draw.content(P(700, 255), text(size: 3.1pt, fill: ink)[Kahoolawe], anchor: "center")
  draw.content(P(720, 272), text(size: 2.85pt, fill: ink)[1477], anchor: "center")
  draw.content(P(655, 268), text(size: 2.85pt, fill: ink)[Kamohio], anchor: "center", angle: -28deg)
  draw.content(P(360, 246), text(size: 2.85pt, fill: ink)[Kealaikahiki], anchor: "center")
  draw.content(P(390, 272), text(size: 2.73pt, fill: ink)[Honokoa], anchor: "center")
  draw.content(P(858, 315), text(size: 3.84pt, fill: ink)[Kanapou], anchor: "center")
  draw.content(P(872, 528), text(size: 3.47pt, fill: ink)[Halona Pt], anchor: "center")
  draw.content(P(650, 565), text(size: 2.6pt, fill: ink)[Lee o Kuheia], anchor: "center")
  draw.content(P(300, 565), text(size: 2.6pt, fill: ink)[Keanakeiki], anchor: "center")
  draw.content(P(480, 582), text(size: 2.6pt, fill: ink)[Kaukau], anchor: "center")
  draw.content(P(155, 392), text(size: 2.6pt, fill: ink)[Papakanui], anchor: "center")
  draw.content(P(632, 330), text(size: 2.6pt, fill: ink)[Lua Kealialalo], anchor: "center")

  // 中部红色小标记（原图淡红印迹）
  draw.line(P(530, 452), P(538, 438), P(545, 452), close: true, stroke: (paint: rgb(190, 120, 105), thickness: 0.6pt))
})
