// =====================================================================
// 图 4.80 —— 连续流多相反应装置（各功能模块标注）的矢量示意重绘
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_80.png（939×477 px）
//
// 原图为装置实物照片，此处用矢量图形重绘其主要结构与标注：
//   * 水平玻璃管式反应器（外层深色护套 + 金属端盖）；
//   * 三个可更换模块（上方圆角标签）：
//       Phase Drain Module（相分离排出模块，左侧夹具与竖直排液管）、
//       Heating Module（加热模块，管内螺旋加热丝）、
//       Stirrer Module（搅拌模块，顶部电机 + 绿色标记环 + 底部桨叶）；
//   * 物料流向：右侧 Feed 入口，左侧 Oil 出口，下方 Water / Emulsion 出口，
//     以及底部 Gauge glass（视镜/液位计）引线；
//   * 各接头、卡箍、支撑杆与斜向接管均按原图位置与配色示意。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：16 cm 宽，按原图比例 939 : 477
#let W = 16
#let u = W / 939
#set page(width: W * 1cm, height: 477 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板（由原图取样归纳）
#let c-ink   = rgb("#1A1A1A") // 文字、轮廓
#let c-shell = rgb("#1F2833") // 外层深色护套
#let c-metal-light = rgb("#E3E7EB") // 金属高光
#let c-metal = rgb("#9AA4AE") // 金属中灰
#let c-metal-dark = rgb("#4C5661") // 金属暗部
#let c-clamp = rgb("#AEBBCB") // 夹具蓝灰
#let c-clamp-dark = rgb("#5E6B7A")
#let c-green = rgb("#2E8B57") // 搅拌电机上的绿色标记环
#let c-black = rgb("#22262A")

// 文字样式
#let box-text(body) = text(size: 11.5pt, fill: c-ink, body)
#let label-text(body) = text(size: 13.5pt, fill: c-ink, body)
#let small-text(body) = text(size: 12.5pt, fill: c-ink, body)

// 圆角标签框 + 居中多行文字
#let module-box(x0, y0, x1, y1, body) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 8 * u,
    fill: rgb("#F7F9FB"), stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), body, anchor: "center")
}

// 金属圆柱管段：用上亮下暗的若干水平条带模拟金属反光
#let metal-bar(x0, x1, y0, y1) = {
  let h = y1 - y0
  draw.rect(P(x0, y0), P(x1, y1), fill: c-metal, stroke: stroke(paint: c-metal-dark, thickness: 0.6pt))
  draw.rect(P(x0 + 3, y0 + 3), P(x1 - 3, y0 + h * 0.28), fill: c-metal-light, stroke: none)
  draw.rect(P(x0 + 3, y0 + h * 0.30), P(x1 - 3, y0 + h * 0.40), fill: rgb("#BFC7CF"), stroke: none)
  draw.rect(P(x0 + 3, y0 + h * 0.72), P(x1 - 3, y1 - 3), fill: c-metal-dark, stroke: none)
}

