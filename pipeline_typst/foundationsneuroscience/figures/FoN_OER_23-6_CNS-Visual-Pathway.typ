// ============================================================
//  图：中枢视觉通路（FoN_OER_23-6_CNS-Visual-Pathway，1281x~700）
//  水平切面脑：视束自视交叉进入，外侧膝状体（橙色半圆）换元后，
//  经视放射投射到枕叶初级视觉皮层。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 700 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 700), fill: white, stroke: none)

  // ---------- 脑水平切面（上方为前） ----------
  let cx = 450
  let cy = 380
  // 外部脑轮廓（近似椭圆带脑回波浪）
  let outline = (
    P(cx, 70), P(cx - 90, 85), P(cx - 160, 130), P(cx - 200, 200), P(cx - 215, 290),
    P(cx - 230, 370), P(cx - 210, 450), P(cx - 170, 520), P(cx - 100, 590), P(cx - 40, 640),
    P(cx, 650), P(cx + 40, 640), P(cx + 100, 590), P(cx + 170, 520), P(cx + 210, 450),
    P(cx + 230, 370), P(cx + 215, 290), P(cx + 200, 200), P(cx + 160, 130), P(cx + 90, 85),
  )
  draw.line(..outline, close: true, fill: rgb("#e6d2b8"), stroke: 2.6pt + black)
  // 中央纵裂（上方）
  draw.line(P(cx, 70), P(cx, 190), stroke: 2.4pt + black)
  // 脑沟（脑回纹理）
  for i in range(14) {
    let a = i * 26deg
    let x0 = cx + calc.cos(a) * 200
    let y0 = cy + calc.sin(a) * 270
    let x1 = cx + calc.cos(a + 0.3rad) * 160
    let y1 = cy + calc.sin(a + 0.3rad) * 220
    draw.bezier(P(x0, y0), P((x0 + x1) / 2 + 12, (y0 + y1) / 2 - 12), P((x0 + x1) / 2 - 12, (y0 + y1) / 2 + 12), P(x1, y1), stroke: 1.3pt + black)
  }
  // 侧脑室（中央浅色双腔）
  draw.line(..(P(cx - 30, 240), P(cx - 10, 220), P(cx - 6, 300), P(cx - 30, 320)), close: true, fill: white, stroke: 1.2pt + black)
  draw.line(..(P(cx + 30, 240), P(cx + 10, 220), P(cx + 6, 300), P(cx + 30, 320)), close: true, fill: white, stroke: 1.2pt + black)

  // 视束（左/右，橙色与蓝色弧线）
  // 左视束（橙色：自视交叉向左后下方弯曲）
  draw.bezier(P(470, 400), P(390, 430), P(430, 415), P(360, 470), stroke: 8pt + rgb("#e08a2e"))
  draw.bezier(P(360, 470), P(350, 560), P(350, 510), P(350, 540), stroke: 8pt + rgb("#e08a2e"))
  draw.bezier(P(350, 560), P(390, 615), P(365, 595), P(380, 608), stroke: 8pt + rgb("#e08a2e"))
  // 右视束（蓝色）
  draw.bezier(P(530, 400), P(610, 430), P(570, 415), P(640, 470), stroke: 8pt + rgb("#3f7fc8"))
  draw.bezier(P(640, 470), P(650, 560), P(650, 510), P(650, 540), stroke: 8pt + rgb("#3f7fc8"))
  draw.bezier(P(650, 560), P(610, 615), P(635, 595), P(620, 608), stroke: 8pt + rgb("#3f7fc8"))
  // 外侧膝状体（橙色半圆，位于视束中段）
  draw.circle(P(355, 465), radius: (22 * u, 18 * u), fill: rgb("#e08a2e"), stroke: 1.2pt + black)
  draw.circle(P(645, 465), radius: (22 * u, 18 * u), fill: rgb("#3f7fc8"), stroke: 1.2pt + black)
  // 视交叉（中央小椭圆）
  draw.circle(P(500, 400), radius: (36 * u, 16 * u), fill: white, stroke: 1.6pt + black)

  // 标签
  T(P(660, 330), [视束进入], size: 10.5pt, anchor: "start")
  T(P(660, 362), [来自视交叉], size: 10.5pt, anchor: "start")
  ARR(P(655, 345), P(530, 398), stroke: 0.9pt + black, scale: 0.42)
  T(P(700, 470), [外侧膝状体], size: 10.5pt, anchor: "start")
  T(P(700, 502), [丘脑核团], size: 10.5pt, anchor: "start")
  ARR(P(695, 485), P(662, 470), stroke: 0.9pt + black, scale: 0.42)
  T(P(760, 610), [初级视觉皮层], size: 10.5pt, anchor: "start")
  ARR(P(755, 605), P(640, 600), stroke: 0.9pt + black, scale: 0.42)
})
