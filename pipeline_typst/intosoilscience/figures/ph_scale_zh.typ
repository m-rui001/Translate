// =====================================================================
// 图：pH 标度与常见示例（原图 USGS，中文重绘）
// 原图：figures/ph_scale_zh.png（815×1430 px）
// 画布按原图像素坐标（左上原点，y 向下）绘制：P(x,y) 换算为 CeTZ 坐标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11.5            // 成品宽度 cm
#let PW = 815            // 原图宽 px
#let PH = 1430           // 原图高 px
#let u = W / PW          // 1 px 对应的 cm
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 11pt, lang: "zh", region: "cn")

// 每种 pH 颜色（由原图逐点取样）
#let stops = (
  (0.0, rgb(58, 79, 160)),
  (1 / 14, rgb(65, 101, 171)),
  (2 / 14, rgb(72, 124, 182)),
  (3 / 14, rgb(87, 148, 190)),
  (4 / 14, rgb(124, 174, 181)),
  (5 / 14, rgb(161, 201, 173)),
  (6 / 14, rgb(193, 219, 172)),
  (7 / 14, rgb(216, 224, 183)),
  (8 / 14, rgb(238, 229, 193)),
  (9 / 14, rgb(245, 216, 174)),
  (10 / 14, rgb(244, 194, 136)),
  (11 / 14, rgb(242, 169, 96)),
  (12 / 14, rgb(236, 143, 71)),
  (13 / 14, rgb(230, 116, 48)),
  (1.0, rgb(224, 90, 26)),
)

// pH 到原图像素 y 坐标
#let ytop = 117.5
#let ybot = 1341.5
#let yof(pH) = ybot - (ybot - ytop) * pH / 14
#let x0 = 117
#let x1 = 306
#let ink = rgb(58, 58, 58)

// 右侧示例：pH 刻度位置（按原图实测为整数 pH 刻度）与文字
#let examples = (
  (14, "管道疏通剂（pH=14）"),
  (13, "漂白剂、烤箱清洁剂、碱液（pH≈13.5）"),
  (11, "氨水（pH=10.5–11.5）"),
  (9, "小苏打（pH=9.5）"),
  (8, "海水（pH=8）"),
  (7, "血液（pH=7.4）"),
  (6, "牛奶、尿液、唾液（pH=6.3–6.6）"),
  (5, "黑咖啡（pH=5）"),
  (3, "葡萄柚汁、汽水、番茄汁（pH≈2.5–3.5）"),
  (2, "柠檬汁、醋（pH=2）"),
  (0, "蓄电池酸液、盐酸（pH=0）"),
)

#context canvas({
  // 白色底板
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 渐变色条（顶部碱蓝、底部酸橙）
  draw.rect(
    P(x0, ytop), P(x1, ybot),
    fill: gradient.linear(..stops.map(p => (p.at(1), p.at(0) * 100%)), angle: 90deg),
    stroke: none,
  )

  // 左侧 pH 刻度数字、短刻度线
  for pH in range(0, 15) {
    let y = yof(pH)
    draw.line(P(104, y), P(x0, y), stroke: 0.8pt + ink)
    draw.content(P(99, y), text(size: 10.5pt, fill: ink)[#pH], anchor: "east")
  }

  // 旋转的 “pH” 轴标
  draw.content(P(38, 707), rotate(-90deg, reflow: true, text(size: 10.5pt, fill: ink)[酸碱度]), anchor: "center")

  // 碱性 / 酸性标示
  draw.content(P(216, 37), text(size: 10pt, fill: ink)[碱性], anchor: "center")
  draw.content(P(212, 1390), text(size: 10pt, fill: ink)[酸性], anchor: "center")

  // 标题
  draw.content(P(460, 38), text(size: 10pt, fill: ink)[pH 标度与常见示例], anchor: "center")

  // 右侧示例刻度线与文字
  for (pH, lab) in examples {
    let y = yof(pH)
    draw.line(P(310, y), P(365, y), stroke: 0.8pt + ink)
    draw.content(P(383, y), text(size: 8.8pt, fill: ink)[#lab], anchor: "west")
  }
})
