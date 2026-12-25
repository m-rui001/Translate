// ============================================================
// 图 7.3 —— 用户体验的“设计师视角”与“用户视角”对照模型：
// (a) Designer Perspective：Product Features → Intended Product Character → Consequences；
// (b) User Perspective：Product Features → Apparent Product Character（含 Situation）→ Consequences
// 原图：figures/fig_7_3.png（1376×929 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1376
#let H = 929
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#2a2a2a")
#let gray = rgb("#888888")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 9.5pt)

// 圆角矩形框
#let rbox(x0, y0, x1, y1, r: 10, fill: none, stroke: ink, sw: 2.2pt, dash: none) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: r * u, fill: fill,
    stroke: (paint: stroke, thickness: sw, dash: dash))
}
// 居中小字
#let cx(x, y, body, size: 9.5pt, weight: "regular") = {
  draw.content(P(x, y), anchor: "center", text(size: size, weight: weight, fill: ink)[#body])
}
// 左侧产品特征列（4 个条目）
#let feature-col(x0, x1, dashed: false) = {
  let items = ("内容", "呈现", "功能", "交互")
  let ys = (142, 204, 266, 328)
  for (i, s) in items.enumerate() {
    let y = if dashed { ys.at(i) + 466 } else { ys.at(i) }
    rbox(x0, y, x1, y + 50, r: 10, stroke: if dashed { gray } else { rgb("#555555") }, sw: 1.5pt, dash: if dashed { "dashed" } else { none })
    cx((x0 + x1) / 2, y + 25, s)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============================================================
  // (a) Designer Perspective
  // ============================================================
  draw.content(P(18, 30), anchor: "west", text(size: 11.5pt, style: "italic")[a) 设计者视角])

  // 左：Product Features
  rbox(10, 62, 330, 414, r: 12, stroke: ink, sw: 1.9pt)
  cx(170, 96, [产品特征], size: 10.2pt, weight: "bold")
  feature-col(32, 306)

  // 中：Intended Product Character
  rbox(337, 62, 1035, 414, r: 12, stroke: ink, sw: 1.9pt)
  cx(686, 96, [预期产品特性], size: 10.2pt, weight: "bold")
  rbox(365, 140, 1005, 218, r: 12, stroke: rgb("#555555"), sw: 1.5pt)
  cx(685, 166, [务实属性])
  cx(685, 196, [操纵])
  rbox(365, 230, 1005, 396, r: 12, stroke: rgb("#555555"), sw: 1.5pt)
  cx(685, 258, [享乐属性])
  cx(685, 296, [刺激])
  cx(685, 332, [认同])
  cx(685, 368, [唤起])

  // 右：Consequences（虚线）
  rbox(1043, 62, 1366, 414, r: 12, stroke: gray, sw: 1.4pt, dash: "dashed")
  cx(1205, 96, [后果], size: 10.2pt, weight: "bold")
  rbox(1066, 142, 1344, 190, r: 10, stroke: gray, sw: 1.4pt, dash: "dashed")
  cx(1205, 166, [吸引])
  rbox(1066, 270, 1344, 318, r: 10, stroke: gray, sw: 1.4pt, dash: "dashed")
  cx(1205, 294, [愉悦])
  rbox(1066, 330, 1344, 378, r: 10, stroke: gray, sw: 1.4pt, dash: "dashed")
  cx(1205, 354, [满意])

  // 黑色指示三角（左→中、中→右）
  draw.line(P(328, 196), P(342, 238), P(328, 280), fill: ink, stroke: none, close: true)
  draw.line(P(1033, 196), P(1047, 238), P(1033, 280), fill: ink, stroke: none, close: true)

  // ============================================================
  // (b) User Perspective
  // ============================================================
  draw.content(P(18, 496), anchor: "west", text(size: 11.5pt, style: "italic")[b) 用户视角])

  // 背后：Situation（上下两端露出的圆角框）
  rbox(886, 470, 1202, 916, r: 14, fill: white, stroke: ink, sw: 1.9pt)
  cx(1044, 500, [情境], size: 10.2pt, weight: "bold")

  // 左：Product Features（虚线框）
  rbox(10, 528, 332, 888, r: 12, stroke: gray, sw: 1.4pt, dash: "dashed")
  cx(168, 562, [产品特征], size: 10.2pt, weight: "bold")
  feature-col(32, 308, dashed: true)

  // 中：Apparent Product Character
  rbox(344, 528, 1040, 886, r: 12, fill: white, stroke: ink, sw: 1.9pt)
  cx(692, 562, [显见产品特性], size: 10.2pt, weight: "bold")
  rbox(368, 606, 1012, 684, r: 12, fill: white, stroke: rgb("#555555"), sw: 1.5pt)
  cx(690, 632, [务实属性])
  cx(690, 660, [操纵])
  rbox(368, 696, 1012, 862, r: 12, fill: white, stroke: rgb("#555555"), sw: 1.5pt)
  cx(690, 724, [享乐属性])
  cx(690, 760, [刺激])
  cx(690, 796, [认同])
  cx(690, 832, [唤起])

  // 右：Consequences
  rbox(1050, 528, 1370, 888, r: 12, fill: white, stroke: ink, sw: 1.9pt)
  cx(1210, 562, [后果], size: 10.2pt, weight: "bold")
  rbox(1072, 608, 1348, 656, r: 10, fill: white, stroke: rgb("#555555"), sw: 1.5pt)
  cx(1210, 632, [吸引])
  rbox(1072, 736, 1348, 784, r: 10, fill: white, stroke: rgb("#555555"), sw: 1.5pt)
  cx(1210, 760, [愉悦])
  rbox(1072, 796, 1348, 844, r: 10, fill: white, stroke: rgb("#555555"), sw: 1.5pt)
  cx(1210, 820, [满意])

  // 黑色指示三角
  draw.line(P(336, 664), P(350, 706), P(336, 748), fill: ink, stroke: none, close: true)
  draw.line(P(1044, 664), P(1058, 706), P(1044, 748), fill: ink, stroke: none, close: true)
}, length: 1cm)
