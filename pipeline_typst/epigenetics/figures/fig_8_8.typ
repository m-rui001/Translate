// 图 8.8：EZH2 与 JMJD3 拮抗调控 H3K27 甲基化；H3K27M 及 GSKJ4 的影响
#set page(width: 13cm, height: (13 * 510 / 1401) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1401
#let H = 510
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let grey = rgb("#9a9a9a")
#let red = rgb("#d83020")
#let blu = rgb("#3a7ab0")

// 核小体（灰球 + 黑色缠绕 DNA + 灰色尾）
#let nuc(x, y) = {
  for (a, b, c) in (((x - 26, y - 20), (x - 48, y - 42), (x - 28, y - 42)),
                    ((x - 22, y + 26), (x - 44, y + 44), (x - 30, y + 50)),
                    ((x + 24, y + 22), (x + 46, y + 36), (x + 38, y + 44))) {
    draw.bezier(P(..a), P(..b), P(x + 4, y), P(..c), stroke: (paint: grey, thickness: 2.2pt))
  }
  draw.circle(P(x, y), radius: 31 * u, fill: rgb("#d0d0d0"), stroke: 1.6pt + rgb("#888888"))
  draw.circle(P(x - 5, y - 3), radius: 25 * u, fill: rgb("#e2e2e2"), stroke: none)
  draw.bezier(P(x - 26, y + 18), P(x + 7, y - 30), P(x - 36, y - 8), P(x + 16, y - 26), stroke: 2.6pt + ink)
  draw.bezier(P(x + 6, y + 30), P(x + 26, y - 18), P(x - 8, y + 38), P(x + 34, y + 2), stroke: 2.6pt + ink)
}

// 染色质链
#let chain(xs, y) = {
  draw.bezier(P(xs.first() - 36, y + 4), P(xs.last() + 36, y - 4),
    P(xs.at(1), y + 22), P(xs.at(2), y + 16), stroke: 2.6pt + ink)
  for x in xs { nuc(x, y) }
}

// 三球甲基化标记
#let me3(x0, ybase) = {
  for k in range(3) {
    let x = x0 + k * 23
    draw.line(P(x, ybase), P(x, ybase - 12), stroke: 1.8pt + ink)
    draw.circle(P(x, ybase - 21), radius: 8 * u, fill: red, stroke: 1.1pt + rgb("#7a1810"))
  }
}

// 蓝点（H3K27M）
#let bluedot(x, y) = {
  draw.circle(P(x, y), radius: 8 * u, fill: rgb("#4a90c8"), stroke: 1.1pt + ink)
}

// 转录箭头
#let tarrow(x, y0, ytop, x2) = {
  draw.line(P(x, y0), P(x, ytop), P(x2, ytop), stroke: (paint: ink, thickness: 2.6pt), mark: (end: "stealth", scale: 1.0, fill: ink))
}

// 竖向调节箭头（向下红 / 向上蓝）
#let vred(x, y1, y2, lw: 5pt) = {
  draw.line(P(x, y1), P(x, y2), stroke: (paint: red, thickness: lw), mark: (end: "stealth", scale: 1.5, fill: red))
}
#let vblue(x, y1, y2, lw: 5pt) = {
  draw.line(P(x, y1), P(x, y2), stroke: (paint: blu, thickness: lw), mark: (end: "stealth", scale: 1.5, fill: blu))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 垂直虚线分隔
  draw.line(P(442, 10), P(442, 490), stroke: (paint: ink, thickness: 2.4pt, dash: "dashed"))

  // ================= 左：野生型 =================
  chain((30, 128, 228, 328), 82)
  tarrow(340, 92, 38, 392)
  chain((30, 128, 228, 328), 395)
  me3(52, 368)
  me3(165, 368)
  me3(280, 368)
  draw.content(P(80, 306), text(size: 8.4pt, fill: red, "H3K27me3"), anchor: "center")
  // 橙色 T 形
  draw.line(P(313, 300), P(313, 392), stroke: 4pt + rgb("#f08a20"))
  draw.line(P(301, 300), P(325, 300), stroke: 4pt + rgb("#f08a20"))
  tarrow(338, 395, 345, 385)
  // 调节箭头与标签
  vred(172, 185, 315, lw: 5pt)
  draw.content(P(90, 185), text(size: 10pt, weight: "bold", "EZH2"), anchor: "center")
  draw.content(P(80, 232), text(size: 8pt, fill: red, "H3K27"), anchor: "center")
  draw.content(P(80, 266), text(size: 8pt, fill: red, "甲基化"), anchor: "center")
  vblue(210, 310, 180, lw: 4pt)
  draw.content(P(300, 185), text(size: 10pt, weight: "bold", "JMJD3"), anchor: "center")
  draw.content(P(350, 232), text(size: 8pt, fill: blu, "H3K27"), anchor: "center")
  draw.content(P(350, 266), text(size: 8pt, fill: blu, "去甲基化"), anchor: "center")

  // ================= 中：H3K27M =================
  draw.content(P(670, 22), text(size: 10pt, weight: "bold", fill: blu, "H3K27M"), anchor: "center")
  chain((520, 618, 718, 818), 82)
  bluedot(668, 44)
  tarrow(838, 92, 38, 890)
  chain((520, 618, 718, 818), 395)
  bluedot(665, 355)
  tarrow(838, 395, 345, 890)
  // 调节箭头
  vred(665, 185, 315, lw: 5pt)
  vblue(695, 310, 175, lw: 9pt)
  draw.content(P(580, 212), text(size: 10pt, weight: "bold", "EZH2"), anchor: "center")
  draw.content(P(795, 212), text(size: 10pt, weight: "bold", "JMJD3"), anchor: "center")

  // ================= 右：H3K27M + GSKJ4 =================
  draw.content(P(1070, 22), text(size: 10pt, weight: "bold", fill: blu, "H3K27M"), anchor: "center")
  chain((1008, 1108, 1208, 1308), 82)
  bluedot(1158, 44)
  tarrow(1328, 92, 38, 1380)
  chain((1008, 1108, 1208, 1308), 395)
  bluedot(1105, 372)
  bluedot(1220, 372)
  me3(1040, 368)
  me3(1160, 368)
  // 橙色 T 形
  draw.line(P(1228, 300), P(1228, 392), stroke: 4pt + rgb("#f08a20"))
  draw.line(P(1216, 300), P(1240, 300), stroke: 4pt + rgb("#f08a20"))
  tarrow(1350, 395, 345, 1400)
  // 调节箭头
  vred(1075, 185, 340, lw: 10pt)
  vblue(1105, 310, 175, lw: 3pt)
  draw.content(P(980, 212), text(size: 10pt, weight: "bold", "EZH2"), anchor: "center")
  draw.content(P(1255, 198), text(size: 9pt, weight: "bold", "JMJD3"), anchor: "center")
  draw.content(P(1255, 232), text(size: 8.2pt, weight: "bold", "+ GSKJ4"), anchor: "center")
})
