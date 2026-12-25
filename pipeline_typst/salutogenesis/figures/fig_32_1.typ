// =====================================================================
// 图 32.1 —— 个案记录（假性连贯感，SOC = 9）（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_32_1.png（1002×682 px）
//
// 打字机排印的访谈摘录卡片：标题 “42. SOC: 9 but fake”，
// 下方一条粗横线，随后 16 行英文正文（右缘照原图裁剪）。
// 使用等宽字体 Courier New；坐标沿用原图像素。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let pw = 1002
#let ph = 682
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Courier New", "Noto Sans SC"), size: 14pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#1A1A1A")
#let mono(body) = text(font: ("Courier New",), size: 14pt, weight: "bold", fill: c-ink, body)

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // ---- 标题 ----
  draw.content(P(55, 44), mono[42.], anchor: "west")
  draw.content(P(200, 44), mono[SOC：], anchor: "west")
  draw.content(P(330, 44), mono[9 但假的], anchor: "west")
  // 标题下划线（约 x=330..542）
  draw.line(P(330, 59), P(542, 59), stroke: stroke(paint: c-ink, thickness: 1.6pt))

  // ---- 粗横线 ----
  draw.line(P(0, 82), P(995, 82), stroke: stroke(paint: c-ink, thickness: 1.8pt))

  // ---- 正文 16 行（左对齐 x=38；行中心 113 → 637）----
  let lines = (
    [这是一个典型的教科书式],
    [假 SOC 案例，与 A 型人格有关。],
    [生活中的一切都被结构化，],
    [建立在“理性决策”之上。],
    [唯一重要的是迎接挑战并],
    [应对它。生活始终充满压力；],
    [他并不希望它变成别的样子。],
    [他太轻易地忽视冲突、失败和],
    [缺点（例如第一家公司、],
    [家庭关系）。但唯一真正暴露],
    [其虚假的，是他谈到未来时——],
    [除了公司眼前的问题，他],
    [对未来没有任何图景。],
    [不过，要检验 SOC 是否如我],
    [所想般僵化，需要更深入的访谈。],
    [这个人不会弯曲，但很可能折断。],
  )
  let ys = (113, 150.5, 185, 218, 254, 289, 326, 362, 397, 429, 465, 500, 534, 570, 601, 637)
  for (i, body) in lines.enumerate() {
    draw.content(P(38, ys.at(i)), mono(body), anchor: "west")
  }
})