#canvas({
  // 白色背景，固定画布边界
  draw.rect(P(0, 0), P(939, 477), fill: white, stroke: none)

  // =================================================================
  // 1. 反应器主体
  // =================================================================
  // 外层深色护套（胶囊形）
  draw.rect(P(140, 178), P(782, 266), radius: 26 * u, fill: c-shell, stroke: none)

  // 玻璃/金属管主体（左右两段，中间为加热区透明管）
  metal-bar(152, 338, 188, 256)
  metal-bar(382, 772, 188, 256)
  // 中间透明加热管段
  draw.rect(P(330, 190), P(392, 254), fill: rgb("#C9D3DC"), stroke: stroke(paint: c-metal-dark, thickness: 0.6pt))
  draw.rect(P(334, 194), P(388, 206), fill: rgb("#EEF2F5"), stroke: none)

  // 左端盖与密封圈
  draw.rect(P(140, 184), P(160, 260), radius: 6 * u, fill: c-metal-dark, stroke: none)
  draw.rect(P(148, 192), P(156, 252), fill: c-metal, stroke: none)
  // 右端盖
  draw.rect(P(764, 184), P(782, 260), radius: 6 * u, fill: c-metal-dark, stroke: none)
  draw.rect(P(768, 192), P(776, 252), fill: c-metal, stroke: none)

  // 管体高光细条
  draw.rect(P(162, 196), P(330, 202), fill: rgb("#F4F6F8"), stroke: none)
  draw.rect(P(392, 196), P(762, 202), fill: rgb("#F4F6F8"), stroke: none)

  // =================================================================
  // 2. 夹具（三个模块的蓝灰色卡箍）
  // =================================================================
  // 左侧卡箍（Phase Drain Module）
  draw.rect(P(254, 138), P(294, 214), radius: 4 * u, fill: c-clamp, stroke: stroke(paint: c-clamp-dark, thickness: 0.7pt))
  draw.rect(P(248, 214), P(304, 272), radius: 5 * u, fill: c-clamp, stroke: stroke(paint: c-clamp-dark, thickness: 0.7pt))
  draw.rect(P(264, 146), P(284, 150), fill: c-metal-dark, stroke: none)
  // 加热模块卡箍（左、右两组）
  for x0 in (334, 512) {
    draw.rect(P(x0, 120), P(x0 + 26, 200), radius: 4 * u, fill: c-clamp, stroke: stroke(paint: c-clamp-dark, thickness: 0.7pt))
    draw.rect(P(x0 - 4, 232), P(x0 + 44, 286), radius: 5 * u, fill: c-clamp, stroke: stroke(paint: c-clamp-dark, thickness: 0.7pt))
    draw.rect(P(x0 + 6, 240), P(x0 + 34, 244), fill: c-metal-dark, stroke: none)
  }
  // 加热模块上方的横向连接块
  draw.rect(P(360, 126), P(540, 168), radius: 3 * u, fill: c-clamp, stroke: stroke(paint: c-clamp-dark, thickness: 0.7pt))
  draw.rect(P(392, 150), P(520, 160), fill: rgb("#7F8C9B"), stroke: none)
  // 加热模块左侧的绿色指示块（原图此处的绿色小方块）
  draw.rect(P(386, 148), P(400, 162), fill: c-green, stroke: none)
  draw.rect(P(462, 148), P(476, 162), fill: c-green, stroke: none)

  // =================================================================
  // 3. 加热螺旋丝（管内中段）
  // =================================================================
  {
    let x0 = 386
    let x1 = 490
    let y0 = 198
    let y1 = 238
    // 螺旋加热丝：以一串重叠圆环表示弹簧状线圈
    for i in range(0, 11) {
      draw.circle(P(392 + i * 9, (y0 + y1) / 2), radius: 9.5 * u,
        fill: none, stroke: stroke(paint: c-metal-light, thickness: 1.2pt))
    }
    // 加热丝上下汇流条
    draw.rect(P(x0, y0 - 5), P(x1, y0 - 1), fill: c-metal-light, stroke: none)
    draw.rect(P(x0, y1 + 1), P(x1, y1 + 5), fill: c-metal-light, stroke: none)
  }

  // =================================================================
  // 4. 搅拌模块（右侧）
  // =================================================================
  // 顶部黑色电机
  draw.rect(P(652, 68), P(696, 126), radius: 4 * u, fill: c-black, stroke: none)
  draw.rect(P(656, 72), P(692, 82), fill: rgb("#3C4146"), stroke: none)
  // 绿色标记环
  draw.rect(P(654, 126), P(694, 152), fill: c-green, stroke: none)
  draw.rect(P(658, 132), P(690, 138), fill: rgb("#55B07C"), stroke: none)
  // 银色联轴器
  draw.rect(P(660, 152), P(688, 174), fill: c-metal, stroke: stroke(paint: c-metal-dark, thickness: 0.6pt))
  draw.rect(P(664, 156), P(684, 162), fill: c-metal-light, stroke: none)
  // 搅拌轴
  draw.rect(P(668, 174), P(678, 244), fill: c-metal, stroke: none)
  // 桨叶（轴向流涡轮，位于管中心）
  draw.line(P(640, 232), P(704, 236), stroke: stroke(paint: c-metal-light, thickness: 2.4pt))
  draw.line(P(650, 228), P(694, 230), stroke: stroke(paint: c-metal-dark, thickness: 1.6pt))

  // =================================================================
  // 5. 接管与接头（示意）
  // =================================================================
  // 左上方竖直细管
  draw.rect(P(194, 66), P(202, 190), fill: c-metal, stroke: stroke(paint: c-metal-dark, thickness: 0.6pt))
  // 左下方排液管与弯头
  draw.rect(P(194, 258), P(202, 316), fill: c-metal, stroke: stroke(paint: c-metal-dark, thickness: 0.6pt))
  draw.line(P(198, 316), P(160, 332), stroke: stroke(paint: c-metal-dark, thickness: 5pt))
  draw.circle(P(154, 334), radius: 7 * u, fill: c-metal, stroke: stroke(paint: c-metal-dark, thickness: 0.7pt))
  // 左侧斜向接头
  draw.line(P(140, 250), P(116, 280), stroke: stroke(paint: c-metal, thickness: 9pt))
  draw.line(P(140, 250), P(116, 280), stroke: stroke(paint: c-metal-dark, thickness: 1pt))
  // 加热区下方视镜/取样口
  draw.rect(P(426, 256), P(438, 302), fill: c-metal, stroke: stroke(paint: c-metal-dark, thickness: 0.6pt))
  draw.circle(P(432, 304), radius: 8 * u, fill: c-metal-light, stroke: stroke(paint: c-metal-dark, thickness: 0.7pt))
  // 右下方支撑杆与接口
  draw.rect(P(604, 262), P(612, 330), fill: c-metal, stroke: stroke(paint: c-metal-dark, thickness: 0.6pt))
  draw.rect(P(668, 258), P(678, 320), fill: c-metal, stroke: stroke(paint: c-metal-dark, thickness: 0.6pt))
  draw.rect(P(700, 260), P(710, 322), fill: c-metal, stroke: stroke(paint: c-metal-dark, thickness: 0.6pt))
  // 右上方斜向接管
  draw.line(P(742, 168), P(766, 130), stroke: stroke(paint: c-metal, thickness: 9pt))
  draw.line(P(742, 168), P(766, 130), stroke: stroke(paint: c-metal-dark, thickness: 1pt))
  // 顶部小接头（加热模块上方）
  for x0 in (352, 528, 598) {
    draw.rect(P(x0, 66), P(x0 + 8, 126), fill: c-metal, stroke: stroke(paint: c-metal-dark, thickness: 0.5pt))
  }
  draw.rect(P(444, 150), P(458, 190), fill: c-metal, stroke: stroke(paint: c-metal-dark, thickness: 0.6pt))
  draw.rect(P(444, 146), P(458, 156), fill: c-metal-light, stroke: stroke(paint: c-metal-dark, thickness: 0.5pt))

  // =================================================================
  // 6. 进出口管路与箭头
  // =================================================================
  // 左侧 Oil 出口（管 + 向左箭头）
  draw.line(P(62, 202), P(150, 202), stroke: stroke(paint: c-metal-light, thickness: 2.2pt))
  draw.line(P(62, 202), P(150, 202), stroke: stroke(paint: c-metal-dark, thickness: 0.7pt))
  draw.line(P(78, 198), P(64, 202), P(78, 206), stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.content(P(25, 202), label-text[Oil], anchor: "west")
  // 右侧 Feed 入口（管 + 向左箭头）
  draw.line(P(772, 202), P(840, 202), stroke: stroke(paint: c-metal-light, thickness: 2.2pt))
  draw.line(P(772, 202), P(840, 202), stroke: stroke(paint: c-metal-dark, thickness: 0.7pt))
  draw.line(P(828, 202), P(842, 198), P(842, 206), close: true, fill: c-ink, stroke: none)
  draw.content(P(848, 202), label-text[Feed], anchor: "west")

  // 下方 Water 出口（向下箭头）
  draw.line(P(250, 330), P(250, 402), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.line(P(243, 392), P(250, 404), P(257, 392), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.content(P(264, 358), label-text[Water], anchor: "west")
  // 下方 Emulsion 出口（向下箭头）
  draw.line(P(204, 370), P(204, 438), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.line(P(197, 428), P(204, 440), P(211, 428), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.content(P(160, 426), label-text[Emulsion], anchor: "east")

  // Gauge glass 引线（自文字上方向左上指）
  draw.line(P(378, 368), P(338, 322), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.line(P(338, 322), P(344, 334), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.line(P(338, 322), P(350, 326), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.content(P(380, 372), label-text[Gauge glass], anchor: "west")

  // =================================================================
  // 7. 顶部三个模块标签（圆角框）
  // =================================================================
  module-box(111, 13, 276, 77, text(size: 11.5pt, fill: c-ink)[
    Phase Drain \
    Module
  ])
  module-box(381, 13, 558, 77, text(size: 11.5pt, fill: c-ink)[
    Heating \
    Module
  ])
  module-box(708, 13, 882, 77, text(size: 11.5pt, fill: c-ink)[
    Stirrer \
    Module
  ])
})
