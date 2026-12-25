// ============================================================
//  图：小脑深部核团（FoN_OER_37-3_Deep-Cerebellar-Nuclei，1281x~600）
//  上：小脑与放大框——顶核（绿）、间位核（粉）、齿状核（紫）；
//  下：水平切面——小脑皮层、深部核团、第四脑室与脑桥核。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 600 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.0pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 600), fill: white, stroke: none)

  // ---------- 上左：小脑（三横向叶） ----------
  let oc = 2.2pt + black
  // 小脑上方轮廓（展开的叶）
  draw.bezier(P(180, 200), P(240, 80), P(195, 140), P(220, 100), stroke: oc)
  draw.bezier(P(240, 80), P(420, 60), P(310, 55), P(370, 55), stroke: oc)
  draw.bezier(P(420, 60), P(560, 80), P(500, 55), P(540, 65), stroke: oc)
  draw.bezier(P(560, 80), P(620, 200), P(600, 130), P(615, 165), stroke: oc)
  draw.bezier(P(620, 200), P(500, 250), P(580, 240), P(540, 250), stroke: oc)
  draw.bezier(P(500, 250), P(420, 270), P(470, 265), P(445, 270), stroke: oc)
  draw.bezier(P(420, 270), P(340, 250), P(380, 265), P(360, 255), stroke: oc)
  draw.bezier(P(340, 250), P(180, 200), P(250, 240), P(210, 222), stroke: oc)
  // 叶片纹
  for i in range(7) {
    draw.bezier(P(220 + i * 4, 120 + i * 12), P(420, 105 + i * 16), P(310, 110 + i * 14), P(370, 108 + i * 15), stroke: 1.2pt + rgb("#666666"))
    draw.bezier(P(420, 105 + i * 16), P(600 - i * 4, 120 + i * 12), P(480, 108 + i * 15), P(540, 110 + i * 14), stroke: 1.2pt + rgb("#666666"))
  }
  // 深部核团（左小脑内的紫团）
  draw.circle(P(420, 190), radius: (48 * u, 26 * u), fill: rgb("#c8a0d0"), stroke: 1.6pt + black)
  draw.circle(P(385, 200), radius: (14 * u, 10 * u), fill: rgb("#8ac8a0"), stroke: 1.4pt + black)
  draw.circle(P(405, 200), radius: (12 * u, 9 * u), fill: rgb("#f0b0a0"), stroke: 1.4pt + black)
  // 放大框
  draw.rect(P(370, 160), P(470, 225), fill: none, stroke: 1.8pt + black)
  draw.line(P(470, 160), P(600, 100), stroke: 1.6pt + black)
  draw.line(P(470, 225), P(600, 350), stroke: 1.6pt + black)

  // ---------- 上右：放大框（三个核团） ----------
  draw.rect(P(600, 100), P(920, 350), fill: white, stroke: 2pt + black)
  // 顶核（绿，小椭圆）
  draw.circle(P(650, 190), radius: (10 * u, 34 * u), fill: rgb("#8ac8a0"), stroke: 1.6pt + black)
  // 间位核（粉，两椭圆）
  draw.circle(P(690, 190), radius: (10 * u, 36 * u), fill: rgb("#f0b0a0"), stroke: 1.6pt + black)
  draw.circle(P(715, 190), radius: (10 * u, 34 * u), fill: rgb("#f0b0a0"), stroke: 1.6pt + black)
  // 齿状核（紫，大块带褶皱）
  draw.bezier(P(770, 150), P(840, 130), P(795, 132), P(820, 128), stroke: 1.6pt + black)
  draw.bezier(P(840, 130), P(880, 190), P(875, 150), P(880, 175), stroke: 1.6pt + black)
  draw.bezier(P(880, 190), P(860, 250), P(885, 220), P(875, 245), stroke: 1.6pt + black)
  draw.bezier(P(860, 250), P(790, 255), P(835, 262), P(810, 260), stroke: 1.6pt + black)
  draw.bezier(P(790, 255), P(770, 200), P(775, 235), P(768, 220), stroke: 1.6pt + black)
  draw.bezier(P(770, 200), P(770, 150), P(762, 175), P(764, 160), stroke: 1.6pt + black)
  // 内侧褶皱
  for i in range(4) {
    draw.bezier(P(790 + i * 10, 165 + i * 10), P(820 + i * 10, 170 + i * 12), P(800 + i * 10, 165 + i * 11), P(810 + i * 10, 168 + i * 12), stroke: 1.2pt + black)
  }
  // 标签
  T(P(650, 95), [顶核], size: 8pt)
  draw.line(P(650, 108), P(650, 155), stroke: 1.6pt + black)
  T(P(700, 400), [间位核], size: 8pt)
  draw.line(P(690, 385), P(695, 230), stroke: 1.6pt + black)
  draw.line(P(710, 385), P(712, 228), stroke: 1.6pt + black)
  T(P(930, 200), [齿状核], size: 8pt, anchor: "start")
  draw.line(P(925, 205), P(880, 195), stroke: 1.6pt + black)

  // 分隔线
  draw.line(P(30, 440), P(650, 440), stroke: 1.6pt + black)

  // ---------- 下：水平切面 ----------
  // 小脑轮廓（大椭圆）
  draw.circle(P(400, 560), radius: (200 * u, 130 * u), fill: rgb("#f4e8d8"), stroke: 2.2pt + black)
  // 皮层（棕色带，褶皱）
  for i in range(26) {
    let a = (180 + i * 7) * 1deg
    let x1 = 400 + calc.cos(a) * 175
    let y1 = 560 + calc.sin(a) * 110
    let x2 = 400 + calc.cos(a) * 195
    let y2 = 560 + calc.sin(a) * 125
    if i < 14 {
      draw.bezier(P(x1, y1), P(x2, y2), P(x1 + 10, y1 - 10), P(x2, y2), stroke: 2pt + rgb("#8a5a3a"))
    }
  }
  // 内部结构：第四脑室（白色菱形）+ 深部核团（小圆）
  draw.bezier(P(380, 580), P(400, 560), P(388, 570), P(395, 562), stroke: 2pt + black)
  draw.bezier(P(400, 560), P(420, 580), P(405, 562), P(415, 570), stroke: 2pt + black)
  draw.bezier(P(420, 580), P(400, 600), P(415, 590), P(408, 598), stroke: 2pt + black)
  draw.bezier(P(400, 600), P(380, 580), P(395, 598), P(385, 590), stroke: 2pt + black)
  // 深部核团（小圆附近）
  for (x, y) in ((360, 570), (370, 590), (440, 570), (430, 590)) {
    draw.circle(P(x, y), radius: 0.04, fill: rgb("#c8a0d0"), stroke: 1.2pt + black)
  }
  // 脑桥核（下方两团浅色）
  draw.circle(P(370, 650), radius: (30 * u, 20 * u), fill: rgb("#f0d8d0"), stroke: 1.6pt + black)
  draw.circle(P(440, 650), radius: (30 * u, 20 * u), fill: rgb("#f0d8d0"), stroke: 1.6pt + black)

  // 标签
  T(P(180, 400), [小脑皮层], size: 8pt, anchor: "start")
  draw.line(P(300, 410), P(300, 440), stroke: 1.6pt + black)
  draw.line(P(300, 440), P(260, 440), stroke: 1.6pt + black)
  T(P(660, 540), [小脑深部], size: 8pt, anchor: "start")
  T(P(660, 568), [核团], size: 8pt, anchor: "start")
  draw.line(P(655, 550), P(450, 580), stroke: 1.6pt + black)
  T(P(660, 640), [第四脑室], size: 8pt, anchor: "start")
  draw.line(P(655, 640), P(490, 660), stroke: 1.6pt + black)
  T(P(180, 690), [脑桥核], size: 8pt)
  draw.line(P(250, 680), P(360, 655), stroke: 1.6pt + black)
})
