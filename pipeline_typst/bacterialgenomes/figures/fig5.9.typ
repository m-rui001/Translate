// =====================================================================
// 图 5.9 —— RNAP 中的适应性突变
// 原图：pipeline_typst/bacterialgenomes/figures/fig5.9.png（1571×1022）
// (A) RNAP 结构（蓝色/紫蓝色条带），浅绿色/黄色为适应性突变位点；
// (B)(C) RpoB / RpoC 中突变位点距酶活性位点的距离分布（黑=突变位点，灰=全部蛋白位点）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1571
#set page(width: W * 1cm, height: 1022 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 柱状图：x 位置 5..100 步长 5，两组数值（黑/灰）
#let bars(x0, y0, ys, vals-black, vals-gray, labels-black, labels-gray, xlab) = {
  let bw = 9
  let gap = 1.5
  // 坐标轴
  draw.line(P(x0, y0), P(x0, ys), stroke: 1pt)
  draw.line(P(x0, y0), P(x0 + 760, y0), stroke: 1pt)
  let yv(v) = y0 - v / 25 * (y0 - ys)
  for v in (0, 5, 10, 15, 20, 25) {
    draw.line(P(x0 - 7, yv(v)), P(x0, yv(v)), stroke: 0.8pt)
    draw.content(P(x0 - 12, yv(v)), text(size: 8.2pt)[#v], anchor: "east")
  }
  // x 刻度与标签
  for k in range(0, 20) {
    let xx = x0 + 25 + k * 36
    let lab = 5 + k * 5
    draw.line(P(xx + bw / 2, y0), P(xx + bw / 2, y0 + 5), stroke: 0.8pt)
    draw.content(P(xx + bw / 2, y0 + 20), text(size: 7.1pt)[#lab], anchor: "center")
  }
  // 柱
  for k in range(0, 20) {
    let base = x0 + 25 + k * 36
    let vb = if k < vals-black.len() { vals-black.at(k) } else { 0.0 }
    let vg = if k < vals-gray.len() { vals-gray.at(k) } else { 0.0 }
    // 黑柱在左、灰柱在右
    if vb > 0 {
      draw.rect(P(base, yv(vb)), P(base + bw, y0), fill: rgb("#1a1a1a"), stroke: none)
    }
    if vg > 0 {
      draw.rect(P(base + bw + gap, yv(vg)), P(base + 2 * bw + gap, y0), fill: rgb("#bdbdbd"), stroke: none)
    }
    // 柱顶数字标注
    if k < labels-black.len() and labels-black.at(k) != "" {
      draw.content(P(base + bw / 2, yv(vb) - 14), text(size: 5.6pt)[#(labels-black.at(k))], anchor: "center")
    }
    if k < labels-gray.len() and labels-gray.at(k) != "" {
      draw.content(P(base + 1.5 * bw + gap, yv(vg) - 14), text(size: 5.6pt)[#(labels-gray.at(k))], anchor: "center")
    }
  }
  draw.content(P(x0 + 350, y0 + 58), text(size: 8.6pt)[距酶活性位点的距离（Å）], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(1571, 1022), fill: white, stroke: none)

  // ================= (A) 结构图 =================
  draw.rect(P(500, 8), P(1140, 522), fill: black, stroke: none)
  draw.content(P(518, 28), text(size: 13.5pt, weight: "bold", fill: white)[A], anchor: "north-west")
  draw.content(P(1092, 228), text(size: 10.5pt, fill: white)[rpoB], anchor: "center")
  draw.content(P(556, 386), text(size: 10.5pt, fill: white)[rpoC], anchor: "center")
  draw.content(P(518, 486), text(size: 10.5pt, fill: white)[全部突变], anchor: "north-west")
  // 条带化蛋白示意（rpoC 左侧亮蓝，rpoB 右侧紫蓝；用多段折线卷曲带表示）
  let lightblue = rgb("#2f8fd8")
  let darkblue = rgb("#3b3f9e")
  let lime = rgb("#d8e84a")
  // rpoC 区域（左下至中上）若干卷曲条带
  for (cx, cy, sx, sy, col, n) in (
    (640, 330, 55, 60, lightblue, 7), (700, 250, 60, 80, lightblue, 8), (600, 420, 46, 50, lightblue, 6),
    (760, 360, 50, 60, lightblue, 7), (690, 440, 52, 46, lightblue, 6), (820, 270, 56, 70, lightblue, 8),
    (870, 380, 48, 52, darkblue, 6), (960, 230, 52, 80, darkblue, 8), (990, 350, 46, 56, darkblue, 6),
    (1060, 260, 40, 60, darkblue, 7), (860, 470, 60, 36, darkblue, 5), (780, 160, 40, 50, darkblue, 6),
    (740, 90, 36, 46, darkblue, 5), (650, 150, 40, 40, lightblue, 5),
  ) {
    // 每段画成波浪螺旋线
    let prev = none
    for i in range(n * 8) {
      let t = i / (n * 8)
      let xx = cx + sx * (t - 0.5) + 10 * calc.sin(t * n * 360deg)
      let yy = cy + sy * 0.34 * calc.sin(t * n * 360deg + 40deg)
      if prev != none { draw.line(P(..prev), P(xx, yy), stroke: 2.2pt + col) }
      prev = (xx, yy)
    }
  }
  // 突变位点（黄色小点/短棒散布）
  for k in range(150) {
    let px = 540 + calc.rem(k * 97 + 31, 540)
    let py = 60 + calc.rem(k * 173 + 57, 430)
    // 聚集在中央/右侧区域
    if px > 620 and px < 1080 {
      draw.circle(P(px, py), radius: 1.4pt, fill: lime, stroke: none)
    }
  }
  // 红色活性位点标记
  draw.circle(P(789, 287), radius: 3.2pt, fill: rgb("#c0392b"), stroke: none)

  // ================= (B) RpoB =================
  draw.content(P(30, 540), text(size: 13.5pt, weight: "bold")[B], anchor: "north-west")
  draw.content(P(500, 562), text(size: 11.2pt)[RpoB], anchor: "center")
  draw.content(P(58, 840), text(size: 9.8pt, rotate(-90deg, reflow: true)[位点百分比]), anchor: "center")
  let bb = (1.0, 1.6, 2.0, 12.2, 23.6, 15.6, 11.0, 8.0, 5.1, 2.1, 3.1, 4.0, 7.0, 5.1, 1.0, 1.0, 2.0, 0.2, 0.1, 0.0)
  let bg = (1.2, 3.0, 3.4, 8.0, 9.2, 11.5, 11.4, 12.0, 12.2, 10.6, 8.7, 6.6, 5.1, 4.7, 4.5, 3.1, 2.1, 0.9, 0.5, 0.1)
  let lb = ("", "1", "2", "12", "22", "15", "11", "8", "5", "2", "3", "4", "7", "5", "1", "1", "2", "", "", "")
  let lg = ("4", "28", "32", "62", "101", "112", "137", "138", "148", "130", "87", "66", "51", "47", "45", "31", "21", "2", "", "")
  bars(80, 860, 600, bb, bg, ("", "", "1", "2", "12", "22", "15", "11", "8", "5", "2", "3", "4", "7", "5", "1", "1", "2", "", ""), lg, "")

  // ================= (C) RpoC =================
  draw.content(P(805, 540), text(size: 13.5pt, weight: "bold")[C], anchor: "north-west")
  draw.content(P(1270, 562), text(size: 11.2pt)[RpoC], anchor: "center")
  draw.content(P(833, 840), text(size: 9.8pt, rotate(-90deg, reflow: true)[位点百分比]), anchor: "center")
  let cb = (1.0, 0.3, 2.0, 6.0, 7.0, 9.3, 6.5, 2.2, 5.0, 1.2, 3.1, 2.2, 2.2, 1.0, 0.2, 0.0, 0.0, 0.0, 0.0, 0.0)
  let cg = (2.2, 1.0, 3.0, 4.0, 8.0, 9.2, 11.5, 11.2, 11.6, 10.8, 11.0, 10.7, 9.2, 7.8, 4.8, 2.8, 0.8, 0.5, 0.3, 0.1)
  let lcb = ("", "1", "", "2", "6", "7", "9", "6", "", "5", "1", "3", "2", "2", "2", "1", "", "", "", "")
  let lcg = ("14", "7", "27", "39", "81", "94", "131", "124", "135", "129", "131", "135", "108", "82", "51", "30", "6", "3", "2", "")
  bars(870, 860, 600, cb, cg, lcb, lcg, "")
})
