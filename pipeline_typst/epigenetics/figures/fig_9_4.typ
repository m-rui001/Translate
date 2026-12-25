// 图 9.4：NAD 的三条合成途径（Preiss-Handler、犬尿氨酸途径、补救合成途径）
#set page(width: 13cm, height: (13 * 1145 / 1499) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1499
#let H = 1145
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")

// 箭头
#let arr(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: 2.2pt), mark: (end: "stealth", scale: 0.8, fill: ink))
}
// 文字（居中）
#let t(x, y, s, size: 11pt, weight: "regular", anchor: "center") = {
  draw.content(P(x, y), text(size: size, weight: weight, s), anchor: anchor)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 三个区域与标题 =================
  draw.rect(P(120, 25), P(785, 575), radius: 42 * u, fill: rgb("#ece8f4"), stroke: 2.2pt + ink)
  draw.rect(P(825, 25), P(1465, 575), radius: 42 * u, fill: rgb("#e8f0d8"), stroke: 2.2pt + ink)
  draw.rect(P(470, 585), P(1135, 1120), radius: 42 * u, fill: rgb("#dce4f0"), stroke: 2.2pt + ink)
  t(455, 58, "Preiss-Handler 途径", size: 13.5pt, weight: "bold")
  t(1160, 58, "犬尿氨酸途径", size: 13.5pt, weight: "bold")
  t(800, 1090, "补救合成途径", size: 13.5pt, weight: "bold")

  // ================= Preiss-Handler 途径 =================
  t(200, 112, "饮食", size: 12pt)
  arr(212, 132, 280, 175)
  t(365, 190, "烟酸", size: 12.5pt)
  arr(365, 208, 365, 255)
  t(430, 232, "NAPRT", size: 11.5pt, weight: "bold", anchor: "west")
  t(400, 310, "烟酸单核苷酸（NAMN）", size: 11.2pt)
  arr(400, 332, 400, 410)
  t(430, 370, "NMNAT1-3", size: 11.5pt, weight: "bold", anchor: "west")
  t(350, 445, "烟酸腺嘌呤", size: 12.5pt)
  t(350, 493, "二核苷酸（NAAD）", size: 12pt)
  arr(540, 465, 735, 502)
  t(620, 440, "NADS", size: 11.5pt, weight: "bold")

  // ================= 犬尿氨酸途径 =================
  t(1375, 112, "饮食", size: 12pt)
  arr(1360, 130, 1335, 176)
  t(1305, 195, "色氨酸", size: 12.5pt)
  arr(1215, 195, 1145, 195)
  t(1080, 182, "ACMS", size: 12.5pt, weight: "bold")
  arr(1045, 205, 985, 285)
  t(950, 318, "喹啉酸", size: 12.5pt, weight: "bold")
  arr(1110, 200, 1170, 245)
  t(1240, 248, "ACMC", size: 12.5pt, weight: "bold")
  arr(1240, 270, 1240, 296)
  t(1240, 315, "AMS", size: 12.5pt, weight: "bold")
  arr(1270, 332, 1288, 352)
  draw.circle(P(1330, 400), radius: 62 * u, fill: rgb("#f8e0c0"), stroke: 4pt + rgb("#a85a20"))
  t(1330, 377, "TCA", size: 12.5pt)
  t(1330, 423, "循环", size: 12.5pt)
  arr(860, 322, 665, 306)
  t(715, 240, "QAPRT", size: 11.5pt, weight: "bold")

  // ================= NAD 汇合椭圆 =================
  draw.circle(P(810, 540), radius: (108 * u, 42 * u), fill: rgb("#5ab0d8"), stroke: 1.6pt + rgb("#2a7a9a"))
  t(810, 540, "NAD", size: 13pt)

  // ================= 补救合成途径 =================
  // 烟酰胺核糖（NR）支路
  t(560, 1000, "饮食", size: 12pt)
  arr(565, 978, 565, 908)
  t(590, 826, "烟酰胺核糖", size: 11.5pt)
  t(590, 880, "（NR）", size: 11.5pt)
  arr(620, 795, 665, 763)
  // NMN 与 NMNAT
  t(680, 675, "烟酰胺单核苷酸", size: 10.8pt)
  t(680, 735, "（NMN）", size: 10.8pt)
  arr(720, 645, 790, 578)
  t(600, 620, "NMNAT1-3", size: 11.5pt, weight: "bold")
  // 烟酰胺（NAM）支路
  t(1060, 1010, "饮食", size: 12pt)
  arr(1045, 988, 1015, 915)
  t(1015, 830, "烟酰胺", size: 11.5pt)
  t(1015, 884, "（NAM）", size: 11.5pt)
  arr(960, 800, 800, 763)
  t(1005, 770, "NAMPT", size: 10.5pt, weight: "bold")
  // NAD 消耗酶
  t(1000, 620, "NAD 消耗酶", size: 11pt)
  arr(850, 570, 880, 652)
  draw.circle(P(925, 680), radius: (75 * u, 25 * u), fill: rgb("#e87820"), stroke: 1pt + rgb("#555555"))
  t(925, 680, "Sirtuins", size: 8.2pt)
  draw.circle(P(1065, 680), radius: (50 * u, 24 * u), fill: rgb("#c8b8d8"), stroke: 1pt + rgb("#555555"))
  t(1065, 680, "PARP", size: 9pt)
})
