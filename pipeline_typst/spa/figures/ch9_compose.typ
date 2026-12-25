// =====================================================================
// 图 9.x —— 分配函数复合的二部图示意（原图 ch9_compose.png，960×348 px）
// 左侧上下两段分别表示 f_A 与 f_B（中间一行是共享的中间层节点），
// 右侧给出复合 f_A ∘ f_B 的二部图。每幅图的上排是域元素，下排是值域元素。
// f_A: ●→●, ●→d1, d2→d3, d3→d3；f_B: ●→●, ●→d1, d1→d1, d3→d1, d3→d2。
// 复合后：●→●, ●→d1, d2→d1, d2→d2, d3→d1, d3→d2。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16.0
#let PW = 960
#let PH = 348
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let dot(cx, cy) = draw.circle(P(cx, cy), radius: 5.2 * u, fill: black, stroke: none)
#let arr(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.2pt,
  mark: (end: "stealth", fill: black, scale: 1.5))

// 左花括号：用于将 f_A / f_B 的层段括起
#let lbrace(x, y0, y1) = {
  let mid = (y0 + y1) / 2
  draw.line(P(x + 6, y0), P(x, y0 + 8), stroke: 1pt)
  draw.line(P(x, y0 + 8), P(x, mid - 7), stroke: 1pt)
  draw.bezier(P(x, mid - 7), P(x - 7, mid), P(x, mid - 2), P(x - 4, mid), stroke: 1pt)
  draw.bezier(P(x - 7, mid), P(x, mid + 7), P(x - 4, mid), P(x, mid + 2), stroke: 1pt)
  draw.line(P(x, mid + 7), P(x, y1 - 8), stroke: 1pt)
  draw.line(P(x, y1 - 8), P(x + 6, y1), stroke: 1pt)
}

// 在指定三列（dot, d1, d2, d3）与两行之间画节点标签
#let row(xs, y, show-dot: true) = {
  if show-dot { dot(xs.at(0), y) }
  for i in range(1, 4) {
    draw.content(P(xs.at(i), y), text(size: 14pt)[$d_#i$], anchor: "center")
  }
}

// 画一组边：a/b 为 (行 y, 列下标)
#let edges(xs, a-y, b-y, pairs) = {
  for p in pairs {
    // 边从源节点坐标到目标节点坐标，略微缩短以留出箭头头部
    let x0 = xs.at(p.at(0)); let x1 = xs.at(p.at(1))
    let y0 = p.at(2) * 1.0
    let y1 = p.at(3) * 1.0
    arr((x0, y0), (x1, y1))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ============ 左侧：f_A 与 f_B 两个二部图段 ============
  let xs = (144, 227, 312, 397)

  // 三行节点
  row(xs, 45)
  row(xs, 172)
  row(xs, 300)

  // ---- f_A：上排 → 中排（箭头止于目标标签上方，避免压字）----
  arr((144, 51), (144, 166))             // ●→●
  arr((151, 52), (220, 158))             // ●→d1
  arr((319, 52), (390, 158))             // d2→d3
  arr((397, 52), (397, 158))             // d3→d3

  // ---- f_B：中排 → 下排 ----
  arr((144, 178), (144, 294))            // ●→●
  arr((227, 178), (227, 294))            // d1→d1
  arr((390, 178), (234, 294))            // d3→d1
  arr((397, 178), (319, 294))            // d3→d2

  // 左侧花括号与标签 f_A、f_B
  lbrace(80, 32, 166)
  draw.content(P(68, 104), text(size: 15pt)[$f_A$], anchor: "center")
  lbrace(80, 172, 304)
  draw.content(P(68, 236), text(size: 15pt)[$f_B$], anchor: "center")

  // ============ 右侧：复合 f_A ∘ f_B ============
  let xs2 = (654, 737, 822, 907)
  row(xs2, 45)
  row(xs2, 300)

  arr((654, 51), (654, 294))             // ●→●
  arr((661, 52), (731, 286))             // ●→d1
  arr((822, 52), (742, 286))             // d2→d1
  arr((822, 52), (822, 286))             // d2→d2
  arr((907, 52), (743, 286))             // d3→d1
  arr((907, 52), (823, 286))             // d3→d2

  // 复合的左侧大花括号与标签 f_A ∘ f_B
  lbrace(612, 28, 316)
  draw.content(P(555, 178), text(size: 15pt)[$f_A compose f_B$], anchor: "center")
})
