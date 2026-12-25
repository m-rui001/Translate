// =====================================================================
// 图 1.1 —— Carl Woese 三域系统发生树（CeTZ 手工重绘）
// 原图：fig_1.1.jpeg（683×483 px），白底黑线
// 结构：顶部标题 + 三个域名称 + 三条向下汇聚到共同祖先的曲线
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 683
#let H = 483
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#canvas({
  // 白色满幅底板固定 bbox
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 标题
  draw.content(P(341, 28), text(size: 8.73pt, weight: "bold")[卡尔·沃斯的“三域”系统发育], anchor: "center")
  // 三个域名称
  for (x, s) in ((155, "真核生物"), (362, "古细菌"), (525, "真细菌")) {
    draw.content(P(x, 86), text(size: 5.98pt, weight: "bold", s), anchor: "center")
  }
  // 三条系统发生曲线（三次贝塞尔逼近原图走向）
  let st = 2pt
  // 真核生物支
  draw.bezier(P(160, 116), P(153, 240), P(165, 340), P(250, 382), stroke: st)
  draw.bezier(P(250, 382), P(300, 402), P(330, 418), P(360, 423), stroke: st)
  // 细菌支
  draw.bezier(P(533, 116), P(542, 250), P(540, 350), P(430, 400), stroke: st)
  draw.bezier(P(430, 400), P(405, 414), P(385, 421), P(360, 423), stroke: st)
  // 古菌支并入真核支
  draw.bezier(P(366, 116), P(362, 210), P(370, 300), P(330, 348), stroke: st)
  draw.bezier(P(330, 348), P(300, 370), P(272, 380), P(248, 374), stroke: st)
  // 底部共同祖先
  draw.content(P(341, 455), text(size: 5.98pt, weight: "bold")[共同祖先细胞], anchor: "center")
})
