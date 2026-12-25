// =====================================================================
// 图 12.12 —— 细胞核移植克隆实验（CeTZ 手工重绘）
// 原图：fig_12.12.png（1220×1020 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1220
#let H = 1020
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let gray = rgb("#C8C8C8")
#let lpurple = rgb("#D0C8F8")
// 移液管（针 + 管身 + 活塞）
#let pipette(x, y, dir: -1) = {
  // 针
  draw.line(P(x, y - 6), P(x + dir * 130, y - 6), P(x + dir * 130, y + 6), P(x, y + 6), close: true, fill: rgb("#9A9A9A"), stroke: 1pt)
  // 管身
  draw.rect(P(x + dir * 130, y - 16), P(x + dir * 290, y + 16), fill: rgb("#B8B8B8"), stroke: 1pt)
  // 活塞杆
  draw.line(P(x + dir * 290, y), P(x + dir * 330, y), stroke: 2pt)
  // 活塞柄
  draw.rect(P(x + dir * 330, y - 34), P(x + dir * 342, y + 34), fill: white, stroke: 1pt)
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(605, 48), text(size: 9.65pt, weight: "bold", fill: ink)[克隆实验：], anchor: "center")
  // 1. 去除卵细胞核
  draw.circle(P(455, 310), radius: 125 * u, fill: gray, stroke: 1pt)
  pipette(55, 290, dir: 1)
  draw.circle(P(380, 290), radius: 15 * u, fill: rgb("#777777"), stroke: 1pt)
  draw.content(P(60, 400), text(size: 8.73pt, weight: "bold", fill: ink)[1. 抽吸], anchor: "west")
  draw.content(P(60, 455), text(size: 8.73pt, weight: "bold", fill: ink)[去除卵子], anchor: "west")
  draw.content(P(60, 510), text(size: 8.73pt, weight: "bold", fill: ink)[cell #text(style: "italic")[细胞核]], anchor: "west")
  // 2. 取出成体细胞核
  draw.rect(P(680, 235), P(845, 375), radius: 28 * u, fill: gray, stroke: 1pt)
  draw.circle(P(795, 305), radius: 15 * u, fill: lpurple, stroke: 1pt)
  pipette(1005, 305, dir: 1)
  draw.circle(P(915, 305), radius: 15 * u, fill: lpurple, stroke: 1pt)
  draw.content(P(855, 120), text(size: 8.73pt, weight: "bold", fill: ink)[2. 抽吸], anchor: "center")
  draw.content(P(880, 175), text(size: 8.73pt, weight: "bold", fill: ink)[remove #text(style: "italic")[成年人]], anchor: "center")
  draw.content(P(885, 230), text(size: 8.73pt, weight: "bold", fill: ink)[cell #text(style: "italic")[细胞核]], anchor: "center")
  // 3. 注入去核卵细胞
  draw.circle(P(650, 600), radius: 125 * u, fill: gray, stroke: 1pt)
  draw.circle(P(630, 595), radius: 15 * u, fill: lpurple, stroke: 1pt)
  pipette(1250, 595, dir: -1)
  draw.circle(P(825, 595), radius: 15 * u, fill: lpurple, stroke: 1pt)
  draw.content(P(855, 650), text(size: 8.73pt, weight: "bold", fill: ink)[3. 注射成体细胞], anchor: "west")
  draw.content(P(880, 705), text(size: 8.73pt, weight: "bold", fill: ink)[细胞核中], anchor: "west")
  draw.content(P(880, 760), text(size: 8.73pt, weight: "bold", fill: ink)[#text(style: "italic")[去核的] egg], anchor: "west")
  // 虚线箭头 1→3 和 2→3
  for k in range(14) {
    let t = k / 13
    draw.circle(P(450 - 50 * calc.sin(t * 3.14159) + 80 * t, 440 + 110 * t), radius: 2.6 * u, fill: ink, stroke: none)
  }
  draw.line(P(530, 550), P(545, 562), stroke: 2pt)
  draw.line(P(900, 345), P(865, 565), stroke: (paint: ink, thickness: 2.6pt, dash: (4pt, 6pt)))
  draw.line(P(852, 552), P(864, 568), P(876, 550), stroke: 2.6pt)
  // 4. 发育
  draw.content(P(460, 735), text(size: 8.73pt, weight: "bold", fill: ink)[4. 发育], anchor: "center")
  draw.line(P(640, 745), P(640, 835), stroke: (paint: ink, thickness: 2.6pt, dash: (4pt, 6pt)))
  draw.line(P(632, 820), P(640, 837), P(648, 820), stroke: 2.6pt)
  // 底部说明
  draw.content(P(605, 865), text(size: 8.73pt, weight: "bold", fill: ink)[结果：例如，Rho蛋白的正常成体克隆；], anchor: "center")
  draw.content(P(605, 910), text(size: 8.73pt, weight: "bold", fill: ink)[例如，青蛙、绵羊、奶牛的克隆……], anchor: "center")
  draw.content(P(605, 952), text(size: 8.73pt, weight: "bold", fill: ink)[结论：所有细胞的细胞核], anchor: "center")
  draw.content(P(605, 994), text(size: 8.73pt, weight: "bold", fill: ink)[生物体含有相同的基因组。], anchor: "center")
})
