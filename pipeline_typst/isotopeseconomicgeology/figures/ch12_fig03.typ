// 图 12.3 Mt Tom Price 南脊矿体横截面：地层、断层、蚀变与 δ18O 值
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 1044 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 1044
#let u = 15cm / W
#let maroon = rgb("#b8a0c8")
#let gray = rgb("#c8c8c8")
#let dgray = rgb("#909090")
#let bluegrey = rgb("#a8c0d8")
#context canvas({
  bg(u, W, H)
  // 剖面框
  rc(u, 80, 40, 1360, 900, stroke: black, sw: 1.5pt)
  // 地表线
  ln(u, 80, 90, 1440, 90, w: 2.5pt)
  // 主要地层倾斜块体
  pg(u, ((80,180),(1440,240),(1440,360),(80,330)), fill: maroon, stroke: black, sw: 1pt)
  pg(u, ((80,330),(1440,360),(1440,520),(80,470)), fill: bluegrey, stroke: black, sw: 1pt)
  pg(u, ((80,470),(1440,520),(1440,700),(80,640)), fill: gray, stroke: black, sw: 1pt)
  pg(u, ((80,640),(1440,700),(1440,900),(80,900)), fill: rgb("#d8b8a0"), stroke: black, sw: 1pt)
  // 矿体透镜
  pg(u, ((700,300),(1000,320),(1150,420),(1050,470),(800,400),(650,360)), fill: dgray, stroke: black, sw: 1.5pt)
  pg(u, ((1350,380),(1400,470),(1320,620),(1250,580),(1280,450)), fill: dgray, stroke: black, sw: 1.5pt)
  // 正断层
  let fault(pts) = { for i in range(pts.len()-1) { ln(u, pts.at(i).at(0), pts.at(i).at(1), pts.at(i+1).at(0), pts.at(i+1).at(1), c: black, w: 4pt) } }
  fault(((400,160),(450,350),(500,560),(600,880)))
  fault(((800,190),(840,360),(880,600),(980,880)))
  fault(((1150,220),(1180,420),(1240,660),(1300,880)))
  // 断层位移箭头
  for (x, y, dx) in ((470, 500, 40), (850, 520, 40), (1200, 550, 40)) {
    ar(u, x, y, x + dx, y + 60, w: 2pt); ar(u, x + dx + 20, y + 60, x + 20, y, w: 2pt)
  }
  // 样品 δ18O 值
  let sample(x, y, v) = { dk(u, x, y, 9, fill: red, stroke: black, sw: 0.8pt); txt(u, x + 14, y, v, size: 11pt, anchor: "west", c: red) }
  sample(350, 210, [2.1]); sample(620, 260, [1.2]); sample(740, 350, [1.8]); sample(880, 300, [2.5])
  sample(1100, 330, [0.8]); sample(1300, 400, [0.5]); sample(1200, 700, [1.5]); sample(900, 700, [2.2])
  sample(600, 700, [2.8]); sample(300, 620, [3.1]); sample(1050, 820, [1.9])
  // 标注（白底图例框，避免与地层和标题重叠）
  rc(u, 95, 100, 520, 270, fill: white, stroke: black, sw: 0.8pt)
  txt(u, 115, 122, [Tom Price 南脊], size: 11pt, weight: "bold", anchor: "west")
  rc(u, 115, 158, 28, 15, fill: maroon, stroke: black, sw: 0.8pt); txt(u, 152, 166, [Maroon 组], size: 8.5pt, anchor: "west")
  rc(u, 115, 198, 28, 15, fill: bluegrey, stroke: black, sw: 0.8pt); txt(u, 152, 206, [Dales Gorge 段 BIF], size: 8.5pt, anchor: "west")
  rc(u, 115, 238, 28, 15, fill: gray, stroke: black, sw: 0.8pt); txt(u, 152, 246, [Mt Newman 段 BIF], size: 8.5pt, anchor: "west")
  ln(u, 115, 274, 143, 274, w: 2.5pt); txt(u, 152, 274, [断层], size: 8.5pt, anchor: "west")
  dk(u, 129, 310, 7, fill: red, stroke: black, sw: 0.6pt); txt(u, 152, 310, [$δ^(18)"O"$ (‰) 样品值], size: 8.5pt, anchor: "west")
  txt(u, 100, 965, [W], size: 15pt); txt(u, 1400, 965, [E], size: 15pt)
  txt(u, 100, 992, [0], size: 10pt); ln(u, 180, 992, 480, 992, w: 2pt); txt(u, 500, 992, [500 m], size: 10pt)
})
