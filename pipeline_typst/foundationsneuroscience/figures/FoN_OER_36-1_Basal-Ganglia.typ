// ============================================================
//  图：基底核解剖（FoN_OER_36-1_Basal-Ganglia，1281x~500）
//  冠状切面：纹状体（尾状核、壳核）、苍白球、黑质与丘脑底核；
//  左小图示脑内位置。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 500 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 500), fill: white, stroke: none)

  // ---------- 左小图：脑侧面 + 蓝色基底核区 ----------
  draw.bezier(P(70, 300), P(80, 220), P(72, 260), P(76, 235), stroke: 1.8pt + black)
  draw.bezier(P(80, 220), P(130, 170), P(95, 195), P(112, 180), stroke: 1.8pt + black)
  draw.bezier(P(130, 170), P(190, 190), P(160, 170), P(180, 180), stroke: 1.8pt + black)
  draw.bezier(P(190, 190), P(220, 300), P(218, 230), P(220, 270), stroke: 1.8pt + black)
  draw.bezier(P(220, 300), P(190, 420), P(215, 360), P(205, 400), stroke: 1.8pt + black)
  draw.bezier(P(190, 420), P(130, 440), P(165, 435), P(145, 440), stroke: 1.8pt + black)
  draw.bezier(P(130, 440), P(70, 360), P(95, 420), P(78, 400), stroke: 1.8pt + black)
  draw.bezier(P(70, 360), P(70, 300), P(66, 330), P(67, 315), stroke: 1.8pt + black)
  draw.circle(P(140, 300), radius: (28 * u, 34 * u), fill: rgb("#4a9ad0"), stroke: 1.4pt + black)

  // ---------- 右：冠状切面（米色，脑回褶皱轮廓） ----------
  let oc = 2.4pt + black
  let beige = rgb("#e8dcc0")
  draw.circle(P(640, 250), radius: (270 * u, 210 * u), fill: beige, stroke: oc)
  // 脑沟（棕色曲线，若干内陷）
  for i in range(14) {
    let a = (10 + i * 26) * 1deg
    let x1 = 640 + calc.cos(a) * 250
    let y1 = 250 + calc.sin(a) * 190
    let x2 = 640 + calc.cos(a + 0.1rad) * 130
    let y2 = 250 + calc.sin(a + 0.1rad) * 100
    draw.bezier(P(x1, y1), P(x2, y2), P((x1 + x2) / 2 + 10, (y1 + y2) / 2 - 10), P(x2, y2), stroke: 2pt + rgb("#8a6a3a"))
  }
  // 侧脑室（白色空隙）
  draw.bezier(P(560, 170), P(640, 160), P(590, 160), P(620, 158), stroke: 2pt + black)
  draw.bezier(P(640, 160), P(720, 170), P(690, 160), P(710, 165), stroke: 2pt + black)
  draw.bezier(P(720, 170), P(700, 230), P(725, 200), P(712, 220), stroke: 2pt + black)
  draw.bezier(P(700, 230), P(640, 240), P(680, 240), P(660, 242), stroke: 2pt + black)
  draw.bezier(P(640, 240), P(560, 230), P(610, 240), P(585, 235), stroke: 2pt + black)
  draw.bezier(P(560, 230), P(560, 170), P(555, 200), P(556, 185), stroke: 2pt + black)
  // 第三脑室（中线白条）
  draw.rect(P(636, 250), P(646, 420), fill: white, stroke: 1.8pt + black, radius: 0.05)

  // ---------- 基底核结构（蓝色） ----------
  let blu = rgb("#4a9ad0")
  // 尾状核（侧脑室外侧壁上的小蓝块，两侧）
  for (x, y) in ((585, 190), (700, 190)) {
    draw.circle(P(x, y), radius: (18 * u, 24 * u), fill: blu, stroke: 1.8pt + black)
  }
  // 壳核（外侧较大团，两侧）
  for (x, y) in ((480, 320), (810, 320)) {
    draw.circle(P(x, y), radius: (40 * u, 48 * u), fill: blu, stroke: 1.8pt + black)
  }
  // 苍白球（壳核内侧，两侧）
  for (x, y) in ((520, 340), (770, 340)) {
    draw.circle(P(x, y), radius: (22 * u, 30 * u), fill: rgb("#7ab8e0"), stroke: 1.8pt + black)
  }
  // 黑质（下方细长条，两侧）
  for (x, y) in ((560, 440), (710, 440)) {
    draw.line(P(x - 20, y), P(x + 20, y + 8), stroke: 10pt + blu)
    draw.line(P(x - 20, y), P(x + 20, y + 8), stroke: 1.6pt + black)
  }
  // 丘脑底核（中部小蓝圆，两侧）
  for (x, y) in ((600, 400), (680, 400)) {
    draw.circle(P(x, y), radius: (14 * u, 10 * u), fill: blu, stroke: 1.8pt + black)
  }

  // ---------- 标签 ----------
  T(P(900, 120), [纹状体], size: 14pt, anchor: "start")
  draw.line(P(895, 130), P(730, 170), stroke: 1.8pt + black)
  T(P(900, 180), [尾状核], size: 14pt, anchor: "start")
  draw.line(P(895, 190), P(730, 195), stroke: 1.8pt + black)
  T(P(900, 240), [壳核], size: 14pt, anchor: "start")
  draw.line(P(895, 250), P(850, 305), stroke: 1.8pt + black)
  T(P(900, 300), [苍白球], size: 14pt, anchor: "start")
  draw.line(P(895, 310), P(790, 330), stroke: 1.8pt + black)
  draw.line(P(895, 310), P(790, 350), stroke: 1.8pt + black)
  T(P(480, 500), [黑质], size: 14pt, anchor: "end")
  draw.line(P(485, 490), P(545, 445), stroke: 1.8pt + black)
  T(P(640, 540), [底丘脑核], size: 14pt)
  draw.line(P(640, 525), P(610, 415), stroke: 1.8pt + black)
})
