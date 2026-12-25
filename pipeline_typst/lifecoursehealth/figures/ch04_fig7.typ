// ============================================================
//  图 4.7（原 ch04_fig7.png） 基于早期发展量表（EDI）的
//  不列颠哥伦比亚省社区发展脆弱性变异（交互地图截图重绘）。
//  原图 1306×946，上方 230px 为正文页文字，此处裁去，仅保留信息图本体；
//  重绘时纵坐标整体上移 230px。地图为风格化近似，区域/图例/配色对应原图。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1306
#let H = 716
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  // ---------- 地图底色：海洋与邻省 ----------
  rect(405, 0, W, H, fill: rgb("#a8d2d8"), stroke: none)
  // 邻省陆地（右上与右缘灰色）
  pl(((1130, 0), (W, 0), (W, 360), (1250, 300), (1180, 160), (1150, 60)), fill: rgb("#c4c4c4"), stroke: st(luma(150), 0.6pt), close: true)

  // ---------- BC 本土多边形（浅橙底色） ----------
  pl(((480, 0), (1248, 0), (1256, 420), (1240, 500), (1180, 600),
      (1040, 680), (900, 716), (800, 716), (700, 640), (610, 560),
      (560, 440), (520, 320), (490, 200), (470, 90)),
     fill: rgb("#f6e7dc"), stroke: st(white, 1.4pt), close: true)
  // 温哥华岛
  pl(((530, 490), (570, 460), (640, 480), (690, 560), (660, 640), (600, 670), (550, 625), (520, 560)),
     fill: rgb("#f0c2ae"), stroke: st(white, 1.4pt), close: true)
  // 海达瓜依
  pl(((430, 250), (468, 240), (480, 292), (445, 310)), fill: rgb("#f0c2ae"), stroke: st(white, 1.2pt), close: true)

  // ---------- 分区着色（与原图红-橙-浅色分布近似） ----------
  let regs = (
    (rgb("#f2b6a0"), ((480, 10), (650, 10), (650, 150), (500, 160))),
    (rgb("#ee9c80"), ((650, 10), (880, 10), (900, 140), (650, 150))),
    (rgb("#f5cdbc"), ((880, 10), (1240, 10), (1240, 210), (900, 140))),
    (rgb("#e88b6d"), ((500, 160), (650, 150), (700, 280), (560, 330))),
    (rgb("#d1604a"), ((650, 150), (900, 140), (940, 300), (700, 280))),
    (rgb("#b83232"), ((760, 260), (980, 230), (1040, 370), (880, 420), (720, 360))),
    (rgb("#e8a07f"), ((980, 230), (1240, 210), (1248, 420), (1120, 480), (1040, 370))),
    (rgb("#f4d3c3"), ((560, 330), (700, 280), (720, 360), (700, 500), (600, 560), (560, 440))),
    (rgb("#efb39c"), ((720, 360), (880, 420), (1000, 430), (900, 600), (760, 590), (700, 500))),
    (rgb("#c9403a"), ((880, 420), (1040, 370), (1120, 480), (1180, 600), (1040, 680), (900, 716), (760, 620), (900, 600))),
    (rgb("#f1b6a0"), ((1040, 680), (1180, 600), (1256, 560), (1248, 420), (1120, 480), (1000, 580))),
  )
  for (col, pts) in regs {
    pl(pts, fill: col, stroke: st(white, 1.0pt), close: true)
  }
  // 流域/学区边界线（细灰）
  ln((650, 150), (700, 280), stroke: st(luma(235), 0.7pt))
  ln((900, 140), (880, 420), stroke: st(luma(235), 0.7pt))
  ln((700, 280), (760, 590), stroke: st(luma(235), 0.7pt))

  // 地图上的分区名（小号灰字，位置与原图大体对应）
  let names = (
    (540, 60, "Stikine"), (700, 65, "Fort Nelson"), (1000, 70, "Peace River"),
    (575, 200, "Nechako"), (760, 170, "Prince George"), (1100, 160, "Fort St. John"),
    (640, 310, "Cariboo"), (830, 300, "Quesnel"), (1000, 290, "McBride"),
    (620, 430, "Coast"), (800, 470, "Kamloops"), (970, 360, "Revelstoke"),
    (1080, 430, "Golden"), (900, 560, "Okanagan"), (1060, 590, "Kootenay"),
    (590, 560, "Vancouver Island"), (740, 670, "Lower Mainland"), (1200, 330, "Rocky Mtn"),
  )
  for (x, y, s) in names {
    txt(x, y, s, size: 6.2pt, fill: luma(70))
  }
  txt(840, 692, [School District 9], size: 6.2pt, fill: luma(60))

  // ---------- 左侧面板 ----------
  rect(0, 0, 405, H, fill: rgb("#edf3f2"), stroke: st(luma(170), 0.8pt))
  // EDI 红色标志
  rect(12, 8, 112, 110, fill: rgb("#c0392b"), stroke: none, radius: 3pt)
  txt(62, 48, [EDI], size: 21pt, fill: white, weight: "bold")
  txt(62, 82, [早期发展量表], size: 6.8pt, fill: white)
  // 分区标题
  rect(8, 145, 395, 188, fill: luma(210), stroke: none)
  txt(20, 166, [在一个或多个量表上脆弱], size: 8.6pt, weight: "bold", anchor: "west")
  // 图例：百分比脆弱色带
  txt(16, 210, [脆弱百分比], size: 7.0pt, anchor: "west")
  let segs = (rgb("#f7fbff"), rgb("#e5f0f8"), rgb("#cfe2f0"), rgb("#f6c9b4"), rgb("#ec8f72"), rgb("#d6604d"), rgb("#b2182b"), rgb("#7f0000"))
  for (i, col) in segs.enumerate() {
    let xa = 16 + i * 47
    rect(xa, 224, xa + 47, 250, fill: col, stroke: st(luma(180), 0.5pt))
  }
  let ticks = ("0%", "15%", "20%", "25%", "30%", "35%", "40%", "100%")
  for (i, t) in ticks.enumerate() {
    txt(16 + i * 47 + (if i == 7 { 47 } else { 0 }), 267, t, size: 5.8pt, anchor: if i == 7 { "east" } else { "west" })
  }
  rect(16, 290, 36, 308, fill: white, stroke: st(luma(130), 0.8pt))
  txt(44, 299, [无数据], size: 6.6pt, anchor: "west")
  // 选项卡
  rect(8, 326, 395, 360, fill: luma(225), stroke: none, radius: 2pt)
  txt(16, 343, [学区], size: 7.2pt, anchor: "west")
  txt(100, 343, [地方卫生区], size: 7.2pt, anchor: "west")
  txt(205, 343, [社区/街区], size: 7.2pt, weight: "bold", anchor: "west")
  ln((205, 354), (272, 354), stroke: st(rgb("#c0392b"), 1.4pt))
  // 全 BC 汇总
  txt(16, 382, [不列颠哥伦比亚全省], size: 8.6pt, weight: "bold", anchor: "west")
  ln((16, 394), (196, 394), stroke: st(rgb("#c0392b"), 1.2pt))
  // 波次
  let waves = ("第 2 波", "第 3 波", "第 4 波", "第 5 波", "第 6 波")
  let years = ("2008–09", "2010–11", "2012–13", "2014–15", "2016–17")
  for (i, w) in waves.enumerate() {
    txt(22 + i * 76, 420, w, size: 7.0pt, weight: if i == 0 { "bold" } else { "regular" })
    txt(22 + i * 76, 443, years.at(i), size: 6.2pt)
  }
  // 儿童数量与脆弱百分比摘要框
  txt(16, 478, [儿童数量], size: 6.8pt, anchor: "west")
  for (i, n) in ("54,781", "60,180", "59,420", "61,503", "63,190").enumerate() {
    rect(18 + i * 75, 490, 84 + i * 75, 516, fill: white, stroke: st(luma(160), 0.7pt))
    txt(51 + i * 75, 503, n, size: 6.4pt)
  }
  txt(16, 546, [脆弱百分比], size: 6.8pt, anchor: "west")
  for (i, n) in ("29%", "30%", "28%", "27%", "27%").enumerate() {
    rect(18 + i * 75, 558, 84 + i * 75, 584, fill: white, stroke: st(luma(160), 0.7pt))
    txt(51 + i * 75, 571, n, size: 6.4pt)
  }
  txt(16, 620, [来源：不列颠哥伦比亚大学人类早期学习伙伴计划], size: 6.0pt, anchor: "west")
  txt(16, 640, [http://earlylearning.ubc.ca/interactive-map/], size: 6.0pt, anchor: "west", fill: rgb("#2a5d9c"))
}, length: 1cm))
