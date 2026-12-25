// =====================================================================
// 图 5.2 —— 广义抵抗资源（GRR）定义的展开（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_5_2.png（1500×844 px）
//
// 与图 9.4 同义、但版式更疏朗：句子与大括号列表分成三行，
// 分别给出 GRR 的八大类、四个层次与两种作用方式。
// 坐标沿用原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let pw = 1500
#let ph = 844
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#141414")
#let brace-stroke = stroke(paint: c-ink, thickness: 1.4pt)

// 花括号：尖角一侧 x-nib，端点一侧 x-tip
#let brace(x-nib, x-tip, y0, y1, nib-left: true) = {
  let h = y1 - y0
  let ym = (y0 + y1) / 2
  let w = x-tip - x-nib
  let xb = x-nib + w * 0.34
  let dh = h * 0.08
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

  // ---- 第一部分：A GRR is a { 八大类 } characteristic of an ----
  draw.content(P(233, 221), txt[GRR 是], anchor: "east")
  brace(434, 463, 5, 477, nib-left: true)
  let items1 = (
    [1. 身体方面],
    [2. 生化方面],
    [3. 人工材料],
    [4. 认知方面],
    [5. 情绪方面],
    [6. 价值—态度方面],
    [7. 人际关系],
    [8. 宏观社会文化],
  )
  let ys1 = (20.5, 77, 136, 193, 255, 313.5, 377.5, 433.5)
  for (i, body) in items1.enumerate() {
    draw.content(P(539, ys1.at(i)), txt(body), anchor: "west")
  }
  brace(1059, 1030, 5, 477, nib-left: false)
  draw.content(P(1141, 191.5), txt[特征，], anchor: "west")
  draw.content(P(1141, 251), txt[属于：], anchor: "west")

  // ---- 第二部分：{ 四个层次 } that is effective in ----
  brace(5, 21, 522, 752, nib-left: true)
  let items2 = (
    [1. 个人],
    [2. 初级群体],
    [3. 亚文化],
    [4. 社会],
  )
  let ys2 = (543, 608, 661, 724.5)
  for (i, body) in items2.enumerate() {
    draw.content(P(95, ys2.at(i)), txt(body), anchor: "west")
  }
  brace(373, 351, 522, 752, nib-left: false)
  draw.content(P(513, 613.5), txt[能有效], anchor: "west")
  draw.content(P(513, 673), txt[做到：], anchor: "west")

  // ---- 第三部分：{ 两种作用 } a wide variety of stressors ----
  brace(827, 842, 577, 702, nib-left: true)
  let items3 = (
    [1. 回避],
    [2. 战斗],
  )
  let ys3 = (611.5, 671.5)
  for (i, body) in items3.enumerate() {
    draw.content(P(926, ys3.at(i)), txt(body), anchor: "west")
  }
  brace(1161, 1146, 577, 702, nib-left: false)
  draw.content(P(1250, 616.5), txt[多种多样的], anchor: "west")
  draw.content(P(1250, 673.5), txt[应激源], anchor: "west")

  // ---- 底部结论句 ----
  draw.content(
    P(134, 825),
    txt[从而防止紧张转化为压力。],
    anchor: "west",
  )
})
