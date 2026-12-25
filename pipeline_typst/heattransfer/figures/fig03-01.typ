// =====================================================================
// 图 3.1 —— 分隔壁两侧流体的对流换热（一般情形与四个工程实例）
// 原图：figures/fig03-01.png（1791×941 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let Hpx = 941
#let u = W / 1791
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 实例框：左框与右框，中间 Q 箭头
#let example(y, left-text, right-text) = {
  let bw = 230
  let bh = 90
  draw.rect(P(420, y - bh / 2), P(420 + bw, y + bh / 2), fill: white, stroke: 1.6pt)
  draw.rect(P(680, y - bh / 2), P(680 + bw, y + bh / 2), fill: white, stroke: 1.6pt)
  draw.content(P(420 + bw / 2, y), text(size: fs(19))[#left-text], anchor: "center")
  draw.content(P(680 + bw / 2, y), text(size: fs(19))[#right-text], anchor: "center")
  // Q 箭头
  draw.line(P(655, y), P(672, y), stroke: 2.2pt)
  draw.line(P(672, y), P(660, y - 7), stroke: 2.2pt)
  draw.line(P(672, y), P(660, y + 7), stroke: 2.2pt)
  draw.content(P(663, y - 28), text(size: fs(20))[$Q$], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(1791, 941), fill: white, stroke: none)

  // ---------- 左：一般情形 ----------
  draw.content(P(60, 300), text(size: fs(24))[一般情形], anchor: "west")

  // 弯曲的分隔壁（两条平行弧线）
  draw.line(..(P(70, 780), P(180, 560), P(400, 400), P(660, 355)), curve: "catmull-rom", stroke: 2.2pt)
  draw.line(..(P(70, 830), P(220, 610), P(440, 460), P(690, 420)), curve: "catmull-rom", stroke: 2.2pt)
  // 壁内点状
  for i in range(28) {
    let t = i / 28
    let x = 90 + t * 560
    let y = 760 - 250 * t + 40 * t * t
    draw.circle(P(x + 2, y + 25), radius: 1.4 * u * 1cm, fill: black, stroke: none)
  }
  // 流体 1 大箭头（上方，向右上）
  draw.line(P(150, 550), P(420, 420), stroke: 2pt)
  draw.line(P(420, 420), P(390, 415), stroke: 2pt)
  draw.line(P(420, 420), P(395, 445), stroke: 2pt)
  draw.line(P(350, 385), P(640, 330), stroke: 2pt)
  draw.line(P(640, 330), P(610, 322), stroke: 2pt)
  draw.line(P(640, 330), P(615, 355), stroke: 2pt)
  draw.content(P(390, 300), rotate(-15deg, text(size: fs(22))[流体 1]), anchor: "center")
  draw.content(P(330, 480), rotate(-26deg, text(size: fs(22))[某种隔墙]), anchor: "center")
  // 流体 2 大箭头（下方，向左下）
  draw.line(P(620, 520), P(350, 650), stroke: 2pt)
  draw.line(P(350, 650), P(382, 650), stroke: 2pt)
  draw.line(P(350, 650), P(374, 625), stroke: 2pt)
  draw.line(P(430, 700), P(160, 780), stroke: 2pt)
  draw.line(P(160, 780), P(192, 785), stroke: 2pt)
  draw.line(P(160, 780), P(185, 755), stroke: 2pt)
  draw.content(P(330, 690), rotate(-22deg, text(size: fs(22))[流体 2]), anchor: "center")

  // ---------- 右：四个例子 ----------
  draw.content(P(420, 165), text(size: fs(24))[例如], anchor: "west")
  example(230, "烟囱中的\n烟气", "进入炉膛的\n冷空气")
  example(430, "汽车散热器\n中的水", "室外空气")
  example(625, "冷凝器中的\n蒸汽", "冷却水")
  example(835, "The air in a\nrefrigerator", "Evaporating\nrefrigerant")
})
