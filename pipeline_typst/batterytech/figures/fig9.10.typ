// =====================================================================
// 图 9.10 —— 锂离子电池生命周期流程图（CeTZ 手工重绘）
// 原图：figures/fig9.10.png（1382×951 px）
// 上半部分：EV 使用 → 二次利用 / 收集 → 处理 → 回收 → 处置，右侧为安全风险；
// 下半部分：处置带来的环境影响（环境、社会、经济三方面）。
// 坐标直接沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 951
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, fill: white, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 颜色取自原图
#let c-blue = rgb("#4a6fb3")
#let c-arrow = rgb("#9bb0d4")

// 蓝底白字矩形（小圆角）
#let box(x0, y0, x1, y1, body, size: 7.5pt, radius: 5) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: radius * u, fill: c-blue, stroke: none)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: size, weight: "bold", fill: white, body), anchor: "center")
}

// 浅蓝粗箭头
#let arrow(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y1), stroke: 1.2pt + c-arrow, mark: (end: (symbol: ">", fill: c-arrow, scale: 0.75)))
// 深蓝连线
#let line(..pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt + c-blue)

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶层流程框
  box(665, 8, 868, 70, [电动汽车使用], size: 9.5pt)
  box(450, 57, 620, 122, [梯次利用], size: 9pt)
  box(665, 105, 868, 160, [锂电池收集], size: 9.5pt)
  box(665, 195, 868, 250, [锂电池处理], size: 9.5pt)
  box(665, 290, 868, 348, [锂电池回收], size: 9.5pt)
  box(665, 382, 868, 445, [锂电池处置], size: 9.5pt)

  // 上层浅蓝箭头
  arrow(640, 24, 618, 52)
  arrow(622, 122, 665, 132)
  arrow(765, 70, 765, 105)
  arrow(765, 160, 765, 195)
  arrow(765, 250, 765, 290)
  arrow(765, 348, 765, 382)

  // 右侧大括号与“电池安全风险”
  line((900, 5), (938, 5), (938, 212), (900, 212))
  line((938, 225), (1010, 225))
  draw.rect(P(1013, 158), P(1185, 300), radius: 30 * u, fill: c-blue, stroke: none)
  draw.content(P(1099, 200), text(size: 10pt, weight: "bold", fill: white)[电池], anchor: "center")
  draw.content(P(1099, 235), text(size: 10pt, weight: "bold", fill: white)[安全风险], anchor: "center")

  // 处置 → 影响大括号
  line((765, 445), (765, 490))
  line((183, 505), (1352, 505))
  line((183, 505), (183, 540), (200, 540))
  line((1352, 505), (1352, 545), (1335, 545))
  line((760, 505), (748, 490), (765, 462))
  draw.content(P(80, 495), text(size: 15pt, weight: "bold", fill: c-blue)[影响], anchor: "center")

  // 三个影响类别
  box(222, 518, 441, 578, [环境], size: 11pt)
  box(693, 518, 870, 608, [社会], size: 11.5pt, radius: 8)
  box(1078, 518, 1260, 605, [经济], size: 11.5pt, radius: 8)

  // Environmental 下方的三条分支
  line((332, 578), (332, 598))
  line((156, 598), (488, 598))
  line((156, 598), (156, 615))
  line((325, 598), (325, 615))
  line((488, 598), (488, 615))
  box(97, 615, 216, 672, [空气], size: 9pt, radius: 0)
  box(266, 615, 385, 672, [水], size: 9pt, radius: 0)
  box(425, 615, 552, 672, [土壤], size: 9pt, radius: 0)

  // Air 列
  arrow(156, 672, 156, 715)
  box(97, 715, 216, 772, [气体], size: 6.5pt, radius: 0)
  arrow(156, 772, 156, 807)
  box(97, 807, 216, 865, [火灾], size: 6.5pt, radius: 0)
  arrow(156, 865, 156, 897)
  box(97, 890, 216, 951, [颗粒物 \ 悬浮/粉尘], size: 5.6pt, radius: 0)

  // Water 列
  arrow(325, 672, 325, 720)
  box(266, 720, 385, 777, [浸出], size: 6.5pt, radius: 0)
  arrow(325, 777, 325, 807)
  box(266, 807, 385, 865, [溶解], size: 6.5pt, radius: 0)
  arrow(325, 865, 325, 897)
  box(266, 897, 385, 951, [下渗], size: 6.5pt, radius: 0)

  // Soil 列
  arrow(488, 672, 488, 715)
  box(425, 715, 552, 772, [填埋], size: 6.5pt, radius: 0)
  arrow(488, 772, 488, 800)
  box(425, 800, 552, 857, [炉渣 \ 堆存], size: 6.5pt, radius: 0)
  arrow(488, 857, 488, 892)
  box(425, 892, 552, 951, [灰渣 \ 利用], size: 6.5pt, radius: 0)

  // Social 分支：健康与安全 + 火灾
  line((762, 608), (762, 782))
  line((752, 690), (762, 690))
  box(590, 648, 752, 732, [健康与 \ 安全], size: 8pt, radius: 0)
  box(693, 782, 870, 867, [火灾], size: 12pt, radius: 0)

  // Economic 分支：损害 + 价值
  line((1169, 605), (1169, 692))
  line((955, 692), (1312, 692))
  box(955, 648, 1150, 735, [损坏], size: 11pt, radius: 0)
  box(1185, 648, 1380, 735, [价值], size: 11pt, radius: 0)
})
