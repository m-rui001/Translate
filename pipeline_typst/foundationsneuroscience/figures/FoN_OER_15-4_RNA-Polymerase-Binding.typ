// ============================================================
//  图：RNA 聚合酶的接近性（FoN_OER_15-4_RNA-Polymerase-Binding，1281x535）
//  左：DNA 紧密缠绕组蛋白，RNA 聚合酶不能结合，无转录；
//  右：解旋后松弛缠绕，RNA 聚合酶（及转录因子）结合并启动转录。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 535 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// RNA 聚合酶（淡蓝圆角块）+ 三个转录因子小圆
#let rnap(cx, cy, w: 120, h: 60) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), radius: 0.28, fill: rgb("#cfe6ee"), stroke: 1.5pt + rgb("#5a8a9a"))
  draw.circle(P(cx - w / 2 + 8, cy - 6), radius: 0.14, fill: PURPLE, stroke: 0.9pt + black)
  draw.circle(P(cx - w / 2 + 24, cy - 14), radius: 0.14, fill: GREEN, stroke: 0.9pt + black)
  draw.circle(P(cx - w / 2 + 24, cy + 8), radius: 0.14, fill: rgb("#2f6fc0"), stroke: 0.9pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 535), fill: white, stroke: none)

  // ---------- 左：紧密缠绕 ----------
  T(P(290, 40), [紧密缠绕], size: 10.5pt)
  T(P(330, 75), [聚合酶无法接近], size: 10.5pt)
  // 四个核小体聚成团
  nuc(u, 270, 180, w: 104, h: 52)
  nuc(u, 380, 180, w: 104, h: 52)
  nuc(u, 270, 250, w: 104, h: 52)
  nuc(u, 380, 250, w: 104, h: 52)
  // 未被结合的 RNA 聚合酶与箭头
  rnap(470, 330, w: 130, h: 58)
  ARR(P(400, 270), P(440, 330), stroke: 1.2pt + black, scale: 0.5)
  T(P(350, 400), [RNA 聚合酶不能结合;], size: 10.5pt)
  T(P(350, 435), [无基因转录], size: 10.5pt)

  // ---------- 中间：解旋/复旋箭头 ----------
  T(P(880, 100), [解旋], size: 10.5pt)
  draw.line(P(790, 130), P(960, 130), stroke: 3.5pt + black)
  draw.line(..(P(955, 115), P(990, 130), P(955, 145)), close: true, fill: black, stroke: none)
  draw.line(P(960, 160), P(790, 160), stroke: 3.5pt + black)
  draw.line(..(P(795, 145), P(760, 160), P(795, 175)), close: true, fill: black, stroke: none)
  T(P(880, 195), [重新缠绕], size: 10.5pt)

  // ---------- 右：松弛缠绕 ----------
  T(P(1130, 40), [松散缠绕], size: 10.5pt)
  T(P(1130, 75), [聚合酶可接近], size: 10.5pt)
  nuc(u, 1080, 230, w: 104, h: 52)
  nuc(u, 1230, 230, w: 104, h: 52)
  // 连接 DNA 线
  draw.line(P(1135, 230), P(1170, 230), stroke: 1.6pt + black)
  draw.line(P(990, 250), P(1025, 235), stroke: 1.6pt + black)
  draw.line(P(1280, 225), P(1300, 215), stroke: 1.6pt + black)
  // 结合的 RNA 聚合酶
  rnap(1140, 290, w: 130, h: 58)
  T(P(1140, 390), [RNA 聚合酶结合;], size: 10.5pt)
  T(P(1140, 425), [基因转录发生], size: 10.5pt)
})
