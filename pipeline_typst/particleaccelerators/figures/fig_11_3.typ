// =====================================================================
// 图 11.4  eRHIC 21.2 GeV ERL 项目（两个线性 FFAG 再循环回路 + RHIC 环）
// 原图：fig_11_3.png（1181×777 px，三维透视示意）
// 以矢量近似重绘：蓝色强子环、红色电子束、直线加速器/冷却器/探测器，
// 左上与右上为两个局部放大插图（FFAG 环布局、ERL 低温模块）。
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1181, 777, wcm: 16)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1181, 777, fill: white, stroke: none)
  // 透视地面网格（梯形）
  let grid = rgb("#c8c8c8")
  for i in range(0, 13) {
    let xb = 40 + i * 92
    let xt = 330 + i * 52
    ln((xt, 360), (xb, 777), stroke: st(grid, 0.4pt))
  }
  for j in range(0, 9) {
    let y = 360 + j * 52
    let xl = 330 - j * 36
    let xr = 930 + j * 34
    ln((xl, y), (xr, y), stroke: st(grid, 0.4pt))
  }

  // ---- 主环：可弯转椭圆（蓝色强子环、红色电子轨道）----
  let ell(cx, cy, rx, ry, col, t, rot: 0deg) = {
    // 用密集折线近似倾斜椭圆
    let pts = ()
    for i in range(0, 73) {
      let a = i / 72 * 2 * calc.pi
      let x = rx * calc.cos(a)
      let y = ry * calc.sin(a)
      // 旋转 rot（顺时针，屏幕坐标）
      let c = calc.cos(rot)
      let s = calc.sin(rot)
      pts.push((cx + x * c - y * s * 0.35, cy + x * s * 0.6 + y * c))
    }
    curve(pts, stroke: st(col, t))
  }
  ell(600, 390, 370, 120, rgb("#3b4a9a"), 5pt)
  ell(600, 402, 382, 128, rgb("#d02020"), 2.2pt)

  // ---- 直线加速器（Energy Recovery Linac, 1.32 GeV）----
  // 以斜放的矩形长条表示
  pl(((812, 225), (902, 270), (902, 300), (812, 255)), fill: rgb("#d0d0d0"), stroke: st(rgb("#666666"), 0.8pt), close: true)
  for i in range(0, 8) {
    ln((818 + i * 10, 232 + i * 5), (818 + i * 10, 252 + i * 5), stroke: st(rgb("#888888"), 0.7pt))
  }
  txt(615, 295, [能量回收直线加速器,], size: 9pt, weight: "bold")
  txt(615, 313, [1.32 GeV], size: 9pt, weight: "bold")
  txt(810, 165, [束流收集器], size: 9pt, weight: "bold")
  circle(822, 200, 14, fill: rgb("#888888"), stroke: none)
  // 极化电子源
  circle(1000, 320, 15, fill: rgb("#aaaaaa"), stroke: none)
  txt(1030, 322, [极化], size: 9pt, weight: "bold", anchor: "left")
  txt(1030, 340, [电子源], size: 9pt, weight: "bold", anchor: "left")
  // 冷却器（蓝色长方体）
  pl(((278, 300), (360, 268), (385, 300), (303, 336)), fill: rgb("#7fc4d8"), stroke: st(rgb("#2a7a9a"), 1pt), close: true)
  pl(((288, 315), (352, 288), (373, 312), (309, 341)), fill: rgb("#a8dce8"), stroke: none, close: true)
  txt(430, 330, [相干], size: 9pt, fill: rgb("#1a7a9a"), weight: "bold", anchor: "left")
  txt(430, 348, [电子冷却器], size: 9pt, fill: rgb("#1a7a9a"), weight: "bold", anchor: "left")

  // ---- 探测器 ----
  pl(((255, 460), (310, 472), (300, 512), (245, 500)), fill: rgb("#3a8a3a"), stroke: st(rgb("#1a4a1a"), 1pt), close: true)
  txt(322, 482, [探测器 I], size: 9pt, fill: rgb("#2a6a2a"), weight: "bold", anchor: "left")
  pl(((540, 600), (650, 608), (648, 650), (538, 642)), fill: rgb("#3a8a3a"), stroke: st(rgb("#1a4a1a"), 1pt), close: true)
  txt(595, 575, [探测器 II], size: 9pt, fill: rgb("#2a6a2a"), weight: "bold")

  // 束流类型标注与注入线
  txt(420, 585, [强子], size: 9pt, fill: rgb("#3b4a9a"), weight: "bold")
  txt(300, 640, [电子], size: 9pt, fill: rgb("#c02020"), weight: "bold")
  curve(((525, 655), (540, 720), (545, 775)), stroke: st(rgb("#7a9ac8"), 4pt))
  txt(592, 758, [来自 AGS], size: 9pt, fill: rgb("#2a4a9a"), weight: "bold")

  // ---- 左上插图：FFAG Recirculating Electron Rings ----
  rect(4, 4, 330, 300, fill: white, stroke: 1pt)
  txt(165, 24, [FFAG 再循环], size: 10pt, weight: "bold")
  txt(165, 44, [电子环], size: 10pt, weight: "bold")
  // 两套示意环（红色菱形 + 蓝色弧）
  for (yy, lab) in ((90, [1.3-5.3 GeV]), (185, [6.6-21.2 GeV])) {
    txt(120, yy, lab, size: 9pt, weight: "bold", anchor: "right")
    pl(((175, yy), (215, yy - 28), (255, yy), (215, yy + 28)), stroke: st(rgb("#c02020"), 2pt), close: true)
    pl(((190, yy), (215, yy - 16), (240, yy), (215, yy + 16)), stroke: st(rgb("#c02020"), 1.5pt), close: true)
    circle(165, yy, 9, fill: white, stroke: st(rgb("#888888"), 1pt))
    circle(265, yy, 9, fill: white, stroke: st(rgb("#888888"), 1pt))
  }
  pl(((300, 60), (300, 125), (330, 155), (330, 210), (300, 240), (300, 295)), stroke: st(rgb("#3b4a9a"), 8pt))
  ln((330, 170), (420, 250), stroke: st(rgb("#444444"), 0.9pt))
  ln((330, 80), (480, 200), stroke: st(rgb("#444444"), 0.9pt))

  // ---- 右上插图：ERL Cryomodules ----
  rect(875, 4, 1177, 200, fill: white, stroke: 1pt)
  txt(1026, 24, [ERL 低温模块], size: 10pt, weight: "bold")
  // 低温模块示意（蓝色圆筒 + 黄色支撑）
  ln((900, 105), (1160, 120), stroke: st(rgb("#6a9ab8"), 22pt))
  ln((900, 105), (1160, 120), stroke: st(rgb("#a8cce0"), 14pt))
  for i in range(0, 6) {
    let xx = 925 + i * 38
    circle(xx, 106 + i * 2.4, 12, fill: rgb("#d8e8a0"), stroke: st(rgb("#7a8a40"), 1pt))
    ln((xx, 118 + i * 2.4), (xx - 6, 165), stroke: st(rgb("#b8a040"), 3pt))
  }
  ln((1030, 40), (1030, 100), stroke: st(rgb("#3a5a8a"), 5pt))
  ln((1060, 70), (1060, 120), stroke: st(rgb("#3a5a8a"), 4pt))
  ln((875, 200), (875, 200), stroke: 1pt)
  ln((880, 230), (960, 205), stroke: st(rgb("#444444"), 0.9pt))

  // 比例尺
  ln((1000, 690), (1080, 690), stroke: st(ink, 1.2pt), mark: (end: "bar", start: "bar", scale: 0.6))
  txt(1040, 660, [100 meters], size: 9pt, weight: "bold")
})
