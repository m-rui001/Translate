// =====================================================================
// 图 12.6 —— 导致疾病的宿主、病原体和环境因素
// 原图：figures/fig12.6.jpg（652×602 px，书内中文版）
// 三个半透明圆（主持人=蓝、病原体=黄、环境=粉红）交叠，中央交叠区
// 标注“疾病”；各圆内列出对应因素。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let px-w = 652
#let px-h = 602
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)
#let L(v) = v * u * 1cm

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let c-ink = rgb("#1f1f1f")

#let tc(x, y, body, sz: 10pt, anchor: "center") = draw.content(P(x, y), anchor: anchor, text(size: sz, fill: c-ink, body))
#let bullet(x, y, body, sz: 10pt) = {
  draw.circle(P(x, y), radius: L(3.0), fill: rgb("#3f5f9a"), stroke: none)
  draw.content(P(x + 16, y), anchor: "west", text(size: sz, fill: c-ink, body))
}

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // 三个半透明圆
  draw.circle(P(215, 195), radius: L(196), fill: rgb(168, 196, 232, 150), stroke: (paint: rgb("#4a6a9a"), thickness: 1.4pt))
  draw.circle(P(435, 195), radius: L(196), fill: rgb(242, 240, 150, 170), stroke: (paint: rgb("#9a9a30"), thickness: 1.4pt))
  draw.circle(P(330, 396), radius: L(190), fill: rgb(238, 160, 160, 165), stroke: (paint: rgb("#b05050"), thickness: 1.4pt))

  // 主持人
  tc(100, 86, [主持人], sz: 13pt)
  bullet(80, 122, [物种], sz: 11pt)
  bullet(80, 160, [年龄], sz: 11pt)
  bullet(80, 198, [种群], sz: 11pt)
  tc(100, 232, [密度], sz: 11pt)

  // 病原体
  tc(452, 86, [病原体], sz: 13pt)
  bullet(392, 122, [代理人], sz: 11pt)
  bullet(392, 160, [致病性], sz: 11pt)
  bullet(392, 198, [拉紧], sz: 11pt)
  bullet(392, 234, [毒力], sz: 11pt)

  // 环境
  tc(305, 410, [环境], sz: 13pt)
  bullet(220, 446, [水质], sz: 11pt)
  bullet(220, 482, [温度], sz: 11pt)
  bullet(220, 518, [季节], sz: 11pt)

  // 交叠区：疾病
  tc(323, 248, [疾病], sz: 13pt)
})
