// =====================================================================
// 图 5.72 —— 实验室连续反应装置照片（矢量示意近似）+ 六个部件中文标注
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_72.png（1010×681 px）
//
// 绘制说明：
//   * 原图为实验室装置实景照片，本图用灰阶/金属色带与几何块做「示意近似」：
//     保留反应器（不锈钢夹套釜）、基体材料（样品瓶）、催化剂（进料泵）、
//     循环（底部循环泵/管路）、倾析器（中部玻璃分离器）、产物罐（右下产物收集罐）
//     的位置、尺寸与相对关系；背景为通风橱网格板、台面与控制箱。
//   * 六个白底圆角标签框及其文字（反应器、基体材料、催化剂、循环、倾析器、产物罐）
//     按原图像素位置精确摆放，字号与颜色与原图一致。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1010×681，宽 16 cm，保持原图宽高比
#let W = 16
#let u = W / 1010
#set page(width: W * 1cm, height: 681 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11.5pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 灰阶色板（自原图取样）
#let c-ink = rgb("#1E1E1E")
#let c-wall = rgb("#B9BAB6")
#let c-wall2 = rgb("#A9AAA6")
#let c-metal = rgb("#9C9EA0")
#let c-light = rgb("#D5D7D8")
#let c-dark = rgb("#3A3C3E")
#let c-floor = rgb("#7C7D7A")
#let c-orange = rgb("#D96B22")
#let c-blue = rgb("#4A7C93")
#let c-tube = rgb("#C8C9C6")

