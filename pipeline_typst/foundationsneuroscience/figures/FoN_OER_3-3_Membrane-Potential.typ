// ============================================================
//  图：静息膜电位（FoN_OER_3-3_Membrane-Potential，1281x~650）
//  神经元胞体与树突：膜外正电荷（橙色 +）、膜内负电荷（蓝色 −），
//  参考电极在胞外，记录电极插入胞内。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 650 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 650), fill: white, stroke: none)

  let oc = 2.4pt + black
  // 树突（自胞体向上/左下放射）
  let dend = (
    ((540, 320), (500, 240), (470, 160), (460, 70)),
    ((560, 300), (590, 220), (620, 150), (660, 90)),
    ((600, 330), (680, 280), (760, 240), (850, 200)),
    ((620, 380), (720, 380), (800, 370), (890, 360)),
    ((610, 430), (690, 470), (760, 510), (840, 560)),
    ((570, 460), (560, 520), (540, 560), (500, 610)),
    ((500, 430), (420, 460), (350, 490), (300, 530)),
    ((480, 380), (380, 380), (300, 370), (220, 350)),
  )
  for d in dend {
    draw.bezier(P(d.at(0).at(0), d.at(0).at(1)), P(d.at(1).at(0), d.at(1).at(1)),
                P(d.at(2).at(0), d.at(2).at(1)), P(d.at(3).at(0), d.at(3).at(1)), stroke: 2.6pt + black)
  }
  // 胞体（下半部杯状，膜在底部）
  draw.bezier(P(480, 300), P(560, 250), P(510, 265), P(540, 255), stroke: oc)
  draw.bezier(P(560, 250), P(660, 320), P(620, 270), P(650, 295), stroke: oc)
  draw.bezier(P(660, 320), P(670, 430), P(672, 370), P(674, 410), stroke: oc)
  draw.bezier(P(670, 430), P(620, 500), P(660, 465), P(640, 490), stroke: oc)
  draw.bezier(P(620, 500), P(480, 500), P(560, 510), P(520, 505), stroke: oc)
  draw.bezier(P(480, 500), P(440, 420), P(460, 470), P(445, 445), stroke: oc)
  draw.bezier(P(440, 420), P(480, 300), P(448, 370), P(460, 330), stroke: oc)

  // 膜电荷：沿胞体底部膜外画橙色 +，膜内画蓝色 −
  let plus = (0, 1)
  let minus = (0, -1)
  // 沿底部弧线排列若干组 +/−
  for i in range(9) {
    let t = i / 8
    let a = -160deg + t * 140deg
    let x = 555 + calc.cos(a) * 112
    let y = 400 + calc.sin(a) * 100
    // 膜外 +
    draw.circle(P(x, y - 26), radius: 0.16, fill: rgb("#e86a2a"), stroke: 1.2pt + black)
    T(P(x, y - 26), [+], size: 11pt, fill: white, weight: "bold")
    // 膜内 −
    draw.circle(P(x, y + 26), radius: 0.16, fill: rgb("#3f9fd0"), stroke: 1.2pt + black)
    T(P(x, y + 26), [−], size: 11pt, fill: white, weight: "bold")
  }
  // 底部中央几组
  for x in (440, 500, 560, 620, 680) {
    draw.circle(P(x, 500), radius: 0.16, fill: rgb("#e86a2a"), stroke: 1.2pt + black)
    T(P(x, 500), [+], size: 11pt, fill: white, weight: "bold")
    draw.circle(P(x, 540), radius: 0.16, fill: rgb("#3f9fd0"), stroke: 1.2pt + black)
    T(P(x, 540), [−], size: 11pt, fill: white, weight: "bold")
  }

  // 电极
  draw.line(..(P(300, 80), P(345, 80), P(380, 310), P(365, 310)), close: true, fill: black, stroke: 1pt + black)
  draw.line(..(P(760, 80), P(805, 80), P(740, 420), P(725, 420)), close: true, fill: black, stroke: 1pt + black)
  T(P(240, 45), [参考], size: 12pt)
  T(P(240, 73), [电极], size: 12pt)
  T(P(900, 45), [记录], size: 12pt)
  T(P(900, 73), [电极], size: 12pt)
})
