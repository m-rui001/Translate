// 葡萄酒数据聚类热图（13×13，颜色逐格取自原图，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.0 / 640
#let names = ("MalicAcid", "AlcAsh", "NonFlavPhenols", "Hue", "Proa", "OD", "Phenols", "Flav", "Mg", "Alcohol", "Proline", "Ash", "Color")
#let mat = (
(rgb("#4779BA"), rgb("#F7FCD1"), rgb("#F7FCD1"), rgb("#DF342A"), rgb("#FF9E64"), rgb("#F66E49"), rgb("#FC7D50"), rgb("#F06041"), rgb("#FFDC8D"), rgb("#FFEFAC"), rgb("#FFAE6E"), rgb("#FFF7B5"), rgb("#FEFFC6")),
(rgb("#F7FCD1"), rgb("#4779BA"), rgb("#F5FFE7"), rgb("#FF8F5A"), rgb("#FFAE6E"), rgb("#FF8F5A"), rgb("#FE8254"), rgb("#F9774D"), rgb("#FFD789"), rgb("#FF8F5A"), rgb("#EE593E"), rgb("#E3F7FF"), rgb("#FFEE9E")),
(rgb("#F7FCD1"), rgb("#F5FFE7"), rgb("#4779BA"), rgb("#FF9960"), rgb("#F9774D"), rgb("#E33D2E"), rgb("#EE593E"), rgb("#DF342A"), rgb("#FF9960"), rgb("#FFB372"), rgb("#FF8857"), rgb("#FFF7B5"), rgb("#FFF6AA")),
(rgb("#DF342A"), rgb("#FF9960"), rgb("#FF9960"), rgb("#4779BA"), rgb("#F7FCD1"), rgb("#C1E2F4"), rgb("#EEFDF4"), rgb("#CBE0E9"), rgb("#FFE997"), rgb("#FFD789"), rgb("#FEFFC6"), rgb("#FFD789"), rgb("#DF342A")),
(rgb("#FF9E64"), rgb("#FFAE6E"), rgb("#F66E49"), rgb("#F7FCD1"), rgb("#4779BA"), rgb("#D0E7F1"), rgb("#B1D7EC"), rgb("#B1D7EC"), rgb("#FEFFC6"), rgb("#FFF7B5"), rgb("#F9FFDE"), rgb("#FFE997"), rgb("#FFE291")),
(rgb("#F9774D"), rgb("#FF9960"), rgb("#E33D2E"), rgb("#C1E2F4"), rgb("#D0E7F1"), rgb("#4779BA"), rgb("#95C4E3"), rgb("#84B4D9"), rgb("#FFEE9E"), rgb("#FFEE9E"), rgb("#F7FCD1"), rgb("#FFE291"), rgb("#EE593E")),
(rgb("#FC7D50"), rgb("#FE8254"), rgb("#EE593E"), rgb("#EEFDF4"), rgb("#B1D7EC"), rgb("#95C4E3"), rgb("#4779BA"), rgb("#6496CA"), rgb("#FFFFBD"), rgb("#F6F7C5"), rgb("#D5EFF9"), rgb("#FFF6AA"), rgb("#FFD789")),
(rgb("#F06041"), rgb("#F9774D"), rgb("#DF342A"), rgb("#D0E7F1"), rgb("#B1CFE1"), rgb("#84B4D9"), rgb("#6496CA"), rgb("#4779BA"), rgb("#FFFFBB"), rgb("#FEFFC6"), rgb("#DCF4FF"), rgb("#FFF6AA"), rgb("#FFB372")),
(rgb("#FFDC8D"), rgb("#FFD789"), rgb("#FF9960"), rgb("#FFEE9E"), rgb("#FEFFC6"), rgb("#FFEE9E"), rgb("#FFFFBD"), rgb("#FFFCB5"), rgb("#4779BA"), rgb("#F6F7C5"), rgb("#EAECEA"), rgb("#F6F7C5"), rgb("#FFFCB5")),
(rgb("#FFEFAC"), rgb("#FF8857"), rgb("#FFB875"), rgb("#FFD789"), rgb("#FFF6AA"), rgb("#FFEE9E"), rgb("#F7FCD1"), rgb("#FEFFC6"), rgb("#F6F7C5"), rgb("#4779BA"), rgb("#A1CDE7"), rgb("#FFFFBD"), rgb("#CBE0E9")),
(rgb("#FFAE6E"), rgb("#EE593E"), rgb("#FF8857"), rgb("#FEFFC6"), rgb("#F7FCD1"), rgb("#F7FCD1"), rgb("#D5EFF9"), rgb("#DCF4FF"), rgb("#EEFDF4"), rgb("#B1D7EC"), rgb("#4779BA"), rgb("#FFFFC0"), rgb("#F7FCD1")),
(rgb("#FFF7B5"), rgb("#E3F7FF"), rgb("#FFFCB5"), rgb("#FFD789"), rgb("#FFE997"), rgb("#FFE997"), rgb("#FFF6AA"), rgb("#FFEFAC"), rgb("#F6F7C5"), rgb("#FFFFBD"), rgb("#FFFFC0"), rgb("#4779BA"), rgb("#FEFFC6")),
(rgb("#FEFFC6"), rgb("#FFE997"), rgb("#FFF6AA"), rgb("#E33D2E"), rgb("#FFE291"), rgb("#EE593E"), rgb("#FFDC8D"), rgb("#FFAE6E"), rgb("#FFFCB5"), rgb("#CBE0E9"), rgb("#F7FCD1"), rgb("#FEFFC6"), rgb("#4779BA")),
)
#context canvas({
  bg(u, 640, 640)
  for r in range(13) {
    for c in range(13) {
      let x = 12 + c * 30.15; let y = 123 + r * 26.65
      draw.rect(P(u, x, y), P(u, x + 27.3, y + 24.0), fill: mat.at(r).at(c), stroke: 0.4pt + rgb("#C8C8C8"))
    }
  }
  // 右侧行名
  for r in range(13) { txt(u, 416, 123 + r * 26.65 + 12, names.at(r), size: 12pt, anchor: "west") }
  // 底部列名（旋转 90°）
  for c in range(13) { txtr(u, 12 + c * 30.15 + 13, 430, names.at(c), size: 12pt, ang: 90deg) }
  // 左侧/顶部聚类树（示意）
  for r in range(13) { ln(u, 9, 123 + r * 26.65 + 12, 11, 123 + r * 26.65 + 12, stroke: 1pt + black) }
  for c in range(13) { ln(u, 12 + c * 30.15 + 13, 106, 12 + c * 30.15 + 13, 121, stroke: 1pt + black) }
  // 顶部树
  let cx(c) = 12 + c * 30.15 + 13
  for (h, a, b) in ((96, 0, 1), (88, 2, 3), (82, 4, 5), (76, 6, 7), (70, 8, 9), (64, 10, 11), (44, 0, 3), (36, 0, 7), (28, 0, 11), (22, 0, 12)) {
    ln(u, cx(a), h, cx(a), 122, stroke: 1pt + black)
    ln(u, cx(b), h, cx(b), 122, stroke: 1pt + black)
    ln(u, cx(a), h, cx(b), h, stroke: 1pt + black)
  }
  // 左侧树
  let cy(r) = 123 + r * 26.65 + 12
  for (w, a, b) in ((8, 0, 1), (7, 2, 3), (6, 4, 5), (5, 6, 7), (4, 8, 9), (3, 10, 11)) {
    ln(u, w, cy(a), 11, cy(a), stroke: 1pt + black); ln(u, w, cy(b), 11, cy(b), stroke: 1pt + black); ln(u, w, cy(a), w, cy(b), stroke: 1pt + black)
  }
  // 右侧色条 0..1.5（蓝→黄→红）
  let stops = ((71, 121, 186), (177, 207, 225), (255, 255, 191), (255, 237, 160), (252, 141, 89), (227, 26, 28))
  for k in range(0, 100) {
    let t = k / 99; let q = t * 5; let idx = calc.min(4, int(q)); let f = q - idx
    let a = stops.at(idx); let b = stops.at(idx + 1)
    let cc = rgb(int(a.at(0) + (b.at(0) - a.at(0)) * f), int(a.at(1) + (b.at(1) - a.at(1)) * f), int(a.at(2) + (b.at(2) - a.at(2)) * f))
    draw.rect(P(u, 568, 456 - k * 3.4), P(u, 588, 459.4 - k * 3.4), fill: cc, stroke: none)
  }
  for (yy, lab) in ((456, "0"), (421, "0.5"), (386, "1"), (351, "1.5")) {
    txt(u, 596, yy, lab, size: 14pt, anchor: "west")
  }
})
