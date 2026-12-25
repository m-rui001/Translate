// 图 2.24：按 ANSI/ASA S12.64 和 ISO 17208 标准记录船舶噪声的布置
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1133
#let H = 552
#let u = 0.01077
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 海面、船舶、垂直水听器阵列与 15/30/45° 射线
  ln(P, ((60, 110), (1070, 110)), paint: rgb("#2a6a9a"), thick: 1.4pt)
  tx(P, 100, 90, "海面", size: 8pt, fill: rgb("#2a6a9a"))
  // 船体（右侧，向左航行）
  poly(P, ((760, 70), (1010, 70), (980, 110), (800, 110)), fill: luma(205), stroke: ink, sw: 0.8pt)
  poly(P, ((850, 45), (940, 45), (940, 70), (850, 70)), fill: luma(230), stroke: ink, sw: 0.8pt)
  tx(P, 880, 30, "船舶", size: 9pt)
  arr(P, 1010, 55, 1060, 55, paint: ink, thick: 1pt)
  tx(P, 1055, 80, "航迹", size: 7pt, anchor: "east")
  // 水听器阵列（左侧垂直）
  ln(P, ((250, 110), (250, 500)), paint: ink, thick: 1.2pt)
  for (k, dp) in ((0, "15°"), (1, "30°"), (2, "45°")) {
    let yy = 260 + k * 70
    circ(P, 250, yy, 7, fill: white, stroke: red, sw: 1.1pt)
    tx(P, 230, yy, "H" + str(k + 1), size: 8pt, anchor: "east")
  }
  // CPA 距离标注
  arr(P, 265, 330, 760, 330, paint: ink, thick: 0.8pt, both: true)
  tx(P, 520, 310, "最近会遇距离 = max(100 m, 船长)", size: 8pt)
  // 倾角虚线到船
  for (k, ang) in ((0, 15), (1, 30), (2, 45)) {
    let yy = 260 + k * 70
    ln(P, ((258, yy), (800, yy - (yy - 110) * 0.25)), paint: luma(150), thick: 0.6pt, dash: "dashed")
    tx(P, 310, yy - 6 - k * 2, str(ang) + "°", size: 7pt, fill: gry, anchor: "west")
  }
  // 深度轴
  arr(P, 180, 110, 180, 510, paint: ink, thick: 0.8pt)
  tx(P, 160, 320, "深度", size: 8pt, rot: -90deg)
  tx(P, 570, 520, "船舶从左右舷两侧通过", size: 8pt)
})
