// ============================================================
//  图：突触前末梢（FoN_OER_1-8_Presynaptic-Terminal，1281x735）
//  左侧突触前神经元的轴突末梢（绿色）与右上方突触后神经元的树突形成突触。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 735 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 735), fill: white, stroke: none)

  // 左侧突触前神经元（标准基底）
  neuron(u, hl: none, soma-white: true)

  // 绿色突触末梢：叠加在轴突末端分支上
  let t = (
    ((1100, 468), (1120, 465), (1135, 440), (1150, 410)),
    ((1100, 468), (1125, 470), (1140, 450), (1160, 425)),
    ((1100, 468), (1120, 475), (1140, 490), (1155, 505)),
    ((1100, 468), (1125, 485), (1135, 500), (1140, 525)),
  )
  for b in t {
    draw.bezier(P(b.at(0).at(0), b.at(0).at(1)), P(b.at(1).at(0), b.at(1).at(1)),
                P(b.at(2).at(0), b.at(2).at(1)), P(b.at(3).at(0), b.at(3).at(1)), stroke: 3pt + GREEN)
    draw.circle(P(b.at(3).at(0) + 8, b.at(3).at(1) - 4), radius: 0.07, fill: GREEN, stroke: none)
  }

  // 右上突触后神经元（胞体在上，树突向下伸展与末梢接触）
  draw.circle(P(1050, 235), radius: (0.80, 0.72), fill: white, stroke: 1.8pt + rgb("#1a1a1a"))
  draw.circle(P(1050, 250), radius: (0.24, 0.19), fill: white, stroke: 1.4pt + rgb("#1a1a1a"))
  // 向右上方的轴突（带髓鞘）
  draw.bezier(P(1080, 190), P(1100, 170), P(1110, 150), P(1130, 130), stroke: 2pt + rgb("#2b7bb9"))
  draw.rect(P(1130, 112), P(1170, 146), radius: 0.06, fill: rgb("#c8c8c8"), stroke: 1pt + GRAY)
  // 树突：向下/左/右展开
  let dpaths = (
    ((1030, 280), (1000, 330), (970, 390), (940, 450)),
    ((1045, 285), (1030, 350), (1020, 420), (1010, 490)),
    ((1060, 285), (1070, 350), (1080, 420), (1090, 480)),
    ((1075, 275), (1100, 320), (1140, 360), (1180, 390)),
    ((1020, 270), (970, 300), (930, 330), (890, 360)),
    ((1020, 250), (970, 240), (930, 230), (890, 210)),
    ((1060, 230), (1090, 190), (1100, 160), (1090, 130)),
  )
  for b in dpaths {
    draw.bezier(P(b.at(0).at(0), b.at(0).at(1)), P(b.at(1).at(0), b.at(1).at(1)),
                P(b.at(2).at(0), b.at(2).at(1)), P(b.at(3).at(0), b.at(3).at(1)), stroke: 1.7pt + rgb("#1a1a1a"))
  }
  // 树突分支末梢小叉
  for b in dpaths {
    let (x, y) = b.at(3)
    draw.line(P(x, y), P(x - 16, y + 12), stroke: 1.3pt + rgb("#1a1a1a"))
    draw.line(P(x, y), P(x + 14, y + 14), stroke: 1.3pt + rgb("#1a1a1a"))
  }

  // 标签
  T(P(265, 75), [突触前细胞], size: 10.5pt)
  ARR(P(215, 95), P(170, 140), stroke: 0.9pt + black, scale: 0.45)
  T(P(870, 70), [突触后细胞], size: 10.5pt)
  ARR(P(900, 95), P(1000, 175), stroke: 0.9pt + black, scale: 0.45)
  T(P(795, 395), [突触], size: 10.5pt, anchor: "start")
  ARR(P(798, 402), P(1010, 445), stroke: 0.9pt + black, scale: 0.45)
  ARR(P(798, 395), P(1100, 420), stroke: 0.9pt + black, scale: 0.45)
})
