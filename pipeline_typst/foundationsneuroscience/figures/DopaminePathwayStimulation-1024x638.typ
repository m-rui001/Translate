// ============================================================
//  图：刺激多巴胺通路与压杆行为（DopaminePathwayStimulation-1024x638）
//  三栏：① 压杆无强化；② 压杆刺激多巴胺通路→压杆率上升；
//        ③ 压杆刺激通路并给多巴胺受体拮抗剂→压杆率不升。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 638 / 1024 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1024
#let P(x, y) = (x * u, -y * u)
// 闪电符号（刺激）
#let bolt(x, y, c: black) = {
  draw.line(..(P(x + 12, y - 28), P(x - 8, y), P(x + 4, y), P(x - 8, y + 28), P(x + 16, y - 4), P(x + 4, y - 4)), fill: YELLOW, stroke: 1.4pt + c, close: true)
}
// 压杆箱中的小鼠
#let chamber(x0) = {
  draw.rect(P(x0, 340), P(x0 + 250, 600), fill: none, stroke: 2pt + black)
  // 压杆
  draw.rect(P(x0 + 100, 570), P(x0 + 190, 590), fill: GRAY, stroke: 1pt + black, radius: 0.06)
  // 小鼠（俯视，尾部在左）
  draw.bezier(P(x0 + 120, 450), P(x0 + 40, 470), P(x0 + 90, 440), P(x0 + 60, 455), stroke: 1.5pt + black)
  draw.circle(P(x0 + 130, 480), radius: (0.36, 0.33), fill: rgb("#efefef"), stroke: 1.2pt + black)
  draw.circle(P(x0 + 130, 430), radius: (0.25, 0.22), fill: rgb("#efefef"), stroke: 1.2pt + black)
  draw.circle(P(x0 + 108, 414), radius: (0.12, 0.10), fill: rgb("#efefef"), stroke: 1pt + black)
  draw.circle(P(x0 + 152, 414), radius: (0.12, 0.10), fill: rgb("#efefef"), stroke: 1pt + black)
}
// 坐标轴（压杆次数 vs 时间）
#let axes(x0, curve) = {
  draw.line(P(x0 + 40, 590), P(x0 + 40, 770), stroke: 1.4pt + black)
  draw.line(P(x0 + 40, 770), P(x0 + 240, 770), stroke: 1.4pt + black)
  draw.line(P(x0 + 68, 752), P(x0 + 228, 752), stroke: 1pt + black)
  if curve == 1 {
    draw.line(P(x0 + 68, 735), P(x0 + 120, 650), P(x0 + 228, 650), stroke: 1.2pt + black)
  }
  draw.content(P(x0 + 18, 680), text(size: 8.5pt)[#rotate(-90deg, reflow: true)[压杆次数]], anchor: "center")
  T(P(x0 + 150, 790), [时间], size: 8.5pt)
}

#context canvas({
// 分隔竖线
draw.line(P(340, 15), P(340, 620), stroke: 1pt + black)
draw.line(P(680, 15), P(680, 620), stroke: 1pt + black)

// ---------- 第一栏 ----------
T(P(170, 48), [压杆：\ 无作用], size: 9.5pt, anchor: "start")
chamber(50)
draw.line(P(10, 565), P(100, 565), stroke: 1pt + black)
ARR(P(95, 565), P(108, 565), stroke: 1pt + black, scale: 0.4)
T(P(45, 545), [杆], size: 8pt)
axes(20, 0)

// ---------- 第二栏 ----------
T(P(510, 48), [压杆：\ 刺激多巴胺\ 通路], size: 9.5pt, anchor: "start")
bolt(640, 70 + 160)
chamber(390)
draw.line(P(395, 560), P(490, 560), stroke: 1pt + black)
ARR(P(484, 560), P(498, 560), stroke: 1pt + black, scale: 0.4)
axes(360, 1)

// ---------- 第三栏 ----------
T(P(850, 42), [压杆：\ 刺激多巴胺\ 通路], size: 9.5pt, anchor: "start")
bolt(980, 60 + 160)
T(P(850, 150), [处理：\ 多巴胺受体\ 拮抗剂], size: 9.5pt, anchor: "start")
// 红色叉号
draw.line(P(975, 175), P(1005, 205), stroke: 4.5pt + DRED)
draw.line(P(1005, 175), P(975, 205), stroke: 4.5pt + DRED)
chamber(730)
draw.line(P(735, 560), P(830, 560), stroke: 1pt + black)
ARR(P(824, 560), P(838, 560), stroke: 1pt + black, scale: 0.4)
// 第三栏小鼠身上的红叉
draw.line(P(788, 468), P(812, 492), stroke: 3.5pt + DRED)
draw.line(P(812, 468), P(788, 492), stroke: 3.5pt + DRED)
axes(700, 0)
})
