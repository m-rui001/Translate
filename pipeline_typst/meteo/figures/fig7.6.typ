// =====================================================================
// 图 7.6 —— 三种最常用的荒川网格 A、B、C（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig7.6.png（769×1428 px）
//
// 上：A 网格，u、v、h 全部位于同一套格点 (i, j)；
// 中：B 网格，u、v 位于格点 (i, j)，h 位于网格单元中心；
// 下：C 网格，h 位于格点 (i, j)，u 位于东/西面心，v 位于南/北面心。
// 颜色：u 蓝、v 红、h 绿；实线为单元边界，点线为半格点连线。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 769
#let H = 1428
#let u = 13 / W
#set page(width: 13cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#222222")
#let c-blue = rgb("#2f5597")
#let c-red = rgb("#d62728")
#let c-green = rgb("#2e8b3d")

// 在 (x, y) 处放白底标签，盖住其后的线条（模拟原图的文字留白）
#let tag(x, y, w, h, body) = {
  draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), fill: white, stroke: none)
  draw.content(P(x, y), body)
}

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= A 网格 =================
  let ax = (130, 310, 490)
  let ay = (45, 230, 380)
  for y in ay { draw.line(P(130, y), P(510, y), stroke: 1.3pt + c-ink) }
  for x in ax { draw.line(P(x, 45), P(x, 380), stroke: 1.3pt + c-ink) }
  for y in ay {
    for x in ax {
      tag(x - 38, y - 3, 50, 20, [
        #text(size: 10pt, fill: c-blue)[$u$]#text(size: 10pt)[,]#text(size: 10pt, fill: c-red)[$v$]#text(size: 10pt)[,]#text(size: 10pt, fill: c-green)[$h$]
      ])
    }
  }
  // 行/列标签
  draw.content(P(32, 45), text(size: 12pt)[$j + 1$])
  draw.content(P(18, 230), text(size: 12pt)[$j$])
  draw.content(P(32, 380), text(size: 12pt)[$j - 1$])
  draw.content(P(130, 493), text(size: 12pt)[$i - 1$])
  draw.content(P(310, 493), text(size: 12pt)[$i$])
  draw.content(P(490, 493), text(size: 12pt)[$i + 1$])
  draw.content(P(690, 235), text(size: 17pt)[A 网格])

  // ================= B 网格 =================
  let bx = (130, 310, 490)
  let by = (560, 750, 930)
  for y in by { draw.line(P(130, y), P(510, y), stroke: 1.3pt + c-ink) }
  for x in bx { draw.line(P(x, 560), P(x, 930), stroke: 1.3pt + c-ink) }
  // 绿色点线：h 点的网格
  let gdash = (paint: c-green, thickness: 1pt, dash: (array: (2pt, 3pt)))
  for x in (230, 410) { draw.line(P(x, 560), P(x, 930), stroke: gdash) }
  for y in (680, 850) { draw.line(P(130, y), P(510, y), stroke: gdash) }
  for y in by {
    for x in bx {
      tag(x - 34, y - 2, 48, 20, [
        #text(size: 10pt, fill: c-blue)[$u$]#text(size: 10pt)[,]#text(size: 10pt, fill: c-red)[$v$]
      ])
    }
  }
  for y in (680, 850) {
    for x in (230, 410) {
      tag(x - 2, y - 4, 22, 22, text(size: 11pt, fill: c-green)[$h$])
    }
  }
  // 行/列标签
  draw.content(P(48, 560), text(size: 12pt)[$j + 1$])
  draw.content(P(62, 685), text(size: 12pt, fill: c-green)[$j + 1$])
  draw.content(P(70, 750), text(size: 12pt)[$j$])
  draw.content(P(62, 855), text(size: 12pt, fill: c-green)[$j$])
  draw.content(P(48, 930), text(size: 12pt)[$j - 1$])
  draw.content(P(130, 958), text(size: 12pt)[$i - 1$])
  draw.content(P(232, 958), text(size: 12pt, fill: c-green)[$i$])
  draw.content(P(310, 958), text(size: 12pt)[$i$])
  draw.content(P(412, 958), text(size: 12pt, fill: c-green)[$i + 1$])
  draw.content(P(490, 958), text(size: 12pt)[$i + 1$])
  draw.content(P(690, 705), text(size: 17pt)[B 网格])

  // ================= C 网格 =================
  let cy = (1030, 1220, 1420)
  for y in cy { draw.line(P(130, y), P(510, y), stroke: 1.3pt + c-ink) }
  for x in (130, 310, 490) { draw.line(P(x, 1030), P(x, 1420), stroke: 1.3pt + c-ink) }
  let rdash = (paint: c-red, thickness: 1pt, dash: (array: (2pt, 3pt)))
  let bdash = (paint: c-blue, thickness: 1pt, dash: (array: (2pt, 3pt)))
  for x in (230, 410) { draw.line(P(x, 1030), P(x, 1420), stroke: rdash) }
  for y in (1105, 1285) { draw.line(P(130, y), P(510, y), stroke: bdash) }
  // v 点（红）位于南北面心
  for y in cy {
    for x in (230, 410) {
      tag(x, y - 2, 24, 22, text(size: 11pt, fill: c-red)[$v$])
    }
  }
  // u（蓝）与 h（绿）位于东西面心 / 单元中心
  for y in (1105, 1285) {
    for x in (130, 310, 490) {
      tag(x, y - 2, 22, 22, text(size: 11pt, fill: c-blue)[$u$])
    }
    for x in (230, 410) {
      tag(x, y - 2, 22, 22, text(size: 11pt, fill: c-green)[$h$])
    }
  }
  // 行/列标签
  draw.content(P(55, 1030), text(size: 12pt, fill: c-red)[$j + 1$])
  draw.content(P(48, 1108), text(size: 12pt, fill: c-blue)[$j + 1$])
  draw.content(P(65, 1220), text(size: 12pt, fill: c-red)[$j$])
  draw.content(P(58, 1288), text(size: 12pt, fill: c-blue)[$j$])
  draw.content(P(55, 1420), text(size: 12pt, fill: c-red)[$j - 1$])
  draw.content(P(130, 1450), text(size: 12pt, fill: c-blue)[$i - 1$])
  draw.content(P(232, 1450), text(size: 12pt, fill: c-red)[$i$])
  draw.content(P(310, 1450), text(size: 12pt, fill: c-blue)[$i$])
  draw.content(P(412, 1450), text(size: 12pt, fill: c-red)[$i + 1$])
  draw.content(P(490, 1450), text(size: 12pt, fill: c-blue)[$i + 1$])
  draw.content(P(690, 1165), text(size: 17pt)[C 网格])
})
