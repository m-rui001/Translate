// =====================================================================
// 图 4.32 —— 分次放疗中为抵消再增殖所需追加的剂量
// 原图：pipeline_typst/radiobiology/figures/fig_4.32.png（617×350 px）
// 紫实线：小鼠皮肤（早期反应）；紫虚线：大鼠脊髓（晚期反应）。
// 横轴为总治疗时间（0–70 天），纵轴为追加剂量（Gy）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let u = W / 617
#set page(width: W * 1cm, height: 350 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-purp = rgb(140, 55, 140)

#context canvas({
  draw.rect(P(0, 0), P(617, 350), fill: white, stroke: none)

  // ---------- 标题 ----------
  draw.content(P(190, 22), text(size: 11pt, weight: "bold")[抵消再增殖], anchor: "mid-west")
  draw.content(P(190, 42), text(size: 11pt, weight: "bold")[所需追加剂量], anchor: "mid-west")
  draw.content(P(345, 25), text(size: 11pt, weight: "bold")[早期], anchor: "center")
  draw.content(P(345, 45), text(size: 11pt, weight: "bold")[反应], anchor: "center")
  draw.content(P(520, 25), text(size: 11pt, weight: "bold")[晚期], anchor: "center")
  draw.content(P(520, 45), text(size: 11pt, weight: "bold")[反应], anchor: "center")

  // ---------- 坐标轴与刻度 ----------
  draw.line(P(70, 270), P(600, 270), stroke: 1.6pt + black)
  draw.line(P(70, 180), P(70, 270), stroke: 1.2pt + black)
  for k in range(6) {
    let t = k * 14
    let x = 108 + t / 70 * 492
    draw.line(P(x, 270), P(x, 282), stroke: 1.6pt + black)
    draw.content(P(x, 302), text(size: 11pt)[#t], anchor: "center")
  }
  // y 轴标注（0 与 10）
  draw.content(P(22, 182), text(size: 11pt, weight: "bold")[Gy], anchor: "center")
  draw.line(P(62, 180), P(78, 180), stroke: 1.6pt + black)
  draw.content(P(50, 180), text(size: 11pt)[10], anchor: "mid-east")
  draw.content(P(48, 270), text(size: 11pt)[0], anchor: "mid-east")

  // ---------- 小鼠皮肤（实线） ----------
  let mouse = ((14, 0), (17, 0.8), (20, 3.0), (23, 6.2), (26, 9.2), (29, 11.3), (32, 12.5), (34, 12.8))
  let mp = ()
  for (t, g) in mouse {
    let x = 108 + t / 70 * 492
    let y = 270 - g / 14 * 110
    mp.push(P(x, y))
  }
  draw.line(..mp, stroke: 2.2pt + c-purp)
  draw.content(P(312, 134), text(size: 11pt, weight: "bold")[小鼠], anchor: "center")
  draw.content(P(312, 152), text(size: 11pt, weight: "bold")[皮肤], anchor: "center")

  // ---------- 大鼠脊髓（虚线） ----------
  let rat = ((42, 0), (45, 1.0), (48, 3.2), (51, 6.0), (54, 8.8), (57, 11.2), (60, 12.6), (62, 13.0))
  let rp = ()
  for (t, g) in rat {
    let x = 108 + t / 70 * 492
    let y = 270 - g / 14 * 110
    rp.push(P(x, y))
  }
  for i in range(rp.len() - 1) {
    if calc.rem(i, 2) == 0 {
      draw.line(rp.at(i), rp.at(i + 1), stroke: 2.2pt + c-purp)
    } else {
      // 留空形成虚线段
    }
  }
  draw.content(P(520, 138), text(size: 11pt, weight: "bold")[大鼠], anchor: "center")
  draw.content(P(520, 156), text(size: 11pt, weight: "bold")[脊髓], anchor: "center")
})
