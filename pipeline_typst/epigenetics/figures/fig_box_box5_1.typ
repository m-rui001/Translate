// 图 Box 5.1：花粉有丝分裂与减数分裂不分离导致罕见非整倍体配子/合子（花斑/表观遗传嵌合）
#set page(width: 13cm, height: (13 * 1330 / 1342) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1342
#let H = 1330
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let blue = rgb("#2a6fb0")
#let red = rgb("#d02828")
#let yellow = rgb("#e8c020")
#let pink = rgb("#e04080")
#let cream = rgb("#f0e0b8")
#let cream2 = rgb("#e8d4a8")
#let greenish = rgb("#c8dcc8")

// 文字
#let t(x, y, s, size: 4.7pt, anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: ink, weight: weight, s), anchor: anchor)
}
// 染色体条（顶部着丝粒圆圈 + 分段色带，从上向下）
#let chr(x, top, segs) = {
  let y = top + 8
  for (col, len) in segs {
    draw.rect(P(x - 6, y), P(x + 6, y + len), fill: col, stroke: 0.8pt + ink)
    y += len
  }
  draw.circle(P(x, top), radius: 9 * u, fill: white, stroke: 1.6pt + ink)
}
// 染色体对（A/B 两条同源染色体，画在小椭圆内）
#let pair(x, y, leftFirst: true, w: 46, h: 22) = {
  // 第一条：A-B 或 B-A
  if leftFirst {
    draw.rect(P(x - w, y - h), P(x, y), fill: red, stroke: 1.4pt + ink)
    draw.rect(P(x, y - h), P(x + w, y), fill: blue, stroke: 1.4pt + ink)
    t(x - w / 2, y - 6, "A", size: 4.3pt, weight: "bold")
    t(x + w / 2, y - 6, "B", size: 4.3pt, weight: "bold")
  } else {
    draw.rect(P(x - w, y - h), P(x, y), fill: blue, stroke: 1.4pt + ink)
    draw.rect(P(x, y - h), P(x + w, y), fill: red, stroke: 1.4pt + ink)
    t(x - w / 2, y - 6, "B", size: 4.3pt, weight: "bold")
    t(x + w / 2, y - 6, "A", size: 4.3pt, weight: "bold")
  }
}
// 花粉粒（大椭圆 + 浅色内环）
#let pollen(cx, cy, rx, ry) = {
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: cream, stroke: 2.2pt + ink)
  draw.circle(P(cx, cy), radius: ((rx - 10) * u, (ry - 10) * u), fill: cream2, stroke: 1.2pt + ink)
}
// 弧形箭头
#let carrow(p0, p3, p1, p2) = {
  draw.bezier(P(..p0), P(..p3), P(..p1), P(..p2), stroke: (paint: ink, thickness: 1.4pt), mark: (end: "stealth", scale: 0.95, fill: ink))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 面板 a 底色（浅蓝灰）
  draw.rect(P(0, 0), P(W, 640), fill: rgb("#eef2fa"), stroke: none)

  // ================= 面板 a：小孢子有丝分裂 =================
  t(80, 62, "a", size: 7.7pt, weight: "bold")

  // --- 花粉粒 1：小孢子核（单核） ---
  pollen(232, 325, 182, 262)
  draw.circle(P(232, 330), radius: (135 * u, 58 * u), fill: cream2, stroke: 2pt + ink)
  pair(232, 300)
  pair(232, 345, leftFirst: false)
  draw.line(P(232, 392), P(232, 422), stroke: 2pt + ink)
  t(250, 422, "小孢子核", size: 6.5pt, anchor: "west")

  // 有丝分裂 I 弧箭头
  carrow((322, 108), (550, 96), (390, 62), (500, 62))
  t(455, 46, "有丝分裂 I", size: 6.5pt)

  // --- 花粉粒 2：生殖细胞 + 营养核 ---
  pollen(672, 322, 178, 262)
  // 生殖细胞
  draw.circle(P(672, 162), radius: (96 * u, 82 * u), fill: rgb("#f2d8b0"), stroke: 2pt + ink)
  pair(672, 140, w: 42, h: 20)
  pair(672, 182, leftFirst: false, w: 42, h: 20)
  draw.line(P(672, 246), P(672, 266), stroke: 2pt + ink)
  t(672, 284, "生殖细胞", size: 6.5pt, anchor: "center")
  // 营养核
  draw.circle(P(672, 458), radius: (105 * u, 78 * u), fill: greenish, stroke: 2pt + ink)
  pair(672, 432, w: 42, h: 20)
  pair(672, 470, leftFirst: false, w: 42, h: 20)
  draw.line(P(640, 380), P(640, 350), stroke: 2pt + ink)
  draw.line(P(640, 350), P(645, 350), stroke: 2pt + ink)
  t(672, 338, "营养核", size: 6.5pt, anchor: "center")

  // 有丝分裂 II 弧箭头
  carrow((772, 96), (950, 80), (830, 52), (920, 52))
  t(865, 44, "有丝分裂 II", size: 6.5pt)

  // --- 花粉粒 3：两个精细胞 + 营养核 ---
  pollen(1102, 320, 210, 275)
  // 精细胞 1
  draw.circle(P(1090, 142), radius: (90 * u, 68 * u), fill: rgb("#f2d8b0"), stroke: 2pt + ink)
  pair(1090, 116, w: 40, h: 18)
  pair(1090, 152, leftFirst: false, w: 40, h: 18)
  pair(1090, 188, leftFirst: false, w: 40, h: 18)
  // 精细胞 2
  draw.circle(P(1065, 325), radius: (86 * u, 58 * u), fill: rgb("#f2d8b0"), stroke: 2pt + ink)
  pair(1065, 326, w: 40, h: 18)
  // 引线：Sperm cells
  draw.line(P(1160, 182), P(1210, 195), P(1210, 225), stroke: 2pt + ink)
  t(1200, 246, "精细胞", size: 6.5pt, anchor: "west")
  // 营养核
  draw.circle(P(1082, 468), radius: (94 * u, 72 * u), fill: greenish, stroke: 2pt + ink)
  pair(1082, 442, w: 40, h: 18)
  pair(1082, 480, leftFirst: false, w: 40, h: 18)

  // ================= 面板 b：减数分裂不分离 =================
  draw.rect(P(0, 640), P(W, H), fill: rgb("#f2f5fc"), stroke: none)
  t(80, 682, "b", size: 7.7pt, weight: "bold")

  // 亲本染色体（相互易位杂合子）
  chr(306, 686, ((blue, 32), (yellow, 32), (blue, 66)))
  chr(356, 686, ((red, 32), (blue, 32), (red, 66)))
  chr(410, 686, ((red, 60), (red, 70)))
  chr(462, 686, ((blue, 28), (yellow, 34), (blue, 68)))
  t(370, 842, "雄性", size: 7.3pt)

  chr(672, 686, ((blue, 36), (red, 94)))
  chr(722, 686, ((red, 30), (blue, 36), (red, 64)))
  chr(772, 686, ((red, 60), (red, 70)))
  chr(822, 686, ((blue, 34), (red, 96)))
  t(705, 842, "雌性", size: 7.3pt)

  t(565, 726, "交配", size: 7.3pt)
  t(922, 706, "相互易位", size: 7.3pt, anchor: "west")
  t(922, 734, "杂合子", size: 7.3pt, anchor: "west")
  // 粉色箭头 + 不分离
  draw.line(P(565, 745), P(565, 798), stroke: (paint: pink, thickness: 1.6pt), mark: (end: "stealth", scale: 0.95, fill: pink))
  t(565, 848, "不分离", size: 7.3pt)

  // 精子（左：带尾部）
  draw.bezier(P(175, 895), P(330, 900), P(230, 880), P(270, 908), stroke: 2pt + ink)
  draw.bezier(P(230, 898), P(330, 935), P(260, 875), P(300, 920), stroke: 2.6pt + ink)
  draw.circle(P(420, 952), radius: (95 * u, 62 * u), fill: rgb("#eef2fa"), stroke: 2pt + ink)
  chr(396, 902, ((blue, 30), (yellow, 30), (blue, 56)))
  chr(442, 902, ((blue, 30), (yellow, 30), (blue, 56)))
  // 卵（右）
  draw.circle(P(730, 952), radius: (96 * u, 64 * u), fill: rgb("#eef2fa"), stroke: 2pt + ink)
  chr(706, 902, ((blue, 34), (red, 78)))
  chr(752, 902, ((red, 55), (red, 80)))
  t(878, 944, "罕见不分离配子", size: 7.3pt, anchor: "west")

  // 粉色箭头 → 合子
  draw.line(P(565, 1030), P(565, 1086), stroke: (paint: pink, thickness: 1.6pt), mark: (end: "stealth", scale: 0.95, fill: pink))
  draw.circle(P(555, 1222), radius: (92 * u, 88 * u), fill: rgb("#eef2fa"), stroke: 2pt + ink)
  chr(512, 1126, ((blue, 30), (yellow, 30), (blue, 60)))
  chr(550, 1126, ((blue, 32), (yellow, 28), (blue, 42)))
  chr(588, 1126, ((red, 34), (blue, 44), (red, 44)))
  chr(626, 1126, ((red, 40), (blue, 30), (red, 68)))
  t(880, 1208, "受精卵", size: 7.7pt, anchor: "west")
})
