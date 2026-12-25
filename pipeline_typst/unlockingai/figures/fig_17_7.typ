// =====================================================================
// 图 17.7  被动无线监测系统：SDR → Host PC → ES Data Base
// 原图：fig_17_7.png（321×785 px）。三个大灰框 + 图标（SDR 电台、笔记本、
// 数据库圆柱）+ 向下粗灰箭头；框内子功能用圆角小标签。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 8.5
#let u = W / 321
#let H = 785
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")

#canvas({
  draw.rect(P(0, 0), P(321, 785), fill: white, stroke: none)
  let bigbox(y1, y2) = draw.rect(P(18, y1), P(303, y2), fill: white, stroke: 2pt + rgb("#4a4a4a"), radius: 16pt)
  let pill(x1, y1, x2, y2, t) = {
    draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: 1.5pt + rgb("#4a4a4a"), radius: 9pt)
    draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: 13pt, t), anchor: "center")
  }
  let arrow(x, y1, y2) = {
    draw.rect(P(x - 10, y1), P(x + 10, y2 - 14), fill: rgb("#8a8a8a"), stroke: none)
    draw.line(P(x - 20, y2 - 14), P(x, y2), P(x + 20, y2 - 14), close: true, fill: rgb("#8a8a8a"), stroke: none)
  }
  // ---------- SDR ----------
  bigbox(52, 240)
  draw.content(P(160, 114), text(size: 17pt, weight: "bold")[SDR], anchor: "center")
  // 电台图标：机身 + 天线
  draw.rect(P(126, 24), P(194, 56), fill: white, stroke: 2pt + black, radius: 4pt)
  draw.line(P(160, 24), P(160, 2), stroke: 3pt + black)
  draw.circle(P(160, 20), radius: 7 * u, fill: rgb("#c8c8c8"), stroke: 1.2pt + black)
  draw.circle(P(142, 44), radius: 4 * u, fill: black, stroke: black)
  draw.circle(P(176, 44), radius: 4 * u, fill: black, stroke: black)
  pill(42, 136, 100, 178, [ADC])
  pill(194, 136, 268, 178, [AGC])
  pill(42, 192, 100, 234, [FFT])
  pill(154, 192, 278, 234, [LogPwr])
  arrow(160, 242, 286)
  // ---------- Host PC ----------
  bigbox(310, 520)
  // 笔记本图标
  draw.rect(P(120, 276), P(204, 322), fill: white, stroke: 2pt + black, radius: 3pt)
  draw.line(P(108, 328), P(216, 328), stroke: 3pt + black)
  // 屏幕小图表
  draw.line(P(130, 306), P(144, 294), P(156, 302), P(168, 288), P(184, 300), stroke: 1.4pt + black)
  draw.content(P(160, 350), text(size: 17pt, weight: "bold")[主机], anchor: "center")
  pill(26, 372, 294, 424, [频谱聚合])
  pill(62, 436, 262, 488, [机器学习推理])
  arrow(160, 524, 568)
  // ---------- ES Data Base ----------
  bigbox(592, 780)
  // 数据库圆柱
  draw.circle(P(160, 580), radius: 0)
  draw.circle(P(160, 584), radius: 26 * u, fill: white, stroke: 2pt + black)
  draw.line(P(134, 584), P(134, 628), stroke: 2pt + black)
  draw.line(P(186, 584), P(186, 628), stroke: 2pt + black)
  draw.circle(P(160, 628), radius: 26 * u, fill: white, stroke: 2pt + black)
  for k in range(1, 4) {
    let pts = ()
    for i in range(13) {
      let a = i * calc.pi / 12
      pts.push(P(160 - 26 * calc.cos(a), 600 + k * 8))
    }
    draw.line(..pts, stroke: 1.4pt + black)
  }
  draw.content(P(160, 664), text(size: 17pt, weight: "bold")[ES 数据库], anchor: "center")
  pill(44, 682, 284, 728, [元数据存储])
  pill(22, 738, 300, 782, [仪表盘可视化])
})
