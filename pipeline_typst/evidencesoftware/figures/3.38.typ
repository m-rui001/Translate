// 图 3.38 —— 需求曲线（上）与供给曲线（下）中的消费者/生产者剩余
// 原图：figures/3.38.png（754×1649）
#import "hug13_kit.typ": *

#fig(754, 1649, wcm: 10.0, (u, P) => {
  // 上幅：需求
  txt(u, 30, 78, [软件价格], size: 9.75pt, anchor: "west")
  txt(u, 210, 780, [数量], size: 9.75pt)
  txt(u, 25, 800, [旧], size: 11pt)
  // 上坐标轴
  line(u, ((105, 40), (105, 660)), color: ink, w: 1.4pt)
  line(u, ((105, 660), (720, 660)), color: ink, w: 1.4pt)
  for v in (21, 22, 23, 24, 25) {
    line(u, ((105, 80 + (25 - v) * 100), (117, 80 + (25 - v) * 100)), color: ink, w: 1.0pt)
    txt(u, 96, 80 + (25 - v) * 100, str(v), size: 8.5pt, anchor: "east")
  }
  for v in (0, 20, 40, 60, 80, 100) {
    line(u, ((115 + v * 4.4, 660), (115 + v * 4.4, 668)), color: ink, w: 1.0pt)
    txt(u, 115 + v * 4.4, 690, str(v), size: 8.5pt)
  }
  // 两条需求曲线（红与青）
  let reddem = ((130, 130), (160, 230), (200, 370), (260, 480), (340, 550), (450, 600), (600, 640))
  let cyandem = ((120, 50), (170, 130), (240, 260), (330, 390), (450, 500), (600, 590))
  line(u, reddem, color: rgb("#d04040"), w: 1.7pt)
  line(u, cyandem, color: rgb("#20c0c0"), w: 1.7pt)
  // 价格 23 水平线与虚线竖线
  line(u, ((105, 280), (640, 280)), color: ink, w: 1.0pt, dash: "dashed")
  line(u, ((430, 280), (430, 660)), color: ink, w: 1.0pt, dash: "dashed")
  txt(u, 225, 255, [更小数量 需求于 高价时], size: 8.5pt)
  txt(u, 200, 545, [更大数量 需求于 低价时], size: 8.5pt)
  txt(u, 520, 545, [愿意降低 相同数量支付], size: 8.5pt)

  // 下幅：供给
  txt(u, 30, 855, [软件价格], size: 9.75pt, anchor: "west")
  txt(u, 210, 1590, [数量], size: 9.75pt)
  txt(u, 25, 1610, [旧], size: 11pt)
  line(u, ((105, 780), (105, 1400)), color: ink, w: 1.4pt)
  line(u, ((105, 1400), (720, 1400)), color: ink, w: 1.4pt)
  for v in (21, 22, 23, 24, 25) {
    line(u, ((105, 820 + (25 - v) * 100), (117, 820 + (25 - v) * 100)), color: ink, w: 1.0pt)
    txt(u, 96, 820 + (25 - v) * 100, str(v), size: 8.5pt, anchor: "east")
  }
  for v in (0, 20, 40, 60, 80, 100) {
    line(u, ((115 + v * 4.4, 1400), (115 + v * 4.4, 1408)), color: ink, w: 1.0pt)
    txt(u, 115 + v * 4.4, 1430, str(v), size: 8.5pt)
  }
  // 两条供给曲线（米黄与红）
  let cyansup = ((130, 1380), (220, 1250), (320, 1100), (430, 940), (560, 800))
  let redsup = ((130, 1300), (220, 1150), (320, 1010), (430, 850), (560, 720))
  line(u, cyansup, color: rgb("#c0a040"), w: 1.7pt)
  line(u, redsup, color: rgb("#d04040"), w: 1.7pt)
  // 价格 23 水平线与竖线
  line(u, ((105, 1020), (640, 1020)), color: ink, w: 1.0pt, dash: "dashed")
  line(u, ((430, 1020), (430, 1400)), color: ink, w: 1.0pt, dash: "dashed")
  txt(u, 300, 950, [更大数量 供给于 高价时], size: 8.5pt)
  txt(u, 300, 1270, [更小数量 供给于 低价时], size: 8.5pt)
  txt(u, 470, 1285, [愿意降低 相同数量支付], size: 8.5pt)
})
