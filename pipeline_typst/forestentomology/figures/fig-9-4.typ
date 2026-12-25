// 图 9.4 北欧云杉八齿小蠹暴发时空格局 (a) 与区域同步性随距离变化 (b)(c)
// 原图 1378×969 px；地图轮廓为矢量示意近似
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1378
#let PH = 969
#let W = 14.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.0pt, lang: "zh", region: "cn")

// Catmull-Rom 平滑曲线转点列（输入像素点）
#let smooth(ctrl, steps: 16) = {
  let out = ()
  for i in range(ctrl.len() - 1) {
    let p0 = ctrl.at(i)
    let p1 = ctrl.at(i + 1)
    let pm = if i > 0 { ctrl.at(i - 1) } else { p0 }
    let pn = if i + 2 < ctrl.len() { ctrl.at(i + 2) } else { p1 }
    for k in range(steps) {
      let t = k / steps
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * ((2 * p0.at(0)) + (-pm.at(0) + p1.at(0)) * t + (2 * pm.at(0) - 5 * p0.at(0) + 4 * p1.at(0) - pn.at(0)) * t2 + (-pm.at(0) + 3 * p0.at(0) - 3 * p1.at(0) + pn.at(0)) * t3)
      let y = 0.5 * ((2 * p0.at(1)) + (-pm.at(1) + p1.at(1)) * t + (2 * pm.at(1) - 5 * p0.at(1) + 4 * p1.at(1) - pn.at(1)) * t2 + (-pm.at(1) + 3 * p0.at(1) - 3 * p1.at(1) + pn.at(1)) * t3)
      out.push((x, y))
    }
  }
  out.push(ctrl.last())
  out
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ================= 面板 (a)：北欧地图 =================
  draw.rect(P(18, 30), P(768, 700), stroke: 1pt + rgb("#444444"))
  // 面板标号
  draw.rect(P(40, 52), P(94, 116), fill: white, stroke: 1.4pt + rgb("#222222"))
  draw.content(P(67, 84), anchor: "center", text(size: 18.0pt, weight: "bold")[a])

  // 海洋底色
  draw.rect(P(18, 30), P(768, 700), fill: rgb("#FFFFFF"), stroke: none)

  // 斯堪的纳维亚半岛 + 芬兰陆地（浅灰填充，示意轮廓）
  let land = (
    (115, 150), (170, 108), (240, 95), (310, 90), (365, 72), (410, 42),
    (462, 30), (505, 46), (545, 85), (590, 92), (640, 100), (690, 120),
    (720, 180), (710, 260), (748, 350), (756, 450), (742, 540), (700, 590),
    (660, 638), (590, 660), (520, 668), (462, 652), (420, 600), (380, 560),
    (330, 585), (280, 620), (220, 632), (160, 600), (118, 540), (100, 460),
    (132, 400), (150, 340), (128, 280), (100, 220),
  )
  draw.line(..land.map(p => P(p.at(0), p.at(1))), close: true,
    fill: rgb("#EDEDED"), stroke: 1.6pt + rgb("#222222"))
  // 波的尼亚湾留白（白海湾楔形）
  let gulf = ((505, 280), (540, 230), (590, 200), (620, 230), (590, 300), (540, 340), (505, 330))
  draw.line(..gulf.map(p => P(p.at(0), p.at(1))), close: true,
    fill: white, stroke: 1pt + rgb("#333333"))
  // 湖泊（少量白块示意）
  for (cx, cy, rx, ry) in ((560, 360, 18, 28), (480, 330, 14, 22), (430, 300, 12, 20)) {
    let pts = ()
    for k in range(16) {
      let a = 2 * calc.pi * k / 16
      pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: white, stroke: 0.8pt + rgb("#555555"))
  }

  // 轮廓线（细灰曲线，近似原图多年份暴发前沿）
  let contours = (
    ((160, 230), (220, 200), (300, 215), (340, 280), (320, 350), (260, 390), (190, 380), (150, 320), (160, 230)),
    ((200, 260), (250, 240), (300, 260), (315, 310), (290, 350), (240, 360), (200, 330), (200, 260)),
    ((230, 330), (270, 300), (310, 310), (330, 360), (310, 420), (260, 450), (215, 420), (210, 370), (230, 330)),
    ((290, 210), (360, 190), (420, 210), (450, 270), (430, 330), (380, 360), (330, 340), (300, 280), (290, 210)),
    ((380, 250), (430, 240), (470, 280), (480, 340), (450, 390), (400, 400), (370, 350), (380, 250)),
    ((330, 380), (390, 370), (440, 410), (450, 470), (410, 510), (360, 500), (330, 450), (330, 380)),
    ((140, 450), (190, 430), (240, 450), (250, 500), (210, 540), (160, 530), (135, 490), (140, 450)),
  )
  for c in contours {
    let s = smooth(c)
    draw.line(..s.map(p => P(p.at(0), p.at(1))),
      stroke: 1.2pt + rgb("#555555"))
  }
  // 黑色粗曲线与传播箭头（表示主要传播方向）
  let thick1 = ((190, 470), (240, 430), (290, 400), (350, 390), (410, 420), (450, 470))
  draw.line(..smooth(thick1).map(p => P(p.at(0), p.at(1))), stroke: 2.6pt + rgb("#111111"))
  let thick2 = ((300, 560), (360, 600), (420, 620), (470, 600), (520, 560))
  draw.line(..smooth(thick2).map(p => P(p.at(0), p.at(1))), stroke: 2.6pt + rgb("#111111"))
  // 传播小箭头
  for (a, b) in (((405, 430), (450, 470)), ((350, 600), (400, 620)), ((250, 200), (300, 190))) {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 2.4pt + rgb("#111111"),
      mark: (end: "stealth", fill: rgb("#111111"), scale: 1.0))
  }
  // 年份小标注
  for (x, y, yr) in ((165, 300, "1920"), (145, 230, "1970"), (230, 170, "1980"),
    (315, 155, "1980"), (370, 215, "1990"), (330, 310, "1990"), (150, 520, "1990"),
    (220, 590, "1980"), (470, 80, "2000")) {
    draw.content(P(x, y), anchor: "center", text(size: 4.8pt)[#yr])
  }

  // 地名（带浅灰底块）
  for (x, y, w, h, name, sz) in (
    (60, 570, 66, 36, "挪威", 20pt),
    (300, 540, 66, 38, "瑞典", 20pt),
    (545, 400, 66, 40, "芬兰", 20pt),
  ) {
    draw.rect(P(x, y), P(x + w, y + h), fill: rgb("#E6E6E6"), stroke: none)
    draw.content(P(x + w / 2, y + h / 2), anchor: "center", text(size: sz)[#name])
  }

  // 指北针
  let nx = 625
  let ny = 545
  draw.line(P(nx, ny - 58), P(nx, ny + 58), stroke: 3pt + rgb("#111111"))
  draw.line(P(nx - 58, ny), P(nx + 58, ny), stroke: 3pt + rgb("#111111"))
  for (dx, dy) in ((0, -58), (0, 58), (-58, 0), (58, 0)) {
    draw.line(P(nx + dx, ny + dy), P(nx + dx - 10, ny + dy - 16), stroke: 3pt + rgb("#111111"))
    draw.line(P(nx + dx, ny + dy), P(nx + dx + 10, ny + dy + (if dy == 0 { -16 } else { 16 })), stroke: 3pt + rgb("#111111"))
  }
  draw.content(P(nx, ny - 72), anchor: "south", text(size: 10.2pt, weight: "bold")[N])

  // 比例尺 200 km
  draw.line(P(540, 630), P(740, 630), stroke: 3pt + rgb("#111111"))
  for x in (540, 740) {
    draw.line(P(x, 630), P(x, 620), stroke: 2pt + rgb("#111111"))
  }
  draw.content(P(640, 614), anchor: "south", text(size: 7.8pt)[200 km])

  // ================= 面板 (b) =================
  let bx0 = 900
  let bx1 = 1330
  let by0 = 40
  let by1 = 420
  draw.line(P(bx0, by0), P(bx0, by1), stroke: 1.4pt + rgb("#555555"))
  draw.line(P(bx0, by1), P(bx1, by1), stroke: 1.4pt + rgb("#555555"))
  // 阴影带（崩溃阶段）
  draw.rect(P(bx0, 175), P(bx1, 305), fill: rgb("#D2D2D2"), stroke: none)
  // 折线（示意：初始高、下降、局部波动）
  let bcurves = (
    ((12, 40), (70, 110), (140, 175), (200, 250), (260, 340), (340, 400), (420, 390)),
    ((12, 40), (60, 120), (120, 215), (180, 295), (240, 320), (300, 300), (420, 250)),
    ((12, 60), (80, 160), (160, 260), (230, 330), (300, 360), (380, 330), (420, 320)),
  )
  for c in bcurves {
    let s = smooth(c)
    draw.line(..s.map(p => P(bx0 + (bx1 - bx0) * p.at(0) / 420, by0 + (by1 - by0) * p.at(1) / 420)),
      stroke: 1.8pt + rgb("#444444"))
  }
  // 竖向点线
  for xv in (170, 200) {
    draw.line(P(bx0 + (bx1 - bx0) * xv / 300, by0), P(bx0 + (bx1 - bx0) * xv / 300, by1),
      stroke: (paint: rgb("#222222"), thickness: 1.4pt, dash: "dotted"))
  }
  // 标签
  draw.content(P(1010, 70), anchor: "center", text(size: 13.8pt)[初期阶段])
  draw.content(P(980, 132), anchor: "center", text(size: 13.8pt)[暴发阶段])
  draw.content(P(975, 230), anchor: "center", text(size: 13.8pt)[崩溃阶段])
  draw.content(P(1010, 320), anchor: "center", text(size: 12.0pt)[区域同步性])
  draw.content(P(985, 352), anchor: "center", text(size: 10.2pt)[0.12–0.42])
  // 面板标号框
  draw.rect(P(1270, 40), P(1324, 96), fill: white, stroke: 1.4pt + rgb("#222222"))
  draw.content(P(1297, 68), anchor: "center", text(size: 18.0pt, weight: "bold")[b])

  // ================= 面板 (c) =================
  let cy0 = 500
  let cy1 = 880
  draw.line(P(bx0, cy0), P(bx0, cy1), stroke: 1.4pt + rgb("#555555"))
  draw.line(P(bx0, cy1), P(bx1, cy1), stroke: 1.4pt + rgb("#555555"))
  // 阴影带（暴发/崩溃阶段）
  draw.rect(P(bx0, 555), P(bx1, 765), fill: rgb("#D2D2D2"), stroke: none)
  let ccurves = (
    ((12, 30), (40, 90), (70, 170), (110, 250), (160, 300), (220, 315), (300, 320), (360, 360), (420, 330)),
    ((12, 80), (50, 170), (100, 260), (150, 320), (200, 345), (260, 350), (330, 360), (420, 390)),
    ((12, 120), (40, 200), (90, 300), (140, 350), (200, 360), (280, 360), (360, 370), (420, 380)),
  )
  for c in ccurves {
    let s = smooth(c)
    draw.line(..s.map(p => P(bx0 + (bx1 - bx0) * p.at(0) / 420, cy0 + (cy1 - cy0) * p.at(1) / 420)),
      stroke: 1.8pt + rgb("#444444"))
  }
  // 竖向点线
  for xv in (172, 205, 250) {
    draw.line(P(bx0 + (bx1 - bx0) * xv / 300, cy0), P(bx0 + (bx1 - bx0) * xv / 300, cy1),
      stroke: (paint: rgb("#222222"), thickness: 1.4pt, dash: "dotted"))
  }
  draw.content(P(1010, 570), anchor: "center", text(size: 12.0pt)[初期阶段])
  draw.content(P(975, 622), anchor: "center", text(size: 13.8pt)[暴发阶段])
  draw.content(P(1070, 745), anchor: "center", text(size: 7.8pt)[崩溃阶段])
  draw.content(P(1010, 800), anchor: "center", text(size: 12.0pt)[区域同步性])
  draw.content(P(985, 835), anchor: "center", text(size: 10.2pt)[0.25–0.85])
  draw.rect(P(1270, 500), P(1324, 556), fill: white, stroke: 1.4pt + rgb("#222222"))
  draw.content(P(1297, 528), anchor: "center", text(size: 18.0pt, weight: "bold")[c])

  // x 刻度（b 与 c 共用底部形式）
  for xv in (0, 50, 100, 150, 200, 250, 300) {
    let x = bx0 + (bx1 - bx0) * xv / 300
    draw.line(P(x, cy1), P(x, cy1 + 8), stroke: 1.2pt)
    draw.content(P(x, cy1 + 16), anchor: "north", text(size: 10.2pt)[#xv])
    draw.line(P(x, by1), P(x, by1 + 8), stroke: 1.2pt)
  }
  draw.content(P((bx0 + bx1) / 2, 930), anchor: "north", text(size: 10.8pt)[距离（km）])
  // 纵排总标题
  draw.content(P(862, 460), anchor: "center",
    text(size: 13.8pt)[#rotate(-90deg, reflow: true)[相关系数]])
})
