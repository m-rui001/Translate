// =====================================================================
// 图 6.9 —— 热疗联合放疗的临床对照研究结果（黑色素瘤、乳腺癌、HNSCC、肉瘤）
// 原图：fig_6.9.png（1248×594 px）
// 纯 CeTZ 手绘：四个队列卡片（标题条、研究引用、CR/10-y OS、
// 两组各 10 个人形图标与百分比）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 594
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8.5pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 小人图标（头 + 身体 + 四肢）
#let person(cx, top, color) = {
  draw.circle(P(cx, top + 5), radius: 3.4 * u, fill: color, stroke: none)
  draw.line(P(cx, top + 10), P(cx, top + 22), stroke: (paint: color, thickness: 5pt, cap: "round"))
  draw.line(P(cx, top + 22), P(cx - 5, top + 32), stroke: (paint: color, thickness: 2.6pt, cap: "round"))
  draw.line(P(cx, top + 22), P(cx + 5, top + 32), stroke: (paint: color, thickness: 2.6pt, cap: "round"))
  draw.line(P(cx, top + 13), P(cx - 6, top + 18), stroke: (paint: color, thickness: 2.4pt, cap: "round"))
  draw.line(P(cx, top + 13), P(cx + 6, top + 18), stroke: (paint: color, thickness: 2.4pt, cap: "round"))
}

// 一行 10 个人形：前 n 个按主色，其余灰色
#let row-people(x0, y, total, colored, color) = {
  for i in range(total) {
    let col = if i < colored { color } else { rgb("#c8c8c8") }
    person(x0 + i * 25, y, col)
  }
}

// 队列卡片

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左上：Melanoma
  draw.rect(P(104, 20), P(608, 88), fill: rgb("#f5efe8"), stroke: none)
  draw.rect(P(104, 20), P(430, 88), fill: rgb("#e2d2c0"), stroke: none)
  T(148, 46, [黑色素瘤], size: 13pt, weight: "bold")
  draw.circle(P(64, 44), radius: 34 * u, fill: rgb("#f2e6d8"), stroke: rgb("#e0c8b0"))
  draw.circle(P(64, 44), radius: 20 * u, fill: rgb("#4a3a2a"), stroke: none)
  draw.rect(P(124, 100), P(608, 244), fill: white, stroke: (paint: rgb("#8a5a8a"), thickness: 1.6pt))
  T(212, 118, [（Overgaard 等，1995）], size: 9pt, anchor: "west")
  T(474, 118, [CR], size: 10.5pt)
  row-people(150, 138, 10, 6, rgb("#222222"))
  T(438, 150, [35% 放疗], size: 10.5pt, fill: rgb("#888888"), weight: "bold")
  row-people(150, 184, 10, 6, rgb("#8e5a8e"))
  T(438, 196, [62% 放疗+热疗], size: 10.5pt, fill: rgb("#8e3a8e"), weight: "bold")

  // 右上：Breast cancer
  draw.rect(P(704, 20), P(1240, 88), fill: rgb("#f8e8e8"), stroke: none)
  draw.rect(P(704, 20), P(1030, 88), fill: rgb("#efc8c8"), stroke: none)
  T(768, 46, [乳腺癌], size: 13pt, weight: "bold")
  draw.circle(P(664, 44), radius: 32 * u, fill: rgb("#f6dcdc"), stroke: rgb("#e0b0b0"))
  T(664, 44, [BC], size: 9pt, fill: rgb("#c04a4a"))
  draw.rect(P(704, 100), P(1238, 244), fill: white, stroke: (paint: rgb("#8a5a8a"), thickness: 1.6pt))
  T(796, 118, [（Vernon 等，1996）], size: 9pt, anchor: "west")
  T(1096, 118, [CR], size: 10.5pt)
  row-people(730, 138, 10, 6, rgb("#222222"))
  T(1085, 150, [41% 放疗], size: 10.5pt, fill: rgb("#888888"), weight: "bold")
  row-people(730, 184, 10, 6, rgb("#8e5a8e"))
  T(1085, 196, [59% 放疗+热疗], size: 10.5pt, fill: rgb("#8e3a8e"), weight: "bold")

  // 左下：HNSCC
  draw.rect(P(104, 310), P(608, 378), fill: rgb("#f8e8e6"), stroke: none)
  draw.rect(P(104, 310), P(470, 378), fill: rgb("#efd2cc"), stroke: none)
  T(148, 362, [HNSCC], size: 13pt, weight: "bold")
  // 头颈轮廓剪影
  draw.line(P(18, 420), P(28, 380), P(46, 356), P(68, 350), P(86, 360), P(96, 386), P(90, 412), P(84, 430), P(70, 448), P(56, 470), P(56, 512), P(26, 512), P(20, 470), close: true, fill: rgb("#eeeeee"), stroke: rgb("#c8c8c8"))
  // 面中部红蓝高亮
  for (x, y, c) in ((52, 400, "#e04a4a"), (66, 396, "#f2a04a"), (58, 414, "#4a8ad0"), (74, 412, "#e04a4a")) {
    draw.circle(P(x, y), radius: 6 * u, fill: rgb(c), stroke: none)
  }
  draw.rect(P(124, 390), P(608, 534), fill: white, stroke: (paint: rgb("#8a5a8a"), thickness: 1.6pt))
  T(210, 408, [（Huilgol 等，2010）], size: 9pt, anchor: "west")
  T(474, 408, [CR], size: 10.5pt)
  row-people(150, 428, 10, 6, rgb("#222222"))
  T(438, 440, [42.4% 放疗], size: 10.5pt, fill: rgb("#888888"), weight: "bold")
  row-people(150, 474, 10, 6, rgb("#8e5a8e"))
  T(438, 486, [76.6% 放疗+热疗], size: 10.5pt, fill: rgb("#8e3a8e"), weight: "bold")

  // 右下：Sarcoma
  draw.rect(P(704, 310), P(1240, 378), fill: rgb("#f8e8f2"), stroke: none)
  draw.rect(P(704, 310), P(1030, 378), fill: rgb("#e8c8e4"), stroke: none)
  T(768, 358, [肉瘤], size: 13pt, weight: "bold")
  draw.circle(P(664, 354), radius: 30 * u, fill: rgb("#f2d8ee"), stroke: rgb("#d8a8d0"))
  for k in range(6) {
    let a = k * 60deg
    draw.line(P(650, 354), P(678, 354), stroke: (paint: rgb("#c04a9a"), thickness: 2pt))
    draw.line(P(650, 354), P(650 + 28 * calc.cos(a), 354 + 28 * calc.sin(a)), stroke: (paint: rgb("#c04a9a"), thickness: 1.4pt))
  }
  draw.rect(P(704, 390), P(1238, 534), fill: white, stroke: (paint: rgb("#8a5a8a"), thickness: 1.6pt))
  T(796, 408, [（Issels 等，2018）], size: 9pt, anchor: "west")
  T(1096, 408, [10 年 OS], size: 10.5pt)
  row-people(730, 428, 10, 6, rgb("#222222"))
  T(1066, 440, [42.7% NACT], size: 10.5pt, fill: rgb("#888888"), weight: "bold")
  row-people(730, 474, 10, 6, rgb("#8e5a8e"))
  T(1066, 486, [51.3% NACT+RHT], size: 10.5pt, fill: rgb("#8e3a8e"), weight: "bold")
})
