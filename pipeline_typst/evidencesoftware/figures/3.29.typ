// 图 3.29 —— 诉讼份额与生产时间（标准/非标准，散点与拟合线）
// 原图：figures/3.29.png（750×747）
#import "hug13_kit.typ": *

#fig(750, 747, wcm: 11.0, (u, P) => {
  let X(v) = 130 + (v - 50) / 50 * 580
  let Y(v) = 640 - v / 1500 * 590
  let redc = rgb("#e06060")
  let cyanc = rgb("#40b0b0")
  // 散点（确定性伪随机，两组各自聚集于中下部）
  for i in range(420) {
    let xv = 50 + 50 * calc.abs(calc.sin(i * 1.731 + 0.2))
    let yv = 40 + 1150 * calc.pow(calc.abs(calc.sin(i * 2.173 + 1.1)), 1.6) + 130 * calc.cos(i * 0.77)
    if yv > 20 and yv < 1410 {
      mark(u, "plus", X(xv), Y(yv), s: 7, color: redc, w: 1.8pt)
    }
  }
  for i in range(190) {
    let xv = 50 + 50 * calc.abs(calc.sin(i * 2.311 + 2.2))
    let yv = 40 + 1250 * calc.pow(calc.abs(calc.sin(i * 1.713 + 0.5)), 1.5) + 90 * calc.cos(i * 1.13)
    if yv > 20 and yv < 1350 {
      mark(u, "plus", X(xv), Y(yv), s: 7, color: cyanc, w: 1.8pt)
    }
  }
  // 红色趋势线及上下界
  line(u, ((X(50), Y(550)), (X(100), Y(850))), color: rgb("#e00000"), w: 2.0pt)
  line(u, ((X(50), Y(500)), (X(100), Y(770))), color: rgb("#e00000"), w: 1.6pt, dash: "dashed")
  line(u, ((X(50), Y(630)), (X(100), Y(910))), color: rgb("#e00000"), w: 1.6pt, dash: "dashed")
  // 青色平滑曲线
  let blu = ((50,470),(57,470),(63,490),(68,510),(73,500),(78,450),(83,435),(88,490),(92,520),(96,545),(100,530))
  line(u, blu.map(p => (X(p.at(0)), Y(p.at(1)))), color: rgb("#00c8d0"), w: 2.2pt)
  line(u, ((115, 20), (115, 640)), color: ink, w: 1.8pt)
  line(u, ((115, 640), (735, 640)), color: ink, w: 1.8pt)
  for v in (50, 60, 70, 80, 90, 100) {
    line(u, ((X(v), 640), (X(v), 650)), color: ink, w: 1.3pt)
    txt(u, X(v), 678, str(v), size: 9.75pt)
  }
  for v in (0, 200, 400, 600, 800, 1000, 1200, 1400) {
    line(u, ((115, Y(v)), (127, Y(v))), color: ink, w: 1.3pt)
    txt(u, 102, Y(v), str(v), size: 9.12pt, anchor: "east")
  }
  txt(u, 420, 715, [诉讼份额], size: 11pt)
  txt(u, 48, 340, [生产时间（天）], size: 9.75pt, rot: -90deg)
  // 图例
  swatch(u, 260, 75, 26, fill: rgb("#e06060"), color: ink, w: 1.9pt)
  txt(u, 330, 93, [标准], size: 10.38pt, anchor: "west")
  swatch(u, 260, 135, 26, fill: cyanc, color: ink, w: 1.9pt)
  txt(u, 330, 153, [非标准], size: 10.38pt, anchor: "west")
  txt(u, 360, 10, [观点。数据来自 Lewis。], size: 8.5pt)
})
