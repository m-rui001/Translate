// 图 4.4：源级随目标距离变化示意
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1109
#let H = 743
#let u = 0.01100
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 坐标轴：目标距离 vs 表观源级
  sp-panel(P, 110, 55, 1050, 620, xmin: 0, xmax: 100, ymin: 160, ymax: 240, xt: (0, 20, 40, 60, 80, 100), xl: ("0", "20", "40", "60", "80", "100"), yt: (160, 180, 200, 220, 240), yl: ("160", "180", "200", "220", "240"), xlab: "目标距离 (m)", ylab: "视在声源级 (dB re 1 μPa)", gray: false)
  // 曲线：近场恒定，随距离增加渐近到某值；随时补偿到目标
  curve(P, ((120, 140), (220, 150), (330, 170), (450, 210), (600, 260), (760, 300), (920, 320), (1040, 330)), n: 10, paint: blu, thick: 1.6pt)
  curve(P, ((120, 110), (280, 115), (420, 140), (560, 190), (700, 240), (850, 270), (1030, 285)), n: 10, paint: red, thick: 1.4pt, dash: "dashed")
  for (x, y, lab) in ((180, 120, "近场"), (520, 230, "transition"), (820, 280, "远场")) {
    tx(P, x, y - 22, lab, size: 8pt)
  }
  // 图例
  ln(P, ((720, 80), (770, 80)), paint: blu, thick: 1.4pt)
  tx(P, 778, 80, "发射声源级", size: 8pt, anchor: "west")
  ln(P, ((720, 110), (770, 110)), paint: red, thick: 1.4pt, dash: "dashed")
  tx(P, 778, 110, "补偿声源级", size: 8pt, anchor: "west")
})
