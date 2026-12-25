// =====================================================================
// 图 11.4 —— Nirenberg 等破译第一批密码子（CeTZ 手工重绘）
// 原图：fig_11.4.png（1239×856 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1239
#let H = 856
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let blue = rgb("#1A1AE8")
#let red = rgb("#F00A0A")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(620, 38), text(size: 7.81pt, weight: "bold", fill: ink)[Nirenberg等人通过……破译了前几个密码子], anchor: "center")
  draw.content(P(620, 96), text(size: 7.81pt, weight: "bold", fill: ink)[正在查找消息！], anchor: "center")
  // E. coli → lysate
  draw.content(P(470, 158), text(size: 8.73pt, weight: "bold", style: "italic", fill: ink)[大肠杆菌], anchor: "center")
  draw.line(P(480, 182), P(480, 262), stroke: 2.4pt)
  draw.line(P(470, 248), P(480, 266), P(490, 248), stroke: 2.4pt)
  draw.content(P(552, 210), text(size: 7.36pt, weight: "bold", style: "italic", fill: ink)[裂解], anchor: "center")
  // 反应箭头 1
  draw.line(P(538, 290), P(835, 290), stroke: 2.4pt)
  draw.line(P(820, 279), P(838, 290), P(820, 301), stroke: 2.4pt)
  draw.content(P(565, 285), text(size: 7.81pt, weight: "bold", fill: ink)[裂解物], anchor: "center")
  draw.content(P(775, 180), text(size: 7.81pt, weight: "bold", fill: ink)[19 a.a. + 1#text(fill: red)[∗]a.a., ATP], anchor: "center")
  draw.bezier(P(680, 210), P(690, 232), P(690, 248), P(690, 262), stroke: 2pt)
  draw.line(P(684, 252), P(692, 264), P(699, 251), stroke: 2pt)
  draw.content(P(895, 252), text(size: 7.81pt, weight: "bold", fill: red)[∗], anchor: "center")
  draw.content(P(1085, 285), text(size: 8.73pt, weight: "bold", fill: ink)[多肽], anchor: "center")
  // lysate 向下分支
  draw.line(P(480, 305), P(480, 400), stroke: 2.4pt)
  draw.content(P(610, 362), text(size: 7.36pt, weight: "bold", style: "italic", fill: ink)[高速离心机], anchor: "center")
  draw.line(P(278, 410), P(480, 410), P(880, 410), stroke: 2.4pt)
  draw.line(P(278, 410), P(278, 440), stroke: 2.4pt)
  draw.line(P(880, 410), P(880, 440), stroke: 2.4pt)
  // 左：pellet (microsomes)
  draw.content(P(300, 465), text(size: 7.81pt, weight: "bold", fill: ink)[沉淀物], anchor: "center")
  draw.content(P(300, 520), text(size: 7.81pt, weight: "bold", fill: ink)[(#text(fill: blue)[微粒体])], anchor: "center")
  draw.line(P(300, 542), P(300, 612), stroke: 2.4pt)
  draw.line(P(168, 622), P(300, 622), P(468, 622), stroke: 2.4pt)
  draw.line(P(168, 622), P(168, 650), stroke: 2.4pt)
  draw.line(P(468, 622), P(468, 650), stroke: 2.4pt)
  // 右：supernatant (cytosol)
  draw.content(P(895, 465), text(size: 7.81pt, weight: "bold", fill: ink)[上清液], anchor: "center")
  draw.content(P(895, 520), text(size: 7.81pt, weight: "bold", fill: ink)[(#text(fill: blue)[胞质溶胶])], anchor: "center")
  draw.line(P(895, 542), P(895, 612), stroke: 2.4pt)
  draw.line(P(755, 622), P(895, 622), P(1050, 622), stroke: 2.4pt)
  draw.line(P(755, 622), P(755, 650), stroke: 2.4pt)
  draw.line(P(1050, 622), P(1050, 650), stroke: 2.4pt)
  draw.content(P(610, 568), text(size: 7.36pt, weight: "bold", style: "italic", fill: ink)[RNA提取], anchor: "center")
  // 底部四个组分
  draw.content(P(140, 690), text(size: 7.36pt, weight: "bold", fill: ink)[沉淀物], anchor: "center")
  draw.content(P(140, 738), text(size: 7.36pt, weight: "bold", fill: blue)[核糖体], anchor: "center")
  draw.content(P(440, 690), text(size: 7.36pt, weight: "bold", fill: ink)[上清液], anchor: "center")
  draw.content(P(440, 738), text(size: 7.36pt, weight: "bold", fill: blue)[来自……的RNA], anchor: "center")
  draw.content(P(440, 788), text(size: 7.36pt, weight: "bold", fill: blue)[核糖体], anchor: "center")
  draw.content(P(750, 690), text(size: 7.36pt, weight: "bold", fill: ink)[RNA], anchor: "center")
  draw.content(P(750, 738), text(size: 7.36pt, weight: "bold", fill: ink)[来自], anchor: "center")
  draw.content(P(750, 788), text(size: 7.36pt, weight: "bold", fill: ink)[胞质溶胶], anchor: "center")
  draw.content(P(1005, 690), text(size: 7.36pt, weight: "bold", fill: ink)[无 RNA], anchor: "center")
  draw.content(P(1005, 738), text(size: 7.36pt, weight: "bold", fill: ink)[胞质溶胶], anchor: "center")
  // 编号
  for (x, n) in ((140, "1"), (440, "2"), (750, "3"), (1050, "4")) {
    draw.content(P(x, 830), text(size: 8.73pt, weight: "bold", fill: ink, n), anchor: "center")
  }
})
