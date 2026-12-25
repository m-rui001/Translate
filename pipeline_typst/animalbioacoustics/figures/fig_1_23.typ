// 图 1.23 手写/chirp 声谱记录（两段：上为灰度声谱图，下为轮廓描迹）
#set page(width: 12.5cm, height: 11.02cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 854
#let H = 753
#let u = 12.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(35)

// 两条记录面板的顶部时间刻度线与基线
#let panel-top(y0) = {
  draw.line(P(20, y0 + 32), P(835, y0 + 32), stroke: 0.5pt + luma(90))
  for i in range(20) {
    let x = 25 + i * 42.5
    draw.line(P(x, y0 + 22), P(x, y0 + 38), stroke: 0.6pt + ink)
  }
  for i in range(8) {
    draw.line(P(22, y0 + 60 + i * 36), P(834, y0 + 60 + i * 36), stroke: 0.35pt + luma(198))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 上半幅：灰度声谱 ----------
  panel-top(18)
  // 低频连续带
  draw.rect(P(25, 256), P(800, 285), fill: luma(35), stroke: none)
  draw.rect(P(25, 298), P(820, 310), fill: luma(45), stroke: none)
  // 主叫声锯齿/谐波轮廓（深色粗带）
  draw.line(..(P(105, 252), P(240, 240), P(240, 258), P(115, 268)), close: true, fill: ink, stroke: none)
  draw.line(..(P(240, 228), P(390, 222), P(390, 240), P(240, 244)), close: true, fill: ink, stroke: none)
  draw.line(..(P(420, 232), P(530, 226), P(530, 242), P(420, 246)), close: true, fill: luma(50), stroke: none)
  // 中频竖向脉冲
  for (x, y0, y1, w) in ((250, 190, 255, 6), (300, 160, 250, 5), (430, 190, 250, 5), (555, 150, 250, 5), (600, 195, 245, 4), (665, 205, 248, 5), (720, 185, 250, 4), (775, 180, 252, 5)) {
    draw.rect(P(x, y0), P(x + w, y1), fill: luma(60), stroke: none)
  }
  // 高频稀疏点/短线
  for (x, y, l) in ((428, 180, 18), (455, 190, 14), (555, 140, 26), (570, 185, 16), (655, 150, 28), (690, 165, 16), (738, 150, 22), (780, 170, 16)) {
    draw.line(P(x, y), P(x + 5, y + l), stroke: 1.2pt + luma(70))
  }
  // 细密低幅噪声带
  for i in range(110) {
    let x = 25 + i * 7.1
    let h = 8 + (calc.rem(i * 37, 19))
    draw.line(P(x, 282), P(x, 282 - h), stroke: 0.45pt + luma(150))
  }
  // 手写标注
  draw.content(P(165, 330), anchor: "center", text(size: 8pt, fill: luma(70))[5-80-93 调频脉冲（a）])

  // ---------- 下半幅：轮廓描迹 ----------
  panel-top(360)
  // 基线与三条轮廓线
  draw.line(P(45, 585), P(820, 585), stroke: 1.0pt + ink)
  draw.line(P(55, 545), P(520, 545), stroke: 0.9pt + ink)
  // 下轮廓（较粗、带台阶）
  let contour1 = ((60, 520), (110, 512), (150, 518), (230, 505), (300, 512), (360, 498), (410, 503), (470, 492), (540, 498), (620, 488), (700, 492), (820, 482))
  draw.line(..contour1.map(p => P(p.at(0), p.at(1))), stroke: 1.4pt + ink)
  // 上轮廓（细折线）
  let contour2 = ((205, 470), (260, 455), (300, 468), (360, 500), (430, 486), (520, 476), (600, 470), (680, 455), (740, 468), (810, 460))
  draw.line(..contour2.map(p => P(p.at(0), p.at(1))), stroke: 0.7pt + luma(60))
  // 竖向瞬态脉冲
  for (x, y0, y1) in ((250, 420, 520), (285, 430, 505), (365, 430, 500), (560, 420, 490), (610, 430, 495), (660, 420, 478), (710, 435, 490), (785, 430, 495)) {
    draw.line(P(x, y0), P(x, y1), stroke: 1.0pt + luma(50))
  }
  // 第二段手写标注
  draw.content(P(180, 648), anchor: "center", text(size: 8pt, fill: luma(70))[5-80-93 调频脉冲（a）])
  // 右侧边缘阴影（原图扫描痕迹）
  draw.line(P(828, 470), P(840, 590), stroke: 0.8pt + luma(160))
})
