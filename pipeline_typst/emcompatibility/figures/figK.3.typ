// 图 K.3 桌面 EUT 辐射骚扰典型测量装置示例（俯视示意图）
// CeTZ 手绘：测试体积圆形、EUT1/EUT2、外周设备、CMAD 线缆环、尺寸标注与右侧天线阵。
#import "./_kit.typ": *

#fig(1114, 624, 16, u => {
  let bl = rgb("#1f5fa8")
  let cx = 398.0
  let cy = 340.0
  let rr = 188.0
  // 大圆测试体积
  draw.circle(P(u, cx, cy), radius: rr * u, stroke: 2pt + rgb("#555555"), fill: none)
  // EUT 1、EUT 2
  rect(u, 324, 235, 416, 420, fill: white, stroke: 1.6pt + bl)
  txt(u, 370, 322, [受试设备1], size: 6.4pt)
  rect(u, 458, 270, 510, 355, fill: white, stroke: 1.6pt + bl)
  txt(u, 484, 308, [受试设备2], size: 6.2pt)
  // 外围设备 2
  rect(u, 220, 282, 318, 352, fill: white, stroke: 1.2pt + rgb("#333333"))
  txt(u, 269, 305, [外围设备], size: 6.2pt)
  txt(u, 269, 322, [2], size: 6.2pt)
  // 电缆与 CMAD（黑色粗线）
  let cab(pts) = curve(u, pts, stroke: 2pt + black)
  cab(((374, 390), (350, 345), (300, 345), (280, 352), (275, 375), (300, 398), (335, 410)))
  cab(((455, 300), (440, 280), (420, 265), (390, 258), (360, 245), (345, 210), (320, 196), (290, 200)))
  cab(((510, 305), (525, 300), (530, 280), (515, 255), (500, 245), (480, 232)))
  // 尺寸 D 箭头
  let dim(a, b, lab, offx: 0, offy: 0) = {
    draw.line(P(u, a.at(0), a.at(1)), P(u, b.at(0), b.at(1)), stroke: 0.9pt + rgb("#444444"), mark: (start: "stealth", end: "stealth", scale: 0.4, fill: rgb("#444444")))
    txt(u, (a.at(0) + b.at(0)) / 2 + offx, (a.at(1) + b.at(1)) / 2 + offy, lab, size: 6.4pt)
  }
  dim((274, 235), (316, 235), [$D$], offy: -10)
  dim((430, 392), (458, 392), [$D$], offx: 12, offy: -10)
  // B 长度标注（倾斜）
  draw.line(P(u, 462, 150), P(u, 540, 212), stroke: 0.9pt + rgb("#444444"), mark: (start: "stealth", end: "stealth", scale: 0.4, fill: rgb("#444444")))
  txt(u, 524, 158, [$B$], size: 6.4pt)
  draw.line(P(u, 440, 138), P(u, 466, 196), stroke: 0.7pt + rgb("#444444"))
  draw.line(P(u, 520, 230), P(u, 546, 214), stroke: 0.7pt + rgb("#444444"))
  draw.line(P(u, 258, 390), P(u, 200, 433), stroke: 0.9pt + rgb("#444444"), mark: (start: "stealth", end: "stealth", scale: 0.4, fill: rgb("#444444")))
  txt(u, 210, 425, [$B$], size: 6.4pt)

  // ---------- 底部尺寸线 ----------
  let yb = 590.0
  draw.line(P(u, 204, yb), P(u, 490, yb), stroke: 0.9pt + rgb("#444444"), mark: (start: "stealth", end: "stealth", scale: 0.45, fill: rgb("#444444")))
  draw.line(P(u, 490, yb), P(u, 1014, yb), stroke: 0.9pt + rgb("#444444"), mark: (start: "stealth", end: "stealth", scale: 0.45, fill: rgb("#444444")))
  draw.line(P(u, 204, 460), P(u, 204, yb + 6), stroke: 0.7pt + rgb("#444444"))
  draw.line(P(u, 490, 460), P(u, 490, yb + 6), stroke: 0.7pt + rgb("#444444"))
  draw.line(P(u, 1014, 280), P(u, 1014, yb + 6), stroke: 0.7pt + rgb("#444444"))
  txt(u, 347, yb + 20, [1.2 m ±0.1 m], size: 6.4pt)
  txt(u, 752, yb + 20, [L = 3.0 m ±0.1 m], size: 6.4pt)
  txt(u, 398, 506, [小型设备的], size: 6.4pt)
  txt(u, 398, 522, [测试体积], size: 6.4pt)
  txt(u, 745, 490, [L = 测量距离], size: 6.4pt)

  // ---------- 右侧天线 ----------
  ln(u, (985, 262), (1100, 262), stroke: 2pt + rgb("#444444"))
  for k in range(7) {
    let x = 1005 + k * 13
    ln(u, (x, 212), (x, 330), stroke: 1.4pt + rgb("#444444"))
  }
  draw.line(P(u, 990, 262), P(u, 1000, 262), stroke: 2pt + rgb("#444444"))
  draw.line(P(u, 995, 180), P(u, 1000, 240), stroke: 0.9pt + rgb("#444444"), mark: (end: "stealth", scale: 0.45, fill: rgb("#444444")))
  txt(u, 995, 150, [天线参考], size: 6.2pt)
  txt(u, 995, 166, [点], size: 6.2pt)

  // ---------- 说明文字 ----------
  txt(u, 40, 8, [电缆离开测试体积时，应], size: 6.0pt, anchor: "left")
  txt(u, 40, 23, [垂直向下朝向内部地板。], size: 6.0pt, anchor: "left")
  txt(u, 40, 38, [测试体积为直径 1.2 m±0.1 m、], size: 6.0pt, anchor: "left")
  txt(u, 40, 53, [高 1.5 m±0.1 m 的圆柱体。], size: 6.0pt, anchor: "left")
  txt(u, 40, 68, [内部电缆部分的辐射通过在], size: 6.0pt, anchor: "left")
  txt(u, 40, 83, [电缆出口处使用共模吸收设备], size: 6.0pt, anchor: "left")
  txt(u, 40, 98, [（CMAD）加以抑制。], size: 6.0pt, anchor: "left")
  draw.line(P(u, 180, 118), P(u, 268, 198), stroke: 0.9pt + rgb("#333333"), mark: (end: "stealth", scale: 0.45, fill: rgb("#333333")))

  txt(u, 528, 102, [B：多余电缆束的长度], size: 6.0pt, anchor: "left")
  txt(u, 528, 117, [应在 30 厘米至 40 厘米之间], size: 6.0pt, anchor: "left")
  txt(u, 5, 250, [D：外壳之间的间距], size: 6.0pt, anchor: "left")
  txt(u, 5, 265, [应 ≥ 0.1 m], size: 6.0pt, anchor: "left")
  txt(u, 5, 286, [仅测试外围设备；], size: 6.0pt, anchor: "left")
  txt(u, 5, 301, [如果无法连接电缆，则], size: 6.0pt, anchor: "left")
  txt(u, 5, 316, [延长至测试体积边缘], size: 6.0pt, anchor: "left")
  txt(u, 5, 331, [（例如外围设备 2）。], size: 6.0pt, anchor: "left")
  txt(u, 535, 262, [电缆束应布置在], size: 6.0pt, anchor: "left")
  txt(u, 535, 277, [电缆的中间。], size: 6.0pt, anchor: "left")
  txt(u, 535, 368, [互连电缆部分悬挂在], size: 6.0pt, anchor: "left")
  txt(u, 535, 383, [桌面上方、距地平面], size: 6.0pt, anchor: "left")
  txt(u, 535, 398, [0.4 m 处。], size: 6.0pt, anchor: "left")
})
