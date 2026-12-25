// =====================================================================
// 图 ch02_reactions —— 药物反应：局部反应（右）与全身反应（左）
// 原图：ch02_reactions.png（940 × 620 px）
// 两只坐姿白狗、酒红耳朵/腿、右上注射器；左图黄色循环箭头示全身，
// 右图注射部位黄色同心圆示局部。
// =====================================================================
#set page(width: 12cm, height: 620 / 940 * 12cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 12 / 940
#let P(x, y) = (x * u, -y * u)

// 配色
#let white-body = rgb("#f1f1f1")
#let shadow-body = rgb("#e3e3e3")
#let pad = rgb("#efe6d2")
#let maroon = rgb("#8a0420")
#let maroon-light = rgb("#b45563")
#let yellow = rgb("#ffd044")
#let yellow-deep = rgb("#f6b92e")

// 画一只坐姿白狗：dx,dy 为局部原点偏移
#let sit-dog(dx, dy) = {
  let Q(x, y) = P(dx + x, dy + y)

  // 左侧淡粉尾巴（坐姿垂地）
  draw.catmull(Q(78, 425), Q(60, 380), Q(70, 340), Q(92, 350), Q(105, 400), Q(120, 450), Q(105, 520), Q(88, 510), close: true, fill: maroon-light, stroke: none)

  // 身体主体（白色，坐姿）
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

  // 鼻头（酒红小团）
  draw.catmull(Q(162, 92), Q(176, 88), Q(188, 98), Q(184, 108), Q(168, 108), Q(158, 100), close: true, fill: maroon, stroke: none)
  // 鼻下小嘴弧线
  draw.catmull(Q(160, 114), Q(173, 120), Q(186, 114), stroke: (paint: rgb("#c9b6b6"), thickness: 1.0pt))

  // 坐着的后腿（酒红，左侧）
  draw.catmull(Q(132, 355), Q(160, 335), Q(188, 345), Q(198, 395), Q(192, 455), Q(180, 520), Q(150, 520), Q(138, 440), close: true, fill: maroon, stroke: none)
  // 前腿（酒红，右侧）
  draw.catmull(Q(222, 385), Q(255, 365), Q(282, 390), Q(290, 450), Q(278, 530), Q(250, 545), Q(228, 535), Q(220, 450), close: true, fill: maroon, stroke: none)
  // 另一只前腿（白色带灰影）
  draw.catmull(Q(178, 380), Q(205, 370), Q(218, 400), Q(220, 480), Q(212, 532), Q(185, 535), Q(172, 490), Q(168, 420), close: true, fill: shadow-body, stroke: none)

  // 脚掌（浅米色）
  draw.catmull(Q(132, 522), Q(160, 518), Q(182, 532), Q(180, 545), Q(140, 545), close: true, fill: pad, stroke: none)
  draw.catmull(Q(218, 536), Q(250, 540), Q(270, 548), Q(265, 558), Q(222, 556), close: true, fill: pad, stroke: none)
  draw.catmull(Q(92, 508), Q(112, 512), Q(120, 525), Q(108, 532), Q(88, 524), close: true, fill: pad, stroke: none)

  // 身体阴影（右下腹部淡灰）
  draw.catmull(Q(205, 445), Q(235, 430), Q(255, 455), Q(250, 500), Q(215, 510), close: true, fill: shadow-body, stroke: none)
}

// 注射器：尾端在 (x0,y0)、针尖朝左下；方向向量以 dx,dy 表示
#let syringe(x0, y0, dx, dy) = {
  // 沿轴向单位向量与法向量
  let len = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / len, dy / len)
  let (nx, ny) = (-uy, ux)
  let pt(t, w) = P(x0 + dx * t + nx * w, y0 + dy * t + ny * w)

  // 针管（酒红粗矩形）
  let body = (pt(0.00, -7), pt(0.00, 7), pt(0.72, 7), pt(0.72, -7))
  draw.line(..body, close: true, fill: maroon, stroke: none)
  // 推杆
  let plunger = (pt(-0.10, -2.5), pt(0.00, -3.5), pt(0.00, 3.5), pt(-0.10, 2.5))
  draw.line(..plunger, close: true, fill: maroon, stroke: none)
  // 尾部横挡
  draw.line(pt(-0.10, -11), pt(-0.10, 11), stroke: (paint: maroon, thickness: 4.0pt))
  // 针头座 + 细针
  draw.line(pt(0.72, -4), pt(0.80, -3), pt(0.80, 3), pt(0.72, 4), close: true, fill: maroon, stroke: none)
  draw.line(pt(0.80, 0), pt(1.02, 0), stroke: (paint: rgb("#555555"), thickness: 0.9pt))
  // 针管刻度（白色细线）
  for t in (0.14, 0.26, 0.38, 0.50, 0.62) {
    draw.line(pt(t, -7), pt(t, 7), stroke: (paint: rgb("#c77988"), thickness: 0.8pt))
  }
}

// 弯曲箭头（黄色）：三个点 + 箭头端
#let yarrow(a, b, c, sw) = {
  draw.catmull(a, b, c, mark: (end: ">", fill: yellow, scale: 2.6), stroke: (paint: yellow, thickness: sw))
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(940, 620), fill: white, stroke: none)

  // 左图：全身反应（坐姿狗 + 注射器 + 循环箭头）
  sit-dog(100, 20)
  syringe(490, 90, -150, 115)

  // 全身循环箭头（黄色，沿躯干环形流动）
  yarrow(P(180, 290), P(150, 240), P(178, 180), 2.4pt)       // 左上：沿左侧上行
  yarrow(P(315, 205), P(360, 230), P(345, 290), 2.4pt)       // 右上：沿右侧下行
  yarrow(P(205, 395), P(158, 385), P(158, 335), 2.4pt)       // 左中：上行
  yarrow(P(350, 325), P(378, 380), P(352, 445), 2.4pt)       // 右中：下行
  yarrow(P(325, 450), P(280, 470), P(230, 448), 2.4pt)       // 底部：向左

  // 右图：局部反应（坐姿狗 + 注射器 + 注射点同心圆）
  sit-dog(565, 20)
  syringe(890, 90, -150, 115)
  // 注射点（针尖附近）三圈黄色同心圆
  for r in (14, 27, 38) {
    draw.circle(P(705, 200), radius: r * u, fill: none, stroke: (paint: yellow, thickness: 1.8pt))
  }
  // 针尖红点
  draw.circle(P(705, 200), radius: 3.5 * u, fill: rgb("#c03050"), stroke: none)
})
