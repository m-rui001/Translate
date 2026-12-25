// =====================================================================
// 图 16.3 —— 电动出行的效益与障碍（CeTZ 手工重绘）
// 原图：figures/fig16.3.png（984×813 px）
// 左侧两个大箭头（上箭头表示效益，下箭头表示障碍），右侧为对应条目。
// 坐标直接沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 984
#let H = 813
#let u = 13.92 / W
#set page(width: 13.92cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.5pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 单行文字（左对齐）
#let txt(x, y, body, size: 9.5pt, weight: "regular") = draw.content(P(x, y), text(size: size, weight: weight, body), anchor: "north-west")

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 上箭头：尖顶 (195,5)，两翼 (4,195)/(387,195)，箭杆宽 99–292
  draw.line(
    P(195, 5), P(4, 195), P(99, 195), P(99, 393),
    P(292, 393), P(292, 195), P(387, 195), close: true,
    stroke: 1.4pt + black, fill: white,
  )
  // 下箭头：箭杆宽 213–407，两翼 (117,620)/(503,620)，尖底 (310,812)
  draw.line(
    P(213, 423), P(407, 423), P(407, 620), P(503, 620),
    P(310, 812), P(117, 620), P(213, 620), close: true,
    stroke: 1.4pt + black, fill: white,
  )

  // 电动出行的效益
  txt(430, 20, [电动出行的优势], size: 12pt)

  // 逐条排列效益条目（原图换行位置一致）
  txt(430, 59, [• 摆脱石油进口依赖])
  txt(430, 90, [• 节约资源])
  txt(430, 121, [• 环境友好，])
  txt(447, 151, [减少排放])
  txt(430, 182, [• 油井到车轮（WTW）])
  txt(447, 212, [全过程效率高])
  txt(430, 243, [• 更高效的能源利用])

  // 电动出行的障碍
  txt(530, 428, [电动出行的障碍], size: 12pt)
  txt(528, 475, [• 储能成本高昂])
  txt(528, 507, [• 购置成本高])
  txt(528, 539, [• 事故应对存在])
  txt(545, 570, [安全隐患])
  txt(528, 602, [• 续航里程有限], weight: "bold")
  txt(528, 634, [• 充电时间长], weight: "bold")
  txt(528, 666, [• 充电基础设施], weight: "bold")
  txt(545, 697, [不完善], weight: "bold")
})
