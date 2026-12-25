// =====================================================================
// 图 1.25 —— 差速离心分离细胞组分（CeTZ 手工重绘）
// 原图：fig_1.25.png（1336×754 px）
// 流程：匀浆过滤 → 1,000×g → 15,000×g → 100,000×g → 300,000×g → 胞质溶胶
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1336
#let H = 754
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let gray = rgb("#8C8C8C")
#let lgray = rgb("#BFBFBF")
// 离心管（圆底管 + 上口椭圆）
#let tube(cx, top, bot, fill-fn) = {
  let w = 30
  // 管身外轮廓
  draw.line(P(cx - w, top), P(cx - w, bot - 8), stroke: 1.2pt)
  draw.line(P(cx + w, top), P(cx + w, bot - 8), stroke: 1.2pt)
  draw.arc(P(cx, bot - 8), start: 180deg, stop: 360deg, radius: w * u, stroke: 1.2pt)
  draw.circle(P(cx, top), radius: w * u, fill: white, stroke: 1.2pt)
  fill-fn(cx, top, bot, w)
}
// 液面椭圆
#let meniscus(cx, y, w, fill-c) = draw.circle(P(cx, y), radius: w * u, fill: fill-c, stroke: 1pt)
// 黑色沉淀/液体填充
#let fill-rect(cx, y0, y1, w, c) = draw.rect(P(cx - w, y0), P(cx + w, y1), fill: c, stroke: none)
// 箭头
#let arrow(x0, x1, y) = {
  draw.line(P(x0, y), P(x1, y), stroke: 4pt)
  draw.line(P(x1 - 16, y - 12), P(x1, y), P(x1 - 16, y + 12), stroke: 4pt)
}
// 上方弯箭头
#let top-arrow(x0, x1, y0) = {
  draw.bezier(P(x0, y0), P(x0 + 10, y0 - 34), P(x1 - 20, y0 - 34), P(x1, y0 - 4), stroke: 2.2pt)
  draw.line(P(x1 - 10, y0 - 18), P(x1, y0 - 4), P(x1 - 16, y0 - 8), stroke: 2.2pt)
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 标题
  draw.content(P(668, 46), text(size: 11pt, weight: "bold", fill: ink)[Separating Cell Parts by #emph[差速离心]], anchor: "center")
  draw.content(P(668, 100), text(size: 11pt, weight: "bold", fill: ink)[基于质量差异], anchor: "center")
  // 左上漏斗与研磨管
  draw.line(P(52, 88), P(112, 88), stroke: 1.4pt)
  draw.line(P(135, 88), P(195, 88), stroke: 1.4pt)
  draw.line(P(52, 88), P(102, 140), stroke: 1.4pt)
  draw.line(P(195, 88), P(145, 140), stroke: 1.4pt)
  draw.rect(P(102, 140), P(145, 160), fill: rgb("#8C8C8C"), stroke: 1.1pt)
  draw.line(P(108, 160), P(108, 250), stroke: 1.1pt)
  draw.line(P(139, 160), P(139, 250), stroke: 1.1pt)
  draw.arc(P(123, 250), start: 180deg, stop: 360deg, radius: 15 * u, stroke: 1.1pt)
  draw.content(P(214, 160), text(size: 7pt, fill: ink)[均质化], anchor: "west")
  draw.content(P(214, 185), text(size: 7pt, fill: ink)[或研磨], anchor: "west")
  draw.content(P(214, 210), text(size: 7pt, fill: ink)[细胞；过滤……], anchor: "west")
  // 管 1：过滤后的匀浆（下部黑色）
  tube(110, 278, 492, (cx, top, bot, w) => {
    fill-rect(cx, 350, bot - 8, w - 1, ink)
    draw.arc(P(cx, bot - 8), start: 180deg, stop: 360deg, radius: (w - 1) * u, fill: ink, stroke: none)
    meniscus(cx, 350, w - 1, ink)
  })
  draw.content(P(110, 590), text(size: 8pt, weight: "bold", fill: ink)[已过滤], anchor: "center")
  draw.content(P(110, 620), text(size: 8pt, weight: "bold", fill: ink)[匀浆液], anchor: "center")
  // 箭头 1
  arrow(185, 250, 370)
  draw.content(P(190, 425), text(size: 6pt, weight: "bold", fill: ink)[离心], anchor: "center")
  draw.content(P(190, 455), text(size: 6pt, weight: "bold", fill: ink)[1,000 x g], anchor: "center")
  // 管 2：核沉淀（灰液 + 黑底）
  tube(360, 278, 492, (cx, top, bot, w) => {
    fill-rect(cx, 345, bot - 8, w - 1, gray)
    draw.arc(P(cx, bot - 8), start: 180deg, stop: 360deg, radius: (w - 1) * u, fill: ink, stroke: none)
    meniscus(cx, 345, w - 1, gray)
  })
  draw.content(P(360, 530), text(size: 8pt, weight: "bold", fill: ink)[核的], anchor: "center")
  draw.content(P(360, 558), text(size: 8pt, weight: "bold", fill: ink)[沉淀物], anchor: "center")
  // 箭头 2
  arrow(410, 475, 370)
  draw.content(P(520, 425), text(size: 6pt, weight: "bold", fill: ink)[离心], anchor: "center")
  draw.content(P(520, 455), text(size: 6pt, weight: "bold", fill: ink)[15,000 x g], anchor: "center")
  // 管 3：线粒体等
  tube(585, 278, 492, (cx, top, bot, w) => {
    fill-rect(cx, 350, bot - 8, w - 1, lgray)
    draw.arc(P(cx, bot - 8), start: 180deg, stop: 360deg, radius: (w - 1) * u, fill: rgb("#555555"), stroke: none)
    meniscus(cx, 350, w - 1, lgray)
  })
  draw.content(P(585, 530), text(size: 8pt, weight: "bold", fill: ink)[沉淀物：], anchor: "center")
  draw.content(P(585, 558), text(size: 8pt, weight: "bold", fill: ink)[线粒体，], anchor: "center")
  draw.content(P(585, 586), text(size: 8pt, weight: "bold", fill: ink)[叶绿体，], anchor: "center")
  draw.content(P(585, 614), text(size: 8pt, weight: "bold", fill: ink)[溶酶体], anchor: "center")
  // 箭头 3
  arrow(630, 700, 370)
  draw.content(P(700, 425), text(size: 6pt, weight: "bold", fill: ink)[离心], anchor: "center")
  draw.content(P(700, 455), text(size: 6pt, weight: "bold", fill: ink)[100,000 xg], anchor: "center")
  // 管 4：微粒体（带点纹的灰液 + 黑底）
  tube(800, 278, 492, (cx, top, bot, w) => {
    draw.rect(P(cx - w, 345), P(cx + w, bot - 8), fill: rgb("#E8E8E8"), stroke: none)
    // 点状纹理
    for i in range(70) {
      let px = cx - w + 4 + (calc.rem(i * 53, 2 * w - 8))
      let py = 352 + (calc.rem(i * 29, bot - 365))
      draw.circle(P(px, py), radius: 1.1 * u, fill: rgb("#777777"), stroke: none)
    }
    draw.arc(P(cx, bot - 8), start: 180deg, stop: 360deg, radius: (w - 1) * u, fill: ink, stroke: none)
    meniscus(cx, 345, w - 1, rgb("#E8E8E8"))
  })
  draw.content(P(800, 530), text(size: 8pt, weight: "bold", fill: ink)[微粒体的], anchor: "center")
  draw.content(P(800, 558), text(size: 8pt, weight: "bold", fill: ink)[沉淀物：], anchor: "center")
  draw.content(P(800, 586), text(size: 8pt, weight: "bold", fill: ink)[膜，], anchor: "center")
  draw.content(P(800, 614), text(size: 8pt, weight: "bold", fill: ink)[大], anchor: "center")
  draw.content(P(800, 642), text(size: 8pt, weight: "bold", fill: ink)[多核糖体], anchor: "center")
  // 箭头 4
  arrow(845, 915, 370)
  draw.content(P(925, 425), text(size: 6pt, weight: "bold", fill: ink)[离心], anchor: "center")
  draw.content(P(925, 455), text(size: 6pt, weight: "bold", fill: ink)[300,000 xg], anchor: "center")
  // 管 5：小多聚体与核糖体亚基（薄灰底）
  tube(1035, 278, 492, (cx, top, bot, w) => {
    fill-rect(cx, 470, bot - 8, w - 1, gray)
    draw.arc(P(cx, bot - 8), start: 180deg, stop: 360deg, radius: (w - 1) * u, fill: rgb("#666666"), stroke: none)
    meniscus(cx, 470, w - 1, gray)
  })
  draw.content(P(1035, 520), text(size: 8pt, weight: "bold", fill: ink)[300000 xg], anchor: "center")
  draw.content(P(1035, 548), text(size: 8pt, weight: "bold", fill: ink)[沉淀物：], anchor: "center")
  draw.content(P(1035, 576), text(size: 8pt, weight: "bold", fill: ink)[小], anchor: "center")
  draw.content(P(1035, 604), text(size: 8pt, weight: "bold", fill: ink)[多核糖体，], anchor: "center")
  draw.content(P(1035, 632), text(size: 8pt, weight: "bold", fill: ink)[核糖体的], anchor: "center")
  draw.content(P(1035, 660), text(size: 8pt, weight: "bold", fill: ink)[亚基], anchor: "center")
  // 箭头 5
  arrow(1080, 1150, 370)
  // 管 6：胞质溶胶（空白）
  tube(1212, 278, 492, (cx, top, bot, w) => {
    meniscus(cx, 350, w - 1, white)
  })
  draw.content(P(1212, 538), text(size: 8pt, weight: "bold", fill: ink)[胞质溶胶], anchor: "center")
  // 各管上方的上清液弧形箭头与标签
  for (x0, x1, lx) in ((280, 345, 355), (505, 570, 575), (725, 785, 790), (945, 1020, 1025)) {
    top-arrow(x0, x1, 280)
    draw.content(P(lx, 235), text(size: 8pt, weight: "bold", fill: ink)[上清液], anchor: "center")
  }
  // 底部被裁切的下一标题
  draw.content(P(668, 738), text(size: 8pt, weight: "bold", fill: ink)[细胞分离/剖析], anchor: "center")
})
