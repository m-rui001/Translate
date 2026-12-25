// 图 8.10：BRD 蛋白识别乙酰化组蛋白并招募 RNA Pol II；BRD 抑制剂导致转录沉默
#set page(width: 13cm, height: (13 * 432 / 1393) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1393
#let H = 432
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let grey = rgb("#9a9a9a")
#let pink = rgb("#e8a0c8")
#let pink-b = rgb("#8a3a6a")
#let orange = rgb("#e8902a")
#let grn = rgb("#2a9a3a")

// 核小体（灰球 + 黑色缠绕 DNA + 灰色尾）
#let nuc(x, y) = {
  for (a, b, c) in (((x - 26, y - 20), (x - 50, y - 44), (x - 30, y - 44)),
                    ((x - 22, y + 26), (x - 46, y + 44), (x - 32, y + 50)),
                    ((x + 24, y + 22), (x + 46, y + 36), (x + 38, y + 44))) {
    draw.bezier(P(..a), P(..b), P(x + 4, y), P(..c), stroke: (paint: grey, thickness: 2.4pt))
  }
  draw.circle(P(x, y), radius: 32 * u, fill: rgb("#d0d0d0"), stroke: 1.6pt + rgb("#888888"))
  draw.circle(P(x - 5, y - 3), radius: 26 * u, fill: rgb("#e2e2e2"), stroke: none)
  draw.bezier(P(x - 27, y + 19), P(x + 8, y - 30), P(x - 38, y - 8), P(x + 17, y - 27), stroke: 2.7pt + ink)
  draw.bezier(P(x + 6, y + 31), P(x + 27, y - 18), P(x - 8, y + 38), P(x + 35, y + 2), stroke: 2.7pt + ink)
}

// 染色质链
#let chain(xs, y) = {
  draw.bezier(P(xs.first() - 40, y + 4), P(xs.last() + 40, y - 4),
    P(xs.at(1), y + 22), P(xs.at(2), y + 16), stroke: 2.8pt + ink)
  for x in xs { nuc(x, y) }
}

// Ac 标签
#let ac(x, ytop, ybase) = {
  draw.line(P(x, ytop + 12), P(x, ybase - 16), stroke: 1.8pt + rgb("#7a8a9a"))
  draw.rect(P(x - 17, ytop), P(x + 17, ytop + 24), radius: 3 * u, fill: rgb("#8ab8e8"), stroke: 1pt + rgb("#4a6a9a"))
  draw.content(P(x, ytop + 12), text(size: 8pt, "Ac"), anchor: "center")
}

// BRD 粉色圆 + 绿色小方块
#let brd(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: pink, stroke: 1.6pt + pink-b)
  draw.content(P(cx, cy), text(size: 11pt, "BRD"), anchor: "center")
  draw.rect(P(cx - 23, cy + r - 44), P(cx + 23, cy + r - 4), radius: 6 * u, fill: grn, stroke: 1.4pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：BRD 结合乙酰化 → 招募 Pol II =================
  chain((55, 220, 390, 560), 335)
  for x in (100, 268, 455) { ac(x, 250, 310) }
  brd(270, 168, 78)
  // BRD → RNA Pol II 弯箭头
  draw.bezier(P(342, 132), P(426, 160), P(375, 105), P(405, 125), stroke: (paint: ink, thickness: 3pt), mark: (end: "stealth", scale: 1.2, fill: ink))
  draw.rect(P(430, 136), P(590, 236), radius: 14 * u, fill: rgb("#f8e8f0"), stroke: 1.8pt + pink-b)
  draw.content(P(510, 170), text(size: 10.8pt, "RNA"), anchor: "center")
  draw.content(P(510, 212), text(size: 10.8pt, "Pol II"), anchor: "center")
  // 转录箭头
  draw.line(P(355, 330), P(355, 195), P(424, 195), stroke: (paint: ink, thickness: 3.4pt), mark: (end: "stealth", scale: 1.2, fill: ink))

  // ================= 中：+ BRD inhibitor 转换箭头 =================
  draw.line(P(625, 350), P(800, 350), stroke: (paint: ink, thickness: 5pt), mark: (end: "stealth", scale: 1.6, fill: ink))
  draw.content(P(705, 288), text(size: 11pt, "+ BRD 抑制剂"), anchor: "center")
  draw.rect(P(663, 205), P(705, 247), radius: 6 * u, fill: grn, stroke: 1.4pt + ink)

  // ================= 右：抑制剂存在时转录沉默 =================
  chain((875, 1035, 1205, 1355), 340)
  for x in (930, 1090) { ac(x, 255, 315) }
  // 橙色 T 形抑制转录
  draw.line(P(1165, 270), P(1165, 345), stroke: 5pt + orange)
  draw.line(P(1148, 270), P(1182, 270), stroke: 5pt + orange)
  brd(1195, 92, 70)
})
