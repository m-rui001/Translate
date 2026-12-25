// ============================================================
// 图 2.3 “E 护通”护理服务下单页面截图（矢量重绘）
// 原图：mhealthanthropology/figures/fig2-3.jpg（269×425）
// 说明：重绘顶部导航、护士服务照片（矢量示意）、服务流程时间轴、项目描述与底部预约栏。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 8.1
#let H = W * 425 / 269
#let u = W / 269
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), lang: "zh")

#let P(x, y) = (x * u, -y * u)
// 以屏幕坐标（y 向下）画圆弧
#let arc-pts(cx, cy, r, a0, a1, n: 20) = {
  let pts = ()
  for i in range(n + 1) {
    let t = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push(P(cx + r * calc.cos(t), cy + r * calc.sin(t)))
  }
  pts
}

#context canvas({
  import draw: *
  // 满幅白色底板
  draw.rect(P(0, 0), P(269, 425), fill: white, stroke: none)

  // 顶部栏
  draw.rect(P(0, 0), P(269, 35), fill: rgb("#fbfbfb"), stroke: none)
  draw.line(P(10, 10), P(21, 21), stroke: 1.5pt + luma(25))
  draw.line(P(10, 21), P(21, 10), stroke: 1.5pt + luma(25))
  draw.content(P(134.5, 15), anchor: "center", text(size: 11pt, weight: "bold", fill: luma(20))[E 护通])
  for k in range(3) {
    draw.circle(P(246 + k * 5, 15), radius: 1.5 * u, fill: luma(25), stroke: none)
  }
  // 二级栏：返回 + 标题
  draw.content(P(10, 48), anchor: "west", text(size: 7.4pt, fill: rgb("#666666"))[‹ 返回])
  draw.content(P(134.5, 49), anchor: "center", text(size: 9.8pt, weight: "bold", fill: luma(20))[导尿管更换])
  draw.line(P(0, 60), P(269, 60), stroke: 0.5pt + rgb("#e8e8e8"))

  // 服务照片区域（y 62..168）：护士在病床边查看记录板，矢量示意近似
  draw.rect(P(0, 62), P(269, 168), fill: rgb("#dfe7ea"), stroke: none)
  // 背景床与窗帘
  draw.rect(P(0, 62), P(269, 130), fill: rgb("#cfdde2"), stroke: none)
  draw.rect(P(150, 98), P(269, 168), fill: rgb("#f2f1ec"), stroke: none)
  draw.rect(P(150, 98), P(269, 112), fill: rgb("#e3e8e4"), stroke: none)
  // 病床
  draw.rect(P(120, 135), P(269, 160), fill: rgb("#eef1f0"), stroke: none, radius: 3 * u)
  // 躺卧病人（头部与被子）
  draw.circle(P(192, 128), radius: 9 * u, fill: rgb("#f0cfb4"), stroke: none)
  draw.line(..arc-pts(192, 127, 9.4, 190, 350, n: 14), stroke: 3.0pt + rgb("#5a4638"))
  draw.rect(P(148, 133), P(252, 160), fill: rgb("#bfd6dd"), stroke: none, radius: 5 * u)
  // 护士：深青蓝制服，俯身持记录板
  draw.line(P(44, 108), P(108, 118), stroke: 7pt + rgb("#f4f6f4"))
  draw.line(P(48, 112), P(72, 150), stroke: 6pt + rgb("#f4f6f4"))
  draw.circle(P(32, 96), radius: 10.5 * u, fill: rgb("#f0cfb4"), stroke: none)
  draw.line(..arc-pts(32, 94, 10.5, 180, 360, n: 14), stroke: 5.0pt + rgb("#3b2f28"))
  draw.line(P(26, 128), P(34, 160), stroke: 6pt + rgb("#f4f6f4"))
  draw.line(P(42, 128), P(50, 158), stroke: 6pt + rgb("#f4f6f4"))
  // 记录板
  draw.line(P(92, 118), P(124, 108), stroke: 2.2pt + rgb("#d8c8a8"))
  draw.line(P(94, 121), P(126, 111), stroke: 1.4pt + rgb("#8a7658"))

  // 服务流程标题
  draw.content(P(10, 184), anchor: "west", text(size: 8.2pt, weight: "bold", fill: luma(30))[服务流程])
  // 五步时间轴
  let steps = ("下单", "护士接单", "接受服务", "完成服务", "评价")
  let xs = (26, 75, 124, 173, 222)
  draw.line(P(xs.at(0), 214), P(xs.at(4), 214), stroke: 1.4pt + rgb("#39a37a"))
  for (i, x) in xs.enumerate() {
    draw.circle(P(x, 214), radius: 6.2 * u, fill: white, stroke: 1.4pt + rgb("#39a37a"))
    draw.circle(P(x, 214), radius: 3.0 * u, fill: rgb("#39a37a"), stroke: none)
    draw.content(P(x, 232), anchor: "center", text(size: 6.2pt, fill: rgb("#555555"))[#steps.at(i)])
  }

  // 项目描述
  draw.content(P(10, 262), anchor: "west", text(size: 8.2pt, weight: "bold", fill: luma(30))[项目描述])
  draw.content(P(259, 262), anchor: "east", text(size: 9.0pt, weight: "bold", fill: rgb("#e8564a"))[¥145])
  draw.content(P(10, 283), anchor: "north-west", text(size: 6.2pt, fill: rgb("#666666"))[防止尿路感染，定期更换导尿管。建议每2周更换导尿管一])
  draw.content(P(10, 295), anchor: "north-west", text(size: 6.2pt, fill: rgb("#666666"))[次。])

  // 服务内容（底部露出首行）
  draw.content(P(10, 325), anchor: "west", text(size: 8.2pt, weight: "bold", fill: luma(30))[服务内容])
  draw.rect(P(14, 342), P(255, 370), fill: rgb("#f7f7f7"), stroke: none, radius: 4 * u)
  draw.circle(P(29, 356), radius: 3.6 * u, fill: rgb("#39a37a"), stroke: none)
  draw.line(P(27, 356), P(29, 358), P(32, 354), stroke: 1.0pt + white)
  draw.content(P(42, 356), anchor: "west", text(size: 6.4pt, fill: rgb("#444444"))[护士上门更换导尿管，含无菌操作与健康宣教])

  // 底部固定预约栏
  draw.rect(P(0, 384), P(269, 425), fill: white, stroke: none)
  draw.line(P(0, 384), P(269, 384), stroke: 0.5pt + rgb("#e2e2e2"))
  draw.content(P(14, 404), anchor: "west", text(size: 7.2pt, fill: rgb("#555555"))[服务价格])
  draw.content(P(66, 404), anchor: "west", text(size: 10.5pt, weight: "bold", fill: rgb("#e8564a"))[¥ 145])
  draw.rect(P(128, 393), P(256, 416), fill: rgb("#39a37a"), stroke: none, radius: 12 * u)
  draw.content(P(192, 404.5), anchor: "center", text(size: 8.4pt, fill: white)[立即预约])
})
