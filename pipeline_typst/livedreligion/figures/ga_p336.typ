// =====================================================================
// 图（第 16 章 图 5）—— 较低神庙（Ia）平面图及铭文 CIL II 2395a–d 位置
// 原图：pipeline_typst/livedreligion/figures/ga_p336.jpg（787×490）
// 据 Alföldy 1997, 199, fig. 7。左侧为岩凿空间（编号 1–5），
// 右侧为矩形神庙（cella + pronaos），斜线区为铭文所在；比例尺 0–5 m。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 787
#set page(width: W * 1cm, height: 490 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let ln = rgb("#222222")
#let lt = rgb("#888888")

#context canvas({
  draw.rect(P(0, 0), P(787, 490), fill: white, stroke: none)

  // 岩体轮廓（左侧不规则区域）
  let rock = ((12, 90), (100, 40), (240, 20), (360, 30), (470, 50), (600, 60), (740, 70), (776, 180), (740, 320), (600, 400), (380, 440), (180, 420), (60, 320), (14, 210))
  for i in range(rock.len()) {
    let a = rock.at(i)
    let b = rock.at(calc.rem(i + 1, rock.len()))
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1pt + ln)
  }
  // 内部岩壁线/等高线
  let contours = (
    (5.5, 110), (5.2, 150), (4.8, 190), (4.4, 230), (4.0, 270), (3.6, 310), (3.2, 350),
  )
  for (k, c) in contours {
    let prev = none
    for i in range(0, 31) {
      let t = i / 30
      let x = 40 + t * 690
      let y = 140 + c * 0.55 * calc.sin(t * 3.2 + k) + k * 11
      if prev != none { draw.line(P(..prev), P(x, y), stroke: 0.7pt + ln) }
      prev = (x, y)
    }
  }
  // 左侧编号 1–5 与灰色梯形/矩形
  draw.line(P(100, 70), P(150, 62), P(160, 82), P(104, 88), close: true, fill: rgb("#555555"), stroke: 0.8pt + ln)
  draw.content(P(128, 46), text(size: 11pt, weight: "bold")[5], anchor: "center")
  draw.line(P(200, 54), P(252, 46), P(256, 68), P(206, 74), close: true, fill: rgb("#555555"), stroke: 0.8pt + ln)
  draw.circle(P(232, 84), radius: 6pt, fill: white, stroke: 1pt + ln)
  draw.content(P(232, 36), text(size: 11pt, weight: "bold")[4], anchor: "center")
  draw.line(P(340, 38), P(402, 36), P(402, 58), P(342, 58), close: true, fill: rgb("#555555"), stroke: 0.8pt + ln)
  draw.content(P(368, 18), text(size: 11pt, weight: "bold")[3], anchor: "center")
  // 中央小方形结构（2）与竖井
  draw.rect(P(414, 112), P(438, 150), fill: white, stroke: 1.2pt + ln)
  draw.rect(P(424, 106), P(430, 112), fill: rgb("#555555"), stroke: 0.6pt + ln)
  draw.content(P(452, 146), text(size: 11pt, weight: "bold")[2], anchor: "center")
  // 编号 1 灰圆
  draw.circle(P(478, 384), radius: 12pt, fill: rgb("#8a8a8a"), stroke: none)
  draw.content(P(478, 384), text(size: 12pt, weight: "bold", fill: white)[1], anchor: "center")
  // 右侧神庙：矩形台基与房间
  draw.line(P(500, 190), P(700, 142), P(736, 260), P(536, 310), close: true, fill: rgb("#f4f4f4"), stroke: 1.2pt + ln)
  // 内殿 walls
  draw.line(P(530, 206), P(668, 172), P(690, 252), P(552, 286), close: true, fill: white, stroke: 1pt + ln)
  draw.line(P(622, 188), P(642, 240), stroke: 1pt + ln)
  // 内部小方块（基座/祭坛）
  for (x, y) in ((612, 200), (638, 196), (654, 196), (628, 238), (650, 234)) {
    draw.rect(P(x, y), P(x + 10, y + 8), fill: white, stroke: 0.8pt + ln)
  }
  // 斜线阴影区（铭文位置）
  let hat = ((588, 252), (654, 236), (662, 266), (596, 282))
  draw.line(P(..hat.at(0)), P(..hat.at(1)), P(..hat.at(2)), P(..hat.at(3)), close: true, fill: rgb("#e8e8e8"), stroke: 0.8pt + ln)
  for k in range(0, 9) {
    draw.line(P(592 + k * 8, 254), P(604 + k * 8, 280), stroke: 0.6pt + ln)
  }
  // 右侧灰色带与虚线边界
  draw.line(P(600, 60), P(700, 100), P(740, 240), P(720, 360), stroke: (paint: lt, thickness: 0.9pt, dash: "dashed"))
  draw.line(P(560, 96), P(700, 300), stroke: (paint: lt, thickness: 0.9pt, dash: (4pt, 3pt)))
  // 箭头（指向编号 1–5 及神庙）
  for (x1, y1, x2, y2) in ((300, 28, 384, 44), (330, 44, 352, 40), (450, 80, 470, 100), (520, 360, 490, 372)) {
    draw.line(P(x1, y1), P(x2, y2), stroke: 1.1pt + ln)
    let dx = x2 - x1
    let dy = y2 - y1
    let l = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / l
    let uy = dy / l
    draw.line(P(x2, y2), P(x2 - ux * 9 - uy * 4, y2 - uy * 9 + ux * 4), stroke: 1.1pt + ln)
    draw.line(P(x2, y2), P(x2 - ux * 9 + uy * 4, y2 - uy * 9 - ux * 4), stroke: 1.1pt + ln)
  }
  // 等高线数字
  for (x, y, t, rot) in (
    (72, 112, "1,00", 18), (66, 136, "0,60", 18), (200, 150, "1,40", 24), (290, 122, "1,00", 24),
    (344, 150, "2,40", 60), (330, 206, "2,20", 66), (300, 240, "1,80", 68), (252, 284, "1,40", 70),
    (216, 320, "0,60", 66),
  ) {
    draw.content(P(x, y), text(size: 6.5pt, rotate(rot * 1deg, reflow: true)[#t]), anchor: "center")
  }
  // 比例尺 0–5 m
  draw.line(P(612, 478), P(760, 478), stroke: 1.4pt)
  for (k, lab) in ((0, "0"), (1, ""), (2, ""), (3, ""), (4, ""), (5, "5 m")) {
    let xx = 612 + k * 29.6
    draw.line(P(xx, 470), P(xx, 486), stroke: 1pt)
    if lab != "" { draw.content(P(xx, 462), text(size: 8pt)[#lab], anchor: "center") }
  }
})
