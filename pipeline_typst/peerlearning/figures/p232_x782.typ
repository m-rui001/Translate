// 原图 p232_x782.jpeg：Viewbrics 仪表盘（按子技能组织视频片段回顾与完整视频）
#set page(width: 15cm, height: 15 * 446 / 680 * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.4pt, fill: luma(35))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 680
#let H = 446
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 顶部蓝色栏
  draw.rect(P(0, 0), P(W, 34), fill: rgb("#2b8fd6"), stroke: none)
  draw.content(P(340, 17), text(size: 8.4pt, fill: white, "仪表盘"), anchor: "center")
  // 右上汉堡菜单
  for i in range(0, 3) {
    draw.rect(P(652, 10 + i * 6), P(668, 12 + i * 6), fill: white, stroke: none)
  }

  // 左侧技能导航栏
  draw.rect(P(28, 46), P(236, 392), fill: white, stroke: 0.5pt + luma(190))
  draw.content(P(40, 62), text(size: 6.8pt, weight: "bold", fill: rgb("#2b8fd6"), "技能"), anchor: "west")
  draw.rect(P(40, 74), P(224, 96), fill: white, stroke: 0.8pt + luma(160))
  draw.content(P(50, 85), text(size: 6.4pt, fill: luma(40), "演讲"), anchor: "west")
  draw.content(P(212, 85), text(size: 5.5pt, fill: luma(70), "▾"), anchor: "center")

  // 技能主项与子技能列表
  draw.rect(P(40, 104), P(224, 126), fill: rgb("#d9e6f2"), stroke: none)
  draw.content(P(50, 115), text(size: 6.4pt, fill: luma(35), "选择并组织内容"), anchor: "west")
  let subs = ("选择主题", "作引言", "搭建演讲结构", "运用信息", "运用图像与声音", "作总结与结论")
  for (i, s) in subs.enumerate() {
    draw.content(P(50, 145 + i * 18), text(size: 6pt, fill: rgb("#2b8fd6"), s), anchor: "west")
  }
  // 橙色与黄色按钮
  draw.rect(P(40, 248), P(224, 270), fill: rgb("#f5a25d"), stroke: 0.5pt + rgb("#d07a35"))
  draw.content(P(50, 259), text(size: 5.8pt, fill: black, "获得并保持可信度…"), anchor: "west")
  draw.rect(P(40, 278), P(224, 300), fill: rgb("#f5d76e"), stroke: 0.5pt + rgb("#c9a63a"))
  draw.content(P(50, 289), text(size: 5.8pt, fill: black, "展现感染力"), anchor: "west")
  // 完整视频按钮
  draw.rect(P(40, 340), P(224, 364), fill: white, stroke: 0.8pt + rgb("#2b8fd6"))
  draw.rect(P(48, 348), P(62, 356), fill: rgb("#c0392b"), stroke: none)
  draw.line(P(52, 349), P(52, 355), P(59, 352), close: true, fill: white, stroke: none)
  draw.content(P(70, 352), text(size: 6.2pt, fill: luma(35), "观看完整视频"), anchor: "west")

  // 右侧视频片段预览（示意：人物与背景板）
  draw.rect(P(250, 62), P(636, 296), fill: rgb("#e8dfd0"), stroke: 0.5pt + luma(150))
  // 背景地图与右侧绿板
  draw.rect(P(250, 62), P(412, 296), fill: rgb("#c9b18b"), stroke: none)
  draw.rect(P(470, 62), P(636, 296), fill: rgb("#b9c9b0"), stroke: none)
  draw.content(P(556, 122), text(size: 40pt, weight: "bold", fill: luma(30), "Bo"), anchor: "center")
  // 人物（卷发、牛仔衬衫）
  draw.circle(P(370, 110), radius: 52 * u, fill: rgb("#8a5a3a"), stroke: none)
  draw.circle(P(370, 150), radius: 44 * u, fill: rgb("#f2c6a0"), stroke: none)
  draw.circle(P(352, 144), radius: 5 * u, fill: luma(30), stroke: none)
  draw.circle(P(388, 144), radius: 5 * u, fill: luma(30), stroke: none)
  draw.line(P(360, 168), P(380, 168), stroke: 1pt + rgb("#b0584a"))
  // 衣服
  draw.line(P(300, 296), P(320, 200), P(420, 200), P(450, 296), close: true, fill: rgb("#5a9fc4"), stroke: 1pt + rgb("#2d6a8a"))
  draw.line(P(370, 200), P(370, 296), stroke: 0.8pt + rgb("#2d6a8a"))

  // 紫色标注与箭头
  draw.content(P(330, 316), text(size: 8.4pt, fill: rgb("#4b3f9e"), "按子技能组织的"), anchor: "west")
  draw.content(P(320, 336), text(size: 8.4pt, fill: rgb("#4b3f9e"), "视频片段回顾"), anchor: "west")
  draw.line(P(232, 336), P(278, 316), stroke: 1pt + rgb("#4b3f9e"), mark: (end: "stealth", scale: 0.6, fill: rgb("#4b3f9e")))

  draw.content(P(330, 376), text(size: 8.4pt, fill: rgb("#4b3f9e"), "观看完整视频"), anchor: "west")
  draw.content(P(320, 396), text(size: 8.4pt, fill: rgb("#4b3f9e"), "（无提问）"), anchor: "west")
  draw.line(P(232, 396), P(278, 380), stroke: 1pt + rgb("#4b3f9e"), mark: (end: "stealth", scale: 0.6, fill: rgb("#4b3f9e")))
})
