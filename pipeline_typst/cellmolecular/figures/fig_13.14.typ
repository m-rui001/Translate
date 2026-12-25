// =====================================================================
// 图 13.14 —— GCN4 mRNA 的多个短 5' 开放阅读框（CeTZ 手工重绘）
// 原图：fig_13.14.png（1320×196 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1320
#let H = 196
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let green = rgb("#0E8A1A")
#let pink = rgb("#E8A0D8")
#let lgreen = rgb("#CCE8CC")
#let lblue = rgb("#C8E0F0")
// uORF 粉色框
#let uorf(cx, cy, lab) = {
  draw.rect(P(cx - 60, cy - 20), P(cx + 60, cy + 20), fill: pink, stroke: 2pt)
  draw.content(P(cx, cy), text(size: 6.77pt, weight: "bold", fill: ink, lab), anchor: "center")
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(660, 36), text(size: 9.38pt, weight: "bold", fill: ink)[具有多个短5’开放阅读框的GCN4 mRNA], anchor: "center")
  // 5' UTR 括号
  draw.line(P(160, 100), P(160, 80), P(770, 80), P(770, 100), stroke: 2pt)
  draw.content(P(465, 62), text(size: 7.81pt, weight: "bold", fill: ink)[5’-UTR], anchor: "center")
  // 3' 端括号
  draw.line(P(1070, 110), P(1070, 92), P(1185, 92), P(1185, 110), stroke: 2pt)
  draw.content(P(1128, 75), text(size: 6.77pt, weight: "bold", fill: ink)[5’-UTR], anchor: "center")
  // mRNA 黑线
  draw.line(P(45, 145), P(W, 145), stroke: 3pt)
  // 四个 uORF
  uorf(285, 145, [uORF1])
  uorf(430, 145, [uORF1])
  uorf(580, 145, [uORF1])
  uorf(735, 145, [uORF1])
  // GCN4 ORF
  draw.rect(P(875, 122), P(1215, 168), fill: lgreen, stroke: 2pt)
  draw.content(P(1045, 145), text(size: 8.34pt, weight: "bold", fill: ink)[GCN4 ORF], anchor: "center")
  // 翻译起始箭头
  draw.line(P(875, 122), P(875, 82), P(1000, 82), stroke: 2.4pt)
  draw.line(P(986, 74), P(1002, 82), P(986, 90), stroke: 2.4pt)
  draw.content(P(1005, 40), text(size: 7.81pt, weight: "bold", fill: ink)[5’-translation], anchor: "center")
  draw.content(P(1020, 70), text(size: 7.81pt, weight: "bold", fill: ink)[起始位点], anchor: "center")
  // 5' 帽与 3' poly(A)
  draw.content(P(50, 145), text(size: 7.81pt, weight: "bold", fill: green)[5’-m7Gppp], anchor: "west")
  draw.content(P(1230, 145), text(size: 7.81pt, weight: "bold", fill: green)[AAAAAA-3’], anchor: "west")
})
