// 图 8.7：江豚与驼背豚行为听力图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1137
#let H = 417
#let u = 0.01073
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  sp-panel(P, 90, 55, 520, 330, xmin: 0.1, xmax: 150, ymin: 0, ymax: 140, xt: (0.1, 1, 10, 100), xl: ("0.1", "1", "10", "100"), yt: (0, 20, 40, 60, 80, 100, 120, 140), yl: ("0", "40", "80", "120"), xlab: "频率 (kHz)", ylab: "阈值 (dB re 1 μPa)", gray: false, xlog: true, fs: 5.5pt, title: "(a)")
  sp-panel(P, 600, 55, 1040, 330, xmin: 0.1, xmax: 150, ymin: 0, ymax: 140, xt: (0.1, 1, 10, 100), xl: ("0.1", "1", "10", "100"), yt: (0, 20, 40, 60, 80, 100, 120, 140), yl: ("0", "40", "80", "120"), xlab: "频率 (kHz)", ylab: "阈值 (dB re 1 μPa)", gray: false, xlog: true, fs: 5.5pt, title: "(b)")
  curve(P, ((113.8, 117.9), (195.4, 168.9), (266.1, 200.4), (347.7, 220.0), (414.6, 231.8), (461.0, 223.9), (490.0, 196.4), (511.6, 157.1)), n: 6, paint: luma(35), thick: 0.8pt, dash: none)
  curve(P, ((154.6, 137.5), (225.4, 180.7), (306.9, 208.2), (380.6, 222.0), (442.3, 216.1), (479.2, 192.5), (501.8, 153.2)), n: 6, paint: luma(35), thick: 0.8pt, dash: "dashed")
  curve(P, ((212.3, 153.2), (290.0, 196.4), (360.8, 218.0), (425.4, 223.9), (466.1, 204.3), (490.0, 168.9)), n: 6, paint: luma(35), thick: 0.8pt, dash: "dotted")
  curve(P, ((624.4, 117.9), (707.8, 168.9), (780.2, 200.4), (863.6, 220.0), (932.2, 231.8), (979.6, 223.9), (1009.3, 196.4), (1031.4, 157.1)), n: 6, paint: luma(35), thick: 0.8pt, dash: none)
  curve(P, ((666.1, 137.5), (738.5, 180.7), (821.9, 208.2), (897.3, 222.0), (960.5, 216.1), (998.3, 192.5), (1021.3, 153.2)), n: 6, paint: luma(35), thick: 0.8pt, dash: "dashed")
  curve(P, ((725.1, 153.2), (804.6, 196.4), (877.1, 218.0), (943.2, 223.9), (984.9, 204.3), (1009.3, 168.9)), n: 6, paint: luma(35), thick: 0.8pt, dash: "dotted")
  tx(P, 90, 375, "图 8.4  淡水鲸类水下行为听力图。(a) 长江江豚；", size: 5.5pt, anchor: "west")
  tx(P, 90, 395, "porpoise; (b) East Asian finless porpoise; (c) Indo-Pacific humpback dolphin.", size: 5.5pt, anchor: "west")
})
