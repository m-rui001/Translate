// f_1_3：人形机器人全身照片（CeTZ 示意重绘）
// 原图 366×688 px，白底；机器人头部传感器、躯干电子舱、白色镂空四肢板件、黑色关节与双脚
// 按原图位置以几何色块近似，照片细节（螺钉、线束）作简化示意。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 8cm, height: 15.0383cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#let W = 366
#let H = 688
#let u = 8 / W
#let P(x, y) = (x * u, -y * u)
#let plate = rgb(224, 224, 222)
#let plate-d = rgb(178, 180, 180)
#let joint = rgb(44, 44, 46)
#let pcb = rgb(62, 122, 72)

// 镂空板：主板上开若干圆孔
#let perf-plate(pts, holes) = {
  let q = ()
  for (x, y) in pts { q.push(P(x, y)) }
  draw.line(..q, fill: plate, stroke: 0.8pt + rgb(120, 120, 120), close: true)
  for (x, y, r) in holes {
    draw.circle(P(x, y), radius: r * u, fill: joint, stroke: none)
  }
}

#context canvas({
  // 白色底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ── 脚部（黑色脚掌 + 白色弯弧支架）──
  // 左脚
  draw.line(P(104, 640), P(150, 626), P(176, 636), P(178, 656), P(150, 668), P(104, 656), fill: joint, stroke: none, close: true)
  draw.line(P(96, 664), P(140, 650), P(184, 662), P(188, 674), P(142, 684), P(94, 674), fill: rgb(30, 30, 32), stroke: none, close: true)
  draw.line(P(120, 630), P(152, 620), P(170, 628), stroke: 3pt + plate-d)
  // 右脚
  draw.line(P(206, 652), P(250, 638), P(284, 648), P(288, 668), P(254, 680), P(208, 668), fill: joint, stroke: none, close: true)
  draw.line(P(200, 676), P(252, 660), P(304, 674), P(308, 686), P(258, 688), P(198, 682), fill: rgb(30, 30, 32), stroke: none, close: true)
  draw.line(P(224, 642), P(258, 632), P(280, 640), stroke: 3pt + plate-d)

  // ── 小腿（白板 + 镂空孔）──
  perf-plate(((128, 436), (160, 442), (168, 540), (140, 592), (116, 560), (118, 490)), ((140, 468, 5), (146, 500, 6), (150, 536, 5), (134, 566, 4)))
  perf-plate(((220, 448), (254, 442), (266, 520), (268, 592), (236, 604), (214, 540)), ((236, 476, 5), (242, 512, 6), (246, 552, 5), (238, 580, 5)))
  // 小腿黑色关节/电机
  draw.circle(P(160, 420), radius: 16 * u, fill: joint, stroke: none)
  draw.circle(P(160, 420), radius: 7 * u, fill: plate-d, stroke: none)
  draw.circle(P(242, 424), radius: 16 * u, fill: joint, stroke: none)
  draw.circle(P(242, 424), radius: 7 * u, fill: plate-d, stroke: none)
  draw.rect(P(140, 600), P(170, 636), fill: joint, stroke: none)
  draw.rect(P(230, 604), P(262, 644), fill: joint, stroke: none)
  // 脚踝红色细线
  draw.line(P(150, 560), P(158, 630), stroke: 1pt + rgb(160, 60, 50))
  draw.line(P(250, 560), P(260, 640), stroke: 1pt + rgb(160, 60, 50))

  // ── 大腿（白板镂空）──
  perf-plate(((130, 292), (176, 288), (188, 350), (176, 416), (140, 420), (124, 356)), ((146, 316, 7), (152, 348, 8), (146, 382, 7), (164, 398, 4)))
  perf-plate(((208, 296), (256, 292), (272, 348), (262, 410), (224, 416), (208, 356)), ((226, 318, 7), (232, 350, 8), (228, 382, 7), (246, 396, 4)))
  // 大腿基部黑色关节
  draw.circle(P(154, 286), radius: 18 * u, fill: joint, stroke: none)
  draw.circle(P(154, 286), radius: 7 * u, fill: plate-d, stroke: none)
  draw.circle(P(236, 290), radius: 18 * u, fill: joint, stroke: none)
  draw.circle(P(236, 290), radius: 7 * u, fill: plate-d, stroke: none)
  // 大腿内侧线束（棕/黑细线）
  draw.bezier(P(182, 290), P(196, 340), P(190, 400), P(200, 440), stroke: 1.4pt + rgb(140, 100, 70))
  draw.bezier(P(200, 300), P(208, 350), P(204, 400), P(214, 440), stroke: 1.2pt + rgb(60, 60, 62))

  // ── 骨盆与腰部电子舱 ──
  draw.line(P(150, 236), P(250, 232), P(262, 280), P(238, 316), P(160, 310), P(142, 272), fill: joint, stroke: none, close: true)
  // 腰部绿色电路板（数块）
  for (x0, y0, w, h) in ((154, 240, 30, 26), (190, 236, 34, 30), (228, 244, 26, 22)) {
    draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: pcb, stroke: 0.6pt + rgb(34, 70, 40))
  }
  // 黑色腰盒
  draw.rect(P(156, 268), P(246, 304), fill: rgb(36, 36, 38), stroke: none)
  draw.line(P(168, 280), P(234, 276), stroke: 1.4pt + rgb(84, 84, 86))

  // ── 躯干：黑色电子舱 + 中央绿色电路板 ──
  draw.line(P(152, 78), P(238, 76), P(250, 140), P(244, 210), P(150, 212), P(142, 140), fill: joint, stroke: none, close: true)
  // 顶部黑色大盒（电源/控制器）
  draw.line(P(162, 70), P(206, 66), P(214, 100), P(166, 104), fill: rgb(34, 34, 36), stroke: none, close: true)
  // 中央绿色主板
  draw.rect(P(166, 106), P(238, 188), fill: pcb, stroke: 0.8pt + rgb(30, 66, 38))
  // 板上浅色芯片与走线
  draw.rect(P(190, 132), P(222, 158), fill: rgb(196, 204, 190), stroke: none)
  draw.rect(P(198, 140), P(214, 150), fill: rgb(140, 150, 140), stroke: none)
  for i in range(5) {
    draw.line(P(170 + i * 12, 112), P(172 + i * 12, 128), stroke: 0.7pt + rgb(160, 190, 160))
    draw.line(P(170 + i * 12, 164), P(172 + i * 12, 182), stroke: 0.7pt + rgb(160, 190, 160))
  }
  // 右侧小绿板
  draw.rect(P(238, 96), P(262, 128), fill: pcb, stroke: 0.6pt + rgb(30, 66, 38))
  // 躯干线束
  for i in range(4) {
    draw.bezier(P(150 + i * 6, 190), P(140 + i * 8, 206), P(146 + i * 6, 220), P(160 + i * 8, 232), stroke: 1.2pt + rgb(50, 50, 52))
  }

  // ── 肩关节 ──
  draw.circle(P(130, 116), radius: 20 * u, fill: joint, stroke: none)
  draw.circle(P(130, 116), radius: 8 * u, fill: plate-d, stroke: none)
  draw.circle(P(278, 124), radius: 20 * u, fill: joint, stroke: none)
  draw.circle(P(278, 124), radius: 8 * u, fill: plate-d, stroke: none)
  // 肩部绿色小板（右肩）
  draw.rect(P(264, 92), P(290, 110), fill: pcb, stroke: 0.6pt + rgb(30, 66, 38))

  // ── 左臂（画面左侧）──
  perf-plate(((116, 140), (146, 132), (158, 170), (146, 208), (114, 202), (104, 170)), ((126, 158, 4), (132, 180, 5), (122, 190, 4)))
  // 前臂（黑底 + 白孔链）
  draw.line(P(70, 232), P(108, 216), P(122, 244), P(90, 268), P(62, 258), fill: joint, stroke: none, close: true)
  for i in range(4) {
    draw.circle(P(80 + i * 8, 236 + i * 3), radius: 3 * u, fill: plate, stroke: none)
  }
  // 左手黑色圆球 + 白杆
  draw.line(P(40, 238), P(76, 248), P(76, 258), P(40, 250), fill: plate-d, stroke: none, close: true)
  draw.circle(P(36, 250), radius: 20 * u, fill: joint, stroke: none)
  draw.circle(P(36, 250), radius: 12 * u, fill: rgb(70, 70, 72), stroke: none)
  // 左臂线缆（红/黑细弧）
  draw.bezier(P(108, 150), P(90, 170), P(96, 210), P(82, 226), stroke: 1.2pt + rgb(150, 50, 44))
  draw.bezier(P(112, 210), P(94, 214), P(88, 200), P(96, 190), stroke: 1.2pt + joint)

  // ── 右臂（画面右侧）──
  perf-plate(((268, 150), (302, 142), (316, 180), (302, 218), (270, 212), (258, 180)), ((280, 166, 4), (286, 188, 5), (276, 198, 4)))
  draw.line(P(286, 232), P(322, 222), P(336, 252), P(300, 274), P(272, 262), fill: joint, stroke: none, close: true)
  for i in range(4) {
    draw.circle(P(292 + i * 8, 238 + i * 3), radius: 3 * u, fill: plate, stroke: none)
  }
  draw.line(P(318, 248), P(348, 254), P(348, 264), P(318, 258), fill: plate-d, stroke: none, close: true)
  draw.circle(P(344, 258), radius: 18 * u, fill: joint, stroke: none)
  draw.circle(P(344, 258), radius: 10 * u, fill: rgb(70, 70, 72), stroke: none)
  // 右臂线缆
  draw.bezier(P(298, 150), P(322, 170), P(316, 208), P(328, 224), stroke: 1.2pt + rgb(150, 50, 44))
  draw.bezier(P(300, 148), P(318, 142), P(332, 150), P(326, 164), stroke: 1.4pt + rgb(50, 50, 52))

  // ── 头部（黑色传感器 + 红铜色颈部）──
  draw.circle(P(196, 36), radius: 13 * u, fill: rgb(80, 54, 44), stroke: none)
  draw.line(P(184, 22), P(212, 18), P(222, 30), P(212, 42), P(186, 44), fill: plate-d, stroke: 1pt + rgb(90, 90, 90), close: true)
  draw.line(P(180, 26), P(204, 22), P(208, 34), P(184, 38), fill: joint, stroke: none, close: true)
  draw.circle(P(206, 28), radius: 4 * u, fill: rgb(130, 150, 170), stroke: none)
  // 颈部线缆弧
  draw.bezier(P(210, 40), P(236, 44), P(240, 72), P(226, 86), stroke: 1.6pt + joint)
  draw.bezier(P(204, 44), P(190, 56), P(196, 68), P(206, 72), stroke: 1.2pt + rgb(150, 50, 44))
})
