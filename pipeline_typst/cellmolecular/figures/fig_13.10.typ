// =====================================================================
// 图 13.10 —— mRNA 上参与翻译调控的区域与序列（CeTZ 手工重绘）
// 原图：fig_13.10.png（1333×763 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1333
#let H = 763
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let green = rgb("#0E8A1A")
#let cyan = rgb("#3AC8D8")
#let purple = rgb("#D0C0E8")
#let lgreen = rgb("#8AC87A")
// 5' 端发夹（黑色茎环）
#let hairpin1(x, y) = {
  // 茎
  draw.line(P(x - 14, y + 40), P(x - 14, y - 50), stroke: 3pt)
  draw.line(P(x + 10, y + 40), P(x + 10, y - 50), stroke: 3pt)
  // 环
  draw.arc(P(x - 2, y - 50), start: 0deg, stop: 360deg, radius: 15 * u, stroke: 3pt)
}
#let hairpin2(x, y) = {
  draw.line(P(x, y - 35), P(x, y + 35), stroke: 3pt)
  draw.arc(P(x, y - 55), start: 0deg, stop: 360deg, radius: 20 * u, stroke: 3pt)
  draw.arc(P(x, y + 55), start: 0deg, stop: 360deg, radius: 20 * u, stroke: 3pt)
}
// 青色六边形结合位点
#let bind-site(cx, cy) = draw.line(P(cx - 22, cy), P(cx - 11, cy - 19), P(cx + 11, cy - 19), P(cx + 22, cy), P(cx + 11, cy + 19), P(cx - 11, cy + 19), close: true, fill: cyan, stroke: stroke(paint: rgb("#2A98A8"), thickness: 1.4pt))
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(666, 40), text(size: 10.42pt, weight: "bold", fill: ink)[在......中具有作用的mRNA区域/序列], anchor: "center")
  draw.content(P(666, 108), text(size: 10.42pt, weight: "bold", fill: ink)[翻译控制], anchor: "center")
  // 主干黑线
  draw.line(P(20, 398), P(1310, 398), stroke: 3pt)
  // 5' 端帽子
  draw.content(P(20, 310), text(size: 7.81pt, weight: "bold", fill: green)[5’-m7Gppp], anchor: "west")
  draw.content(P(20, 366), text(size: 7.81pt, weight: "bold", fill: green)[5’ -甲基], anchor: "west")
  draw.content(P(20, 422), text(size: 7.81pt, weight: "bold", fill: green)[鸟苷], anchor: "west")
  draw.content(P(20, 478), text(size: 7.81pt, weight: "bold", fill: green)[CAP], anchor: "west")
  // 发夹
  hairpin1(185, 305)
  hairpin1(290, 300)
  hairpin2(230, 420)
  draw.content(P(245, 190), text(size: 7.81pt, weight: "bold", fill: ink)[#("*")次级], anchor: "center")
  draw.content(P(245, 232), text(size: 7.81pt, weight: "bold", fill: ink)[发夹], anchor: "center")
  draw.content(P(245, 272), text(size: 7.81pt, weight: "bold", fill: ink)[结构], anchor: "center")
  // uORF 框与结合位点
  draw.rect(P(448, 355), P(512, 368), fill: rgb("#D0C0E8"), stroke: 1.2pt)
  draw.content(P(480, 368), text(size: 6.25pt, weight: "bold", fill: ink)[uORF], anchor: "center")
  bind-site(585, 360)
  draw.content(P(490, 230), text(size: 7.81pt, weight: "bold", fill: rgb("#2A8A98"))[调节性], anchor: "center")
  draw.content(P(490, 272), text(size: 7.81pt, weight: "bold", fill: rgb("#2A8A98"))[分子], anchor: "center")
  draw.content(P(570, 318), text(size: 7.81pt, weight: "bold", fill: rgb("#2A8A98"))[结合位点], anchor: "center")
  draw.rect(P(632, 338), P(712, 390), fill: purple, stroke: 1.2pt)
  draw.content(P(672, 364), text(size: 6.77pt, weight: "bold", fill: ink)[uORF], anchor: "center")
  // 翻译起始位点箭头
  draw.line(P(760, 398), P(760, 310), P(865, 310), stroke: 2.4pt)
  draw.line(P(850, 302), P(868, 310), P(850, 318), stroke: 2.4pt)
  draw.content(P(785, 260), text(size: 7.81pt, weight: "bold", fill: ink)[翻译], anchor: "center")
  draw.content(P(785, 302), text(size: 7.81pt, weight: "bold", fill: ink)[起始位点], anchor: "center")
  // ORF 框
  draw.rect(P(750, 355), P(1050, 420), fill: lgreen, stroke: 1.2pt)
  draw.content(P(900, 390), text(size: 7.81pt, weight: "bold", fill: ink)[ORF], anchor: "center")
  draw.content(P(880, 465), text(size: 7.81pt, weight: "bold", fill: ink)[蛋白质编码], anchor: "center")
  draw.content(P(880, 507), text(size: 7.81pt, weight: "bold", fill: ink)[区域], anchor: "center")
  // 第二个结合位点
  bind-site(1135, 380)
  draw.content(P(1095, 255), text(size: 7.81pt, weight: "bold", fill: rgb("#2A8A98"))[调节性], anchor: "center")
  draw.content(P(1095, 297), text(size: 7.81pt, weight: "bold", fill: rgb("#2A8A98"))[分子], anchor: "center")
  draw.content(P(1120, 340), text(size: 7.81pt, weight: "bold", fill: rgb("#2A8A98"))[结合位点], anchor: "center")
  // 3' poly(A)
  draw.content(P(1225, 365), text(size: 7.81pt, weight: "bold", fill: green)[AAAAAA-3’], anchor: "center")
  draw.content(P(1250, 428), text(size: 7.81pt, weight: "bold", fill: green)[3’ 多聚腺苷酸尾], anchor: "center")
  draw.content(P(1270, 470), text(size: 7.81pt, weight: "bold", fill: green)[尾部], anchor: "center")
  // 5' UTR 与 3' UTR 括号
  draw.line(P(165, 475), P(165, 500), P(745, 500), P(745, 475), stroke: 2.4pt)
  draw.line(P(165, 500), P(455, 512), P(745, 500), stroke: 2.4pt)
  draw.content(P(455, 565), text(size: 7.81pt, weight: "bold", fill: ink)[5’ UTR], anchor: "center")
  draw.line(P(1042, 450), P(1042, 480), P(1300, 480), P(1300, 450), stroke: 2.4pt)
  draw.line(P(1042, 480), P(1170, 500), P(1300, 480), stroke: 2.4pt)
  draw.content(P(1190, 555), text(size: 7.81pt, weight: "bold", fill: ink)[3’ UTR], anchor: "center")
  // 底部说明
  draw.content(P(660, 660), text(size: 8.34pt, weight: "bold", fill: ink)[#("*")某些发夹结构可实现 CAP 非依赖型], anchor: "center")
  draw.content(P(660, 720), text(size: 8.34pt, weight: "bold", fill: ink)[翻译起始；其他抑制起始。], anchor: "center")
})
