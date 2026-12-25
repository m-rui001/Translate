// =====================================================================
// 图 6.3  过程挖掘的流程树 / 网（BPMN 可视化）
// 原图：fig_6_3.png（1032×386 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1032
#let H = 386
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let blue-fill = rgb("#dbe7f6")
#let blue-stroke = rgb("#2f5d8c")
#let tan-fill = rgb("#f7ecd4")
#let tan-stroke = rgb("#b58b3a")

#canvas({
  draw.rect(P(0, 0), P(1032, 386), fill: white, stroke: none)
  let act(x1, y1, x2, y2, t) = {
    draw.rect(P(x1, y1), P(x2, y2), fill: blue-fill, stroke: 1.1pt + blue-stroke, radius: 3pt)
    draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: 9pt, t), anchor: "center")
  }
  let dia(cx, cy, t, r: 24) = {
    draw.line(P(cx, cy - r), P(cx + r, cy), P(cx, cy + r), P(cx - r, cy), close: true, fill: tan-fill, stroke: 1.1pt + tan-stroke)
    draw.content(P(cx, cy), text(size: 12pt, weight: "bold", t), anchor: "center")
  }
  let arr(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 0.9pt + black, mark: (end: ">", fill: black, scale: 0.42))
  let arr2(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 0.9pt + black, mark: (end: ">", fill: black, scale: 0.42))

  // 活动框（136×44，中文标签居中）
  act(10, 318, 178, 362, [登记请求])
  act(310, 12, 495, 56, [彻底检查])
  act(310, 102, 495, 146, [随意检查])
  act(310, 192, 495, 236, [核对票据])
  act(310, 336, 505, 380, [重新发起请求])
  act(520, 280, 690, 324, [决定])
  act(700, 42, 890, 86, [拒绝请求])
  act(820, 160, 1010, 204, [支付补偿])

  // 排他与并行网关
  dia(250, 344, [×]); dia(250, 214, [+]); dia(250, 84, [×])
  dia(570, 84, [×]); dia(570, 214, [+]); dia(790, 300, [×])
  dia(790, 178, [×]); dia(940, 64, [×])

  // 开始与结束事件
  draw.circle(P(94, 208), radius: 14 * u, fill: white, stroke: 2pt + rgb("#5a9a55"))
  draw.circle(P(1006, 64), radius: 14 * u, fill: rgb("#e6d6a8"), stroke: 2pt + rgb("#b58b3a"))

  // 主干连线
  arr(94, 222, 94, 316)
  arr(178, 340, 224, 344)

  // 登记网关：向上到并行，向右到重新发起
  arr(250, 318, 250, 240)
  arr(274, 344, 308, 356)

  // 并行网关 1：向上到排他，向右到核对票据
  arr(250, 190, 250, 110)
  arr(274, 214, 308, 214)

  // 排他网关 1：两条审查分支
  arr2(((274, 80), (290, 80), (290, 36), (308, 36)))
  arr2(((274, 88), (290, 88), (290, 124), (308, 124)))

  // 两条审查分支汇入排他网关 2
  arr2(((495, 36), (535, 36), (535, 68), (548, 80)))
  arr2(((495, 124), (535, 124), (535, 100), (548, 88)))

  // 核对票据 → 并行网关 2
  arr(495, 214, 544, 214)
  // 排他网关 2 → 并行网关 2
  arr(570, 108, 570, 190)
  // 并行网关 2 → 决定
  arr(570, 238, 570, 278)

  // 决定 → 排他网关 3
  arr(690, 302, 764, 300)
  // 排他网关 3 → 向上到排他网关 4；向下折返重新发起请求
  arr(790, 276, 790, 204)
  arr2(((790, 324), (790, 358), (508, 358)))

  // 排他网关 4 → 拒绝请求；→ 支付补偿
  arr(790, 154, 790, 110)
  arr(814, 178, 818, 180)
  // 拒绝请求 → 排他网关 5；支付补偿 → 排他网关 5
  arr(890, 64, 914, 64)
  arr2(((940, 160), (940, 90)))
  // 排他网关 5 → 结束
  arr(964, 64, 990, 64)
})
