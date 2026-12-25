// =====================================================================
// 图 2.1 —— Sato 等（2014b）研究：动态/静态恐惧与快乐面孔启动
// 原图：fig2_1.png（398×716 px）
// 上：试验序列（偏好评分量表、靶刺激、掩蔽、阈下表情、注视点）+ 时间；
// 下：动态/静态条件下恐惧与快乐的平均（±SE）偏好评分柱状图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 9
#let PW = 398
#let PH = 716
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let lab(x, y, body, size: 10pt, anchor: "east", weight: "regular") = {
  draw.content(P(x, y), text(size: size, weight: weight)[#body], anchor: anchor)
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 试验序列 ----------
  // 偏好评分量表框
  draw.rect(P(234, 3), P(364, 82), fill: white, stroke: (paint: black, thickness: 1pt))
  for i in range(0, 5) {
    let x = 248 + i * 26
    draw.line(P(x, 38), P(x, 54), stroke: (paint: black, thickness: 1pt))
    draw.content(P(x, 22), text(size: 9pt)[#(i + 1)], anchor: "center")
  }
  draw.line(P(234, 44), P(364, 44), stroke: (paint: black, thickness: 0.8pt))
  draw.content(P(250, 68), text(size: 8.6pt)[一点也不], anchor: "center")
  draw.content(P(352, 68), text(size: 8.6pt)[非常], anchor: "center")
  lab(205, 50, [偏好], size: 10pt)
  lab(205, 68, [评分], size: 10pt)

  // 靶刺激卡
  draw.rect(P(154, 82), P(325, 155), fill: white, stroke: (paint: black, thickness: 1pt))
  lab(149, 123, [目标], size: 10pt)
  // 靶图形：两条斜眉与两只方眼
  draw.line(P(222, 102), P(246, 112), stroke: (paint: black, thickness: 5pt))
  draw.line(P(295, 102), P(271, 112), stroke: (paint: black, thickness: 5pt))
  draw.rect(P(226, 116), P(252, 132), fill: black, stroke: none)
  draw.rect(P(266, 116), P(292, 132), fill: black, stroke: none)
  draw.rect(P(232, 124), P(246, 132), fill: white, stroke: none)
  draw.rect(P(272, 124), P(286, 132), fill: white, stroke: none)

  // 掩蔽卡（椭圆噪声纹理）
  draw.rect(P(112, 155), P(284, 228), fill: white, stroke: (paint: black, thickness: 1pt))
  lab(105, 194, [掩蔽], size: 10pt)
  draw.circle(P(198, 191), radius: (38 * u, 30 * u), fill: rgb("#d8cba0"), stroke: none)
  let seed = 17
  for i in range(0, 90) {
    // 简单的确定性伪随机噪声点（固定种子，非从原图提取）
    seed = calc.rem(seed * 37 + 11, 97)
    let rx = calc.rem(seed, 70) - 35
    seed = calc.rem(seed * 37 + 11, 97)
    let ry = (calc.rem(seed, 56) - 28) * 0.82
    if (rx / 36) * (rx / 36) + (ry / 28) * (ry / 28) <= 1 {
      let col = if calc.rem(i, 3) == 0 { rgb("#6f5a2e") } else if calc.rem(i, 3) == 1 { rgb("#b39b52") } else { rgb("#8a9a4a") }
      draw.circle(P(198 + rx, 191 + ry), radius: 2.3 * u, fill: col, stroke: none)
    }
  }

  // 阈下表情卡（快乐面孔示意图）
  draw.rect(P(70, 228), P(256, 300), fill: white, stroke: (paint: black, thickness: 1pt))
  lab(105, 270, [阈下], size: 10pt)
  lab(105, 292, [表情], size: 10pt)
  // 脸部椭圆、头发、眼、笑口
  draw.circle(P(168, 264), radius: (34 * u, 29 * u), fill: rgb("#f0c9a8"), stroke: none)
  draw.line(P(138, 252), P(145, 236), P(178, 232), P(200, 242), P(202, 256), P(184, 246), P(154, 246),
    close: true, fill: rgb("#b9b0a0"), stroke: none)
  draw.line(P(150, 260), P(158, 256), stroke: (paint: rgb("#555555"), thickness: 2pt))
  draw.line(P(176, 259), P(184, 258), stroke: (paint: rgb("#555555"), thickness: 2pt))
  draw.bezier(P(150, 272), P(168, 284), P(158, 282), P(166, 280), stroke: (paint: rgb("#7a3d2e"), thickness: 1.6pt))
  draw.bezier(P(168, 284), P(190, 270), P(180, 282), P(186, 276), stroke: (paint: rgb("#7a3d2e"), thickness: 1.6pt))

  // 注视点卡
  draw.rect(P(54, 300), P(221, 396), fill: white, stroke: (paint: black, thickness: 1pt))
  lab(48, 342, [注视], size: 10pt)
  lab(48, 364, [点], size: 10pt)
  draw.line(P(132, 352), P(152, 352), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(142, 342), P(142, 362), stroke: (paint: black, thickness: 1.2pt))

  // 时间箭头
  let timearr(ax, ay, bx, by) = {
    draw.line(P(ax, ay), P(bx, by), stroke: (paint: black, thickness: 1pt))
    draw.line(P(bx, by), P(bx - 6, by + 7), stroke: (paint: black, thickness: 1pt))
    draw.line(P(bx, by), P(bx - 8, by + 1), stroke: (paint: black, thickness: 1pt))
  }
  timearr(310, 196, 336, 160)
  draw.content(P(360, 176), text(size: 9pt)[1000毫秒], anchor: "center")
  timearr(290, 266, 318, 232)
  draw.content(P(342, 248), text(size: 9pt)[300毫秒], anchor: "center")
  timearr(292, 334, 318, 302)
  draw.content(P(342, 318), text(size: 9pt)[30毫秒], anchor: "center")

  // ---------- 柱状图 ----------
  draw.rect(P(52, 416), P(394, 713), fill: white, stroke: (paint: black, thickness: 1pt))
  // y 轴刻度 2.5 / 3 / 3.5（y 方向线段）
  let vy(v) = 657 - (v - 2.5) * 201
  for (v, y) in ((2.5, 657), (3.0, 556), (3.5, 456)) {
    draw.line(P(52, y), P(64, y), stroke: (paint: black, thickness: 1pt))
    draw.content(P(44, y), text(size: 10pt)[#v], anchor: "east")
  }
  draw.content(P(18, 555), rotate(-90deg, reflow: true, text(size: 11pt)[偏好]), anchor: "center")

  // 四根柱（Fear 黑，Happiness 白底黑框）及 ±SE 误差棒
  let bar(cx, v, err, fill, stroke: black) = {
    let y = vy(v)
    let top = vy(v + err)
    let bot = vy(v - err)
    draw.rect(P(cx - 16, y), P(cx + 16, 657), fill: fill, stroke: (paint: black, thickness: 1pt))
    draw.line(P(cx, top), P(cx, bot), stroke: (paint: black, thickness: 1pt))
    draw.line(P(cx - 6, top), P(cx + 6, top), stroke: (paint: black, thickness: 1pt))
    draw.line(P(cx - 6, bot), P(cx + 6, bot), stroke: (paint: black, thickness: 1pt))
  }
  bar(130, 2.93, 0.035, black)
  bar(170, 3.10, 0.07, white)
  bar(255, 2.98, 0.045, black)
  bar(295, 2.95, 0.06, white)
  // 显著性括号与 **
  draw.line(P(132, 540), P(132, 522), P(166, 522), P(166, 540), stroke: (paint: black, thickness: 1pt))
  draw.content(P(149, 508), text(size: 12pt, weight: "bold")[\*\*], anchor: "center")
  // x 轴组标签
  draw.content(P(148, 690), text(size: 11pt)[动态], anchor: "center")
  draw.content(P(275, 690), text(size: 11pt)[静态], anchor: "center")
  // 图例
  draw.rect(P(276, 430), P(388, 502), fill: white, stroke: (paint: black, thickness: 1pt))
  draw.rect(P(286, 446), P(302, 462), fill: black, stroke: none)
  draw.content(P(310, 454), text(size: 10.5pt)[恐惧], anchor: "west")
  draw.rect(P(286, 478), P(302, 494), fill: white, stroke: (paint: black, thickness: 1pt))
  draw.content(P(310, 486), text(size: 10.5pt)[幸福], anchor: "west")
})
