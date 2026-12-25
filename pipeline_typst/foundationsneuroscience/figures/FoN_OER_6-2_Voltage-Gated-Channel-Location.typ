// ============================================================
//  图：电压门控通道的位置（FoN_OER_6-2_Voltage-Gated-Channel-Location，1281x~500）
//  神经元示意：树突与胞体、轴丘、有髓鞘轴突、突触前末梢；
//  红色箭头指示电压门控通道富集的部位（轴丘、轴突、末梢）。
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

  let oc = 2.2pt + black
  // ---------- 胞体 ----------
  draw.bezier(P(230, 200), P(270, 140), P(240, 165), P(255, 148), stroke: oc)
  draw.bezier(P(270, 140), P(340, 170), P(305, 145), P(330, 160), stroke: oc)
  draw.bezier(P(340, 170), P(360, 250), P(360, 205), P(362, 230), stroke: oc)
  draw.bezier(P(360, 250), P(320, 310), P(350, 285), P(335, 305), stroke: oc)
  draw.bezier(P(320, 310), P(250, 300), P(285, 315), P(265, 305), stroke: oc)
  draw.bezier(P(250, 300), P(220, 250), P(235, 285), P(222, 270), stroke: oc)
  draw.bezier(P(220, 250), P(230, 200), P(215, 225), P(220, 210), stroke: oc)
  // 细胞核
  draw.circle(P(290, 230), radius: (28 * u, 22 * u), fill: white, stroke: 1.8pt + black)
  // 树突（四面八方分支）
  let dend = (
    ((260, 150), (230, 80), (190, 30)),
    ((290, 145), (300, 70), (280, 20)),
    ((325, 155), (380, 90), (420, 40)),
    ((350, 180), (430, 160), (500, 130)),
    ((352, 230), (440, 250), (510, 270)),
    ((330, 300), (390, 360), (430, 420)),
    ((280, 310), (270, 380), (240, 440)),
    ((240, 290), (170, 330), (95, 350)),
  )
  for (a, b, c) in dend {
    draw.bezier(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), P((a.at(0) + b.at(0)) / 2 + 10, (a.at(1) + b.at(1)) / 2 - 10), P(b.at(0), b.at(1)), stroke: 2pt + black)
    draw.bezier(P(b.at(0), b.at(1)), P(c.at(0), c.at(1)), P((b.at(0) + c.at(0)) / 2 - 8, (b.at(1) + c.at(1)) / 2 + 8), P(c.at(0), c.at(1)), stroke: 1.8pt + black)
    // 末端分叉
    draw.line(P(c.at(0), c.at(1)), P(c.at(0) + 25, c.at(1) - 15), stroke: 1.6pt + black)
    draw.line(P(c.at(0), c.at(1)), P(c.at(0) - 20, c.at(1) - 22), stroke: 1.6pt + black)
  }

  // ---------- 轴突 ----------
  draw.bezier(P(355, 260), P(390, 300), P(370, 275), P(385, 295), stroke: 2.4pt + black)
  // 轴丘
  draw.bezier(P(390, 300), P(460, 380), P(420, 330), P(450, 365), stroke: oc)
  // 髓鞘节段（灰色圆角块）
  let segs = ((470, 400), (560, 430), (650, 450), (740, 430), (830, 400))
  for (x, y) in segs {
    draw.rect(P(x - 30, y - 18), P(x + 30, y + 18), radius: 0.2, fill: rgb("#9a9a9a"), stroke: 2pt + black)
  }
  // 轴突连接线
  draw.bezier(P(450, 370), P(470, 400), P(458, 385), P(468, 395), stroke: 2.2pt + black)
  draw.bezier(P(470, 400), P(560, 430), P(510, 415), P(545, 425), stroke: 2.2pt + black)
  draw.bezier(P(560, 430), P(650, 450), P(600, 440), P(635, 448), stroke: 2.2pt + black)
  draw.bezier(P(650, 450), P(740, 430), P(690, 445), P(725, 435), stroke: 2.2pt + black)
  draw.bezier(P(740, 430), P(830, 400), P(780, 420), P(815, 405), stroke: 2.2pt + black)
  // 突触前末梢（分支）
  draw.bezier(P(830, 400), P(880, 380), P(850, 390), P(870, 382), stroke: 2.2pt + black)
  for (dx, dy) in ((40, -60), (60, -20), (70, 20), (55, 55), (25, -85)) {
    draw.bezier(P(880, 380), P(920 + dx, 380 + dy), P(900, 380), P(920 + dx, 380 + dy), stroke: 2pt + black)
    draw.circle(P(920 + dx, 380 + dy), radius: 0.06, fill: white, stroke: 2pt + black)
  }
  // 红色箭头（示通道所在）
  let red = rgb("#c0302a")
  for (x1, y1, x2, y2) in ((330, 340, 400, 315), (640, 340, 650, 425), (860, 220, 905, 300)) {
    draw.line(P(x1, y1), P(x2, y2), stroke: 3pt + red)
    draw.line(P(x2, y2), P(x2 - 14, y2 - 6), stroke: 3pt + red)
    draw.line(P(x2, y2), P(x2 + 4, y2 - 14), stroke: 3pt + red)
  }

  // ---------- 标签 ----------
  T(P(360, 400), [轴突], size: 14pt, anchor: "end")
  draw.line(P(370, 390), P(450, 380), stroke: 1.8pt + black)
  T(P(430, 470), [轴丘], size: 14pt, anchor: "start")
  draw.line(P(425, 460), P(410, 330), stroke: 1.8pt + black)
  T(P(970, 400), [突触前], size: 14pt, anchor: "start")
  T(P(970, 428), [末梢], size: 14pt, anchor: "start")
  draw.line(P(965, 410), P(890, 385), stroke: 1.8pt + black)
  // 轴突括号
  draw.line(P(620, 500), P(640, 515), P(900, 470), P(880, 455), stroke: 1.8pt + black)
  T(P(770, 540), [轴突], size: 14pt)
})
