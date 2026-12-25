// =====================================================================
// 图 11.3 —— 重叠遗传密码（CeTZ 手工重绘）
// 原图：fig_11.3.png（1202×788 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1202
#let H = 788
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(601, 42), text(size: 8.6pt, weight: "bold", style: "italic", fill: ink)[重叠遗传密码], anchor: "center")
  // 顶部 aa 编号与括号
  let aas = ("aa1", "aa2", "aa3", "aa4", "aa5", "aa6", "aa7", "aa8", "aa9", "aa10", "aa11")
  for i in range(11) {
    let x = 100 + i * 68
    draw.content(P(x, 145), text(size: 5.86pt, weight: "bold", fill: ink, aas.at(i)), anchor: "center")
    draw.line(P(x - 30, 172), P(x - 30, 190), stroke: 1.2pt)
  }
  draw.line(P(70, 172), P(1080, 172), stroke: 1.2pt)
  draw.line(P(1080, 172), P(1080, 190), stroke: 1.2pt)
  // mRNA 序列
  draw.content(P(80, 218), text(size: 8.99pt, weight: "bold", fill: ink)[UCCCUGGCCAAAAGGCAGCAGUUUGUGUCAU], anchor: "west")
  // 错位排列的密码子
  let rows = (("aa2", "CCU"), ("aa3", "UGG"), ("aa4", "GCC"), ("aa5", "CAA"), ("aa6", "AAA"), ("aa7", "AGG"), ("aa8", "GCA"), ("aa9", "AGC"), ("aa10", "CAU"), ("aa11", "UUU"), ("aa12", "UGU..."))
  for (i, r) in rows.enumerate() {
    let x = 40 + i * 42
    let y = 285 + i * 40
    draw.content(P(x, y), text(size: 6.25pt, weight: "bold", fill: ink, r.at(0)), anchor: "east")
    draw.content(P(x + 12, y), text(size: 8.21pt, weight: "bold", fill: ink, r.at(1)), anchor: "west")
  }
  // 右侧说明
  draw.content(P(770, 375), text(size: 6.84pt, weight: "bold", style: "italic", fill: ink)[遗传密码], anchor: "center")
  draw.content(P(700, 400), text(size: 6.25pt, weight: "bold", fill: ink)[A], anchor: "west")
  // 分行正文，用居中排布近似原图
  let lines = (
    (330, 330, [A #text(style: "italic")[遗传密码] with a single base overlap]),
    (395, 350, [会将15个密码子压缩到]),
    (460, 380, [需要相同数量的核苷酸]),
    (525, 400, [占10种氨基酸]),
    (590, 420, [如果没有重叠。]),
  )
  // 重新绘制为与原文一致的居中块
  draw.content(P(355, 372), text(size: 7.81pt, weight: "bold", style: "italic", fill: ink)[遗传密码], anchor: "center")
  draw.content(P(425, 416), text(size: 7.81pt, weight: "bold", fill: ink)[具有单碱基重叠], anchor: "center")
  draw.content(P(725, 470), text(size: 7.81pt, weight: "bold", fill: ink)[会将15个密码子压缩到], anchor: "center")
  draw.content(P(780, 526), text(size: 7.81pt, weight: "bold", fill: ink)[需要相同数量的核苷酸], anchor: "center")
  draw.content(P(835, 585), text(size: 7.81pt, weight: "bold", fill: ink)[占10种氨基酸], anchor: "center")
  draw.content(P(800, 650), text(size: 7.81pt, weight: "bold", fill: ink)[如果没有重叠。], anchor: "center")
})
