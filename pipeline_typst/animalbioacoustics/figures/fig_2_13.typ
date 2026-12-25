// 图 2.13 压电换能器（左：发射器；右：球形水听器）的外观、标称参数与指向性图
#set page(width: 13.5cm, height: 14.2cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1136
#let H = 1197
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let blue1 = rgb("#3f6fa8")
#let blue2 = rgb("#2b5687")
#let blue3 = rgb("#7fa3cc")
#let grey = luma(160)

// 水平标尺
#let ruler(x0, y0, x1, y1, n, labels: (), vertical: false, unit: "英寸") = {
  if vertical {
    draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.6pt + ink)
    for i in range(n + 1) {
      let y = y0 + (y1 - y0) * i / n
      draw.line(P(x0, y), P(x0 + 10, y), stroke: 0.35pt + ink)
    }
    draw.content(P(x0 - 8, (y0 + y1) / 2), anchor: "east", text(size: 7.6pt, fill: ink)[#unit])
  } else {
    draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.6pt + ink)
    for i in range(n + 1) {
      let x = x0 + (x1 - x0) * i / n
      draw.line(P(x, y0), P(x, y0 + 12), stroke: 0.35pt + ink)
    }
    draw.content(P(x1, y1 + 12), anchor: "east", text(size: 7.6pt, fill: ink)[#unit])
  }
}

// 极坐标指向性图；rfun(angle 从 0° 顺时针) 返回 0..1 半径
#let dirplot(cx, cy, R, rfun, caption) = {
  // 外框
  draw.rect(P(cx - R - 30, cy - R - 32), P(cx + R + 30, cy + R + 34), fill: white, stroke: 1.0pt + ink)
  // 10 dB/div 同心圆（6 圈）
  for i in range(1, 7) {
    draw.circle(P(cx, cy), radius: R * i / 6 * u, stroke: 0.5pt + luma(130), fill: none)
  }
  // 辐条（每 30°）
  for i in range(12) {
    let a = i * 30deg
    draw.line(P(cx + calc.sin(a) * R, cy - calc.cos(a) * R), P(cx - calc.sin(a) * R, cy + calc.cos(a) * R), stroke: 0.4pt + luma(150))
  }
  // 角度标注
  let angs = ((0, "0"), (30, "30"), (60, "60"), (90, "90"), (120, "120"), (150, "150"), (180, "180"), (210, "210"), (240, "240"), (270, "270"), (300, "300"), (330, "330"))
  for (a, s) in angs {
    let ar = a * 1deg
    let rr = R + 15
    draw.content(P(cx + calc.sin(ar) * rr, cy - calc.cos(ar) * rr), anchor: "center", text(size: 6.8pt, fill: ink)[#s])
  }
  draw.content(P(cx - R - 22, cy + R + 16), anchor: "west", text(size: 7pt, fill: ink)[10 dB/格])
  draw.content(P(cx, cy + R + 52), anchor: "center", text(size: 7pt, fill: ink)[#caption])
  // 红色曲线
  let pts = ()
  for i in range(361) {
    let a = i * 1deg
    let r = R * calc.max(0.0, rfun(i))
    pts.push(P(cx + calc.sin(a) * r, cy - calc.cos(a) * r))
  }
  draw.line(..pts, stroke: 1.3pt + rgb("#d02020"))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ======== 左上：发射器（圆柱+法兰盘） ========
  // 法兰盘（椭圆近似为多边形）
  let ellipse(cx, cy, rx, ry, fill: none, stroke: none) = {
    let pts = range(40).map(i => {
      let a = i * 9deg
      P(cx + calc.cos(a) * rx, cy + calc.sin(a) * ry)
    })
    draw.line(..pts, close: true, fill: fill, stroke: stroke)
  }
  ellipse(275, 185, 120, 110, fill: blue2, stroke: 0.8pt + blue2)
  ellipse(268, 182, 108, 100, fill: blue3, stroke: 0.8pt + blue2)
  // 螺栓孔
  for (bx, by) in ((238, 62), (60, 118), (62, 232), (252, 318), (355, 158), (365, 260)) {
    draw.circle(P(bx, by), radius: 8 * u, fill: white, stroke: 0.8pt + blue2)
  }
  // 圆柱主体
  draw.rect(P(175, 85), P(320, 270), fill: blue1, stroke: 0.8pt + blue2)
  ellipse(330, 178, 42, 92, fill: blue2, stroke: 0.8pt + blue2)
  ellipse(178, 178, 55, 96, fill: blue3, stroke: 0.8pt + blue2)
  // 右侧竖直标尺
  ruler(392, 25, 438, 345, 7, vertical: true)

  // ======== 右上：球形水听器 ========
  // 球体
  ellipse(700, 110, 108, 104, fill: rgb("#2a67a8"), stroke: 0.8pt + rgb("#1f4d84"))
  ellipse(675, 85, 45, 38, fill: rgb("#6f9fd0"), stroke: none)
  // 尾部
  draw.line(..(P(795, 100), P(860, 118), P(862, 142), P(795, 130)), close: true, fill: rgb("#2a67a8"), stroke: 0.8pt + rgb("#1f4d84"))
  draw.line(P(862, 130), P(960, 138), stroke: 5pt + luma(70))
  draw.line(P(862, 130), P(960, 138), stroke: 2.4pt + luma(110))
  // 水平标尺
  ruler(625, 250, 990, 292, 10)

  // ======== 左侧参数表 ========
  draw.content(P(275, 385), anchor: "center", text(size: 8.4pt, weight: "bold", fill: ink)[规格（标称）])
  let rows-l = (
    ("共振频率 f_r", "118 kHz"),
    ("深度", "无限制"),
    ("包络尺寸（in.）", "2.25D x 7.5H"),
    ("f_r 处 TVR", "160 dB//µPa/v@1m"),
    ("f_r 处波束宽度（−3 dB）", "10 deg"),
    ("波束类型", "锥形"),
    ("输入功率", "1000 W"),
  )
  for (i, (k, v)) in rows-l.enumerate() {
    let y = 420 + i * 29
    draw.content(P(8, y), anchor: "west", text(size: 7.4pt, weight: "bold", fill: ink)[#k])
    draw.content(P(248, y), anchor: "west", text(size: 7.4pt, fill: ink)[#v])
  }

  // ======== 右侧参数表 ========
  draw.content(P(850, 318), anchor: "center", text(size: 8.4pt, weight: "bold", fill: ink)[规格（标称）])
  let rows-r = (
    ("类型", "发射器／水听器"),
    ("共振频率 f_r", "11.5 kHz"),
    ("深度", "1250 m"),
    ("包络尺寸（in.）", "6.5D"),
    ("f_r 处 TVR", "149 dB//µPa/V@1m"),
    ("中频 OCV", "-188 dB//1V/µPa"),
    ("建议频带", ".01 – 20 kHz"),
    ("波束类型", "球面"),
    ("输入功率", "10,000 W"),
  )
  for (i, (k, v)) in rows-r.enumerate() {
    let y = 350 + i * 29 + (if i >= 3 { 16 } else { 0 })
    draw.content(P(585, y), anchor: "west", text(size: 7.4pt, weight: "bold", fill: ink)[#k])
    draw.content(P(860, y), anchor: "west", text(size: 7.4pt, fill: ink)[#v])
  }
  // f_r / 单位下标（简化处理：用单独小字补下标）
  draw.content(P(230, 432), anchor: "west", text(size: 5.2pt, fill: ink)[r])

  // ======== 底部左：120 kHz 指向性 ========
  dirplot(285, 930, 165, a => {
    // 主瓣（向上，0°）与左右小旁瓣
    let main = 0.95 * calc.pow(calc.max(0, calc.cos(a)), 16)
    let side1 = 0.42 * calc.exp(-calc.pow((a - 38) / 10, 2))
    let side2 = 0.42 * calc.exp(-calc.pow((a - 322) / 10, 2))
    let side3 = 0.30 * calc.exp(-calc.pow((a - 20) / 5, 2))
    let side4 = 0.30 * calc.exp(-calc.pow((a - 340) / 5, 2))
    // 底部杂散小瓣
    let back = 0.18 * calc.abs(calc.sin(a * 9)) * calc.exp(-calc.pow((a - 180) / 60, 2))
    calc.max(main, side1, side2, side3, side4, back)
  }, [120.0 kHz 指向性图])

  // ======== 底部右：10 kHz 指向性（近似全向圆） ========
  dirplot(850, 930, 165, a => 0.83 + 0.02 * calc.cos(a * 2), [10.0 kHz 指向性图])
})
