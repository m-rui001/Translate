// =====================================================================
// 图 6.10 —— 深部肿瘤（宫颈癌）中热疗的额外效应
// 原图：fig_6.10.png（1248×987 px，原图上半为图 6.9 的重复内容）
// 按图题重绘为独立的宫颈癌三项结局：CR、OS、PC（DDHT，2009）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 987
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 人形图标
#let person(cx, top, color) = {
  draw.circle(P(cx, top + 7), radius: 6 * u, fill: color, stroke: none)
  draw.line(P(cx, top + 14), P(cx, top + 34), stroke: (paint: color, thickness: 3.8pt, cap: "round"))
  draw.line(P(cx, top + 34), P(cx - 6, top + 51), stroke: (paint: color, thickness: 2.6pt, cap: "round"))
  draw.line(P(cx, top + 34), P(cx + 6, top + 51), stroke: (paint: color, thickness: 2.6pt, cap: "round"))
  draw.line(P(cx, top + 18), P(cx - 8, top + 27), stroke: (paint: color, thickness: 2.4pt, cap: "round"))
  draw.line(P(cx, top + 18), P(cx + 8, top + 27), stroke: (paint: color, thickness: 2.4pt, cap: "round"))
}
#let row-people(x0, y, n, color) = {
  for i in range(10) {
    let col = if i < n { color } else { rgb("#c8c8c8") }
    person(x0 + i * 21, y, col)
  }
}

#let card(x0, metric, n1, n2, p1, p2, gain) = {
  let wid = 360
  // 标题条
  draw.rect(P(x0, 150), P(x0 + wid, 210), fill: rgb("#f8e8e6"), stroke: none)
  T(x0 + wid / 2, 180, metric, size: 18pt, weight: "bold")
  // 面板
  draw.rect(P(x0, 210), P(x0 + wid, 800), fill: white, stroke: (paint: rgb("#8a5a8a"), thickness: 1.8pt))
  T(x0 + wid / 2, 236, [（DDHT，2009）], size: 9.5pt, fill: rgb("#555555"))
  // 第一行：单纯放疗
  T(x0 + 28, 264, [单纯放疗], size: 10.5pt, anchor: "west", fill: rgb("#555555"), weight: "bold")
  row-people(x0 + 28, 282, n1, rgb("#2a2a2a"))
  T(x0 + 292, 300, [#(p1)%], size: 15pt, weight: "bold", fill: rgb("#2a2a2a"))
  T(x0 + 292, 324, [放疗], size: 9.5pt, fill: rgb("#555555"))
  draw.line(P(x0 + 28, 386), P(x0 + wid - 28, 386), stroke: (paint: rgb("#d0c0d0"), thickness: 1pt, dash: "dashed"))
  // 第二行：放疗 + 热疗
  T(x0 + 28, 422, [放疗 + 热疗], size: 10.5pt, anchor: "west", fill: rgb("#7a2a7a"), weight: "bold")
  row-people(x0 + 28, 440, n2, rgb("#8e3a8e"))
  T(x0 + 292, 458, [#(p2)%], size: 15pt, weight: "bold", fill: rgb("#8e3a8e"))
  T(x0 + 292, 482, [放疗+热疗], size: 9pt, fill: rgb("#6a2a6a"))
  // 底部绝对获益
  draw.line(P(x0 + 28, 552), P(x0 + wid - 28, 552), stroke: (paint: rgb("#c0a8c0"), thickness: 1.2pt))
  T(x0 + wid / 2, 594, [加用热疗的绝对获益], size: 10.5pt, fill: rgb("#555555"))
  T(x0 + wid / 2, 640, [+#(gain) 个百分点], size: 16pt, weight: "bold", fill: rgb("#8e3a8e"))
  T(x0 + wid / 2, 684, [（#(p1)% → #(p2)%）], size: 10.5pt, fill: rgb("#666666"))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部标题条
  draw.rect(P(54, 30), P(1194, 112), fill: rgb("#f6e6e2"), stroke: none)
  draw.rect(P(54, 30), P(520, 112), fill: rgb("#eecfc8"), stroke: none)
  // 子宫/宫颈图标
  draw.circle(P(100, 78), radius: 24 * u, fill: rgb("#e8a8b8"), stroke: rgb("#b06a80") + 1.2pt)
  draw.line(P(82, 62), P(60, 50), stroke: 3pt + rgb("#c07890"))
  draw.line(P(118, 62), P(140, 50), stroke: 3pt + rgb("#c07890"))
  draw.circle(P(60, 50), radius: 7 * u, fill: rgb("#e8a8b8"), stroke: rgb("#b06a80") + 1pt)
  draw.circle(P(140, 50), radius: 7 * u, fill: rgb("#e8a8b8"), stroke: rgb("#b06a80") + 1pt)
  draw.rect(P(92, 98), P(108, 124), fill: rgb("#d890a4"), stroke: none, radius: 4 * u)
  T(165, 58, [宫颈癌（深部肿瘤）中热疗的额外效应], size: 16pt, weight: "bold", anchor: "west")
  T(165, 92, [DDHT 研究（2009）：单纯放疗 vs 放疗 + 热疗], size: 11pt, fill: rgb("#555555"), anchor: "west")

  // 三个结局卡片
  card(54, [CR], 6, 8, 57, 83, 26)
  card(444, [OS], 2, 4, 20, 37, 17)
  card(834, [PC], 4, 6, 37, 56, 19)

  // 底部说明
  T(624, 868, [深部肿瘤（宫颈癌）：在放疗基础上加用热疗，可进一步提高完全缓解（CR）、总生存（OS）], size: 10pt, fill: rgb("#444444"))
  T(624, 898, [与局部控制（PC）。每组 10 个人形图标中，着色个数表示达到该结局的患者比例。], size: 10pt, fill: rgb("#777777"))
})