#context canvas({
  // 白色满幅底板，固定画布范围
  draw.rect(P(0, 0), P(1010, 681), fill: white, stroke: none)

  // ---- 背景：通风橱网格墙与地面 ----
  draw.rect(P(13, 12), P(996, 624), fill: c-wall, stroke: none)
  draw.rect(P(13, 624), P(996, 667), fill: c-floor, stroke: none)
  // 右侧网格墙（更亮的细网格）
  draw.rect(P(700, 12), P(996, 624), fill: c-wall2, stroke: none)
  for yy in range(20, 620, step: 16) {
    draw.line(P(702, yy), P(994, yy), stroke: stroke(paint: rgb("#C4C5C1"), thickness: 0.4pt))
  }
  for xx in range(706, 994, step: 16) {
    draw.line(P(xx, 14), P(xx, 622), stroke: stroke(paint: rgb("#C4C5C1"), thickness: 0.4pt))
  }
  // 左侧深色设备柜
  draw.rect(P(13, 25), P(92, 640), fill: rgb("#6E7072"), stroke: none)
  draw.rect(P(13, 250), P(55, 470), fill: rgb("#4A4C4E"), stroke: none)
  draw.rect(P(14, 560), P(60, 640), fill: rgb("#55575A"), stroke: none)

  // ---- 中部不锈钢箱体/控制柜 ----
  draw.rect(P(92, 18), P(660, 360), fill: c-metal, stroke: none)
  draw.rect(P(92, 18), P(660, 150), fill: rgb("#ADAFB1"), stroke: none)
  // 顶部控制箱（白色/浅灰面板 + 红色开关）
  draw.rect(P(392, 58), P(462, 128), fill: rgb("#E4E5E5"), stroke: none)
  draw.rect(P(468, 62), P(572, 138), fill: rgb("#C9CACB"), stroke: none)
  draw.rect(P(382, 132), P(466, 170), fill: rgb("#DADBDB"), stroke: none)
  for (bx, by) in ((500, 78), (546, 78), (500, 108), (546, 108)) {
    draw.rect(P(bx, by), P(bx + 12, by + 10), fill: rgb("#B33A2C"), stroke: none)
  }
  for (bx, by) in ((400, 142), (430, 142)) {
    draw.rect(P(bx, by), P(bx + 14, by + 9), fill: rgb("#8A8C8E"), stroke: none)
  }
  // 顶部蓝色软管
  let hose = stroke(paint: rgb("#3A78B8"), thickness: 3.2pt)
  draw.line(P(365, 22), P(520, 14), P(660, 26), P(700, 50), stroke: hose)
  // 顶部铜色盘管
  for i in range(0, 5) {
    draw.line(P(375, 40 + i * 4), P(455, 36 + i * 4), stroke: stroke(paint: rgb("#A8763E"), thickness: 1pt))
  }
  // 顶部压力表/阀门（圆形）
  for (cx, cy, r) in ((150, 70, 10), (200, 60, 8), (245, 85, 9), (300, 70, 8)) {
    draw.circle(P(cx, cy), radius: r * u, fill: rgb("#E6E6E4"), stroke: stroke(paint: c-dark, thickness: 0.8pt))
  }

  // ---- 反应器（不锈钢夹套釜，带视镜/内部搅拌） ----
  draw.rect(P(262, 168), P(388, 378), fill: rgb("#A8AAAC"), stroke: stroke(paint: c-dark, thickness: 1.0pt))
  draw.rect(P(270, 180), P(380, 370), fill: rgb("#8B8D8F"), stroke: none)
  // 内部竖向高光/搅拌轴
  draw.rect(P(276, 188), P(300, 362), fill: rgb("#B9BBBD"), stroke: none)
  draw.rect(P(350, 188), P(372, 362), fill: rgb("#A2A4A6"), stroke: none)
  draw.line(P(325, 180), P(325, 365), stroke: stroke(paint: rgb("#6E7072"), thickness: 1.2pt))
  // 釜盖与顶部接口（小竖管/阀门）
  for (tx, ty1, ty2) in ((280, 150, 168), (305, 138, 168), (330, 146, 168), (356, 155, 168), (375, 150, 168)) {
    draw.line(P(tx, ty1), P(tx, ty2), stroke: stroke(paint: c-dark, thickness: 1.6pt))
  }
  draw.line(P(262, 168), P(388, 168), stroke: stroke(paint: c-dark, thickness: 1.4pt))

  // ---- 左中：样品瓶/基体材料（瓶置于天平上） ----
  // 天平（白色底座 + 称盘）
  draw.rect(P(128, 330), P(212, 356), fill: rgb("#DDDEDE"), stroke: stroke(paint: c-dark, thickness: 0.8pt))
  draw.rect(P(140, 326), P(200, 333), fill: rgb("#B5B7B9"), stroke: none)
  // 样品瓶：瓶身 + 瓶颈 + 红色瓶塞
  draw.rect(P(143, 273), P(197, 327), fill: rgb("#CFD1D2"), stroke: stroke(paint: c-dark, thickness: 0.8pt))
  draw.rect(P(152, 232), P(170, 275), fill: rgb("#D9DADB"), stroke: stroke(paint: c-dark, thickness: 0.8pt))
  draw.rect(P(152, 252), P(170, 264), fill: rgb("#C0392B"), stroke: none)
  // 瓶身白色高光
  draw.rect(P(158, 285), P(182, 316), fill: rgb("#ECECEA"), stroke: none)

  // ---- 台面与支架 ----
  draw.rect(P(62, 376), P(622, 392), fill: rgb("#5E6062"), stroke: none)
  draw.rect(P(88, 392), P(640, 405), fill: rgb("#8A8C8E"), stroke: none)
  for (lx, ly1, ly2) in ((100, 405, 640), (270, 405, 640), (455, 405, 640), (610, 405, 640)) {
    draw.line(P(lx, ly1), P(lx, ly2), stroke: stroke(paint: rgb("#6E7072"), thickness: 3pt))
  }
  // 台面下横梁
  draw.line(P(90, 560), P(620, 560), stroke: stroke(paint: rgb("#6E7072"), thickness: 2.5pt))

  // ---- 左下：催化剂进料泵（两只橙色泵头 + 白色泵体） ----
  draw.rect(P(120, 452), P(172, 522), fill: c-orange, stroke: stroke(paint: c-dark, thickness: 0.8pt))
  draw.rect(P(178, 450), P(228, 520), fill: c-orange, stroke: stroke(paint: c-dark, thickness: 0.8pt))
  draw.rect(P(126, 460), P(166, 500), fill: rgb("#3A3C3E"), stroke: none)
  draw.rect(P(184, 458), P(224, 498), fill: rgb("#3A3C3E"), stroke: none)
  draw.rect(P(36, 428), P(122, 490), fill: rgb("#E2E3E3"), stroke: stroke(paint: c-dark, thickness: 0.8pt))
  draw.rect(P(48, 438), P(88, 462), fill: rgb("#B5B7B9"), stroke: none)
  // 试剂瓶（红色瓶盖）
  draw.rect(P(45, 398), P(70, 436), fill: rgb("#D6D8D9"), stroke: stroke(paint: c-dark, thickness: 0.7pt))
  draw.rect(P(50, 385), P(65, 399), fill: rgb("#C0392B"), stroke: none)

  // ---- 中部：倾析器（玻璃分离器 + 支架 + 压力表） ----
  draw.rect(P(556, 292), P(608, 444), fill: rgb("#C6C8CA"), stroke: stroke(paint: c-dark, thickness: 1.0pt))
  draw.rect(P(566, 305), P(598, 360), fill: rgb("#DDE0E1"), stroke: none)
  draw.circle(P(582, 390), radius: 20 * u, fill: rgb("#B2B5B7"), stroke: stroke(paint: c-dark, thickness: 0.9pt))
  draw.circle(P(582, 390), radius: 8 * u, fill: rgb("#8E9193"), stroke: none)
  // 倾析器顶部管路与阀门
  draw.line(P(560, 292), P(560, 260), P(500, 235), stroke: stroke(paint: c-tube, thickness: 2pt))
  draw.circle(P(545, 275), radius: 8 * u, fill: rgb("#E6E6E4"), stroke: stroke(paint: c-dark, thickness: 0.8pt))
  // 倾析器下接管线
  draw.line(P(580, 444), P(580, 470), P(520, 480), stroke: stroke(paint: c-tube, thickness: 2pt))

  // ---- 右侧：冷凝柱、盘管与产物罐 ----
  // 中右上金属柱：上段带法兰的粗筒 + 下段细长管
  draw.rect(P(634, 60), P(692, 73), fill: rgb("#8E9193"), stroke: stroke(paint: c-dark, thickness: 0.8pt))
  draw.rect(P(638, 73), P(688, 120), fill: rgb("#B5B7B9"), stroke: stroke(paint: c-dark, thickness: 0.8pt))
  draw.rect(P(634, 118), P(692, 131), fill: rgb("#8E9193"), stroke: stroke(paint: c-dark, thickness: 0.8pt))
  draw.rect(P(650, 131), P(678, 438), fill: rgb("#6E7072"), stroke: stroke(paint: c-dark, thickness: 0.8pt))
  draw.rect(P(654, 200), P(674, 260), fill: rgb("#9FA2A4"), stroke: none)
  draw.rect(P(654, 320), P(674, 380), fill: rgb("#9FA2A4"), stroke: none)
  // 右侧盘管冷凝器（多圈螺旋）
  for i in range(0, 8) {
    draw.line(P(765, 196 + i * 11), P(838, 196 + i * 11), stroke: stroke(paint: rgb("#9EA0A2"), thickness: 2.6pt))
  }
  draw.rect(P(760, 178), P(842, 196), fill: rgb("#8E9193"), stroke: stroke(paint: c-dark, thickness: 0.8pt))
  draw.rect(P(760, 280), P(842, 298), fill: rgb("#8E9193"), stroke: stroke(paint: c-dark, thickness: 0.8pt))
  // 右侧管路
  let pipe = stroke(paint: rgb("#D9DAD8"), thickness: 1.8pt)
  draw.line(P(778, 108), P(778, 160), P(800, 178), stroke: pipe)
  draw.line(P(800, 298), P(800, 360), P(835, 400), stroke: pipe)
  draw.line(P(800, 298), P(760, 360), P(720, 420), stroke: pipe)
  draw.circle(P(778, 98), radius: 10 * u, fill: rgb("#D9DADA"), stroke: stroke(paint: c-dark, thickness: 0.8pt))
  // 阀门/接头
  for (cx, cy) in ((720, 420), (815, 445), (660, 470), (640, 540)) {
    draw.circle(P(cx, cy), radius: 6 * u, fill: rgb("#B9BBBD"), stroke: stroke(paint: c-dark, thickness: 0.8pt))
  }
  // 产物罐（小型金属罐，位于蓝色台架上方）+ 蓝色小台架
  draw.rect(P(808, 455), P(852, 520), fill: rgb("#A9ABAD"), stroke: stroke(paint: c-dark, thickness: 0.8pt))
  draw.rect(P(804, 450), P(856, 463), fill: rgb("#8E9193"), stroke: none)
  draw.rect(P(762, 533), P(893, 566), fill: c-blue, stroke: none)
  draw.rect(P(766, 566), P(890, 600), fill: rgb("#4F6E80"), stroke: none)
  for (lx, ly1, ly2) in ((772, 600, 640), (884, 600, 640)) {
    draw.line(P(lx, ly1), P(lx, ly2), stroke: stroke(paint: rgb("#6E7072"), thickness: 2pt))
  }

  // ---- 底部：循环管路与循环泵 ----
  draw.rect(P(340, 560), P(452, 590), fill: rgb("#BFC1C3"), stroke: stroke(paint: c-dark, thickness: 0.8pt))
  draw.rect(P(360, 566), P(432, 584), fill: rgb("#7E8082"), stroke: none)
  draw.line(P(300, 560), P(340, 575), stroke: stroke(paint: c-tube, thickness: 2pt))
  draw.line(P(452, 575), P(500, 560), stroke: stroke(paint: c-tube, thickness: 2pt))
  draw.line(P(390, 590), P(390, 640), P(430, 650), stroke: stroke(paint: c-tube, thickness: 2pt))
  // 若干细管与电缆（浅灰/白色）
  for (x0, y0, x1, y1, x2, y2) in (
    (240, 378, 300, 500, 340, 520), (300, 405, 320, 520, 380, 540),
    (470, 405, 470, 520, 520, 560), (520, 405, 540, 520, 580, 470),
    (600, 405, 620, 500, 640, 540), (430, 650, 600, 655, 700, 560),
    (150, 520, 210, 560, 300, 560), (230, 520, 300, 600, 380, 640),
  ) {
    draw.line(P(x0, y0), P(x1, y1), P(x2, y2), stroke: stroke(paint: rgb("#CFD0CD"), thickness: 1.1pt))
  }

  // ---- 六个白底圆角标签框 + 中文文字 ----
  let labbox(x0, y0, x1, y1, body) = {
    draw.rect(P(x0, y0), P(x1, y1), radius: 7 * u, fill: white.transparentize(10%), stroke: none)
    draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center", text(fill: c-ink, size: 10pt, body))
  }
  labbox(276, 254, 365, 286, [反应器])
  labbox(118, 360, 224, 391, [基体材料])
  labbox(30, 455, 127, 484, [催化剂])
  labbox(348, 552, 438, 585, [循环])
  labbox(545, 431, 650, 466, [倾析器])
  // 产物罐标签为两行
  draw.rect(P(790, 527), P(881, 575), radius: 7 * u, fill: white, stroke: none)
  draw.content(P(835.5, 538), anchor: "center", text(fill: c-ink, size: 10pt)[产物])
  draw.content(P(835.5, 561), anchor: "center", text(fill: c-ink, size: 10pt)[罐])
})
