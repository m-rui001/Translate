// =====================================================================
// 图 13.2 —— SRR（具体抵抗资源）的构成（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_13_2.png（1500×872 px）
//
// 上半：A SSR is a { 1..7 服务/设施/活动 } of a
// 下半：{ 1..6 社会主体 } that is activated specifically to
//       { 1..5 应对行为 } a specific stressor
// 底部结论句：and thus prevent tension from being transformed into stress.
// 全图为黑色文字与花括号。坐标沿用原图像素。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let pw = 1500
#let ph = 872
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#141414")
#let brace-stroke = stroke(paint: c-ink, thickness: 1.4pt)

// 花括号（尖角一侧 x-nib，端点一侧 x-tip）
#let brace(x-nib, x-tip, y0, y1, nib-left: true) = {
  let h = y1 - y0
  let ym = (y0 + y1) / 2
  let w = x-tip - x-nib
  let xb = x-nib + w * 0.34
  let dh = h * 0.10
  let dm = h * 0.09
  draw.bezier(P(x-tip, y0), P(xb, y0 + dh), P(xb, y0), P(xb, y0 + dh * 0.25), stroke: brace-stroke)
  draw.line(P(xb, y0 + dh), P(xb, ym - dm), stroke: brace-stroke)
  draw.bezier(P(xb, ym - dm), P(x-nib, ym), P(xb, ym - dm * 0.35), P(x-nib, ym), stroke: brace-stroke)
  draw.bezier(P(x-nib, ym), P(xb, ym + dm), P(x-nib, ym), P(xb, ym + dm * 0.35), stroke: brace-stroke)
  draw.line(P(xb, ym + dm), P(xb, y1 - dh), stroke: brace-stroke)
  draw.bezier(P(xb, y1 - dh), P(x-tip, y1), P(xb, y1 - dh * 0.25), P(xb, y1), stroke: brace-stroke)
}

#let txt(body) = text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 9.5pt, fill: c-ink, body)

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // ---- 上半：SSR 的内容清单 ----
  draw.content(P(284, 177.5), txt[SSR 是一个], anchor: "west")
  brace(477, 562, 8, 357, nib-left: true)
  let ssr-items = (
    [1、服务],
    [2. 基础设施],
    [3. 设施],
    [4. 便利设施],
    [5、结构],
    [6. 活动],
    [7. 等等],
  )
  for (i, body) in ssr-items.enumerate() {
    draw.content(P(563, 37.5 + i * 47), txt(body), anchor: "west")
  }
  brace(890, 806, 8, 357, nib-left: false)
  draw.content(P(913, 178), txt[的一个], anchor: "west")

  // ---- 下半左侧：社会主体清单 ----
  brace(8, 85, 463, 773, nib-left: true)
  let actors = (
    [1. 政府],
    [2. 非政府组织/国际非政府组织],
    [3.帮助机构],
    [4、慈善事业],
    [5. 开发权限],
    [6. 等等],
  )
  for (i, body) in actors.enumerate() {
    draw.content(P(86, 503.5 + i * 46.2), txt(body), anchor: "west")
  }
  brace(564, 479, 463, 773, nib-left: false)

  // ---- 中部连接语 ----
  draw.content(P(684, 573.5), txt[那就是], anchor: "center")
  draw.content(P(684, 620), txt[激活的], anchor: "center")
  draw.content(P(684, 670.5), txt[专门针对], anchor: "center")

  // ---- 下半右侧：行动清单 ----
  brace(794, 879, 463, 773, nib-left: true)
  let actions = (
    [1. 赋予控制权],
    [2.避免],
    [3. 重新解释],
    [4.适应],
    [5. 等等],
  )
  for (i, body) in actions.enumerate() {
    draw.content(P(880, 526.5 + i * 46.2), txt(body), anchor: "west")
  }
  brace(1325, 1241, 463, 773, nib-left: false)

  // ---- 右侧对象 ----
  draw.content(P(1427, 601.5), txt[一个具体的], anchor: "center")
  draw.content(P(1427, 645.5), txt[压力源], anchor: "center")

  // ---- 底部结论句 ----
  draw.content(
    P(682.5, 852),
    txt[从而防止紧张转化为压力。],
    anchor: "center",
  )
})
