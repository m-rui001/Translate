// ============================================================
// 练习题图（p650 第 1 题）—— 四种工作模式的功耗表（左）与连续工作续航曲线（右）
// 左侧表格：Mode / Description / Power consumption；右侧折线散点图：
// 横轴 Consecutive image capture period (secs)，纵轴 continuous operation (hours)
// 原图：figures/fig_ex_p650_1.png（1429×486 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1429
#let H = 486
#let wcm = 17
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 9.5pt)

// 单元格文字（居中）
#let cell(cx, cy, s, size: 9.5pt, bold: false) = {
  draw.content(P(cx, cy), anchor: "center",
    text(size: size, weight: if bold { "bold" } else { "regular" }, fill: ink, s))
}
// 实心菱形数据点
#let diamond(cx, cy, h: 11) = {
  draw.line(P(cx, cy - h), P(cx + h, cy), P(cx, cy + h), P(cx - h, cy),
    fill: ink, stroke: none, close: true)
}

#context canvas({
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧表格 =================
  let lw = (paint: ink, thickness: 1.3pt)
  // 表头灰底
  draw.rect(P(9, 9), P(780, 95), fill: rgb("#e4e4e4"), stroke: none)
  draw.rect(P(8.5, 8.5), P(780.5, 476.5), stroke: lw)
  for x in (163.5, 557) {
    draw.line(P(x, 9), P(x, 476), stroke: lw)
  }
  for y in (95, 189.5, 276.5, 364.5) {
    draw.line(P(9, y), P(780, y), stroke: lw)
  }
  // 表头
  cell(86, 45, [Mode], size: 11pt, bold: true)
  cell(361, 45, [Description], size: 11pt, bold: true)
  cell(668, 38, [Power], size: 10.5pt, bold: true)
  cell(668, 69, [consumption], size: 10.5pt, bold: true)

  // 第 1 行：Standby
  cell(86, 144, [Standby])
  cell(361, 118, [Waiting for USB connection])
  cell(361, 157, [or power on, RTC running])
  cell(668, 145, [152uA])
  // 第 2 行：Running
  cell(86, 237, [Running])
  cell(361, 211, [Microcontroller active but])
  cell(361, 250, [no sensing or logging])
  cell(668, 244, [20.5mA])
  // 第 3 行：Sensor capture
  cell(86, 308, [Sensor])
  cell(86, 339, [capture])
  cell(361, 305, [Sensors being read and])
  cell(361, 341, [logged])
  cell(668, 321, [35.0mA])
  // 第 4 行：Image capture
  cell(86, 402, [Image])
  cell(86, 435, [capture])
  cell(361, 399, [Image (or audio) being])
  cell(361, 435, [transferred to #emph[SD] card])
  cell(668, 425, [104mA])

  // ================= 右侧曲线图 =================
  // 浅灰面板 + 白色圆角绘图区
  draw.rect(P(780.5, 8.5), P(1419, 476.5), fill: rgb("#ebebeb"), stroke: lw)
  draw.rect(P(802, 20), P(1403, 467), radius: 8 * u, fill: white, stroke: none)

  // 水平网格线与坐标轴
  for y in (65.5, 170, 272.5) {
    draw.line(P(906, y), P(1403, y), stroke: (paint: rgb("#c8c8c8"), thickness: 0.8pt))
  }
  let ax = (paint: ink, thickness: 1.4pt)
  draw.line(P(906, 24), P(906, 377.5), stroke: ax)
  draw.line(P(906, 377.5), P(1403, 377.5), stroke: ax)

  // 横轴刻度与数值
  for (x, s) in ((906, "0"), (976, "20"), (1046, "40"), (1116, "60"),
                 (1185.5, "80"), (1255.5, "100"), (1325, "120")) {
    draw.line(P(x, 377.5), P(x, 387), stroke: (paint: ink, thickness: 1.2pt))
    draw.content(P(x, 409.5), anchor: "center", text(size: 10.5pt, fill: ink, s))
  }
  // 纵轴刻度与数值
  for (y, s) in ((65.5, "36"), (170, "24"), (272.5, "12"), (377.5, "0")) {
    draw.line(P(896, y), P(906, y), stroke: (paint: ink, thickness: 1.2pt))
    draw.content(P(890, y), anchor: "east", text(size: 10.5pt, fill: ink, s))
  }
  // 轴标题
  draw.content(P(845, 205), anchor: "center",
    text(size: 10.5pt, fill: ink, rotate(-90deg, reflow: true)[continuous operation (hours)]))
  draw.content(P(1152, 449), anchor: "center",
    text(size: 10.5pt, fill: ink)[Consecutive image capture period (secs)])

  // 数据折线与菱形标记
  let pts = ((925.9, 294.8), (959.5, 208.5), (1011, 150), (1115.8, 100.9), (1324.9, 67.9))
  draw.line(..pts.map(((x, y)) => P(x, y)),
    stroke: (paint: rgb("#a8a8a8"), thickness: 0.9pt))
  for p in pts { diamond(p.at(0), p.at(1)) }
}, length: 1cm)
