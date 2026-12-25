// ============================================================
//  图 15.1（原 ch15_fig1.png） 生命历程中的听力能力轨迹：
//  三条曲线（成年期/儿童青少年期/先天性听力损失），
//  上方橙色为危险因素，下方紫绿为保护因素及其作用时期。
//  原图 1054×686；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1054
#let H = 686
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let blue = rgb("#1f5fa8")
  let orange = rgb("#e07818")
  let green = rgb("#2e8b57")
  let purp = rgb("#7b2f8e")
  let yel = rgb("#f2b705")

  // ---------- 三条听力损失轨迹（先画曲线，后叠标语）----------
  let grey = rgb("#666666")
  curve(((98, 180), (250, 186), (450, 195), (650, 208), (850, 228), (1000, 245)), stroke: st(grey, 1.4pt))
  curve(((98, 265), (300, 268), (500, 278), (700, 296), (850, 316), (1000, 338)), stroke: st(grey, 1.4pt, dash: "dashed"))
  curve(((98, 295), (300, 308), (500, 332), (700, 366), (850, 400), (1000, 432)), stroke: st(grey, 1.4pt, dash: "dotted"))

  // ---------- 风险因素（橙黄渐变条）与向下箭头 ----------
  let rbox(x0, x1, rows) = {
    rect(x0, 20, x1, 42, fill: rgb("#f7c948"), stroke: none)
    rect(x0, 42, x1, 66, fill: rgb("#e8961e"), stroke: none)
    mtext((x0 + x1) / 2, 32, rows, dy: 21, size: 8.8pt, fill: white, weight: "bold")
  }
  rbox(150, 335, ([危险因素], [出生]))
  rbox(405, 602, ([危险因素], [幼儿期]))
  rbox(705, 1022, ([危险因素], [青少年期与成年期]))
  arr((232, 100), (232, 168), ink: orange, t: 2.2pt, scale: 0.5)
  arr((510, 95), (510, 188), ink: orange, t: 2.2pt, scale: 0.5)
  arr((840, 95), (840, 230), ink: orange, t: 2.2pt, scale: 0.5)

  // ---------- 保护因素（紫绿双色条）与向上箭头 ----------
  let pbox(x0, x1, y0, rows) = {
    rect(x0, y0, x1, y0 + 27, fill: purp, stroke: none)
    rect(x0, y0 + 27, x1, y0 + 56, fill: green, stroke: none)
    mtext((x0 + x1) / 2, y0 + 14, rows, dy: 26, size: 8.8pt, fill: white, weight: "bold")
  }
  pbox(66, 250, 490, ([保护因素], [产前]))
  pbox(138, 330, 432, ([保护因素], [围产期]))
  pbox(215, 400, 332, ([保护因素], [幼儿期]))
  pbox(345, 655, 468, ([保护因素], [青少年期与成年期]))
  arr((110, 490), (110, 308), ink: green, t: 2.2pt, scale: 0.5)
  arr((176, 432), (176, 308), ink: green, t: 2.2pt, scale: 0.5)
  arr((300, 332), (300, 292), ink: green, t: 2.2pt, scale: 0.5)
  arr((500, 468), (500, 320), ink: green, t: 2.2pt, scale: 0.5)

  // ---------- 坐标轴 ----------
  ln((82, 600), (1035, 600), stroke: st(c-ink, 1.8pt))
  arr((82, 600), (82, 22), ink: blue, t: 2.4pt, scale: 0.42)
  // 纵轴刻度与数值（0 对应顶端 20，100 对应 103，步长约 83px）
  for (v, yy) in ((100, 103), (200, 186), (300, 269), (400, 352), (500, 435), (600, 518)) {
    ln((76, yy), (88, yy), stroke: st(blue, 1.2pt))
    txt(62, yy, str(v), size: 8.6pt, fill: blue, anchor: "east")
  }
  txt(36, 300, [听力能力], size: 10.8pt, fill: blue, weight: "bold", angle: -90deg)
  // 横轴刻度：年龄 10–80（出生位于 x=207）
  let xts = ((304, [10]), (402, [20]), (499, [30]), (597, [40]), (694, [50]), (792, [60]), (889, [70]), (988, [80]))
  for (xx, lab) in xts {
    ln((xx, 594), (xx, 606), stroke: st(c-ink, 1.2pt))
    txt(xx, 620, lab, size: 8.6pt)
  }
  txt(540, 672, [年龄（岁）], size: 10.4pt, fill: blue, weight: "bold")

  // 左下：受孕 / 出生 两个标签框
  rect(15, 608, 185, 660, fill: white, stroke: st(c-ink, 1.4pt))
  rect(185, 608, 260, 660, fill: white, stroke: st(c-ink, 1.4pt))
  txt(100, 634, [受孕], size: 10.4pt, weight: "bold")
  txt(222, 634, [出生], size: 10.4pt, weight: "bold")

  // ---------- 图例 ----------
  rect(720, 430, 1035, 565, fill: white, stroke: st(c-ink, 1.4pt))
  ln((735, 460), (835, 460), stroke: st(grey, 1.4pt))
  txt(846, 460, [成年期听力损失], size: 8.2pt, anchor: "west")
  ln((735, 493), (835, 493), stroke: st(grey, 1.4pt, dash: "dashed"))
  mtext(846, 484, ([儿童/青少年期], [听力损失]), dy: 19, size: 7.6pt, anchor: "west")
  ln((735, 528), (835, 528), stroke: st(grey, 1.4pt, dash: "dotted"))
  txt(846, 528, [先天性听力损失], size: 8.2pt, anchor: "west")
}, length: 1cm))
