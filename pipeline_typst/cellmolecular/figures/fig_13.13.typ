// =====================================================================
// 图 13.13 —— 氨基酸匮乏对翻译的影响（GCN2 磷酸化 eIF2）（CeTZ 手工重绘）
// 原图：fig_13.13.png（1107×665 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1107
#let H = 665
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let red = rgb("#E01A1A")
#let yellow = rgb("#F0E000")
#let lblue = rgb("#B8D8F0")
#let dblue = rgb("#2A4AE0")
#let orange = rgb("#F0A020")
// 黄色 eIF2 椭圆
#let eif2(x, y, label: "eIF2", pre: "GDP-", sz: 12pt) = {
  draw.rect(P(x - 42, y - 20), P(x + 42, y + 20), radius: 20 * u, fill: yellow, stroke: 1.2pt)
  draw.content(P(x, y), text(size: sz, weight: "bold", fill: ink, label), anchor: "center")
  draw.content(P(x - 48, y), text(size: sz, weight: "bold", fill: ink, pre), anchor: "east")
}
#let eif2b(x, y) = {
  draw.rect(P(x - 38, y - 18), P(x + 38, y + 18), radius: 18 * u, fill: yellow, stroke: 1.2pt)
  draw.content(P(x, y), text(size: 7.81pt, weight: "bold", fill: ink)[eIF2B], anchor: "center")
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(553, 30), text(size: 8.79pt, weight: "bold", fill: ink)[氨基酸缺乏对翻译的影响], anchor: "center")
  // GCN2 kinase 蓝灰色块
  draw.rect(P(310, 55), P(388, 115), fill: lblue, stroke: stroke(paint: dblue, thickness: 1.8pt))
  draw.content(P(349, 75), text(size: 7.81pt, weight: "bold", fill: ink)[GCN2], anchor: "center")
  draw.content(P(349, 100), text(size: 7.81pt, weight: "bold", fill: ink)[激酶], anchor: "center")
  // 上排：GDP-eIF2 → 磷酸化
  eif2(150, 105)
  draw.line(P(230, 105), P(390, 105), stroke: 2.4pt)
  draw.line(P(376, 97), P(392, 105), P(376, 113), stroke: 2.4pt)
  // ATP→ADP 弯箭头
  draw.bezier(P(270, 125), P(290, 145), P(335, 145), P(350, 120), stroke: 2pt)
  draw.content(P(255, 150), text(size: 8.47pt, weight: "bold", fill: red)[ATP], anchor: "center")
  draw.content(P(360, 150), text(size: 8.47pt, weight: "bold", fill: ink)[ADP], anchor: "center")
  draw.content(P(285, 130), text(size: 8.47pt, weight: "bold", fill: ink)[1], anchor: "center")
  eif2(500, 90)
  draw.content(P(575, 100), text(size: 6.51pt, weight: "bold", fill: ink)[-丝氨酸-], anchor: "center")
  draw.content(P(628, 100), text(size: 7.81pt, weight: "bold", fill: red)[P], anchor: "center")
  // 2：磷酸化 eIF2 结合 eIF2B
  draw.line(P(505, 118), P(480, 200), stroke: 2.4pt)
  draw.line(P(486, 190), P(478, 204), P(494, 198), stroke: 2.4pt)
  draw.content(P(460, 160), text(size: 8.47pt, weight: "bold", fill: ink)[2], anchor: "center")
  eif2b(535, 185)
  draw.line(P(500, 175), P(472, 192), stroke: 2pt)
  // 中排：GDP-eIF2-eIF2B 复合
  eif2(330, 200, label: "eIF2", pre: "GDP-")
  eif2b(480, 185)
  draw.content(P(410, 200), text(size: 7.16pt, weight: "bold", fill: ink)[-丝氨酸-], anchor: "center")
  draw.content(P(465, 225), text(size: 9.12pt, weight: "bold", fill: red)[P], anchor: "center")
  // 左侧：GDP-eIF2 磷酸化但没有 eIF2B
  eif2(170, 210, label: "eIF2", pre: "GDP-")
  draw.content(P(255, 210), text(size: 7.16pt, weight: "bold", fill: ink)[-丝氨酸-], anchor: "center")
  draw.content(P(320, 210), text(size: 9.12pt, weight: "bold", fill: red)[P], anchor: "center")
  // 虚线：3
  for k in range(18) {
    let t = k / 17
    draw.circle(P(300 - 80 * calc.sin(t * 3.14159) + 60 * t, 290 + 90 * t), radius: 2 * u, fill: ink, stroke: none)
  }
  draw.content(P(365, 340), text(size: 8.47pt, weight: "bold", fill: ink)[3], anchor: "center")
  // 下排：GDP-eIF2 → GTP-eIF2 交换
  eif2(180, 455)
  draw.line(P(265, 440), P(500, 440), stroke: 2.4pt)
  draw.line(P(486, 432), P(502, 440), P(486, 448), stroke: 2.4pt)
  // GTP → GDP 弯箭头
  draw.bezier(P(300, 460), P(330, 490), P(390, 490), P(415, 460), stroke: 2pt)
  draw.content(P(275, 490), text(size: 9.12pt, weight: "bold", fill: red)[GTP], anchor: "center")
  draw.content(P(425, 490), text(size: 9.12pt, weight: "bold", fill: ink)[GDP], anchor: "center")
  // 红色双斜杠（交换受阻）
  draw.line(P(548, 405), P(575, 465), stroke: stroke(paint: red, thickness: 3.4pt))
  draw.line(P(568, 400), P(595, 460), stroke: stroke(paint: red, thickness: 3.4pt))
  draw.content(P(625, 440), text(size: 9.77pt, weight: "bold", fill: red)[GTP], anchor: "center")
  eif2(700, 440)
  // 右侧说明
  draw.content(P(850, 392), text(size: 5.54pt, weight: "bold", fill: ink)[显著地], anchor: "center")
  draw.content(P(850, 418), text(size: 5.54pt, weight: "bold", fill: ink)[还原的], anchor: "center")
  draw.content(P(850, 444), text(size: 5.54pt, weight: "bold", fill: red)[GTP/GDP], anchor: "center")
  draw.content(P(850, 470), text(size: 5.54pt, weight: "bold", fill: ink)[交换], anchor: "center")
  // 4：弯箭头到三元复合物
  draw.bezier(P(750, 540), P(620, 550), P(500, 555), P(400, 560), stroke: 2pt)
  draw.line(P(412, 552), P(396, 560), P(412, 568), stroke: 2pt)
  draw.content(P(580, 520), text(size: 8.47pt, weight: "bold", fill: ink)[4], anchor: "center")
  // 三元复合物
  draw.content(P(30, 535), text(size: 5.54pt, weight: "bold", style: "italic", fill: ink)[三元性显著降低], anchor: "center")
  draw.content(P(50, 558), text(size: 5.54pt, weight: "bold", style: "italic", fill: ink)[形成的复合物（TC）：], anchor: "center")
  draw.content(P(300, 590), text(size: 7.81pt, weight: "bold", fill: red)[GTP-], anchor: "center")
  eif2(370, 610, label: "eif2", pre: "")
  draw.content(P(430, 590), text(size: 7.16pt, weight: "bold", fill: ink)[CCA-met], anchor: "center")
  // tRNA 图标
  draw.bezier(P(370, 625), P(360, 645), P(370, 660), P(390, 660), stroke: 2pt)
  draw.content(P(370, 665), text(size: 7.16pt, weight: "bold", fill: ink)[UAC], anchor: "center")
  // 5：长箭头到 GCN4
  draw.line(P(470, 610), P(830, 610), stroke: 2.4pt)
  draw.line(P(816, 602), P(832, 610), P(816, 618), stroke: 2.4pt)
  draw.content(P(650, 592), text(size: 8.47pt, weight: "bold", fill: ink)[5], anchor: "center")
  // GCN4 橙黄色块（4 个）
  for (x, y) in ((940, 520), (1070, 520), (940, 590), (1070, 590)) {
    draw.line(P(x, y - 22), P(x + 32, y - 20), P(x + 40, y + 10), P(x + 18, y + 24), P(x - 8, y + 16), P(x - 16, y), close: true, fill: orange, stroke: 1.2pt)
    draw.content(P(x + 14, y), text(size: 7.81pt, weight: "bold", fill: ink)[GCN4], anchor: "center")
  }
  // 底部说明
  draw.content(P(560, 635), text(size: 6.51pt, weight: "bold", fill: ink)[low [TC] favor increased GCN4], anchor: "center")
  draw.content(P(560, 658), text(size: 6.51pt, weight: "bold", fill: ink)[翻译，上调氨基酸合成], anchor: "center")
  
})
