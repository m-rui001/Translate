// 图 5.19　He 束入射 NaCl 晶体表面时的散射强度角分布（Estermann & Stern 1930）
// 上下两面板：XII（580 K）与 XI（290 K）；横轴为散射角（度），右侧纵轴为偏转量（cm）。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 887
#let H = 1407
#let w-cm = 10
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.1pt)
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let st = 1.2pt + rgb("#111111")
  // 主框：左边界 x=30，右边界 x=778，顶 14，底 1335；分隔线 y=766
  draw.line(P(30, 14), P(30, 1335), P(778, 1335), P(778, 14), P(30, 14), stroke: st)
  draw.line(P(30, 766), P(778, 766), stroke: st)

  // 横轴刻度（底边），-20 到 20 度，每 4 度主刻度
  for k in range(0, 11) {
    let x = 75 + k * 67
    draw.line(P(x, 1335), P(x, 1300), stroke: 1.1pt + rgb("#111111"))
    draw.content(P(x, 1372), text(size: 5.7pt, style: "italic")[#(-20 + k * 4)])
    if k < 10 {
      draw.line(P(x + 33, 1335), P(x + 33, 1318), stroke: 0.8pt + rgb("#111111"))
    }
  }
  // 纵轴厘米刻度：上面板 5 与 10，下面板 5
  let yticks(x, y0, y1, step) = {
    for k in range(0, 11) {
      let y = y0 + k * step
      if y <= y1 {
        draw.line(P(x, y), P(x + 30, y), stroke: 0.8pt + rgb("#111111"))
      }
    }
  }
  yticks(778, 150, 600, 43)
  draw.content(P(825, 132), text(size: 5.7pt, style: "italic")[cm])
  draw.content(P(822, 205), text(size: 5.7pt, style: "italic")[10])
  draw.content(P(822, 445), text(size: 5.7pt, style: "italic")[5])
  yticks(778, 860, 1335, 43)
  draw.content(P(825, 845), text(size: 5.7pt, style: "italic")[cm])
  draw.content(P(822, 990), text(size: 5.7pt, style: "italic")[5])
  // 右轴标题（竖排，自下而上）
  draw.content(P(848, 600), text(size: 6.3pt, style: "italic", rotate(-90deg, reflow: true)[偏转]))

  // 面板标号与温度
  draw.content(P(75, 60), text(size: 8.5pt, style: "italic")[XII])
  draw.content(P(675, 65), text(size: 7.4pt, style: "italic")[580°K])
  draw.content(P(78, 820), text(size: 8.5pt, style: "italic")[XI])
  draw.content(P(650, 825), text(size: 7.4pt, style: "italic")[290°K])

  // 测量点（实心圆）与平滑曲线：上面板
  let dot(x, y) = draw.circle(P(x, y), radius: 5.2 * u, fill: rgb("#111111"), stroke: none)
  let top = ((105, 595), (135, 568), (165, 520), (190, 470), (215, 390), (242, 338), (270, 350), (300, 395), (330, 520), (360, 512), (380, 320), (392, 150), (398, 106), (408, 120), (418, 290), (432, 500), (452, 548), (476, 520), (500, 445), (522, 370), (546, 358), (572, 380), (600, 465), (625, 545), (645, 585))
  draw.line(..top.map(p => P(p.at(0), p.at(1))), stroke: 2.2pt + rgb("#111111"))
  for d in ((105, 595), (160, 525), (205, 430), (242, 338), (286, 378), (330, 520), (392, 150), (418, 290), (452, 548), (500, 445), (546, 358), (600, 465), (645, 585)) { dot(d.at(0), d.at(1)) }

  // 下面板：测量点（空心圆）与曲线
  let bot = ((150, 1150), (185, 1090), (220, 1045), (250, 1032), (280, 1042), (310, 1090), (338, 1158), (365, 1170), (388, 1060), (400, 870), (408, 840), (420, 885), (438, 1060), (458, 1148), (490, 1112), (520, 1045), (552, 1028), (585, 1035), (612, 1085), (638, 1140))
  draw.line(..bot.map(p => P(p.at(0), p.at(1))), stroke: 2.2pt + rgb("#111111"))
  for d in ((150, 1150), (192, 1080), (242, 1035), (300, 1068), (338, 1158), (398, 880), (432, 1030), (468, 1148), (512, 1060), (552, 1028), (592, 1045), (638, 1140)) {
    draw.circle(P(d.at(0), d.at(1)), radius: 5.2 * u, fill: white, stroke: 2pt + rgb("#111111"))
  }
})
