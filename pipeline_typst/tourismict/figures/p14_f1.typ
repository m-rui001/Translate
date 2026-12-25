// =====================================================================
// p14_f1 —— 研究模型（S-O-R：情感共鸣 → 认知共鸣 → 态度 → 反应）
// 原图：pipeline_typst/tourismict/figures/p14_f1.png（984×574 px）
// 图内保留原截图顶部说明句；全部椭圆、虚线/点线分组框、带箭头连线
// 与假设标注 H1(+)–H8b 均按原图位置手绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 984×574，宽 15 cm
#let u = 15 / 984
#set page(width: 15cm, height: 574 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

#let st = 1.0pt + black
#let arr = (end: "stealth", fill: black, scale: 0.55)

// 椭圆节点：中心 (cx, cy)，半轴 (rx, ry)，内容为若干行文字
#let oval(cx, cy, rx, ry, lines, fs: 5.8pt) = {
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), stroke: st, fill: white)
  let body = lines.join([#linebreak()])
  draw.content(P(cx, cy), anchor: "center", text(size: fs, fill: black, body))
}

// 简单直线箭头
#let arrow(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: st, mark: arr)

// 虚线/点线圆角分组框
#let box(x1, y1, x2, y2, fill: none, radius: 0.18, dash: "dashed") = draw.rect(
  P(x1, y1), P(x2, y2), radius: radius, fill: fill,
  stroke: (paint: black, thickness: 0.9pt, dash: dash),
)

#context canvas({
  draw.rect(P(0, 0), P(984, 574), fill: white, stroke: none)

  // 顶部说明句（原图截图自带；“1”为蓝色链接样式）
  draw.content(P(30, 57), anchor: "west", text(size: 10.5pt, fill: black)[
    基于上述分析，图 #text(fill: rgb("#2b6cb0"))[1] 展示了本研究的假设模型。
  ])

  // ---------------- 分组框 ----------------
  // 情感共鸣（左侧虚线框）
  box(57, 257, 357, 410)
  draw.content(P(207, 282), anchor: "center", text(size: 7.2pt, weight: "bold", font: "Arial", fill: black, "情感共鸣"))
  // 认知共鸣（中部虚线框）
  box(365, 170, 543, 477)
  draw.content(P(454, 195), anchor: "center", text(size: 7.2pt, weight: "bold", font: "Arial", fill: black, "认知共鸣"))
  // 控制变量（右上方点线框）
  box(575, 142, 692, 272, dash: "dotted")
  draw.content(P(633, 152), anchor: "center", text(size: 6.2pt, style: "italic", fill: black, "控制变量"))
  draw.rect(P(585, 160), P(684, 218), stroke: st, fill: white)
  draw.content(P(634, 189), anchor: "center", text(size: 5.8pt, fill: black)[
    观看短视频#linebreak()的频率
  ])
  draw.rect(P(585, 222), P(684, 241), stroke: st, fill: white)
  draw.content(P(634, 231), anchor: "center", text(size: 5.8pt, fill: black, "性别"))
  draw.rect(P(585, 245), P(684, 264), stroke: st, fill: white)
  draw.content(P(634, 254), anchor: "center", text(size: 5.8pt, fill: black, "年龄"))

  // ---------------- 椭圆节点 ----------------
  oval(128, 338, 72, 31, ([自我指涉],))
  oval(288, 338, 68, 31, ([临场感],))
  oval(459, 250, 65, 32, ([感知审美],))
  oval(460, 339, 64, 29, ([视频可信度],))
  oval(458, 422, 66, 32, ([感知娱乐性],))
  oval(636, 340, 72, 37, ([对短视频旅游], [视频的态度]))
  oval(788, 220, 58, 26, ([目的地形象],))
  oval(902, 345, 70, 33, ([新冠疫情期间], [旅行的感知风险]))
  oval(788, 477, 55, 27, ([旅游意愿],))

  // ---------------- 假设箭头与标签 ----------------
  // H1：自我参照 → 临场感
  arrow(194, 338, 225, 338)
  draw.content(P(190, 322), anchor: "center", text(size: 5.4pt, fill: black, "H1(+)"))

  // H2a / H2b / H2c：临场感 → 三个认知共鸣变量
  arrow(349, 326, 397, 266)
  draw.content(P(378, 292), anchor: "center", text(size: 5.4pt, fill: black, "H2a(+)"))
  arrow(350, 338, 396, 338)
  draw.content(P(379, 367), anchor: "center", text(size: 5.4pt, fill: black, "H2b(+)"))
  arrow(349, 350, 397, 408)
  draw.content(P(380, 444), anchor: "center", text(size: 5.4pt, fill: black, "H2c(+)"))

  // H3 / H4 / H5：认知共鸣变量 → 态度
  arrow(521, 250, 586, 316)
  draw.content(P(528, 288), anchor: "center", text(size: 5.4pt, fill: black, "H3(+)"))
  arrow(522, 338, 565, 338)
  draw.content(P(514, 367), anchor: "center", text(size: 5.4pt, fill: black, "H4(+)"))
  arrow(521, 430, 586, 368)
  draw.content(P(512, 448), anchor: "center", text(size: 5.4pt, fill: black, "H5(+)"))

  // 控制变量 → 态度
  arrow(636, 272, 636, 303)

  // H6a / H6b：态度 → 目的地形象 / 旅游意向
  arrow(664, 319, 735, 252)
  draw.content(P(678, 308), anchor: "center", text(size: 5.4pt, fill: black, "H6a(+)"))
  arrow(664, 381, 730, 458)
  draw.content(P(672, 408), anchor: "center", text(size: 5.4pt, fill: black, "H6b(+)"))

  // H7：目的地形象 → 旅游意向
  arrow(788, 246, 788, 450)
  draw.content(P(756, 330), anchor: "center", text(size: 5.4pt, fill: black, "H7(+)"))

  // H8a / H8b：感知风险 → 目的地形象 / 旅游意向
  arrow(841, 321, 792, 321)
  draw.content(P(812, 308), anchor: "center", text(size: 5.4pt, fill: black, "H8a"))
  arrow(848, 379, 740, 466)
  draw.content(P(822, 398), anchor: "center", text(size: 5.4pt, fill: black, "H8b"))

  // 底部两大阶段标注
  draw.content(P(372, 548), anchor: "center", text(size: 7.2pt, weight: "bold", font: "Arial", fill: black, "有机体"))
  draw.content(P(786, 548), anchor: "center", text(size: 7.2pt, weight: "bold", font: "Arial", fill: black, "反应"))
})
