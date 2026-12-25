// 图 3.2 地质历史时期维管植物科级多样性变化（示意折线图）
// 原图 1361×840 px；横轴为距今年代（百万年，自左向右递减），纵轴为科数
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1361
#let PH = 840
#let W = 14.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh", region: "cn")

// 折线数据：距今（百万年）→ 科数（按原图走势量取近似值）
#let pts = (
  (410, 2), (397, 4), (385, 12), (372, 10), (362, 14), (345, 12), (330, 18),
  (315, 30), (308, 55), (300, 108), (295, 112), (288, 132), (275, 98), (265, 108),
  (258, 152), (250, 182), (243, 112), (240, 95), (232, 60), (228, 92), (220, 98),
  (212, 110), (205, 90), (198, 105), (192, 118), (188, 142), (182, 165), (176, 170),
  (170, 190), (166, 200), (160, 196), (155, 210), (148, 192), (140, 222), (130, 285),
  (120, 305), (110, 290), (100, 268), (92, 310), (82, 330), (72, 350), (62, 335),
  (52, 360), (46, 355), (38, 390), (34, 415), (27, 405), (20, 570), (14, 588),
  (8, 600), (3, 605),
)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 绘图区
  let x0 = 148
  let x1 = 1335
  let y0 = 78
  let y1 = 676
  // 纵轴刻度 0–700（每 100）
  for v in range(0, 701, step: 100) {
    let y = y1 - (y1 - y0) * v / 700
    draw.line(P(x0 - 8, y), P(x0, y), stroke: 0.8pt)
    draw.content(P(x0 - 16, y), anchor: "east", text(size: 9pt)[#v])
  }
  // 横轴：从 410 到 0，线性映射（左端 410，右端 0，范围 0–445 用于占位）
  let age2x(a) = x0 + (x1 - x0) * (430 - a) / 430
  // x 轴刻度 400,350,...,0
  for v in range(0, 401, step: 50) {
    let x = age2x(v)
    draw.line(P(x, y1), P(x, y1 + 8), stroke: 0.8pt)
    draw.content(P(x, y1 + 22), anchor: "north", text(size: 9pt)[#v])
  }
  // 主坐标轴
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.2pt)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.2pt)

  // 折线与数据点（空心圆）
  let poly = ()
  for (a, v) in pts {
    let y = y1 - (y1 - y0) * v / 700
    poly.push(P(age2x(a), y))
  }
  draw.line(..poly, stroke: 2.2pt + rgb("#2B2B2B"))
  for (a, v) in pts {
    let y = y1 - (y1 - y0) * v / 700
    draw.circle(P(age2x(a), y), radius: 8 * u, fill: white, stroke: 1.6pt + rgb("#2B2B2B"))
  }

  // 地质纪分段框（沿横轴下方）
  let bands = (
    (0, 52, "第三纪"),
    (52, 145, "白垩纪"),
    (145, 200, "侏罗纪"),
    (200, 250, "三叠纪"),
    (250, 300, "二叠纪"),
    (300, 360, "石炭纪"),
    (360, 410, "泥盆纪"),
  )
  for (aHi, aLo, name) in bands {
    let xa = age2x(aHi)
    let xb = age2x(aLo)
    draw.rect(P(xa, y1 + 46), P(xb, y1 + 82), stroke: 1pt + rgb("#2B2B2B"))
    draw.content(P((xa + xb) / 2, y1 + 64), anchor: "center", text(size: 9pt)[#name])
  }
  // 最左 Sil.
  draw.rect(P(x0, y1 + 46), P(age2x(410), y1 + 82), stroke: 1pt + rgb("#2B2B2B"))
  draw.content(P((x0 + age2x(410)) / 2, y1 + 64), anchor: "center", text(size: 9pt)[志留纪])

  // 五次生物事件竖虚线与顶部标签
  let events = (
    (355, "晚泥盆世"),
    (250, "二叠纪—三叠纪大灭绝"),
    (200, "三叠纪-侏罗纪"),
    (145, "被子植物"),
    (66, "白垩纪—古近纪大灭绝"),
  )
  for (a, label) in events {
    let x = age2x(a)
    draw.line(P(x, y0 + 20), P(x, y1), stroke: (paint: rgb("#555555"), thickness: 1pt, dash: "dashed"))
    // 红色闪电示意符号（简化折线）
    let xy = y0 - 8
    let zig = ((x, xy), (x - 16, xy + 22), (x - 5, xy + 22), (x - 18, xy + 52),
      (x + 4, xy + 20), (x - 8, xy + 20), (x + 8, xy))
    draw.line(..zig.map(p => P(p.at(0), p.at(1))), fill: rgb("#D93025"), stroke: 0.6pt + rgb("#A52218"))
    // 标签位置：晚泥盆世/三叠纪正上方；其他倾斜
    if a == 355 {
      draw.content(P(x - 60, 60), anchor: "south", text(size: 9pt)[#label])
    } else if a == 250 {
      draw.content(P(x - 12, 58), anchor: "south",
        text(size: 8.5pt)[#rotate(-32deg, reflow: true)[二叠纪—三叠纪大灭绝]])
    } else if a == 200 {
      draw.content(P(x - 40, 62), anchor: "south", text(size: 8pt)[#label])
    } else if a == 145 {
      draw.content(P(x + 10, 160), anchor: "south",
        text(size: 13pt)[#rotate(-90deg, reflow: true)[被子植物]])
    } else if a == 66 {
      draw.content(P(x - 4, 62), anchor: "south",
        text(size: 8.5pt)[#rotate(-26deg, reflow: true)[白垩纪—古近纪大灭绝]])
    }
  }

  // 古植物类群图标位置文字（简化标注）
  draw.content(P(236, 385), anchor: "south",
    text(size: 12pt)[#rotate(-90deg, reflow: true)[维管植物]])
  draw.content(P(318, 330), anchor: "south",
    text(size: 9pt)[#rotate(-90deg, reflow: true)[树 木]])
  draw.content(P(318, 412), anchor: "south", text(size: 7pt)[首次])
  draw.content(P(500, 304), anchor: "south",
    text(size: 12pt)[#rotate(-90deg, reflow: true)[裸子植物]])

  // 轴标题
  draw.content(P(42, (y0 + y1) / 2), anchor: "center",
    text(size: 12pt)[#rotate(-90deg, reflow: true)[科数]])
  draw.content(P((x0 + x1) / 2, y1 + 118), anchor: "north",
    text(size: 12pt)[地质年代　（百万年）])
})
