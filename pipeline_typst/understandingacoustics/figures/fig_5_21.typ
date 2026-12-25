// =====================================================================
// 图 5.21 —— 可调张力换能器夹具示意（左）与样品夹持区显微照片（右，灰度示意）
// 原图：pipeline_typst/understandingacoustics/figures/fig_5_21.png（1009×457 px）
// 标注：electrical leads to transducer、sample、transducer active area、
// adjustable transducer mount、transducer tensioning。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1009
#let Hp = 457
#let Wc = 14
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10.5pt, lang: "en")

#let ink = luma(20)
#let st = 1.5pt + ink
#let thin = 1.0pt + ink
#let gray = luma(30%)

#let leader(pts) = draw.line(..pts.map(((x, y)) => P(x, y)), stroke: 0.9pt + ink)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ================= 左侧：夹具立体示意图 =================
  // 底板（平行四边形）
  let plate = (P(28, 155), P(195, 40), P(610, 300), P(440, 420), P(28, 310))
  draw.line(..plate, close: true, fill: white, stroke: st)
  // 底板厚度（下缘）
  draw.line(P(28, 310), P(28, 322), P(440, 432), P(610, 310), P(610, 300), stroke: st)

  // 左换能器块（大块，沿透视方向）
  // 正面
  draw.line(..(P(105, 140), P(250, 240), P(250, 330), P(105, 235)), close: true, fill: white, stroke: st)
  // 顶面
  draw.line(..(P(105, 140), P(180, 90), P(315, 180), P(250, 240)), close: true, fill: white, stroke: st)
  // 侧面
  draw.line(..(P(180, 90), P(180, 170), P(315, 262), P(315, 180)), close: true, fill: white, stroke: st)
  // 左侧面
  draw.line(..(P(105, 140), P(105, 232), P(180, 170), P(180, 90)), close: true, fill: white, stroke: st)
  // 左块正面横向槽
  draw.line(P(112, 178), P(248, 276), stroke: thin)
  // 两个螺钉圆
  draw.circle(P(150, 232), radius: 7 * u, stroke: thin, fill: white)
  draw.circle(P(176, 252), radius: 7 * u, stroke: thin, fill: white)

  // 右换能器块（较小，位于右下）
  draw.line(..(P(390, 255), P(475, 305), P(475, 385), P(390, 330)), close: true, fill: white, stroke: st)
  draw.line(..(P(390, 255), P(440, 215), P(535, 270), P(475, 305)), close: true, fill: white, stroke: st)
  draw.line(..(P(440, 215), P(440, 295), P(535, 358), P(535, 270)), close: true, fill: white, stroke: st)
  draw.line(..(P(390, 255), P(390, 328), P(440, 295), P(440, 215)), close: true, fill: white, stroke: st)
  // 右块正面槽与螺钉
  draw.line(P(398, 290), P(472, 342), stroke: thin)
  draw.circle(P(430, 325), radius: 6 * u, stroke: thin, fill: white)
  draw.circle(P(455, 342), radius: 6 * u, stroke: thin, fill: white)

  // 中间夹持通道与样品（菱形）
  draw.line(P(250, 245), P(320, 215), stroke: thin)
  draw.line(P(250, 295), P(320, 250), stroke: thin)
  draw.line(..(P(340, 208), P(366, 222), P(345, 252), P(320, 236)), close: true, fill: white, stroke: st)
  // 换能器活性区（通道内的小矩形/斜块）
  draw.line(..(P(285, 232), P(318, 212), P(330, 220), P(297, 242)), close: true, fill: white, stroke: thin)
  draw.line(..(P(292, 258), P(322, 240), P(334, 248), P(304, 268)), close: true, fill: white, stroke: thin)

  // 引线（三条细线自上方垂下）
  draw.line(P(265, 150), P(278, 210), stroke: thin)
  draw.line(P(285, 150), P(300, 220), stroke: thin)
  draw.line(P(305, 150), P(322, 225), stroke: thin)

  // ---------- 文字与引线 ----------
  draw.content(P(325, 16), anchor: "south", text(size: 10.5pt)[至换能器的])
  draw.content(P(325, 34), anchor: "south", text(size: 10.5pt)[电引线])
  leader(((285, 150), (255, 95)))
  leader(((265, 150), (248, 110)))

  draw.content(P(435, 100), anchor: "west", text(size: 10.5pt)[试样])
  leader(((430, 128), (365, 212)))

  draw.content(P(462, 180), anchor: "west", text(size: 10.5pt)[换能器])
  draw.content(P(462, 198), anchor: "west", text(size: 10.5pt)[有效面积])
  leader(((458, 208), (360, 232)))
  leader(((458, 222), (345, 255)))

  draw.content(P(85, 335), anchor: "east", text(size: 10.5pt)[可调])
  draw.content(P(85, 353), anchor: "east", text(size: 10.5pt)[换能器支架])
  leader(((95, 328), (128, 240)))

  draw.content(P(305, 420), anchor: "center", text(size: 10.5pt)[换能器])
  draw.content(P(305, 438), anchor: "center", text(size: 10.5pt)[张紧装置])
  leader(((278, 420), (300, 305)))

  // ================= 右侧：显微照片（灰度矢量示意） =================
  let mx0 = 650; let mx1 = 1009
  draw.rect(P(mx0, 4), P(mx1, 454), fill: luma(48%), stroke: none)
  // 上下两个换能器块（亮白）
  // 上部块
  draw.rect(P(775, 88), P(880, 190), fill: luma(82%), stroke: none)
  draw.rect(P(880, 88), P(930, 205), fill: luma(95%), stroke: none)
  draw.rect(P(775, 190), P(870, 230), fill: luma(70%), stroke: none)
  // 下部块
  draw.rect(P(770, 300), P(875, 420), fill: luma(85%), stroke: none)
  draw.rect(P(875, 300), P(925, 420), fill: luma(96%), stroke: none)
  draw.rect(P(760, 268), P(860, 300), fill: luma(72%), stroke: none)
  // 左侧亮块/夹具
  draw.rect(P(655, 10), P(735, 90), fill: luma(75%), stroke: none)
  draw.rect(P(655, 350), P(745, 440), fill: luma(80%), stroke: none)
  draw.rect(P(655, 110), P(760, 195), fill: luma(62%), stroke: none)
  // 中间样品（倾斜菱形，亮）
  draw.line(..(P(825, 205), P(858, 225), P(838, 258), P(808, 238)), close: true, fill: luma(88%), stroke: 1pt + luma(35%))
  draw.line(P(812, 220), P(845, 240), stroke: 0.9pt + luma(45%))
  // 顶部亮条与导线痕迹
  draw.line(P(660, 60), P(750, 48), P(800, 62), stroke: 2.5pt + luma(90%))
  draw.line(P(800, 20), P(835, 55), P(845, 90), stroke: 1.5pt + luma(88%))
  // 右下亮块
  draw.rect(P(840, 380), P(960, 440), fill: luma(58%), stroke: none)
})
