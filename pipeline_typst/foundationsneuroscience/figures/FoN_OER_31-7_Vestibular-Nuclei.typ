// ============================================================
//  图：前庭核及其传入（FoN_OER_31-7_Vestibular-Nuclei，1281x~450）
//  左：脑干背侧图与放大框；中：前庭核（外侧核、上核、内侧核、下核）；
//  右：半规管与耳石器官分别投射到相应前庭核。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 450 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 450), fill: white, stroke: none)

  // ---------- 左：脑干背面（小图） ----------
  let oc = 2pt + black
  draw.bezier(P(230, 180), P(260, 120), P(235, 155), P(250, 135), stroke: oc)
  draw.bezier(P(260, 120), P(300, 130), P(275, 125), P(290, 128), stroke: oc)
  draw.bezier(P(300, 130), P(340, 120), P(315, 125), P(330, 122), stroke: oc)
  draw.bezier(P(340, 120), P(370, 180), P(355, 140), P(365, 160), stroke: oc)
  draw.bezier(P(370, 180), P(300, 200), P(340, 195), P(320, 200), stroke: oc)
  draw.bezier(P(300, 200), P(230, 180), P(265, 200), P(245, 190), stroke: oc)
  draw.bezier(P(265, 200), P(250, 300), P(255, 240), P(248, 275), stroke: oc)
  draw.bezier(P(250, 300), P(270, 380), P(255, 340), P(265, 365), stroke: oc)
  draw.bezier(P(270, 380), P(310, 380), P(285, 390), P(298, 388), stroke: oc)
  draw.bezier(P(310, 380), P(330, 300), P(322, 345), P(330, 320), stroke: oc)
  draw.bezier(P(330, 300), P(320, 200), P(328, 250), P(322, 225), stroke: oc)
  // 放大框
  draw.rect(P(245, 230), P(320, 315), fill: none, stroke: 1.4pt + black)
  draw.line(P(320, 230), P(370, 120), stroke: 1.4pt + black)
  draw.line(P(320, 315), P(370, 380), stroke: 1.4pt + black)

  // ---------- 中：放大框 —— 前庭核 ----------
  draw.rect(P(380, 110), P(520, 360), fill: white, stroke: 2pt + black)
  // 上核（黄色，顶部小椭圆）
  draw.circle(P(460, 150), radius: (32 * u, 24 * u), fill: rgb("#f0d080"), stroke: 1.8pt + black)
  // 外侧核（绿色，左中椭圆）
  draw.circle(P(420, 185), radius: (20 * u, 30 * u), fill: rgb("#8ac8a0"), stroke: 1.8pt + black)
  // 内侧核（蓝色，右侧大椭圆）
  draw.circle(P(470, 215), radius: (28 * u, 65 * u), fill: rgb("#8ac0e0"), stroke: 1.8pt + black)
  // 下核（紫色，下方大区）
  draw.circle(P(445, 290), radius: (26 * u, 55 * u), fill: rgb("#c8a8d8"), stroke: 1.8pt + black)
  // 标签
  T(P(410, 60), [外侧], size: 13pt, anchor: "end")
  T(P(410, 88), [核团], size: 13pt, anchor: "end")
  draw.line(P(400, 80), P(415, 160), stroke: 1.8pt + black)
  T(P(500, 60), [上], size: 13pt, anchor: "start")
  T(P(500, 88), [核团], size: 13pt, anchor: "start")
  draw.line(P(500, 80), P(475, 135), stroke: 1.8pt + black)
  T(P(540, 215), [内侧], size: 13pt, anchor: "start")
  T(P(540, 243), [核团], size: 13pt, anchor: "start")
  draw.line(P(535, 225), P(490, 215), stroke: 1.8pt + black)
  T(P(540, 345), [下], size: 13pt, anchor: "start")
  T(P(540, 373), [核团], size: 13pt, anchor: "start")
  draw.line(P(535, 355), P(465, 310), stroke: 1.8pt + black)
  T(P(450, 430), [前庭核], size: 14pt)

  // 左侧：脑干标签
  T(P(250, 130), [脑干], size: 13pt, anchor: "end")
  draw.line(P(255, 140), P(290, 155), stroke: 1.8pt + black)

  // 分隔线
  draw.line(P(600, 20), P(600, 430), stroke: 1.4pt + black)

  // ---------- 右：半规管与耳石器官 ----------
  // 半规管图标
  T(P(700, 48), [半规管], size: 13pt, anchor: "start")
  draw.circle(P(790, 130), radius: 40 * u, fill: rgb("#f4d0c8"), stroke: 1.8pt + black)
  draw.bezier(P(770, 110), P(750, 70), P(765, 90), P(752, 78), stroke: 1.8pt + black)
  draw.bezier(P(750, 70), P(800, 65), P(770, 65), P(788, 62), stroke: 1.8pt + black)
  draw.bezier(P(800, 65), P(815, 105), P(812, 80), P(816, 95), stroke: 1.8pt + black)
  // 壶腹紫 + 毛细胞
  draw.rect(P(780, 125), P(800, 165), fill: rgb("#c8a0c8"), stroke: 1.6pt + black)
  draw.circle(P(790, 160), radius: 0.06, fill: rgb("#4aa8b8"), stroke: 1pt + black)
  // 耳石器官图标
  T(P(700, 255), [耳石器官], size: 13pt, anchor: "start")
  draw.rect(P(720, 280), P(850, 350), fill: rgb("#f4f0d0"), stroke: 1.8pt + black)
  draw.rect(P(720, 280), P(850, 300), fill: rgb("#f4e8f0"), stroke: 1.8pt + black)
  for i in range(8) {
    draw.circle(P(730 + i * 15, 280), radius: 0.055, fill: rgb("#555555"), stroke: 0.8pt + black)
  }
  for i in range(4) {
    draw.rect(P(735 + i * 28, 300), P(755 + i * 28, 340), fill: rgb("#8ac0e0"), stroke: 1.4pt + black)
    draw.line(P(745 + i * 28, 340), P(745 + i * 28, 360), stroke: 1.6pt + rgb("#3fa87a"))
  }
  // 右侧：前庭核（简化轮廓：上黄、侧绿、内蓝、下紫）
  draw.circle(P(930, 150), radius: (20 * u, 22 * u), fill: rgb("#f0d080"), stroke: 1.6pt + black)
  draw.circle(P(905, 200), radius: (16 * u, 30 * u), fill: rgb("#8ac8a0"), stroke: 1.6pt + black)
  draw.circle(P(960, 210), radius: (20 * u, 54 * u), fill: rgb("#8ac0e0"), stroke: 1.6pt + black)
  draw.circle(P(930, 290), radius: (20 * u, 50 * u), fill: rgb("#c8a8d8"), stroke: 1.6pt + black)
  // 传入线路：半规管 -> 上/内/外核（橙色）
  let orc = rgb("#e88a3a")
  draw.bezier(P(830, 135), P(900, 140), P(860, 135), P(880, 138), stroke: 2.4pt + orc)
  draw.bezier(P(830, 150), P(900, 155), P(860, 160), P(885, 160), stroke: 2.4pt + orc)
  draw.bezier(P(820, 165), P(880, 200), P(850, 185), P(865, 200), stroke: 2.4pt + orc)
  // 耳石器官 -> 下/内核（绿色）
  let gr = rgb("#3a9a5a")
  draw.bezier(P(800, 345), P(900, 290), P(850, 320), P(880, 300), stroke: 2.4pt + gr)
  draw.bezier(P(810, 350), P(930, 250), P(870, 320), P(900, 280), stroke: 2.4pt + gr)
})
