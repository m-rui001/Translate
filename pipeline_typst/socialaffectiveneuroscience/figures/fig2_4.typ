// =====================================================================
// 图 2.4 —— Sato 等（2011）：杏仁核内记录
// 原图：fig2_4.png（550×560 px）
// 上：冠状位 MRI 解剖示意（红色十字标出杏仁核电极位置，L/R）；
// 左下：Fear vs. Neutral 的 gamma 频段时频谱（黄色激活带、蓝色十字线）；
// 右下：峰值激活焦点处平均（±SE）效应量柱状图（Peak: 135 ms）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PW = 550
#let PH = 560
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 上：冠状位 MRI（矢量示意） ----------
  draw.rect(P(70, 0), P(520, 240), fill: rgb("#121212"), stroke: none)
  // 头皮与外轮廓
  draw.circle(P(295, 125), radius: (208 * u, 122 * u), fill: rgb("#6a6a6a"), stroke: none)
  draw.circle(P(295, 128), radius: (192 * u, 108 * u), fill: rgb("#9c9c9c"), stroke: none)
  // 双侧大脑半球
  draw.circle(P(208, 118), radius: (76 * u, 88 * u), fill: rgb("#bdbdbd"), stroke: (paint: rgb("#7a7a7a"), thickness: 2pt))
  draw.circle(P(382, 118), radius: (76 * u, 88 * u), fill: rgb("#bdbdbd"), stroke: (paint: rgb("#7a7a7a"), thickness: 2pt))
  // 纵裂
  draw.line(P(295, 34), P(295, 190), stroke: (paint: rgb("#3a3a3a"), thickness: 3pt))
  // 脑室与灰质纹理（示意弧线）
  draw.line(P(248, 108), P(262, 92), P(280, 96), P(282, 120), P(264, 132), P(248, 124), close: true, fill: rgb("#4b4b4b"), stroke: none)
  draw.line(P(310, 96), P(330, 92), P(342, 108), P(340, 124), P(322, 132), P(310, 120), close: true, fill: rgb("#4b4b4b"), stroke: none)
  draw.bezier(P(160, 150), P(255, 175), P(190, 195), P(230, 182), stroke: (paint: rgb("#8c8c8c"), thickness: 2pt))
  draw.bezier(P(335, 175), P(430, 150), P(360, 182), P(400, 195), stroke: (paint: rgb("#8c8c8c"), thickness: 2pt))
  // 小脑/脑干
  draw.circle(P(295, 200), radius: (54 * u, 30 * u), fill: rgb("#8a8a8a"), stroke: (paint: rgb("#555555"), thickness: 1.6pt))
  // 颌面与颅骨下缘
  draw.line(P(122, 180), P(160, 222), P(250, 235), P(340, 235), P(430, 222), P(468, 180),
    stroke: (paint: rgb("#6a6a6a"), thickness: 4pt))
  // 红色十字准线
  draw.line(P(305, 0), P(305, 240), stroke: (paint: rgb("#e01a1a"), thickness: 1.4pt))
  draw.line(P(70, 203), P(520, 203), stroke: (paint: rgb("#e01a1a"), thickness: 1.4pt))
  // L / R
  draw.content(P(48, 98), text(size: 11pt)[L], anchor: "center")
  draw.content(P(528, 98), text(size: 11pt)[R], anchor: "center")

  // ---------- 左下：时频谱 ----------
  draw.content(P(166, 264), text(size: 11pt)[恐惧 vs. 中性], anchor: "center")
  draw.rect(P(55, 277), P(280, 500), fill: black, stroke: (paint: black, thickness: 1.4pt))
  // 黄色 gamma 激活带（竖直带 + 局部斑块）
  draw.rect(P(140, 282), P(158, 432), fill: rgb("#f4ee2a"), stroke: none)
  draw.circle(P(160, 322), radius: (12 * u, 34 * u), fill: rgb("#f4ee2a"), stroke: none)
  draw.circle(P(164, 418), radius: (16 * u, 26 * u), fill: rgb("#f4ee2a"), stroke: none)
  draw.circle(P(146, 454), radius: (9 * u, 14 * u), fill: rgb("#f4ee2a"), stroke: none)
  // 蓝色十字线（峰值时间/频率）
  draw.line(P(150, 277), P(150, 500), stroke: (paint: rgb("#3a5bd0"), thickness: 1.8pt))
  draw.line(P(55, 452), P(280, 452), stroke: (paint: rgb("#3a5bd0"), thickness: 1.8pt))
  // 蓝色指示斜线（连向右侧柱状图）
  draw.line(P(150, 432), P(318, 396), stroke: (paint: rgb("#3a5bd0"), thickness: 1.6pt))
  // 轴标签与刻度
  draw.content(P(18, 390), rotate(-90deg, reflow: true, text(size: 10pt)[频率（Hz）]), anchor: "center")
  draw.content(P(40, 286), text(size: 9pt)[60], anchor: "center")
  draw.content(P(40, 494), text(size: 9pt)[30], anchor: "center")
  draw.content(P(62, 512), text(size: 9pt)[0], anchor: "center")
  draw.content(P(278, 512), text(size: 9pt)[500], anchor: "center")
  draw.content(P(166, 534), text(size: 10pt)[时间（ms）], anchor: "center")

  // ---------- 右下：效应量柱状图 ----------
  draw.content(P(430, 264), text(size: 10.5pt)[峰值：135 ms], anchor: "center")
  draw.line(P(330, 277), P(330, 500), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(330, 500), P(520, 500), stroke: (paint: black, thickness: 1.2pt))
  draw.content(P(306, 392), rotate(-90deg, reflow: true, text(size: 10pt)[效应量]), anchor: "center")
  draw.content(P(322, 282), text(size: 9pt)[1.9], anchor: "east")
  draw.content(P(322, 496), text(size: 9pt)[1.5], anchor: "east")
  draw.line(P(325, 277), P(330, 277), stroke: (paint: black, thickness: 1pt))
  draw.line(P(325, 500), P(330, 500), stroke: (paint: black, thickness: 1pt))
  let vy(v) = 500 - (v - 1.5) / 0.4 * 223
  let bar(cx, v, err, name) = {
    draw.rect(P(cx - 14, vy(v)), P(cx + 14, 500), fill: rgb("#8a8a8a"), stroke: (paint: black, thickness: 1pt))
    draw.line(P(cx, vy(v + err)), P(cx, vy(v - err)), stroke: (paint: black, thickness: 1pt))
    draw.line(P(cx - 5, vy(v + err)), P(cx + 5, vy(v + err)), stroke: (paint: black, thickness: 1pt))
    draw.line(P(cx - 5, vy(v - err)), P(cx + 5, vy(v - err)), stroke: (paint: black, thickness: 1pt))
    draw.content(P(cx, 528), text(size: 9pt)[#name], anchor: "center")
  }
  bar(365, 1.80, 0.045, [恐惧])
  bar(418, 1.69, 0.055, [幸福])
  bar(470, 1.66, 0.055, [中性])
})
