// =====================================================================
// p439_0 —— 1993–1994 年新南威尔士州 Tarcutta 降雨量与温度气候图
// 原图：p439_0.jpg（845×564）
// 内容：左纵轴 Rainfall (mm)（0–160），右纵轴 Temp (deg C)（0–35）；
//       横轴为 1993 年 4 月至 1994 年 8 月的月份（隔月标注）；
//       绿色柱 = 月降雨量；红方块折线 = 日最高温；红三角折线 = 日最低温；
//       顶部黑色粗条 = 根据月降雨量与日均温预测的传播期。
// 说明：坐标按原图像素量取（y 轴 0→497px，降雨 20mm→57.1px；
//       温度 0→497px，5°C→64.9px）；柱高与折线点均由原图像素定位。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 845
#let H = 564
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.8pt, lang: "en")

#let ink = rgb("#1a1a1a")
#let axis-col = rgb("#333333")
#let bar-green = rgb("#4aa300")
#let line-red = rgb("#bb0000")

// 降雨量柱（中心 x、柱顶 y；柱底统一为 496）
#let bars = (
  (89.5, 470), (130, 400), (169, 406), (209, 96), (249, 415), (288.5, 205),
  (329, 139), (368, 179), (408, 331), (448, 445), (488, 194), (528, 392),
  (567, 428), (607, 466), (647, 355), (687, 424), (766, 472),
)

// 日最高温（红色实心方块）像素坐标（18 个观测点）
#let tmax = (
  (89, 177.5), (130, 254), (169, 328.5), (209, 308.5), (249, 292), (288, 270.5),
  (329, 242), (368, 178), (408, 145), (448, 93), (488, 108), (528, 176.5),
  (567, 196.5), (607, 253.5), (647, 306.5), (687, 314), (727, 303), (766, 262.5),
)

// 日最低温（红色实心三角形）像素坐标（18 个观测点）
#let tmin = (
  (89, 383), (130, 436.5), (169, 454), (209, 431.5), (249, 442.5), (288, 413.5),
  (329, 404.5), (368, 361.5), (408, 324), (448, 325), (488, 273), (528, 361.5),
  (567, 401.5), (607, 438.5), (647, 439.5), (687, 480), (727, 482), (766, 461.5),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 降雨量柱 ----------------
  for b in bars {
    let x = b.at(0)
    draw.rect(P(x - 8.5, b.at(1)), P(x + 8.5, 496), fill: bar-green, stroke: none)
  }

  // ---------------- 气温折线与标记 ----------------
  // 最高温折线 + 方块
  draw.line(..tmax.map(p => P(p.at(0), p.at(1))), stroke: 1.3pt + line-red)
  for p in tmax {
    let x = p.at(0); let y = p.at(1)
    draw.line(P(x - 4.5, y - 4.5), P(x + 4.5, y - 4.5), P(x + 4.5, y + 4.5), P(x - 4.5, y + 4.5), close: true, fill: line-red, stroke: none)
  }
  // 最低温折线 + 三角形
  draw.line(..tmin.map(p => P(p.at(0), p.at(1))), stroke: 1.3pt + line-red)
  for p in tmin {
    let x = p.at(0); let y = p.at(1)
    draw.line(P(x, y - 5.5), P(x + 5.5, y + 4), P(x - 5.5, y + 4), close: true, fill: line-red, stroke: none)
  }

  // ---------------- 顶部预测传播期黑条 ----------------
  draw.line(P(283, 80.5), P(373, 80.5), stroke: 2.4pt + ink)

  // ---------------- 坐标轴与刻度 ----------------
  // 左纵轴（降雨量 0–160 mm），每 20 mm 一个刻度
  draw.line(P(69, 41), P(69, 497), stroke: 0.8pt + axis-col)
  for i in range(0, 9) {
    let v = i * 20
    let y = 497 - v * (497 - 41.5) / 160
    draw.line(P(61, y), P(69, y), stroke: 0.8pt + axis-col)
    draw.content(P(57, y), anchor: "east", text(size: 7.8pt, fill: ink, str(v)))
  }
  // 右纵轴标签（温度 0–35 °C），每 5 °C 一个刻度，仅右侧标注
  for i in range(0, 8) {
    let v = i * 5
    let y = 497 - v * (497 - 41.5) / 35
    draw.content(P(820, y), anchor: "west", text(size: 7.8pt, fill: ink, str(v)))
  }
  // 横轴
  draw.line(P(69, 497), P(813, 497), stroke: 0.8pt + axis-col)
  // 月份标签（隔月）
  let months = (
    (89.5, "4月"), (168.5, "6月"), (247, "8月"), (327.5, "10月"), (408.5, "12月"),
    (487, "2月"), (567, "4月"), (646.5, "6月"), (725, "8月"),
  )
  for m in months {
    draw.content(P(m.at(0), 518), anchor: "center", text(size: 7.8pt, fill: ink, m.at(1)))
  }
  // 年份标签
  draw.content(P(288.5, 538), anchor: "center", text(size: 7.8pt, fill: ink, [1993]))
  draw.content(P(605.5, 538), anchor: "center", text(size: 7.8pt, fill: ink, [1994]))

  // ---------------- 图例文字 ----------------
  draw.content(P(80, 60), anchor: "west", text(size: 8.2pt, weight: "bold", fill: ink, [降雨量（mm）]))
  draw.content(P(666, 60), anchor: "west", text(size: 8.2pt, weight: "bold", fill: ink, [温度（℃）]))
})
