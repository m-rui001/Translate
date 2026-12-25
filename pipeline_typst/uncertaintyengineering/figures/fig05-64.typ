// =====================================================================
// 图 5.64 —— (a) 试验台架照片；(b) 运动链/电磁摩擦制动器原理图
// 原图：figures/fig05-64.png（901×379）
// 说明：左图以灰度色块近似照片，含 100 mm 比例尺；
//       右图两连杆（kinematic link）、制动盘、F_a 与 M_f 标注、x-y-z 坐标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 901
#let H = 379
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.53 * 1cm, height: H * u * 1cm + 0.53 * 1cm, margin: 0.26cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 1pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))
#let l3(a, b, c, t: 1pt, paint: black) = draw.line(P(..a), P(..b), P(..c), stroke: st(t, paint))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================== (a) 照片近似 ==================
  // 底板（光学平台，灰点阵）
  draw.rect(P(28, 32), P(424, 150), fill: rgb("#cfcfcf"), stroke: st(0.8pt, rgb("#b0b0b0")))
  for i in range(0, 14) {
    for j in range(0, 5) {
      draw.circle(P(40 + i * 28, 55 + j * 22), radius: 1.4 * u, fill: rgb("#a8a8a8"), stroke: none)
    }
  }
  // 左下大圆盘（飞轮/轮毂）
  draw.circle(P(240, 300), radius: 82 * u, fill: rgb("#d8d8d8"), stroke: st(1pt, rgb("#a0a0a0")))
  // 主黑色横梁（从左向右）
  draw.line(P(36, 118), P(300, 96), P(420, 118), stroke: st(24pt, rgb("#2b2b2b")))
  draw.line(P(36, 118), P(300, 96), P(420, 118), stroke: st(22pt, rgb("#353535")))
  // 左侧支架（浅灰块）
  draw.line(P(60, 200), P(200, 120), stroke: st(16pt, rgb("#bcbcbc")))
  draw.line(P(60, 206), P(200, 126), stroke: st(14pt, rgb("#a8a8a8")))
  // 左端立柱与螺栓
  draw.rect(P(40, 104), P(76, 122), fill: rgb("#555555"), stroke: st(1pt, rgb("#333333")))
  draw.circle(P(58, 113), radius: 8 * u, fill: rgb("#444444"), stroke: st(1pt, black))
  draw.rect(P(48, 160), P(72, 196), fill: rgb("#606060"), stroke: st(1pt, rgb("#333333")))
  // 中部黑色斜臂
  draw.line(P(150, 310), P(330, 160), stroke: st(22pt, rgb("#242424")))
  // 中央制动器（银色圆柱 + 轴）
  draw.circle(P(300, 116), radius: 34 * u, fill: rgb("#e0e0e0"), stroke: st(1.2pt, rgb("#777777")))
  draw.circle(P(300, 116), radius: 25 * u, fill: rgb("#c8c8c8"), stroke: st(1pt, rgb("#888888")))
  draw.circle(P(300, 116), radius: 13 * u, fill: rgb("#9a9a9a"), stroke: st(1pt, rgb("#666666")))
  draw.circle(P(330, 112), radius: 16 * u, fill: rgb("#d0d0d0"), stroke: st(1pt, rgb("#888888")))
  draw.line(P(330, 112), P(392, 104), stroke: st(8pt, rgb("#c0c0c0")))
  draw.circle(P(392, 104), radius: 11 * u, fill: rgb("#b0b0b0"), stroke: st(1pt, rgb("#666666")))
  // 下方银色滑台与螺栓
  draw.rect(P(272, 196), P(402, 244), fill: rgb("#c2c2c2"), stroke: st(1pt, rgb("#888888")))
  draw.rect(P(300, 244), P(392, 276), fill: rgb("#b5b5b5"), stroke: st(1pt, rgb("#888888")))
  draw.circle(P(374, 222), radius: 8 * u, fill: rgb("#777777"), stroke: st(1pt, rgb("#333333")))
  draw.circle(P(198, 206), radius: 7 * u, fill: rgb("#666666"), stroke: st(1pt, rgb("#333333")))
  // 右侧小电机
  draw.rect(P(398, 40), P(432, 90), fill: rgb("#d8d8d8"), stroke: st(1pt, rgb("#999999")))
  // 导线
  draw.line(P(70, 40), P(90, 86), P(160, 146), stroke: st(1pt, rgb("#555555")))
  draw.line(P(360, 202), P(410, 150), stroke: st(1pt, rgb("#777777")))
  // 白色亮带（左侧反光）
  draw.line(P(30, 60), P(160, 44), stroke: st(26pt, rgb("#f4f4f4")))
  draw.line(P(30, 90), P(96, 80), stroke: st(10pt, rgb("#ffffff")))
  // 100 mm 比例尺
  ln((296, 348), (402, 348), t: 1.2pt)
  ln((296, 336), (296, 358), t: 1.2pt)
  ln((402, 336), (402, 358), t: 1.2pt)
  txt(349, 322, [100 mm], size: 14pt)
  txt(230, 366, [(a)], size: 16pt)

  // ================== (b) 原理图 ==================
  // 连杆：左上臂与左下臂（浅灰填充、细黑轮廓）
  // 上臂：从 (640,90) 到 (752,150)
  let arm(x0, y0, x1, y1, wd: 17) = {
    // 端头圆环 + 杆身双线
    let dx = x1 - x0
    let dy = y1 - y0
    let L = calc.sqrt(dx * dx + dy * dy)
    let nx = -dy / L * wd
    let ny = dx / L * wd
    draw.line(P(x0 + nx, y0 + ny), P(x1 + nx, y1 + ny), stroke: st(1pt, rgb("#8a8a8a")))
    draw.line(P(x0 - nx, y0 - ny), P(x1 - nx, y1 - ny), stroke: st(1pt, rgb("#8a8a8a")))
    draw.circle(P(x0, y0), radius: (wd + 4) * u, fill: rgb("#efefef"), stroke: st(1pt, rgb("#8a8a8a")))
    draw.circle(P(x0, y0), radius: (wd - 4) * u, fill: white, stroke: st(1pt, rgb("#8a8a8a")))
    draw.circle(P(x0, y0), radius: (wd - 9) * u, fill: rgb("#c8c8c8"), stroke: st(1pt, rgb("#8a8a8a")))
    draw.circle(P(x1, y1), radius: (wd + 4) * u, fill: rgb("#efefef"), stroke: st(1pt, rgb("#8a8a8a")))
    draw.circle(P(x1, y1), radius: (wd - 4) * u, fill: white, stroke: st(1pt, rgb("#8a8a8a")))
    draw.circle(P(x1, y1), radius: (wd - 9) * u, fill: rgb("#c8c8c8"), stroke: st(1pt, rgb("#8a8a8a")))
  }
  arm(650, 92, 760, 152, wd: 16)
  arm(650, 300, 760, 244, wd: 16)
  // 制动器（右侧圆盘 + 凸台 + 轴螺母）
  draw.circle(P(776, 198), radius: 50 * u, fill: rgb("#ececec"), stroke: st(1.4pt, rgb("#666666")))
  draw.circle(P(776, 198), radius: 40 * u, fill: rgb("#e0e0e0"), stroke: st(1pt, rgb("#888888")))
  draw.circle(P(790, 204), radius: 30 * u, fill: rgb("#d2d2d2"), stroke: st(1.2pt, rgb("#7a7a7a")))
  draw.circle(P(806, 208), radius: 20 * u, fill: rgb("#b8b8b8"), stroke: st(1pt, rgb("#7a7a7a")))
  draw.circle(P(816, 208), radius: 9 * u, fill: rgb("#9a9a9a"), stroke: st(1pt, rgb("#666666")))
  // 上方小支架
  draw.rect(P(700, 46), P(760, 60), fill: rgb("#e8e8e8"), stroke: st(1pt, rgb("#8a8a8a")))
  ln((712, 60), (712, 100), t: 1pt, paint: rgb("#8a8a8a"))
  ln((746, 60), (746, 108), t: 1pt, paint: rgb("#8a8a8a"))
  // 扭矩弧箭头 M_f
  draw.line(P(806, 148), P(828, 160), P(838, 178), P(840, 196), stroke: st(2pt, black),
    mark: (end: "stealth", fill: black, scale: 0.55))
  draw.line(P(788, 256), P(772, 244), P(760, 220), stroke: st(1.2pt, black),
    mark: (end: "stealth", fill: black, scale: 0.5))
  draw.content(P(742, 256), text(size: 15pt, style: "italic")[$M_f$], anchor: "center", padding: 0pt)
  // 力 F_a 箭头（从右下指向制动器）
  draw.line(P(880, 226), P(836, 208), stroke: st(1.8pt, black), mark: (end: "stealth", fill: black, scale: 0.6))
  draw.content(P(878, 200), text(size: 15pt, style: "italic")[$F_a$], anchor: "center", padding: 0pt)
  // 坐标轴
  ln((842, 42), (842, 76), t: 1.1pt)
  ln((842, 42), (872, 42), t: 1.1pt)
  ln((842, 42), (870, 60), t: 1.1pt)
  txt(836, 92, [$y$], size: 15pt, style: "italic")
  txt(886, 38, [$x$], size: 15pt, style: "italic")
  txt(888, 60, [$z$], size: 15pt, style: "italic")
  // 标签与引线
  draw.content(P(428, 168), text(size: 15pt, style: "italic", lang: "zh", region: "cn")[运动学], anchor: "center", padding: 0pt)
  draw.content(P(428, 198), text(size: 15pt, style: "italic", lang: "zh", region: "cn")[连杆], anchor: "center", padding: 0pt)
  ln((500, 176), (700, 152), t: 0.9pt)
  ln((502, 194), (700, 240), t: 0.9pt)
  draw.content(P(700, 270), text(size: 15pt, style: "italic")[电磁], anchor: "center", padding: 0pt)
  draw.content(P(700, 300), text(size: 15pt, style: "italic")[摩擦制动器], anchor: "center", padding: 0pt)
  ln((690, 270), (762, 258), t: 0.9pt)
  txt(646, 372, [(b)], size: 16pt)
})
