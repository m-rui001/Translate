// =====================================================================
// 图 13.11 —— 铁调控蛋白（IRP）抑制铁蛋白翻译（CeTZ 手工重绘）
// 原图：fig_13.11.png（1224×982 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1224
#let H = 982
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let green = rgb("#0E8A1A")
#let red = rgb("#E01A1A")
#let yellow = rgb("#F0D000")
#let lgreen = rgb("#8AC87A")
#let pink = rgb("#F0B8E8")
// 40S 小亚基（黄色小块 + 红色 eIFs 三角）
#let small40(x, y) = {
  draw.rect(P(x - 32, y + 10), P(x + 32, y + 58), radius: 18 * u, fill: yellow, stroke: 1.4pt)
  draw.content(P(x, y + 36), text(size: 8.73pt, weight: "bold", fill: ink)[40S], anchor: "center")
  // eIFs 红色小块
  draw.line(P(x - 24, y + 12), P(x - 16, y - 12), P(x, y + 6), close: true, fill: red, stroke: none)
  draw.line(P(x + 12, y + 8), P(x + 30, y - 10), P(x + 36, y + 16), close: true, fill: red, stroke: none)
  draw.content(P(x, y - 22), text(size: 8.73pt, weight: "bold", fill: red)[eIFs], anchor: "center")
}
// 60S 大亚基（黄色半圆）
#let large60(x, y) = {
  draw.arc(P(x, y), start: 180deg, stop: 360deg, radius: 42 * u, fill: yellow, stroke: 1.4pt)
  draw.line(P(x - 42, y), P(x + 42, y), stroke: 1.4pt)
  draw.content(P(x, y + 26), text(size: 8.73pt, weight: "bold", fill: ink)[60S], anchor: "center")
}
// 发夹（茎环）
#let stemloop(x, y, h: 55) = {
  draw.line(P(x - 10, y), P(x - 10, y - h), stroke: 2.4pt)
  draw.line(P(x + 10, y), P(x + 10, y - h), stroke: 2.4pt)
  draw.circle(P(x, y - h - 10), radius: 12 * u, stroke: 2.4pt)
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(612, 45), text(size: 10.48pt, weight: "bold", fill: ink)[特异性抑制铁蛋白多肽合成], anchor: "center")
  draw.content(P(612, 114), text(size: 10.48pt, weight: "bold", fill: ink)[铁调节蛋白（IRP）], anchor: "center")
  // ============ 上半：无 IRP 结合，正常翻译 ============
  draw.content(P(250, 165), text(size: 9.32pt, weight: "bold", fill: ink)[IRP结合元件], anchor: "center")
  draw.line(P(480, 200), P(520, 195), stroke: 1.6pt)
  // mRNA 线
  draw.line(P(35, 285), P(1055, 285), stroke: 3pt)
  stemloop(520, 285, h: 50)
  small40(190, 230)
  // scanning 箭头
  draw.line(P(235, 260), P(610, 260), stroke: 1.6pt)
  draw.line(P(598, 253), P(612, 260), P(598, 267), stroke: 1.6pt)
  draw.content(P(365, 228), text(size: 8.73pt, weight: "bold", fill: ink)[扫描], anchor: "center")
  // 右侧 40S + ORF
  small40(655, 230)
  draw.line(P(692, 190), P(692, 150), P(770, 150), stroke: 2.4pt)
  draw.line(P(756, 142), P(772, 150), P(756, 158), stroke: 2.4pt)
  draw.content(P(890, 155), text(size: 8.73pt, weight: "bold", fill: ink)[翻译起始位点], anchor: "center")
  draw.rect(P(690, 250), P(930, 300), fill: lgreen, stroke: 1.2pt)
  draw.content(P(810, 275), text(size: 8.73pt, weight: "bold", fill: ink)[ORF], anchor: "center")
  draw.content(P(850, 335), text(size: 8.73pt, weight: "bold", fill: ink)[蛋白质], anchor: "center")
  draw.content(P(850, 372), text(size: 8.73pt, weight: "bold", fill: ink)[编码区], anchor: "center")
  // 60S 亚基与虚线箭头
  large60(475, 352)
  for k in range(11) {
    draw.circle(P(540 + k * 12, 360), radius: 2.4 * u, fill: ink, stroke: none)
  }
  draw.line(P(666, 332), P(655, 324), P(668, 316), stroke: 2.4pt)
  // 5' 帽与 3' poly(A)
  draw.content(P(30, 270), text(size: 8.73pt, weight: "bold", fill: green)[5’-m7Gppp], anchor: "west")
  draw.content(P(1070, 270), text(size: 8.73pt, weight: "bold", fill: green)[AAAAAA-3’], anchor: "west")
  draw.content(P(1070, 320), text(size: 8.15pt, weight: "bold", fill: ink)[3’ 多聚腺苷酸尾], anchor: "center")
  draw.content(P(1090, 360), text(size: 8.15pt, weight: "bold", fill: ink)[尾部], anchor: "center")
  draw.content(P(200, 315), text(size: 8.15pt, weight: "bold", fill: ink)[起始], anchor: "center")
  draw.content(P(200, 345), text(size: 8.15pt, weight: "bold", fill: ink)[复合物], anchor: "center")
  // 第一段说明
  draw.content(P(612, 440), text(size: 8.44pt, weight: "bold", fill: ink)[起始复合物扫描至ORF起始位点；招募大（60S）亚基，启动转录。], anchor: "center")
  // ============ 下半：IRP 结合，封闭扫描 ============
  // IRP-1/2 粉色块（右上），虚线弯箭头指向结合区
  draw.line(P(785, 490), P(850, 490), P(865, 530), P(850, 570), P(795, 575), P(775, 540), close: true, fill: pink, stroke: none)
  draw.content(P(830, 522), text(size: 8.73pt, weight: "bold", fill: ink)[IRP-1 或], anchor: "center")
  draw.content(P(830, 555), text(size: 8.73pt, weight: "bold", fill: ink)[IRP-2], anchor: "center")
  for k in range(14) {
    draw.circle(P(720 - k * 16, 492 + 30 * calc.sin(k * 0.4)), radius: 2.4 * u, fill: ink, stroke: none)
  }
  draw.line(P(492, 552), P(500, 578), stroke: 2.4pt)
  draw.line(P(492, 565), P(498, 582), P(510, 562), stroke: 2.4pt)
  // 结合了 IRP 的粉色阴影茎环
  draw.line(P(500, 640), P(540, 640), P(540, 740), P(500, 740), close: true, fill: pink, stroke: none)
  draw.line(P(520, 740), P(520, 690), stroke: 2.4pt)
  draw.circle(P(520, 680), radius: 14 * u, stroke: 2.4pt)
  // 下方 mRNA
  draw.line(P(35, 740), P(1055, 740), stroke: 3pt)
  small40(210, 680)
  draw.line(P(255, 715), P(490, 715), stroke: 1.6pt)
  draw.line(P(478, 708), P(492, 715), P(478, 722), stroke: 1.6pt)
  // 红色双斜杠（扫描受阻）
  draw.line(P(360, 685), P(400, 750), stroke: stroke(paint: red, thickness: 4pt))
  draw.line(P(385, 680), P(425, 745), stroke: stroke(paint: red, thickness: 4pt))
  draw.content(P(390, 625), text(size: 8.73pt, weight: "bold", fill: ink)[扫描], anchor: "center")
  draw.content(P(400, 662), text(size: 8.73pt, weight: "bold", fill: ink)[被阻断], anchor: "center")
  // 右侧 ORF
  draw.line(P(700, 670), P(700, 630), P(780, 630), stroke: 2.4pt)
  draw.line(P(766, 622), P(782, 630), P(766, 638), stroke: 2.4pt)
  draw.content(P(930, 635), text(size: 8.73pt, weight: "bold", fill: ink)[翻译起始位点], anchor: "center")
  draw.rect(P(700, 710), P(945, 760), fill: lgreen, stroke: 1.2pt)
  draw.content(P(820, 735), text(size: 8.73pt, weight: "bold", fill: ink)[ORF], anchor: "center")
  draw.content(P(35, 725), text(size: 8.73pt, weight: "bold", fill: green)[5’-m7Gppp], anchor: "west")
  draw.content(P(1070, 725), text(size: 8.73pt, weight: "bold", fill: green)[AAAAAA-3’], anchor: "west")
  // UTR 括号
  draw.line(P(160, 760), P(160, 790), P(700, 790), P(700, 760), stroke: 2.4pt)
  draw.line(P(160, 790), P(430, 805), P(700, 790), stroke: 2.4pt)
  draw.content(P(430, 850), text(size: 8.73pt, weight: "bold", fill: ink)[5’ UTR], anchor: "center")
  draw.line(P(960, 770), P(960, 790), P(1180, 790), P(1180, 770), stroke: 2.4pt)
  draw.line(P(960, 790), P(1070, 805), P(1180, 790), stroke: 2.4pt)
  draw.content(P(1080, 850), text(size: 8.73pt, weight: "bold", fill: ink)[3’ UTR], anchor: "center")
  // 底部两行
  draw.content(P(612, 910), text(size: 8.44pt, weight: "bold", fill: ink)[起始复合物扫描被IRP在IRP结合元件上空间阻断；], anchor: "center")
  draw.content(P(612, 952), text(size: 8.44pt, weight: "bold", fill: ink)[不产生铁蛋白], anchor: "center")
})
