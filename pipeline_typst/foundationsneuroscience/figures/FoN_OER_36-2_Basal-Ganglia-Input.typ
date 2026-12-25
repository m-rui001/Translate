// ============================================================
//  图：基底核的输入（FoN_OER_36-2_Basal-Ganglia-Input，1281x~620）
//  皮层兴奋性谷氨酸能输入与黑质多巴胺能输入汇聚到纹状体；
//  右侧列出投射符号与各核团缩写；下方为输入来源归纳。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 620 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 投影符号
#let glutamate(x, y) = {
  draw.circle(P(x, y), radius: 0.1, fill: rgb("#3a9a5a"), stroke: 1.2pt + black)
  T(P(x, y), [E], size: 8pt, fill: white)
  draw.line(P(x + 14, y), P(x + 30, y), stroke: 1.8pt + rgb("#3a9a5a"))
  draw.line(P(x + 24, y - 6), P(x + 30, y), P(x + 24, y + 6), stroke: 1.8pt + rgb("#3a9a5a"))
}
#let dopa(x, y) = {
  draw.circle(P(x, y), radius: 0.1, fill: rgb("#3a8ad0"), stroke: 1.2pt + black)
  T(P(x, y), [⊕], size: 8pt, fill: white)
  draw.line(P(x + 14, y), P(x + 30, y), stroke: 1.8pt + rgb("#3a8ad0"))
  draw.line(P(x + 24, y - 6), P(x + 30, y), P(x + 24, y + 6), stroke: 1.8pt + rgb("#3a8ad0"))
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 620), fill: white, stroke: none)

  // ---------- 左：小脑冠状图与放大框 ----------
  draw.circle(P(110, 240), radius: (70 * u, 90 * u), fill: rgb("#e8dcc0"), stroke: 1.8pt + black)
  draw.circle(P(110, 240), radius: (40 * u, 60 * u), fill: rgb("#9ad0e8"), stroke: 1.4pt + black)
  draw.rect(P(70, 200), P(150, 280), fill: none, stroke: 1.8pt + black)
  draw.line(P(150, 200), P(200, 110), stroke: 1.8pt + black)
  draw.line(P(150, 280), P(200, 420), stroke: 1.8pt + black)

  // ---------- 放大框（前脑切面） ----------
  let oc = 2pt + black
  draw.rect(P(200, 80), P(660, 460), fill: white, stroke: 2pt + black)
  // 核团轮廓
  // C 尾状核（顶部小圆）
  draw.circle(P(400, 130), radius: (28 * u, 30 * u), fill: rgb("#e8d8c8"), stroke: oc)
  T(P(400, 130), [C], size: 12pt)
  // P 壳核（左侧大块）
  draw.bezier(P(260, 180), P(310, 160), P(280, 165), P(300, 162), stroke: oc)
  draw.bezier(P(310, 160), P(330, 250), P(330, 190), P(332, 220), stroke: oc)
  draw.bezier(P(330, 250), P(300, 320), P(320, 290), P(310, 310), stroke: oc)
  draw.bezier(P(300, 320), P(250, 280), P(270, 310), P(255, 295), stroke: oc)
  draw.bezier(P(250, 280), P(260, 180), P(245, 230), P(250, 205), stroke: oc)
  T(P(300, 240), [P], size: 12pt)
  // GPe（中）
  draw.bezier(P(350, 180), P(380, 180), P(360, 185), P(372, 180), stroke: oc)
  draw.bezier(P(380, 180), P(390, 270), P(392, 220), P(392, 250), stroke: oc)
  draw.bezier(P(390, 270), P(360, 300), P(380, 290), P(372, 300), stroke: oc)
  draw.bezier(P(360, 300), P(350, 260), P(345, 280), P(348, 270), stroke: oc)
  draw.bezier(P(350, 260), P(350, 180), P(345, 220), P(346, 200), stroke: oc)
  T(P(368, 240), [GPe], size: 11pt)
  // GPi（下）
  draw.bezier(P(350, 320), P(390, 320), P(365, 325), P(380, 322), stroke: oc)
  draw.bezier(P(390, 320), P(390, 380), P(395, 345), P(393, 368), stroke: oc)
  draw.bezier(P(390, 380), P(355, 400), P(380, 395), P(368, 400), stroke: oc)
  draw.bezier(P(355, 400), P(340, 350), P(342, 380), P(340, 365), stroke: oc)
  draw.bezier(P(340, 350), P(350, 320), P(340, 335), P(344, 325), stroke: oc)
  T(P(365, 360), [GPi], size: 11pt)
  // STN（右下）
  draw.circle(P(550, 385), radius: (32 * u, 20 * u), fill: rgb("#e8d8c8"), stroke: oc)
  T(P(550, 385), [STN], size: 11pt)
  // SN（右下）
  draw.circle(P(590, 430), radius: (26 * u, 16 * u), fill: rgb("#e8d8c8"), stroke: oc)
  T(P(590, 430), [SN], size: 11pt)
  // T 丘脑（右侧大椭圆）
  draw.circle(P(550, 220), radius: (80 * u, 90 * u), fill: rgb("#e8d8c8"), stroke: oc)
  T(P(550, 220), [T], size: 14pt)

  // 投射符号与通路
  // 皮层输入（上方绿色）
  T(P(400, 40), [来自皮层的输入], size: 13pt)
  draw.line(P(400, 55), P(400, 110), stroke: 2.6pt + rgb("#3a9a5a"))
  // 谷氨酸能输入到 P / C
  draw.bezier(P(400, 140), P(310, 170), P(360, 150), P(330, 165), stroke: 2.6pt + rgb("#3a9a5a"))
  draw.circle(P(320, 165), radius: 0.06, fill: rgb("#3a9a5a"), stroke: 1pt + black)
  // 抑制性多巴胺输出（蓝虚线）：SN -> P 与 C
  for i in range(16) {
    let t = i / 15
    let x = 580 - t * 260
    let y = 430 - t * 190
    draw.line(P(x, y), P(x - 8, y - 6), stroke: 2.4pt + rgb("#3a8ad0"))
  }
  draw.line(..(P(330, 250), P(345, 265), P(330, 248)), close: true, fill: rgb("#c0302a"), stroke: 1pt + black)
  // 丘脑 -> 皮层（黑色虚线箭头）
  for i in range(7) {
    draw.line(P(550, 130 - i * 12), P(550, 124 - i * 12), stroke: 2pt + black)
  }
  ARR(P(550, 50), P(550, 40), stroke: 2pt + black, scale: 0.4)
  // 小符号
  draw.circle(P(250, 120), radius: 0.09, fill: rgb("#3a9a5a"), stroke: 1pt + black)
  T(P(250, 120), [E], size: 7pt, fill: white)
  draw.circle(P(270, 430), radius: 0.09, fill: rgb("#3a9a5a"), stroke: 1pt + black)
  T(P(270, 430), [E], size: 7pt, fill: white)

  // 分隔线（下方）
  draw.line(P(80, 500), P(900, 500), stroke: 1.6pt + black)

  // ---------- 右侧：图例 ----------
  T(P(840, 80), [投射], size: 14pt, anchor: "start")
  glutamate(840, 115)
  T(P(890, 120), [兴奋性谷氨酸], size: 12pt, anchor: "start")
  dopa(840, 155)
  T(P(890, 160), [兴奋性多巴胺], size: 12pt, anchor: "start")
  dopa(840, 195)
  T(P(890, 200), [抑制性多巴胺], size: 12pt, anchor: "start")
  T(P(840, 260), [区域], size: 14pt, anchor: "start")
  let rows = (
    ([C], [尾状核]),
    ([P], [壳核]),
    ([GPe], [苍白球外侧部]),
    ([GPi], [苍白球内侧部]),
    ([STN], [底丘脑核]),
    ([SN], [黑质]),
    ([T], [丘脑]),
  )
  for (i, (a, b)) in rows.enumerate() {
    T(P(840, 295 + i * 24), a, size: 12pt, anchor: "start")
    T(P(890, 295 + i * 24), b, size: 12pt, anchor: "start")
  }

  // ---------- 底部：来源归纳 ----------
  T(P(450, 520), [谷氨酸], size: 13pt)
  draw.line(P(450, 530), P(450, 560), stroke: 2.4pt + rgb("#3a9a5a"))
  T(P(350, 580), [皮层], size: 13pt, anchor: "end")
  T(P(550, 580), [黑质], size: 13pt, anchor: "start")
  draw.line(P(360, 590), P(450, 590), P(480, 580), stroke: 2.4pt + rgb("#3a9a5a"))
  draw.line(P(540, 590), P(450, 590), stroke: 2.4pt + rgb("#3a8ad0"))
  T(P(620, 580), [多巴胺], size: 13pt)
  draw.line(P(450, 590), P(500, 610), P(600, 610), stroke: 2.4pt + black)
  ARR(P(600, 610), P(660, 610), stroke: 2.4pt + black, scale: 0.45)
  T(P(730, 610), [纹状体], size: 14pt)
})
