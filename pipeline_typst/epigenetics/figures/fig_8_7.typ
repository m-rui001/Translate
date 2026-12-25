// 图 8.7：PRC2 复合物（SUZ12/EED/EZH2）介导 H3K27me3 与转录抑制；H3K27M 突变使之丧失
#set page(width: 13cm, height: (13 * 536 / 1397) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1397
#let H = 536
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let grey = rgb("#9a9a9a")
#let red = rgb("#d83020")

// 核小体（灰球 + 黑色缠绕 DNA + 灰色尾）
#let nuc(x, y) = {
  // 灰色尾线
  for (a, b, c) in (((x - 28, y - 22), (x - 52, y - 48), (x - 30, y - 46)),
                    ((x - 24, y + 30), (x - 48, y + 50), (x - 34, y + 58)),
                    ((x + 26, y + 26), (x + 50, y + 42), (x + 42, y + 52))) {
    draw.bezier(P(..a), P(..b), P(x + 4, y), P(..c), stroke: (paint: grey, thickness: 2.6pt))
  }
  draw.circle(P(x, y), radius: 35 * u, fill: rgb("#d0d0d0"), stroke: 1.8pt + rgb("#888888"))
  draw.circle(P(x - 6, y - 4), radius: 29 * u, fill: rgb("#e2e2e2"), stroke: none)
  // 黑色 DNA 缠绕双弧
  draw.bezier(P(x - 30, y + 22), P(x + 8, y - 34), P(x - 42, y - 10), P(x + 18, y - 30), stroke: 2.8pt + ink)
  draw.bezier(P(x + 6, y + 34), P(x + 30, y - 20), P(x - 10, y + 42), P(x + 38, y + 2), stroke: 2.8pt + ink)
}

// 染色质链（波浪连接线 + 若干核小体）
#let chain(xs, y) = {
  draw.bezier(P(xs.first() - 42, y + 6), P(xs.last() + 40, y - 4),
    P(xs.at(1), y + 26), P(xs.at(2), y + 18), stroke: 3pt + ink)
  for x in xs { nuc(x, y) }
}

// 三球甲基化标记簇
#let me3(x0, ybase) = {
  for k in range(3) {
    let x = x0 + k * 27
    draw.line(P(x, ybase), P(x, ybase - 16), stroke: 2pt + ink)
    draw.circle(P(x, ybase - 27), radius: 9 * u, fill: red, stroke: 1.2pt + rgb("#7a1810"))
    draw.circle(P(x - 2.5, ybase - 30), radius: 3.5 * u, fill: rgb("#f08070"), stroke: none)
  }
}

// PRC2 复合物（虚线外框 + 三个椭圆）
#let prc2(cx, cy) = {
  draw.circle(P(cx, cy), radius: (150 * u, 100 * u), fill: rgb("#faf0e0"), stroke: (paint: ink, thickness: 1.8pt, dash: "dashed"))
  draw.circle(P(cx - 55, cy + 15), radius: (62 * u, 40 * u), fill: rgb("#f08a20"), stroke: 1.6pt + ink)
  draw.circle(P(cx + 55, cy + 5), radius: (62 * u, 40 * u), fill: rgb("#c8d8f0"), stroke: 1.6pt + ink)
  draw.circle(P(cx, cy + 62), radius: (68 * u, 42 * u), fill: rgb("#e03020"), stroke: 1.6pt + ink)
  draw.content(P(cx - 55, cy + 15), text(size: 11pt, fill: white, rotate(-22deg, reflow: true)[SUZ12]), anchor: "center")
  draw.content(P(cx + 55, cy + 5), text(size: 11pt, "EED"), anchor: "center")
  draw.content(P(cx, cy + 62), text(size: 11pt, fill: white, "EZH2"), anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧：正常 H3K27 =================
  prc2(155, 105)
  chain((105, 295, 470, 610), 355)
  // 甲基化标记
  me3(140, 330)
  me3(285, 330)
  me3(420, 330)
  draw.content(P(310, 252), text(size: 11pt, fill: red, "H3K27me3"), anchor: "center")
  // 复合物 → 甲基化（弯箭头）
  draw.bezier(P(305, 150), P(315, 222), P(330, 165), P(332, 198), stroke: (paint: ink, thickness: 2.2pt), mark: (end: "stealth", scale: 0.9, fill: ink))
  // 橙色 T 形抑制条
  draw.line(P(510, 250), P(510, 350), stroke: 5pt + rgb("#f08a20"))
  draw.line(P(495, 250), P(525, 250), stroke: 5pt + rgb("#f08a20"))
  // 黑色转录箭头
  draw.line(P(565, 350), P(565, 300), P(615, 300), stroke: (paint: ink, thickness: 3pt), mark: (end: "stealth", scale: 1.1, fill: ink))
  draw.content(P(250, 438), text(size: 11pt, weight: "bold", "H3K27"), anchor: "center")

  // ================= 右侧：H3K27M =================
  prc2(920, 105)
  chain((860, 1050, 1250, 1330), 355)
  // 单个蓝色突变标记
  draw.circle(P(1075, 315), radius: 12 * u, fill: rgb("#4a90c8"), stroke: 1.4pt + ink)
  // 复合物 → 甲基化（被红叉阻断）
  draw.bezier(P(1040, 148), P(1056, 224), P(1060, 160), P(1070, 196), stroke: (paint: ink, thickness: 2.2pt), mark: (end: "stealth", scale: 0.9, fill: ink))
  draw.line(P(1048, 188), P(1088, 220), stroke: 3.4pt + rgb("#e02020"))
  draw.line(P(1048, 220), P(1088, 188), stroke: 3.4pt + rgb("#e02020"))
  // 黑色转录箭头（无甲基化，转录开启）
  draw.line(P(1270, 350), P(1270, 240), P(1330, 240), stroke: (paint: ink, thickness: 3pt), mark: (end: "stealth", scale: 1.1, fill: ink))
  draw.content(P(1020, 438), text(size: 11pt, weight: "bold", fill: rgb("#3a6ab0"), "H3K27M"), anchor: "center")
})
