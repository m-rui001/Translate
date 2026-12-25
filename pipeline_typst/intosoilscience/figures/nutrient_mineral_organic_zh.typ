// =====================================================================
// 图：土壤 pH 对矿质土（左）与有机土（右）养分有效性的影响
// 原图：figures/nutrient_mineral_organic_zh.png（1979×1016 px）
// 蓝色（#4a90c2）条带越宽表示有效性越高；几何按原图像素逐行量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let PW = 1979
#let PH = 1016
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 5.6pt, weight: 300, lang: "zh", region: "cn")

#let blue = rgb(74, 144, 194)
#let labgray = rgb(92, 92, 92)
#let ink = rgb(43, 43, 43)

// 每行：y 顶端、行高 50；左/右面板条带形状；养分标签
// 形状："hex" 尖头六边形 (tipL, fullL, fullR, tipR)
//       "left-cut" 左端被面板边界切平 (xcut, fullL, fullR, tipR, 半高)
//       "left-full" 左端满高贴边 (xcut, fullL, fullR, tipR)
//       "right-full" 右端满高贴边 (tipL, fullL, xcut)
#let rows = (
  (97,  ("hex", 357, 461, 914, 960),        ("hex", 1072, 1197, 1667, 1791), "氮 (N)"),
  (164, ("hex", 455, 561, 717, 823),        ("hex", 1120, 1245, 1758, 1882), "磷 (P)"),
  (230, ("hex", 415, 522, 853, 959),        ("hex", 1073, 1197, 1712, 1837), "钾 (K)"),
  (297, ("hex", 415, 522, 913, 948),        ("hex", 1076, 1198, 1759, 1883), "硫 (S)"),
  (363, ("hex", 416, 520, 912, 948),        ("hex", 1120, 1245, 1711, 1836), "钙 (Ca)"),
  (430, ("hex", 415, 519, 875, 948),        ("hex", 1118, 1243, 1713, 1838), "镁 (Mg)"),
  (496, ("left-cut", 174, 238, 467, 571, 21), ("left-cut", 1014, 1045, 1525, 1650, 21), "铁 (Fe)"),
  (562, ("left-cut", 174, 270, 660, 766, 4),        ("left-cut", 1014, 1054, 1713, 1838, 17), "锰 (Mn)"),
  (629, ("hex", 261, 367, 756, 862),        ("left-cut", 1014, 1129, 1758, 1883, 5), "硼 (B)"),
  (695, ("hex", 261, 367, 756, 862),        ("left-cut", 1014, 1128, 1712, 1837, 5), "锌 (Zn)"),
  (762, ("hex", 260, 367, 718, 824),        ("hex", 1076, 1197, 1712, 1837), "铜 (Cu)"),
  (828, ("hex", 552, 658, 948, 948),        ("right-full", 1399, 1523, 1942), "钼 (Mo)"),
)

#let yc-of(y0) = y0 + 25

// 由形状生成多边形顶点
#let shape-pts(shape, y0) = {
  let y1 = y0 + 50
  let yc = y0 + 25
  if shape.at(0) == "hex" {
    let (_, tl, fl, fr, tr) = shape
    ((tl, yc), (fl, y0), (fr, y0), (tr, yc), (fr, y1), (fl, y1))
  } else if shape.at(0) == "left-cut" {
    let (_, xl, fl, fr, tr, hh) = shape
    ((xl, yc - hh), (fl, y0), (fr, y0), (tr, yc), (fr, y1), (fl, y1), (xl, yc + hh))
  } else if shape.at(0) == "left-full" {
    let (_, xl, fl, fr, tr) = shape
    ((xl, y0), (fr, y0), (tr, yc), (fr, y1), (xl, y1))
  } else {
    let (_, tl, fl, xr) = shape
    ((tl, yc), (fl, y0), (xr, y0), (xr, y1), (fl, y1))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 背景水平细线（左面板 pH 4.0–8.0 在 174..947，右面板 1013..1941）
  for r in rows {
    let yc = yc-of(r.at(0))
    draw.line(P(174, yc), P(947, yc), stroke: 0.6pt + blue)
    draw.line(P(1013, yc), P(1941, yc), stroke: 0.6pt + blue)
  }

  // 两面板的 12 条养分有效性条带
  for r in rows {
    let (y0, ls, rs, lab) = r
    draw.line(..shape-pts(ls, y0).map(p => P(p.at(0), p.at(1))), close: true, fill: blue, stroke: none)
    draw.line(..shape-pts(rs, y0).map(p => P(p.at(0), p.at(1))), close: true, fill: blue, stroke: none)
  }

  // 左侧养分标签（灰色）
  for r in rows {
    let (y0, ls, rs, lab) = r
    draw.content(P(186, y0 + 25), text(size: 5.6pt, fill: labgray)[#lab], anchor: "west")
    draw.content(P(1027, y0 + 25), text(size: 5.6pt, fill: labgray)[#lab], anchor: "west")
  }

  // 顶部面板标题
  draw.content(P(483, 32), text(size: 6.4pt, fill: ink, weight: 400)[矿质土壤], anchor: "center")
  draw.content(P(1478, 32), text(size: 6.4pt, fill: ink, weight: 400)[有机土壤], anchor: "center")

  // 底部坐标轴
  draw.line(P(19, 914), P(947, 914), stroke: 0.8pt + ink)
  draw.line(P(1013, 914), P(1941, 914), stroke: 0.8pt + ink)
  for k in range(0, 9) {
    let xl = 174 + k * 193.25 / 2
    let xr = 1013 + k * 232 / 2
    draw.line(P(xl, 914), P(xl, 929), stroke: 0.7pt + ink)
    draw.line(P(xr, 914), P(xr, 929), stroke: 0.7pt + ink)
    let lab = ("4.0", "4.5", "5.0", "5.5", "6.0", "6.5", "7.0", "7.5", "8.0").at(k)
    draw.content(P(xl, 942), text(size: 5.2pt, fill: ink)[#lab], anchor: "center")
    draw.content(P(xr, 942), text(size: 5.2pt, fill: ink)[#lab], anchor: "center")
  }
  draw.content(P(483, 980), text(size: 5.4pt, fill: ink)[土壤 pH], anchor: "center")
  draw.content(P(1478, 980), text(size: 5.4pt, fill: ink)[土壤 pH], anchor: "center")
})
