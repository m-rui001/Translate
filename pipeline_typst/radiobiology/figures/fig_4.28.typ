// =====================================================================
// 图 4.28 —— 小鼠晚期肾损伤的等效应数据（分次照射）
// 9–11 周龄小鼠经 3 周分次照射（240 kV X 射线）后的血液活性-总剂量
// 等效应曲线；曲线旁数字为分次数，品红虚线对应单次 16 Gy 等效应。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 1000
#set page(width: W * 1cm, height: 600 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-mag = rgb(170, 50, 150)
#let c-red = rgb(190, 55, 55)

// 坐标：x 0..80 Gy → 90..780；y 0..15 → 520..60
#let gx(v) = 90 + v / 80 * 690
#let gy(a) = 520 - a / 15 * 460

// 等效应曲线
#let curve(pts) = {
  let ps = ()
  for (x, y) in pts { ps.push(P(gx(x), gy(y))) }
  draw.line(..ps, stroke: 1.9pt + black)
  for (x, y) in pts {
    draw.circle(P(gx(x), gy(y)), radius: 5 * u, fill: white, stroke: black + 1.3pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1000, 600), fill: white, stroke: none)

  // ================= 坐标轴 =================
  draw.line(P(90, 60), P(90, 520), P(790, 520), stroke: 1.4pt + black)
  for (t, v) in (("0", 0), ("5", 5), ("10", 10), ("15", 15)) {
    let y = gy(v)
    draw.line(P(82, y), P(90, y), stroke: 1pt + black)
    draw.content(P(76, y), text(size: 10pt)[#t], anchor: "mid-east")
  }
  for (t, v) in (("0", 0), ("20", 20), ("40", 40), ("60", 60), ("80", 80)) {
    let x = gx(v)
    draw.line(P(x, 520), P(x, 528), stroke: 1pt + black)
    draw.content(P(x, 546), text(size: 10pt)[#t], anchor: "center")
  }
  draw.content(P(435, 584), text(size: 12pt)[总剂量 (Gy)], anchor: "center")
  draw.content(P(32, 290), rotate(-90deg, reflow: true, text(size: 12pt)[血液活性（% i.d./ml）]), anchor: "center")

  // ================= 等效应虚线（单次 16 Gy） =================
  draw.line(P(90, gy(4.3)), P(780, gy(4.3)), stroke: (paint: c-mag, thickness: 1.6pt, dash: "dashed"))

  // ================= 各分次等效应曲线 =================
  // 1 次
  curve(((12, 0.4), (13, 1.4), (14, 2.3), (15, 3.0), (15.5, 3.6), (16, 4.3)))
  // 2 次
  curve(((20, 0.5), (21.5, 1.1), (23, 2.2), (24.5, 4.4), (25.8, 6.2), (26.8, 9.8), (27.5, 12.4)))
  // 4 次
  curve(((22.5, 1.0), (26, 1.1), (30, 1.0), (32, 1.1), (33, 3.8), (33.5, 7.5), (34, 11.2)))
  // 8 次
  curve(((33, 0.8), (38, 1.4), (40, 2.8), (41, 4.8), (43, 6.8), (44.5, 8.8), (47, 10.5)))
  // 16 次
  curve(((40, 0.4), (45, 0.6), (50, 1.2), (53, 3.2), (55, 5.8), (57, 7.8), (60, 9.8)))
  // 32 次
  curve(((53, 1.0), (57, 1.7), (60, 2.7), (62, 4.2), (64, 5.2), (66, 7.0), (68, 8.5), (71, 10.8), (74, 13.2)))
  // 64 次
  curve(((62, 1.8), (65, 2.5), (68, 3.7), (71, 5.2), (74, 7.2), (77, 9.5), (80, 11.2)))

  // ================= 分次数标注 =================
  draw.content(P(gx(14.5), gy(3.4)), text(size: 10pt)[1], anchor: "center")
  draw.content(P(gx(24.5), gy(3.4)), text(size: 10pt)[2], anchor: "center")
  draw.content(P(gx(30.5), gy(3.4)), text(size: 10pt)[4], anchor: "center")
  draw.content(P(gx(38.0), gy(3.4)), text(size: 10pt)[8], anchor: "center")
  draw.content(P(gx(48.5), gy(3.4)), text(size: 10pt)[16], anchor: "center")
  draw.content(P(gx(60.0), gy(2.8)), text(size: 10pt)[32], anchor: "center")
  draw.content(P(gx(71.0), gy(2.9)), text(size: 10pt)[64], anchor: "center")

  // ================= 等效应说明与箭头 =================
  draw.content(P(230, 42), text(size: 11pt, fill: c-mag)[等效应相当于单次剂量 16 Gy], anchor: "mid-west")
  draw.line(P(190, 54), P(gx(16), gy(4.3)), stroke: 1.2pt + c-mag)
  draw.line(P(gx(16), gy(4.3)), P(gx(16) - 8, gy(4.3) + 14), stroke: 1.2pt + c-mag)
  draw.line(P(gx(16), gy(4.3)), P(gx(16) - 8, gy(4.3) - 4), stroke: 1.2pt + c-mag)
})