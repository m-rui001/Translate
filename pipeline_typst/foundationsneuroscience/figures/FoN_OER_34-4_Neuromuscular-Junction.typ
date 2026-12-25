// ============================================================
//  图：神经肌肉接头（FoN_OER_34-4_Neuromuscular-Junction，1281x~850）
//  突触前膜释放乙酰胆碱；突触间隙中乙酰胆碱酯酶将其降解为胆碱
//  与乙酸；胆碱被回收；突触后膜皱褶上有受体。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 850 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 受体（青绿色双柱）
#let receptor(x, y, ang: 0deg) = {
  draw.line(P(x - 6, y), P(x - 6, y - 26), stroke: 5pt + rgb("#2a8a8a"))
  draw.line(P(x + 6, y), P(x + 6, y - 26), stroke: 5pt + rgb("#2a8a8a"))
  draw.line(P(x - 6, y), P(x - 6, y - 26), stroke: 1.2pt + black)
  draw.line(P(x + 6, y), P(x + 6, y - 26), stroke: 1.2pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 850), fill: white, stroke: none)

  let oc = 2.4pt + black
  let nt = rgb("#3a9ad0")
  // ---------- 突触前终端（左侧轮廓） ----------
  draw.bezier(P(130, 260), P(230, 210), P(170, 225), P(205, 212), stroke: oc)
  draw.bezier(P(230, 210), P(310, 270), P(280, 225), P(300, 250), stroke: oc)
  draw.bezier(P(310, 270), P(300, 360), P(318, 315), P(310, 345), stroke: oc)
  draw.bezier(P(300, 360), P(260, 420), P(290, 395), P(275, 415), stroke: oc)
  draw.bezier(P(260, 420), P(140, 420), P(200, 435), P(165, 430), stroke: oc)
  draw.bezier(P(140, 420), P(110, 340), P(125, 390), P(115, 365), stroke: oc)
  draw.bezier(P(110, 340), P(130, 260), P(105, 300), P(115, 275), stroke: oc)
  // 囊泡（白圈，内含蓝色神经递质点）
  for (x, y) in ((270, 640), (290, 730)) {
    draw.circle(P(x, y), radius: 0.13, fill: white, stroke: 2pt + black)
    for k in range(6) {
      let a = k * 60deg
      draw.circle(P(x + calc.cos(a) * 12, y + calc.sin(a) * 12), radius: 0.025, fill: nt, stroke: none)
    }
  }
  // 胞吐凹陷（突触前膜上的小凹 + 递质点）
  for (x, y) in ((330, 600), (350, 660), (340, 720)) {
    draw.bezier(P(x, y), P(x + 18, y + 12), P(x + 6, y), P(x + 14, y + 6), stroke: 2pt + black)
    draw.bezier(P(x + 18, y + 12), P(x, y + 26), P(x + 14, y + 20), P(x + 6, y + 26), stroke: 2pt + black)
  }
  // 游离神经递质（蓝色小圆）
  for (x, y) in ((400, 590), (420, 640), (470, 620), (500, 680), (560, 630), (610, 700), (660, 640), (720, 690), (780, 640), (430, 720), (520, 740), (640, 750), (760, 730), (840, 700), (560, 560), (680, 580), (740, 590), (460, 560)) {
    draw.circle(P(x, y), radius: 0.045, fill: nt, stroke: 1pt + black)
  }
  // 胆碱回收箭头（左上）
  draw.bezier(P(360, 560), P(300, 460), P(340, 510), P(320, 480), stroke: 2pt + black)
  ARR(P(300, 460), P(285, 440), stroke: 2pt + black, scale: 0.4)
  // ---------- 乙酰胆碱酯酶（中部，棕色双柱） ----------
  draw.rect(P(560, 500), P(580, 620), fill: rgb("#9a7a4a"), stroke: 1.8pt + black, radius: 0.04)
  draw.rect(P(590, 500), P(610, 620), fill: rgb("#9a7a4a"), stroke: 1.8pt + black, radius: 0.04)
  // 分解产物：胆碱、乙酸标签及箭头
  T(P(490, 500), [胆碱], size: 14pt, anchor: "start")
  draw.line(P(510, 515), P(520, 610), stroke: 2pt + black)
  T(P(640, 450), [乙酸], size: 14pt)
  ARR(P(640, 470), P(610, 505), stroke: 2pt + black, scale: 0.4)
  T(P(640, 640), [乙酰胆碱酯酶], size: 15pt, anchor: "start")
  // 乙酰胆碱结构式（骨架式，简化键线）
  T(P(590, 760), [乙酰胆碱], size: 14pt)
  draw.line(P(500, 830), P(530, 812), P(560, 830), P(590, 812), P(620, 830), P(650, 812), stroke: 2pt + black)
  T(P(500, 838), [H#sub[3]C], size: 9pt)
  T(P(530, 800), [O], size: 9pt)
  T(P(590, 800), [O], size: 9pt)
  T(P(650, 800), [N], size: 9pt)
  T(P(660, 825), [CH#sub[3]], size: 9pt)
  // ---------- 突触后膜皱褶（右侧） ----------
  let x = 860
  for i in range(5) {
    let y = 380 + i * 90
    // 指状皱褶（多条竖线）
    draw.bezier(P(x, y), P(x + 70, y), P(x + 30, y + 10), P(x + 70, y), stroke: oc)
    draw.bezier(P(x + 70, y), P(x + 70, y + 40), P(x + 75, y + 20), P(x + 72, y + 32), stroke: oc)
    draw.bezier(P(x + 70, y + 40), P(x + 20, y + 55), P(x + 50, y + 50), P(x + 30, y + 55), stroke: oc)
    draw.bezier(P(x + 20, y + 55), P(x + 20, y + 20), P(x + 15, y + 40), P(x + 18, y + 30), stroke: oc)
    draw.bezier(P(x + 20, y + 20), P(x, y), P(x + 10, y + 12), P(x + 4, y + 4), stroke: oc)
    // 受体（2 个）
    receptor(x + 10, y + 10)
    receptor(x + 40, y + 5)
  }
  // 图例（左上）
  draw.circle(P(80, 60), radius: 0.06, fill: nt, stroke: 1.2pt + black)
  T(P(110, 70), [神经递质], size: 14pt, anchor: "start")
  draw.rect(P(70, 120), P(88, 150), fill: rgb("#2a8a8a"), stroke: 1.4pt + black, radius: 0.04)
  T(P(110, 140), [受体], size: 14pt, anchor: "start")
  // 标签
  T(P(300, 870), [突触前], size: 15pt, anchor: "end")
  T(P(300, 895), [膜], size: 15pt, anchor: "end")
  T(P(1050, 870), [接头后], size: 15pt, anchor: "start")
  T(P(1050, 895), [皱褶], size: 15pt, anchor: "start")
})
