// =====================================================================
// 图 ch03_systemic —— 全身反应：坐姿白狗、肩部注射与黄色循环箭头
// 原图：ch03_systemic.png（485 × 834 px）
// =====================================================================
#set page(width: 9cm, height: 834 / 485 * 9cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 9 / 485
#let P(x, y) = (x * u, -y * u)

#let white-body = rgb("#f1f1f1")
#let shadow-body = rgb("#e3e3e3")
#let pad = rgb("#efe6d2")
#let maroon = rgb("#8a0420")
#let maroon-light = rgb("#b45563")
#let yellow = rgb("#ffd044")

// 坐姿白狗：ox,oy 原点偏移，sc 缩放（基准 300×560 局部坐标）
#let sit-dog(ox, oy, sc) = {
  let Q(x, y) = P(ox + x * sc * 1.15, oy + y * sc)

  // 左侧淡粉尾巴
  draw.catmull(Q(78, 425), Q(60, 380), Q(70, 340), Q(92, 350), Q(105, 400), Q(120, 450), Q(105, 520), Q(88, 510), close: true, fill: maroon-light, stroke: none)

  // 身体主体（白色坐姿）
  draw.catmull(
    Q(120, 35), Q(165, 25), Q(210, 45), Q(230, 85), Q(238, 140),
    Q(252, 205), Q(270, 270), Q(280, 340), Q(288, 420), Q(282, 490),
    Q(275, 540), Q(250, 548), Q(225, 520), Q(205, 470),
    Q(195, 520), Q(170, 545), Q(140, 530), Q(128, 490),
    Q(108, 430), Q(98, 370), Q(100, 310), Q(115, 250),
    Q(128, 200), Q(125, 150), Q(112, 100), Q(110, 60),
    close: true, fill: white-body, stroke: none,
  )

  // 耳朵（酒红）
  draw.catmull(Q(126, 45), Q(92, 55), Q(80, 100), Q(95, 140), Q(120, 120), Q(128, 80), close: true, fill: maroon, stroke: none)
  draw.catmull(Q(190, 42), Q(228, 50), Q(242, 95), Q(225, 138), Q(203, 118), Q(192, 80), close: true, fill: maroon, stroke: none)

  // 鼻头（酒红）与嘴弧
  draw.catmull(Q(162, 92), Q(176, 88), Q(188, 98), Q(184, 108), Q(168, 108), Q(158, 100), close: true, fill: maroon, stroke: none)
  draw.catmull(Q(160, 114), Q(173, 120), Q(186, 114), stroke: (paint: rgb("#c9b6b6"), thickness: 1.0pt))

  // 后腿（酒红）
  draw.catmull(Q(132, 355), Q(160, 335), Q(188, 345), Q(198, 395), Q(192, 455), Q(180, 520), Q(150, 520), Q(138, 440), close: true, fill: maroon, stroke: none)
  // 前腿（酒红）
  draw.catmull(Q(222, 385), Q(255, 365), Q(282, 390), Q(290, 450), Q(278, 530), Q(250, 545), Q(228, 535), Q(220, 450), close: true, fill: maroon, stroke: none)
  // 另一前腿（灰影）
  draw.catmull(Q(178, 380), Q(205, 370), Q(218, 400), Q(220, 480), Q(212, 532), Q(185, 535), Q(172, 490), Q(168, 420), close: true, fill: shadow-body, stroke: none)

  // 脚掌（浅米色）
  draw.catmull(Q(132, 522), Q(160, 518), Q(182, 532), Q(180, 545), Q(140, 545), close: true, fill: pad, stroke: none)
  draw.catmull(Q(218, 536), Q(250, 540), Q(270, 548), Q(265, 558), Q(222, 556), close: true, fill: pad, stroke: none)
  draw.catmull(Q(92, 508), Q(112, 512), Q(120, 525), Q(108, 532), Q(88, 524), close: true, fill: pad, stroke: none)
}

// 注射器：从 (x0,y0) 沿 (dx,dy) 方向（指向针尖）
#let syringe(x0, y0, dx, dy) = {
  let len = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / len, dy / len)
  let (nx, ny) = (-uy, ux)
  let pt(t, w) = P(x0 + dx * t + nx * w, y0 + dy * t + ny * w)
  draw.line(..(pt(0.00, -7), pt(0.00, 7), pt(0.72, 7), pt(0.72, -7)), close: true, fill: maroon, stroke: none)
  draw.line(..(pt(-0.10, -2.5), pt(0.00, -3.5), pt(0.00, 3.5), pt(-0.10, 2.5)), close: true, fill: maroon, stroke: none)
  draw.line(pt(-0.10, -11), pt(-0.10, 11), stroke: (paint: maroon, thickness: 4.0pt))
  draw.line(..(pt(0.72, -4), pt(0.80, -3), pt(0.80, 3), pt(0.72, 4)), close: true, fill: maroon, stroke: none)
  draw.line(pt(0.80, 0), pt(1.02, 0), stroke: (paint: rgb("#555555"), thickness: 0.9pt))
}

// 黄色弯曲箭头
#let yarrow(a, b, c, sw) = {
  draw.catmull(a, b, c, mark: (end: ">", fill: yellow, scale: 2.8), stroke: (paint: yellow, thickness: sw))
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(485, 834), fill: white, stroke: none)

  // 坐姿白狗
  sit-dog(0, 2, 1.38)

  // 右上注射器
  syringe(480, 105, -140, 95)

  // 全身循环箭头（黄色，沿躯干四周）
  yarrow(P(112, 392), P(82, 320), P(116, 248), 2.6pt)      // 左上：沿左侧上行
  yarrow(P(255, 265), P(300, 300), P(282, 372), 2.6pt)     // 右上：沿右侧下行
  yarrow(P(142, 530), P(88, 512), P(88, 450), 2.6pt)       // 左中：上行
  yarrow(P(285, 420), P(322, 490), P(292, 560), 2.6pt)     // 右中：下行
  yarrow(P(270, 570), P(215, 595), P(155, 565), 2.6pt)     // 底部：向左
})
