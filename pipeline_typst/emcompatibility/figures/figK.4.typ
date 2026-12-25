// 图 K.4 落地设备典型统一测试装置示例（CISPR 16-2-3 / 16-2-1 透视示意）
// CeTZ 手绘：椭圆接地平面、两台 EUT/AE 柜、绝缘支撑、木桌、AMN/CMAD/AE 与互连线。
#import "./_kit.typ": *

#fig(782, 558, 14.5, u => {
  let bl = rgb("#1f5fa8")
  let grn = rgb("#2e9d3a")
  // 接地平面大椭圆
  draw.circle(P(u, 391, 360), radius: (360 * u, 130 * u), stroke: 2pt + rgb("#555555"), fill: rgb("#fafafa"))
  // 顶部测试体积虚线
  draw.circle(P(u, 391, 120), radius: (250 * u, 80 * u), stroke: (paint: rgb("#777777"), thickness: 0.8pt, dash: (5pt, 4pt)), fill: none)
  draw.line(P(u, 141, 120), P(u, 141, 350), stroke: (paint: rgb("#777777"), thickness: 0.7pt, dash: (5pt, 4pt)))
  draw.line(P(u, 641, 120), P(u, 641, 350), stroke: (paint: rgb("#777777"), thickness: 0.7pt, dash: (5pt, 4pt)))

  // 两座 EUT/AE 高柜（正面 + 侧面）
  let tall(x, y, w, h, dx, dy, name) = {
    draw.line(P(u, x, y), P(u, x + w, y), P(u, x + w, y + h), P(u, x, y + h), close: true, stroke: 1.6pt + bl, fill: white)
    draw.line(P(u, x, y), P(u, x + dx, y - dy), P(u, x + w + dx, y - dy), P(u, x + w, y), stroke: 1.4pt + bl)
    draw.line(P(u, x + w, y), P(u, x + w + dx, y - dy), P(u, x + w + dx, y + h - dy), P(u, x + w, y + h), stroke: 1.4pt + bl)
    txt(u, x + 8, y + 14, name, size: 9pt, anchor: "left")
  }
  tall(285, 95, 105, 230, 32, 30, [被测设备/AE])
  tall(410, 130, 120, 255, 35, 32, [被测设备/AE])
  // 顶部非导电支撑横梁
  draw.line(P(u, 310, 82), P(u, 515, 52), P(u, 525, 64), P(u, 320, 94), close: true, stroke: 1pt + rgb("#333333"), fill: rgb("#bdbdbd"))
  txt(u, 300, 20, [非导电支撑], size: 9.4pt)
  draw.line(P(u, 355, 28), P(u, 380, 72), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.45, fill: ink))
  // Typical spacing
  draw.line(P(u, 455, 42), P(u, 480, 58), stroke: 0.8pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.4, fill: ink))
  txt(u, 590, 42, [典型间距], size: 9.4pt)
  draw.line(P(u, 548, 50), P(u, 468, 82), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.45, fill: ink))
  // 0.2m 间距
  draw.line(P(u, 470, 225), P(u, 505, 225), stroke: 0.8pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.4, fill: ink))
  txt(u, 505, 200, [0.2m], size: 9pt, anchor: "left")
  txt(u, 505, 215, [±0.02m], size: 9pt, anchor: "left")

  // 木桌桌面（灰色平行四边形）
  draw.line(P(u, 130, 370), P(u, 650, 340), P(u, 690, 390), P(u, 170, 420), close: true, stroke: 1.2pt + rgb("#444444"), fill: rgb("#e8e8e8"))
  // 桌腿
  for (x, y) in ((150, 385), (650, 360), (660, 385)) {
    draw.line(P(u, x, y), P(u, x, y + 55), stroke: 1.4pt + rgb("#444444"))
  }
  // 平台/绝缘板
  draw.line(P(u, 220, 320), P(u, 470, 308), P(u, 478, 350), P(u, 228, 362), close: true, stroke: 1pt + rgb("#444444"), fill: rgb("#d0d0d0"))

  // 小型设备方盒
  let dev(x, y, w, h, name) = {
    rect(u, x, y, x + w, y + h, fill: white, stroke: 1.1pt + rgb("#333333"))
    draw.line(P(u, x, y), P(u, x + 12, y - 9), P(u, x + w + 12, y - 9), P(u, x + w, y), stroke: 1pt + rgb("#333333"))
    draw.line(P(u, x + w, y), P(u, x + w + 12, y - 9), P(u, x + w + 12, y + h - 9), P(u, x + w, y + h), stroke: 1pt + rgb("#333333"))
    txt(u, x + w / 2, y + h / 2, name, size: 8pt)
  }
  dev(140, 395, 56, 26, [CMAD])
  dev(210, 425, 74, 32, [AMN])
  dev(330, 432, 74, 32, [AMN])
  dev(450, 440, 60, 28, [CMAD])
  dev(600, 425, 70, 30, [CMAD])
  dev(640, 280, 36, 26, [AE])
  dev(650, 350, 60, 28, [CMAD])
  // 电源与特殊接地端子
  txt(u, 425, 318, [给电源], size: 8.4pt)
  txt(u, 425, 330, [供应AE], size: 8.4pt)
  draw.line(P(u, 455, 338), P(u, 520, 355), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.4, fill: ink))
  txt(u, 540, 335, [绝缘（小于 0.15m）], size: 8.4pt, anchor: "left")
  draw.line(P(u, 490, 398), P(u, 530, 330), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.4, fill: ink))
  txt(u, 520, 475, [特殊接地], size: 8.4pt)
  txt(u, 520, 486, [终端], size: 8.4pt)

  // 互连电缆（绿色粗线）
  let g(pts) = curve(u, pts, stroke: 2pt + grn)
  g(((489, 200), (500, 260), (505, 300), (525, 298), (600, 400)))
  g(((520, 140), (545, 160), (530, 250), (540, 300)))
  g(((455, 385), (500, 400), (560, 430), (600, 435)))
  g(((680, 305), (720, 305), (700, 360), (680, 360)))
  // 黑色电源线/接地线
  let bk(pts) = curve(u, pts, stroke: 1.6pt + black)
  bk(((315, 320), (290, 370), (250, 400), (210, 400)))
  bk(((350, 385), (330, 420), (380, 442)))
  bk(((400, 450), (430, 450), (440, 455)))
  bk(((460, 350), (480, 400), (510, 450), (480, 468)))
  bk(((510, 455), (560, 470), (540, 490), (500, 480)))

  // 左侧 0.8m 标注
  draw.line(P(u, 20, 310), P(u, 90, 265), stroke: 0.8pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.4, fill: ink))
  txt(u, 30, 285, [0.8m ±0.08m], size: 8.6pt, angle: 90deg)

  // 图例
  let ly = 500.0
  draw.line(P(u, 16, ly), P(u, 42, ly), stroke: 2pt + grn)
  txt(u, 50, ly, [互连电缆], size: 8.6pt, anchor: "left")
  txt(u, 50, ly + 15, [AE：辅助设备], size: 8.6pt, anchor: "left")
  txt(u, 50, ly + 30, [AMN：人工电源网络], size: 8.6pt, anchor: "left")
  txt(u, 50, ly + 45, [CMAD：共模吸收装置], size: 8.6pt, anchor: "left")
  txt(u, 50, ly + 60, [EUT：被测设备], size: 8.6pt, anchor: "left")
})
