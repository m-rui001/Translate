// =====================================================================
// 图 3.16 —— 四种微核检测体系及其应用
// 原图：pipeline_typst/radiobiology/figures/fig_3.16.png（1248×799 px）
// 左列为细胞类型示意，右列为对应的检测名称横幅与用途说明框。
// 自上而下：CBMN（淋巴细胞/细胞系）、哺乳动物红细胞微核实验、
// 口腔黏膜脱落细胞微核细胞组学实验、其他细胞类型的微核实验。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1248
#set page(width: W * 1cm, height: 799 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * 0.938 * u)

#let c-title = rgb(70, 60, 140)
#let c-band = rgb(200, 200, 210)
#let c-cellbg = rgb(245, 225, 225)
#let c-nuc = rgb(160, 130, 175)

// 检测名称横幅（圆头灰色条）
#let banner(x0, x1, y0, y1, txt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: c-band, stroke: none, radius: 10pt)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: 10pt, fill: c-title)[#txt], anchor: "center")
}
// 说明框（白底黑边 + 圆点列表）
#let infobox(x0, y0, x1, y1, items) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.8pt + black)
  for (i, it) in items.enumerate() {
    let ly = y0 + 32 + i * 21
    draw.circle(P(x0 + 16, ly - 4), radius: 3.5 * u, fill: black, stroke: none)
    draw.content(P(x0 + 32, ly), text(size: 9pt)[#it], anchor: "mid-west")
  }
}
// 细胞类型标签（浅紫底）
#let celllabel(x0, y0, x1, y1, txt, size: 10pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb(225, 215, 228), stroke: none)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: size)[#txt], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(1248, 852), fill: white, stroke: none)

  // ================= 第 1 组：CBMN =================
  banner(520, 1195, 10, 52, [胞质分裂阻断微核细胞组学实验（CBMN）])
  infobox(618, 56, 1244, 160, (
    [测定 DNA 损伤、细胞停滞与细胞毒性],
    [生物监测与生物剂量学研究],
    [遗传毒性研究（#emph[体外]与#emph[体内]）],
  ))
  celllabel(130, 182, 420, 225, [淋巴细胞或细胞系])
  // 细胞示意：粉色圆细胞 + 内部核与染色体、微核
  draw.circle(P(435, 130), radius: 55 * u, fill: rgb(250, 232, 232), stroke: rgb(215, 190, 200) + 0.8pt)
  draw.circle(P(490, 105), radius: 38 * u, fill: none, stroke: (paint: rgb(205, 170, 190), thickness: 1pt, dash: "dashed"))
  draw.circle(P(445, 120), radius: 9 * u, fill: rgb(120, 170, 210), stroke: none)
  draw.line(P(415, 135), P(438, 120), stroke: 2pt + rgb(160, 60, 130))
  draw.line(P(415, 150), P(440, 160), stroke: 2pt + rgb(160, 60, 130))
  draw.circle(P(408, 172), radius: 4 * u, fill: rgb(130, 90, 150), stroke: none)
  // 弧线连接
  let arc(x, y, r, a0, a1) = {
    let pts = ()
    for i in range(11) {
      let a = (a0 + (a1 - a0) * i / 10) * 1deg
      pts.push(P(x + r * calc.sin(a), y - r * calc.cos(a)))
    }
    draw.line(..pts, stroke: 2pt + rgb(60, 50, 110))
  }
  arc(400, 170, 75, -45, 45)

  // ================= 第 2 组：哺乳动物红细胞 =================
  banner(540, 1145, 210, 252, [哺乳动物红细胞微核实验])
  infobox(618, 265, 1244, 370, (
    [测定受试物诱导的细胞遗传学损伤],
    [生物监测与#emph[体内]遗传毒性研究],
  ))
  celllabel(200, 315, 440, 360, [幼稚红细胞])
  // 左列细胞图
  draw.circle(P(105, 140), radius: 50 * u, fill: rgb(232, 232, 232), stroke: rgb(180, 180, 180) + 0.8pt)
  draw.circle(P(108, 148), radius: 22 * u, fill: c-nuc, stroke: none)
  draw.circle(P(40, 232), radius: 62 * u, fill: rgb(205, 190, 215), stroke: rgb(170, 150, 180) + 0.8pt)
  draw.circle(P(60, 215), radius: 20 * u, fill: c-nuc, stroke: none)
  draw.circle(P(20, 245), radius: 16 * u, fill: c-nuc, stroke: none)
  draw.circle(P(60, 270), radius: 7 * u, fill: c-nuc, stroke: none)
  // 心形红细胞簇（粉/绿/紫圆）
  for (cx, cy, r, col) in ((505, 280, 36, rgb(190, 230, 190)), (545, 320, 30, rgb(235, 180, 200)), (590, 300, 38, rgb(205, 190, 220))) {
    draw.circle(P(cx, cy), radius: r * u, fill: col, stroke: 1pt + rgb(150, 140, 170))
    draw.circle(P(cx + 8, cy - 4), radius: 9 * u, fill: rgb(120, 90, 150), stroke: none)
  }
  arc(470, 320, 80, -55, 45)

  // ================= 第 3 组：口腔黏膜细胞 =================
  banner(545, 1150, 435, 480, [口腔黏膜微核细胞组学实验])
  infobox(618, 485, 1244, 620, (
    [测定口腔脱落细胞中的 DNA 损伤、细胞增殖、],
    [细胞分化与细胞死亡],
    [生物监测与#emph[体内]遗传毒性研究],
  ))
  celllabel(255, 455, 530, 500, [口腔上皮], size: 10pt)
  draw.content(P(392, 515), text(size: 10pt)[脱落细胞], anchor: "center")
  // 黏膜细胞团（浅粉椭圆簇）
  for (cx, cy, w, h, ang) in ((540, 500, 40, 20, 20deg), (575, 495, 42, 20, -15deg), (605, 480, 36, 18, 40deg),
    (555, 530, 36, 20, -30deg), (585, 535, 38, 18, 15deg), (545, 470, 30, 18, 10deg), (610, 515, 32, 18, -25deg)) {
    draw.circle(P(cx, cy), radius: (w * u, h * u), fill: rgb(245, 205, 205), stroke: rgb(210, 160, 170) + 0.6pt, angle: ang)
    draw.circle(P(cx + 3, cy), radius: 5 * u, fill: rgb(200, 120, 140), stroke: none)
  }
  // 下方上皮细胞与鼻黏膜细胞
  draw.circle(P(200, 545), radius: (48 * u, 24 * u), fill: rgb(220, 220, 220), stroke: rgb(170, 170, 170) + 0.8pt, angle: -20deg)
  draw.circle(P(196, 540), radius: 10 * u, fill: c-nuc, stroke: none)
  // 纤毛柱状细胞
  draw.rect(P(105, 555), P(145, 670), fill: rgb(220, 220, 220), stroke: rgb(160, 160, 160) + 0.8pt, radius: 3pt)
  for i in range(6) {
    draw.line(P(108 + i * 7, 555), P(108 + i * 7, 530), stroke: 1pt + rgb(160, 160, 160))
  }
  draw.circle(P(125, 615), radius: 11 * u, fill: c-nuc, stroke: none)
  arc(485, 530, 75, -50, 40)

  // ================= 第 4 组：其他细胞类型 =================
  celllabel(145, 655, 410, 700, [鼻黏膜细胞])
  draw.content(P(270, 730), text(size: 10pt)[尿源性细胞], anchor: "center")
  banner(485, 1100, 655, 700, [其他细胞类型的微核实验])
  infobox(618, 710, 1244, 845, (
    [生物监测],
    [#emph[体内]遗传毒性研究],
    [癌症预后],
  ))
  // 细胞团（粉色小圆簇）
  for i in range(28) {
    let a = i * 137deg
    let r = 12 + 6 * i
    let cx = 440 + r * calc.cos(a)
    let cy = 765 + 0.75 * r * calc.sin(a)
    draw.circle(P(cx, cy), radius: (12 * u), fill: rgb(245, 210, 215), stroke: none)
    draw.circle(P(cx, cy), radius: 4 * u, fill: rgb(210, 130, 150), stroke: none)
  }
  arc(390, 765, 70, -50, 40)
})
