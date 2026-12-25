// =====================================================================
// 图 13.4  驾驶模拟系统架构：地图生成器、核心环境、观察者
// 原图：fig_13_4.png（1087×424 px）。两个灰底圆角大框 + 右侧 Observer 框；
// 框内 3 个场景缩略图用矢量示意（道路/停车/路口），红色箭头为交互数据流。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1087
#let H = 424
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh")
#let red = rgb("#c0392b")
#let bg = rgb("#eceff2")

// 场景缩略图：带透视道路的灰底小图
#let road-thumb(x1, y1, x2, y2, kind) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: rgb("#6b7076"), stroke: 0.6pt + luma(100))
  let w = x2 - x1; let h = y2 - y1
  if kind == 0 {
    draw.line(P(x1 + w * 0.36, y1 + h), P(x1 + w * 0.07, y1 + h * 0.35), stroke: 22pt + rgb("#3d4247"))
    draw.line(P(x1 + w * 0.64, y1 + h), P(x1 + w * 0.62, y1 + h * 0.35), stroke: 22pt + rgb("#3d4247"))
    for k in range(4) {
      draw.line(P(x1 + w * 0.5, y1 + h - k * h * 0.2), P(x1 + w * 0.5, y1 + h - k * h * 0.2 - h * 0.08), stroke: 1pt + white)
    }
  } else if kind == 1 {
    // 停车场
    draw.rect(P(x1 + w * 0.12, y1 + h * 0.42), P(x2 - w * 0.1, y2 - h * 0.1), fill: rgb("#4a4e52"), stroke: none)
    for k in range(4) {
      draw.line(P(x1 + w * (0.2 + k * 0.18), y1 + h * 0.45), P(x1 + w * (0.2 + k * 0.18), y2 - h * 0.14), stroke: 0.8pt + white)
    }
  } else {
    // 十字路口
    draw.rect(P(x1 + w * 0.28, y1 + h * 0.28), P(x2 - w * 0.28, y2 - h * 0.28), fill: rgb("#4a4e52"), stroke: none)
    draw.line(P(x1 + w * 0.02, y1 + h * 0.5), P(x2 - w * 0.02, y1 + h * 0.5), stroke: 18pt + rgb("#4a4e52"))
  }
}

#canvas({
  draw.rect(P(0, 0), P(1087, 424), fill: white, stroke: none)
  // 框：地图生成器
  draw.rect(P(10, 30), P(505, 400), fill: bg, stroke: 1pt + luma(130), radius: 10pt)
  draw.content(P(258, 16), text(size: 10pt)[地图生成器], anchor: "center")
  // 核心环境
  draw.rect(P(545, 30), P(930, 400), fill: bg, stroke: 1pt + luma(130), radius: 10pt)
  draw.content(P(738, 16), text(size: 10pt)[核心环境], anchor: "center")
  // Observer
  draw.rect(P(950, 120), P(1078, 300), fill: bg, stroke: 1pt + luma(130), radius: 10pt)
  draw.content(P(1014, 208), text(size: 10pt)[观察者], anchor: "center")
  // 地图生成器内：3 张场景缩略图
  road-thumb(50, 70, 160, 190, 0)
  road-thumb(185, 70, 295, 190, 1)
  road-thumb(320, 70, 430, 190, 2)
  // 下方场景丰富模块
  draw.rect(P(60, 250), P(430, 340), fill: rgb("#d7dde4"), stroke: 1pt + luma(120), radius: 5pt)
  draw.content(P(245, 280), text(size: 9pt)[场景丰富化], anchor: "center")
  draw.content(P(245, 306), text(size: 8pt)[交通 · 天气 · 光照 · 障碍物], anchor: "center")
  // 地图输出箭头
  let arrow(x1, y1, x2, y2, col: red, sw: 1.4pt) = draw.line(P(x1, y1), P(x2, y2), stroke: sw + col, mark: (end: ">", fill: col, scale: 0.6))
  arrow(430, 250, 560, 130)
  draw.content(P(520, 172), text(size: 8pt, fill: red)[map $m_k$], anchor: "center")
  // 核心环境：车辆与状态
  draw.rect(P(575, 80), P(660, 140), fill: white, stroke: 1pt + luma(120), radius: 4pt)
  draw.content(P(617, 100), text(size: 8pt)[自车], anchor: "center")
  draw.content(P(617, 120), text(size: 8pt)[状态 $s_t$], anchor: "center")
  draw.rect(P(680, 160), P(770, 220), fill: white, stroke: 1pt + luma(120), radius: 4pt)
  draw.content(P(725, 180), text(size: 8pt)[仿真], anchor: "center")
  draw.content(P(725, 200), text(size: 8pt)[步 $f$], anchor: "center")
  draw.rect(P(800, 80), P(905, 140), fill: white, stroke: 1pt + luma(120), radius: 4pt)
  draw.content(P(852, 100), text(size: 8pt)[轨迹], anchor: "center")
  draw.content(P(852, 120), text(size: 8pt)[指标], anchor: "center")
  // 车辆小图标（俯视）
  draw.rect(P(690, 300), P(760, 340), fill: rgb("#e74c3c"), stroke: 1pt + black, radius: 4pt)
  draw.rect(P(706, 310), P(744, 330), fill: rgb("#f4b8b0"), stroke: none, radius: 2pt)
  // 箭头：核心环境内
  arrow(660, 110, 682, 170)
  arrow(770, 180, 802, 132)
  arrow(850, 146, 850, 190)
  draw.content(P(860, 178), text(size: 8pt, fill: red)[渲染], anchor: "west")
  // 核心环境 → Observer
  arrow(905, 210, 948, 210)
  arrow(1014, 302, 1014, 370)
  // 底部标签
  draw.content(P(248, 388), text(size: 9pt)[地图生成器], anchor: "center")
  draw.content(P(738, 388), text(size: 9pt)[驾驶仿真系统], anchor: "center")
  draw.content(P(620, 395), text(size: 8pt)[（道路 · 停车场 · 交叉口）], anchor: "center")
})
