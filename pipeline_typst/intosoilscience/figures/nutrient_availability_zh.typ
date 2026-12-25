// =====================================================================
// 图：土壤 pH 对植物养分有效性的影响（黑色条带越宽表示有效性越高）
// 原图：figures/nutrient_availability_zh.png（1980×1219 px）
// 坐标按原图像素量取；pH 4.0→x=39，pH 10.0→x=1932，线性映射。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let PW = 1980
#let PH = 1219
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.2pt, weight: 300, lang: "zh", region: "cn")

// pH → 像素 x
#let xof(pH) = 39 + (pH - 4.0) * (1931 - 39) / 6.0

// 各养分条带的几何（均为原图实测）：
// (ytop, ybot, 形状参数, 标签, 标签中心 x)
// 形状参数：类型 "hex" 正常尖头六边形；
//   "left-full" 左端在 x=40 处被画幅切平；
//   "left-cut" 左端被切平但残留高度；"right-full" 右端齐边界。
#let bands = (
  (94, 166, ("hex", 277, 427, 1556, 1723), "氮 (N)", 692),
  (185, 257, ("hex", 463, 595, 855, 910), "磷 (P)", 700),
  (277, 349, ("hex", 465, 597, 1180, 1253), "钾 (K)", 700),
  (369, 441, ("hex", 465, 597, 1522, 1637), "硫 (S)", 700),
  (461, 533, ("hex", 463, 595, 1534, 1667), "钙 (Ca)", 715),
  (552, 624, ("hex", 463, 595, 1534, 1667), "镁 (Mg)", 715),
  (644, 716, ("left-full", 40, 519, 539), "钼 (Mo)", 280),
  (736, 808, ("left-cut", 40, 113, 844, 882, 14), "锰 (Mn)", 693),
  (828, 900, ("hex", 120, 269, 1029, 1110), "硼 (B)", 692),
  (919, 991, ("hex", 120, 269, 1013, 1068), "铜和锌 (Cu、Zn)", 692),
  (1011, 1083, ("right-full", 752, 902, 1932), "铁 (Fe)", 1450),
)

#let ink = black
#let gray = rgb(85, 85, 85)

#context canvas({
  // 白色满幅底板，固定画布范围
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // pH 7 中性虚线（从顶到底）
  draw.line(
    P(xof(7.0), 65), P(xof(7.0), 1110),
    stroke: (paint: gray, thickness: 0.8pt, dash: (1.4pt, 1.0pt)),
  )

  // 每条养分的细水平参考线（贯穿全宽）
  for b in bands {
    let (y0, y1, shape, lab, lx) = b
    let yc = (y0 + y1) / 2
    draw.line(P(0, yc), P(PW, yc), stroke: 0.7pt + ink)
  }

  // 养分有效性条带（黑色实心多边形）
  for b in bands {
    let (y0, y1, shape, lab, lx) = b
    let yc = (y0 + y1) / 2
    let pts = if shape.at(0) == "hex" {
      let (_, tl, fl, fr, tr) = shape
      ((tl, yc), (fl, y0), (fr, y0), (tr, yc), (fr, y1), (fl, y1))
    } else if shape.at(0) == "left-full" {
      let (_, fl, fr, tr) = shape
      ((fl, y0), (fr, y0), (tr, yc), (fr, y1), (fl, y1))
    } else if shape.at(0) == "left-cut" {
      let (_, xl, fl, fr, tr, hh) = shape
      ((xl, yc - hh), (fl, y0), (fr, y0), (tr, yc), (fr, y1), (fl, y1), (xl, yc + hh))
    } else {
      let (_, tl, fl, fr) = shape
      ((tl, yc), (fl, y0), (fr, y0), (fr, y1), (fl, y1))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: ink, stroke: none)
  }

  // 条带内的白色养分名称
  for b in bands {
    let (y0, y1, shape, lab, lx) = b
    let yc = (y0 + y1) / 2
    draw.content(P(lx, yc - 2), text(size: 6.2pt, fill: white)[#lab], anchor: "center")
  }

  // 顶部 酸性 / 碱性
  draw.content(P(481, 38), text(size: 9pt, fill: ink)[酸性], anchor: "center")
  draw.content(P(1490, 38), text(size: 9pt, fill: ink)[碱性], anchor: "center")

  // 底部 pH 轴
  draw.line(P(39, 1110), P(1932, 1110), stroke: 0.9pt + ink)
  for k in range(0, 13) {
    let x = 39 + k * (1931 - 39) / 12
    draw.line(P(x, 1110), P(x, 1127), stroke: 0.8pt + ink)
    let lab = ("4.0", "4.5", "5.0", "5.5", "6.0", "6.5", "7.0", "7.5", "8.0", "8.5", "9.0", "9.5", "10.0").at(k)
    draw.content(P(x, 1143), text(size: 5.8pt, fill: ink)[#lab], anchor: "center")
  }
  draw.content(P(985, 1170), text(size: 6.4pt, fill: ink)[土壤 pH], anchor: "center")
})
