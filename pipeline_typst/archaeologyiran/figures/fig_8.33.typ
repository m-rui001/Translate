// =====================================================================
// 图 8.33 —— 58 号墓（Tomb 58）平面、剖面与随葬陶器
// 原图：figures/fig_8.33.jpg（978×757）
// 左上为墓葬照片（以灰色示意近似），左下为剖面（墓口、填土、骨架），
// 中为墓坑平面与器物位置，右侧为陶器线图 1–8。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 978
#let H = 757
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.6pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#cfcfcf")
#let thin = (paint: ink, thickness: 0.55pt)
#let lw = (paint: ink, thickness: 0.95pt)

#let lab(x, y, s, sz: 7.2pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")
#let pot(x, y, w, h, kind: "罐") = {
  if kind == "罐" {
    draw.line(P(x - w * 0.28, y - h * 0.5), P(x - w * 0.44, y - h * 0.34), P(x - w * 0.5, y), P(x - w * 0.36, y + h * 0.38), P(x - w * 0.16, y + h * 0.5), P(x + w * 0.16, y + h * 0.5), P(x + w * 0.36, y + h * 0.38), P(x + w * 0.5, y), P(x + w * 0.44, y - h * 0.34), P(x + w * 0.28, y - h * 0.5), stroke: lw, fill: rgb("#f7f7f7"), close: true)
    draw.line(P(x - w * 0.28, y - h * 0.5), P(x - w * 0.18, y - h * 0.56), P(x + w * 0.18, y - h * 0.56), P(x + w * 0.28, y - h * 0.5), stroke: lw)
  } else if kind == "碗" {
    draw.line(P(x - w * 0.5, y - h * 0.25), P(x - w * 0.4, y + h * 0.2), P(x - w * 0.18, y + h * 0.45), P(x + w * 0.18, y + h * 0.45), P(x + w * 0.4, y + h * 0.2), P(x + w * 0.5, y - h * 0.25), stroke: lw, fill: rgb("#f7f7f7"), close: true)
    draw.line(P(x - w * 0.5, y - h * 0.25), P(x + w * 0.5, y - h * 0.25), stroke: lw)
  } else {
    draw.line(P(x - w * 0.3, y - h * 0.5), P(x - w * 0.46, y), P(x - w * 0.25, y + h * 0.5), P(x + w * 0.25, y + h * 0.5), P(x + w * 0.46, y), P(x + w * 0.3, y - h * 0.5), stroke: lw, fill: rgb("#f7f7f7"), close: true)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：照片示意 =================
  draw.rect(P(16, 16), P(250, 220), fill: rgb("#8f8474"), stroke: lw)
  draw.line(P(36, 180), P(120, 70), P(210, 120), P(230, 190), close: true, fill: rgb("#c0b09a"), stroke: thin)
  draw.circle(P(140, 110), radius: 18 * u, fill: rgb("#e8e0d0"), stroke: thin)
  draw.line(P(126, 116), P(90, 136), P(54, 150), stroke: (paint: rgb("#e2d8c4"), thickness: 3pt))
  for i in range(5) { draw.line(P(120 - i * 12, 118 + i * 3), P(110 - i * 12, 136 + i * 3), stroke: (paint: rgb("#e2d8c4"), thickness: 1.4pt)) }
  draw.line(P(100, 132), P(74, 94), stroke: (paint: rgb("#e2d8c4"), thickness: 2pt))
  draw.line(P(92, 138), P(58, 168), stroke: (paint: rgb("#e2d8c4"), thickness: 2pt))
  lab(130, 242, "墓 58", sz: 8.4pt)

  // ================= 左下：剖面 =================
  // 墓口/填土
  draw.line(P(20, 300), P(250, 300), stroke: lw)
  draw.line(P(20, 300), P(54, 340), P(86, 380), P(90, 450), P(250, 450), stroke: lw)
  // 分层
  for (y, col) in ((330, rgb("#bdbdbd")), (370, rgb("#d8d8d8")), (410, rgb("#c8c8c8"))) {
    draw.line(P(30 + (y - 300) * 0.5, y), P(250, y), stroke: thin)
  }
  // 骨架剖面
  draw.circle(P(150, 396), radius: 14 * u, fill: gray, stroke: thin)
  draw.line(P(136, 400), P(100, 412), P(70, 420), stroke: (paint: ink, thickness: 3pt))
  lab(130, 472, "0", sz: 6.0pt); lab(210, 472, "1 m", sz: 6.0pt)
  draw.line(P(130, 464), P(230, 464), stroke: lw)

  // ================= 中部：平面 =================
  draw.line(P(310, 350), P(360, 322), P(440, 330), P(470, 380), P(450, 440), P(390, 470), P(330, 450), P(300, 400), close: true, stroke: lw, fill: rgb("#f4f4f4"))
  // 骨架
  draw.circle(P(420, 380), radius: 15 * u, fill: gray, stroke: thin)
  draw.line(P(405, 384), P(370, 398), P(338, 410), stroke: (paint: ink, thickness: 3pt))
  for i in range(5) { draw.line(P(400 - i * 11, 386 + i * 2), P(392 - i * 11, 402 + i * 2), stroke: thin) }
  draw.line(P(378, 396), P(360, 360), P(348, 342), stroke: (paint: ink, thickness: 2pt))
  draw.line(P(372, 402), P(350, 432), P(336, 448), stroke: (paint: ink, thickness: 2pt))
  // 器物位置
  for (x, y, s, r) in ((326, 360, "1", 15), (342, 430, "2", 13), (410, 320, "3", 12), (455, 420, "4", 13), (455, 350, "5", 12), (322, 400, "6", 12), (390, 450, "7", 11), (360, 350, "8", 11)) {
    draw.circle(P(x, y), radius: r * u, fill: rgb("#e8e8e8"), stroke: thin); lab(x, y, s, sz: 6.4pt)
  }

  // ================= 右侧：陶器 1–8 =================
  pot(600, 90, 56, 84, kind: "罐"); lab(600, 150, "1")
  pot(680, 88, 48, 68, kind: "碗"); lab(680, 138, "2")
  pot(760, 92, 52, 80, kind: "罐"); lab(760, 146, "3")
  pot(850, 90, 48, 70, kind: "小"); lab(850, 142, "4")
  pot(610, 240, 54, 76, kind: "罐"); lab(610, 294, "5")
  pot(700, 238, 50, 64, kind: "碗"); lab(700, 286, "6")
  pot(790, 242, 48, 74, kind: "罐"); lab(790, 294, "7")
  pot(880, 242, 44, 62, kind: "碗"); lab(880, 286, "8")

  // 下方大陶罐 1–4（照片对应线图）
  pot(350, 580, 90, 130, kind: "罐"); lab(350, 660, "1")
  pot(500, 578, 80, 100, kind: "碗"); lab(500, 646, "2")
  pot(650, 582, 84, 120, kind: "罐"); lab(650, 656, "3")
  pot(800, 580, 76, 100, kind: "小"); lab(800, 646, "4")
  // 比例尺
  for i in range(0, 5) { draw.rect(P(320 + i * 20, 720), P(340 + i * 20, 726), fill: if calc.even(i) { ink } else { white }, stroke: thin) }
  draw.content(P(420, 708), text(size: 6.4pt)[10 cm], anchor: "center")
})