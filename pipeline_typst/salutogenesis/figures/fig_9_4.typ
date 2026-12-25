// =====================================================================
// 图 9.4 —— 广义抵抗资源的定义（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_9_4.png（1500×237 px）
//
// 画面为“句子 + 大括号列表”结构：
//   A GRR is a { 1..8 类资源 } characteristic of an { 1..4 层级 }
//   that is effective in { 1..2 行为 } a wide variety of stressors ...
// 蓝色花括号、黑色正文。坐标沿用原图像素。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let pw = 1500
#let ph = 237
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 7.1pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#141414")
#let c-brace = rgb("#70A3D1")
#let brace-stroke = stroke(paint: c-brace, thickness: 1.5pt)

// 花括号：x-nib 为中间尖角一侧，x-tip 为上下端箭头一侧
// nib-left: true 表示“{”（尖角向左）；false 表示“}”（尖角向右）
#let brace(x-nib, x-tip, y0, y1, nib-left: true) = {
  let h = y1 - y0
  let ym = (y0 + y1) / 2
  let w = x-tip - x-nib
  let xb = x-nib + w * 0.32
  let dh = h * 0.12
  let dm = h * 0.16
  let nib(x) = if nib-left { x } else { x }
  // 上端弯钩：尖端 → 竖直主干
  draw.bezier(P(x-tip, y0), P(xb, y0 + dh), P(xb, y0), P(xb, y0 + dh * 0.25), stroke: brace-stroke)
  draw.line(P(xb, y0 + dh), P(xb, ym - dm), stroke: brace-stroke)
  // 中央尖角：主干 → 尖角 → 主干
  draw.bezier(P(xb, ym - dm), P(x-nib, ym), P(xb, ym - dm * 0.35), P(x-nib, ym), stroke: brace-stroke)
  draw.bezier(P(x-nib, ym), P(xb, ym + dm), P(x-nib, ym), P(xb, ym + dm * 0.35), stroke: brace-stroke)
  draw.line(P(xb, ym + dm), P(xb, y1 - dh), stroke: brace-stroke)
  // 下端弯钩：竖直主干 → 尖端
  draw.bezier(P(xb, y1 - dh), P(x-tip, y1), P(xb, y1 - dh * 0.25), P(xb, y1), stroke: brace-stroke)
}

#let txt(body, size: 7.1pt) = text(font: ("Calibri", "Arial", "Noto Sans SC"), size: size, fill: c-ink, body)

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // ---- 左侧引导语与第一个大括号 ----
  draw.content(P(132, 117.5), txt[GRR 是], anchor: "east")
  brace(140, 191, 2, 236, nib-left: true)

  // 八大类资源（左对齐 x=187，8 行等距，中心 30.5 → 207）
  let items1 = (
    [1. 身体方面],
    [2.生化],
    [3. 人工材料],
    [4.认知],
    [5、情绪化],
    [6. 评价态度],
    [7. 人际关系],
    [8. 宏观社会文化],
  )
  for (i, body) in items1.enumerate() {
    draw.content(P(187, 30.5 + i * 25.2), txt(body), anchor: "west")
  }
  brace(506, 455, 2, 236, nib-left: false)

  // ---- 中间连接语与第二个大括号 ----
  draw.content(P(530, 117.5), txt[的特征], anchor: "west")
  brace(729, 767, 63, 178, nib-left: true)
  let items2 = (
    [1. 个人],
    [2.初级组],
    [3.亚文化],
    [4. 社会],
  )
  for (i, body) in items2.enumerate() {
    draw.content(P(772, 82 + i * 26), txt(body), anchor: "west")
  }
  brace(1001, 964, 63, 178, nib-left: false)

  // ---- 右侧连接语与第三个大括号 ----
  draw.content(P(1015, 117.5), txt[这有效于], anchor: "west")
  brace(1219, 1241, 91, 150, nib-left: true)
  let items3 = (
    [1. 回避],
    [2. 战斗],
  )
  for (i, body) in items3.enumerate() {
    draw.content(P(1246, 103.5 + i * 25.5), txt(body), anchor: "west")
  }

  // ---- 底部结论句 ----
  draw.content(
    P(532, 211),
    txt[各种各样的压力源，从而防止紧张转化为压力],
    anchor: "west",
  )
})
