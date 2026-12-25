// =====================================================================
// 图 1.5 —— 社会技术现实、模型、数据与无知的包含关系示意
// 原图：pipeline_typst/uncertaintyengineering/figures/fig01-05.png（931×440 px）
// 画面：灰底上若干白色不规则团块：左侧“相关的现实”，右上“模型”内含“数据”，
// 右下“无知”；虚线表示模型视界，引出标注“模型视界”。团块用重叠椭圆近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 931
#set page(width: 14cm, height: 440 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let bg = rgb("#dcdcdc")

// 椭圆团块（用采样折线近似，闭合填充）
#let oval(cx, cy, rx, ry, fill: white, stroke: 1pt + ink) = {
  let pts = ()
  for i in range(0, 49) {
    let t = 2 * calc.pi * i / 48
    pts.push(P(cx + rx * calc.cos(t), cy + ry * calc.sin(t)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

#canvas({
  draw.rect(P(0, 0), P(931, 440), fill: bg, stroke: none)

  // 左侧：相关的现实（大团块）
  oval(300, 180, 120, 105, stroke: 1.1pt + ink)
  oval(390, 245, 120, 70, stroke: none)
  // 左下延伸
  oval(230, 255, 110, 45, stroke: 1.1pt + ink)
  // 右侧：无知（团块）
  oval(620, 325, 105, 80, stroke: 1.1pt + ink)
  // 右上：模型（团块，含数据）
  oval(540, 130, 115, 95, stroke: 1.2pt + ink)
  oval(535, 105, 85, 60, stroke: 0.9pt + ink)
  // 数据（内层）
  oval(535, 185, 65, 55, stroke: 1.0pt + ink)

  // 模型视界虚线（沿模型与无知边界）
  draw.line(P(400, 62), P(460, 80), P(520, 110), P(580, 150), P(630, 200),
            P(635, 230), stroke: (paint: ink, thickness: 1.0pt, dash: "dashed"))
  // 引出线
  draw.line(P(600, 278), P(690, 320), P(850, 320), stroke: 1.0pt + ink)

  // 文字
  draw.content(P(170, 52), text(size: 13pt)[社会技术现实], anchor: "center")
  draw.content(P(238, 155), text(size: 13pt)[相关的], anchor: "center")
  draw.content(P(242, 188), text(size: 13pt)[现实], anchor: "center")
  draw.line(P(185, 205), P(310, 205), stroke: 0.8pt + ink)
  draw.line(P(315, 205), P(340, 205), stroke: (paint: ink, thickness: 0.8pt, dash: "dashed"))
  draw.content(P(510, 70), text(size: 13pt)[模型], anchor: "center")
  draw.content(P(520, 188), text(size: 13pt)[数据], anchor: "center")
  draw.content(P(532, 326), text(size: 13pt)[无知], anchor: "center")
  draw.line(P(478, 345), P(585, 345), stroke: 0.8pt + ink)
  draw.content(P(785, 290), text(size: 13pt)[模型], anchor: "center")
  draw.content(P(785, 326), text(size: 13pt)[视界], anchor: "center")
})
