// =====================================================================
// 图 2.1 —— 过程状态不确定性的分类（随机不确定性、不精确性、无知）
// 原图：pipeline_typst/uncertaintyengineering/figures/fig02-01.png（907×754 px）
// 画面：顶部“的/过程状态”平行四边形 → 菱形判断“效应已知/未知” →
// 左支：概率已知→随机不确定性、未知→不精确性；右支：未知→无知；
// 下方三幅小图分别示意已知分布 p(θ)、已知区间 θ∈[min,max]、假设固定值 θ，
// 并给出“例如随机数据 / 公差 / 基于知识缺乏的判定”等例子。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 907
#set page(width: 14cm, height: 754 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// 菱形
#let diamond(cx, cy, w, h) = {
  draw.line(P(cx, cy - h / 2), P(cx + w / 2, cy), P(cx, cy + h / 2), P(cx - w / 2, cy),
            close: true, fill: white, stroke: 1.1pt + ink)
}
// 平行四边形
#let para(x, y, w, h, skew: 28) = {
  draw.line(P(x + skew, y), P(x + w + skew, y), P(x + w, y + h), P(x, y + h),
            close: true, fill: white, stroke: 1.1pt + ink)
}
// 虚线圆角框
#let dashbox(x, y, w, h) = {
  draw.rect(P(x, y), P(x + w, y + h), stroke: (paint: ink, thickness: 0.9pt, dash: "dashed"))
}

#canvas({
  draw.rect(P(0, 0), P(907, 754), fill: white, stroke: none)

  // 顶部标题（平行四边形内）
  para(560, 55, 270, 90)
  draw.content(P(700, 78), text(size: 12pt)[的], anchor: "center")
  draw.content(P(695, 112), text(size: 12pt)[过程状态], anchor: "center")
  // 从顶部向右下到菱形
  draw.line(P(735, 145), P(735, 215), P(690, 215), stroke: 1.0pt + ink)

  // 效应已知/未知菱形
  diamond(610, 280, 200, 150)
  draw.content(P(610, 255), text(size: 10pt)[效应], anchor: "center")
  draw.content(P(610, 288), text(size: 10pt)[已知/未知], anchor: "center")
  // 分支箭头
  draw.line(P(510, 280), P(430, 280), stroke: 1.0pt + ink)
  draw.line(P(430, 280), P(440, 274), P(440, 286), close: true, fill: ink, stroke: none)
  draw.content(P(468, 255), text(size: 9pt)[已知], anchor: "center")
  draw.line(P(710, 280), P(760, 280), stroke: 1.0pt + ink)
  draw.line(P(760, 280), P(750, 274), P(750, 286), close: true, fill: ink, stroke: none)
  draw.content(P(735, 255), text(size: 9pt)[未知], anchor: "center")

  // 左侧：概率已知/未知菱形
  diamond(300, 280, 230, 150)
  draw.content(P(300, 252), text(size: 10pt)[概率], anchor: "center")
  draw.content(P(300, 285), text(size: 10pt)[已知/未知], anchor: "center")
  // 左右分支
  draw.line(P(185, 280), P(120, 280), stroke: 1.0pt + ink)
  draw.line(P(120, 280), P(130, 274), P(130, 286), close: true, fill: ink, stroke: none)
  draw.line(P(415, 280), P(500, 280), P(500, 330), stroke: 1.0pt + ink)
  draw.content(P(128, 232), text(size: 9pt)[已知], anchor: "center")
  draw.content(P(150, 312), text(size: 9pt)[未知], anchor: "center")
  draw.content(P(150, 370), text(size: 9.5pt)[随机不确定性], anchor: "center")
  draw.content(P(440, 312), text(size: 9pt)[未知], anchor: "center")
  draw.content(P(470, 370), text(size: 9.5pt)[不精确性], anchor: "center")
  draw.content(P(830, 370), text(size: 9.5pt)[无知], anchor: "center")
  // 右侧未知分支向下
  draw.line(P(760, 280), P(830, 280), P(830, 340), stroke: 1.0pt + ink)

  // 三个分支的说明
  draw.content(P(120, 520), text(size: 9pt)[效应], anchor: "center")
  draw.content(P(120, 550), text(size: 9pt)[已知], anchor: "center")
  draw.content(P(130, 610), text(size: 9pt)[关于功能 $g$ 与], anchor: "center")
  draw.content(P(130, 640), text(size: 9pt)[关于质量：], anchor: "center")
  draw.content(P(130, 682), text(size: 9pt)[(i) 努力 $F_1$], anchor: "center")
  draw.content(P(130, 712), text(size: 9pt)[(ii) 可用性 $F_2$], anchor: "center")
  draw.content(P(130, 742), text(size: 9pt)[(iii) 可接受性 $F_3$], anchor: "center")

  // 底部三幅小图（虚线框）
  // 1) 已知分布
  dashbox(260, 520, 200, 130)
  draw.content(P(360, 545), text(size: 9pt)[已知分布], anchor: "center")
  // 钟形曲线
  let pts1 = ()
  for i in range(0, 31) {
    let t = i / 30
    let xx = 290 + t * 140
    let yy = 635 - 55 * calc.exp(-((t - 0.5) * 4.5) * ((t - 0.5) * 4.5))
    pts1.push(P(xx, yy))
  }
  draw.line(P(285, 635), P(440, 635), stroke: 0.9pt + ink)
  draw.line(..pts1, stroke: 1.1pt + ink)
  draw.content(P(360, 680), text(size: 8.5pt)[分布 $p(theta)$], anchor: "center")
  draw.content(P(360, 720), text(size: 8.5pt)[例如随机数据], anchor: "center")

  // 2) 已知区间
  dashbox(485, 520, 200, 130)
  draw.content(P(585, 545), text(size: 9pt)[已知区间], anchor: "center")
  draw.line(P(510, 620), P(660, 620), stroke: 1.1pt + ink)
  draw.line(P(540, 608), P(540, 632), stroke: 1.1pt + ink)
  draw.line(P(625, 608), P(625, 632), stroke: 1.1pt + ink)
  draw.rect(P(540, 612), P(625, 628), fill: rgb("#cccccc"), stroke: none)
  draw.content(P(585, 665), text(size: 8.5pt)[$theta in [op("min"), op("max")]$], anchor: "center")
  draw.content(P(585, 720), text(size: 8.5pt)[例如公差], anchor: "center")

  // 3) 假设固定值
  dashbox(710, 520, 180, 130)
  draw.content(P(800, 545), text(size: 9pt)[假设固定值], anchor: "center")
  draw.line(P(735, 625), P(865, 625), stroke: 1.1pt + ink)
  draw.circle(P(800, 625), radius: 5 * u, fill: ink, stroke: none)
  draw.content(P(800, 665), text(size: 8.5pt)[$theta$], anchor: "center")
  draw.content(P(800, 720), text(size: 8.5pt)[例如基于知识缺乏], anchor: "center")
  draw.content(P(800, 742), text(size: 8.5pt)[的判定], anchor: "center")
})
