// 图 2.56 SpecC 设计流程：活动、控制流与对象流
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 1045 / 649, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(649, 1045, wcm: 12)
  bg()
  let c = rgb("#1f3f9c")
  // 顶部：起始活动
  circ(490, 27, 13, fill: c, stroke: c, lw: 0.8)
  txt(330, 23, [start activity], px: 20, style: "italic", anchor: "west")
  pl(((345, 23), (470, 23)), lw: 0.8, dash: (2pt, 2pt))
  arr(488, 23, 494, 23, lw: 0.8, scale: 0.3)
  arr(490, 42, 490, 78, col: c, lw: 0.8, scale: 0.3)
  // Begin 与 Issue RFP
  rect(430, 80, 560, 130, fill: white, stroke: c, lw: 0.8, radius: 0.2cm)
  txt(495, 105, [Begin], px: 20)
  arr(490, 130, 490, 165, col: c, lw: 0.8, scale: 0.3)
  rect(385, 166, 585, 222, fill: white, stroke: c, lw: 0.8, radius: 0.2cm)
  txt(485, 194, [Issue RFP], px: 20)
  // 左侧活动列
  let act(x0, y0, x1, y1, lab) = {
    rect(x0, y0, x1, y1, fill: white, stroke: c, lw: 0.8, radius: 0.25cm)
    txt((x0 + x1) / 2, (y0 + y1) / 2, lab, px: 19)
  }
  act(28, 215, 235, 285, [Develop techno-\nlogy specification])
  act(28, 345, 235, 415, [Submit specifi-\ncation draft])
  act(28, 475, 235, 548, [Collaborate with\nother submitters])
  act(25, 600, 235, 668, [Finalize\nspecification])
  // 右侧评估活动
  act(400, 475, 600, 545, [Evaluate initial\nsubmissions])
  act(400, 730, 600, 800, [Evaluate final\nsubmissions])
  act(400, 820, 600, 888, [Vote to\nrecommend])
  // 中间对象框
  let obj(x0, y0, x1, y1, lab) = {
    rect(x0, y0, x1, y1, fill: white, stroke: c, lw: 0.7)
    txt((x0 + x1) / 2, (y0 + y1) / 2, lab, px: 18)
  }
  obj(250, 262, 370, 338, [RFP\n[Issued]])
  obj(255, 398, 465, 462, [Specification\n[initial proposal]])
  obj(232, 688, 445, 750, [Specification\n[final proposal]])
  obj(148, 922, 335, 982, [Specification\nadopted])
  // 中间汇聚/分支点
  circ(385, 562, 4, fill: c, stroke: none)
  circ(480, 232, 3, fill: c, stroke: none)
  // 红色竖虚线（活动/对象边界）
  ln(330, 8, 330, 1030, stroke: red, lw: 0.9, dash: (6pt, 3pt))
  // 活动间控制流箭头
  arr(130, 285, 130, 343, col: c, lw: 0.8, scale: 0.3)
  arr(130, 415, 130, 473, col: c, lw: 0.8, scale: 0.3)
  arr(130, 548, 130, 598, col: c, lw: 0.8, scale: 0.3)
  arr(235, 445, 250, 430, col: c, lw: 0.7, scale: 0.3, dash: (2pt, 2pt))
  arr(235, 510, 395, 562, col: c, lw: 0.8, scale: 0.3)
  arr(235, 634, 395, 566, col: c, lw: 0.8, scale: 0.3)
  arr(410, 510, 392, 560, col: c, lw: 0.8, scale: 0.3)
  arr(250, 720, 330, 720, col: c, lw: 0.8, scale: 0.3)
  // 分支/评估/投票
  pl(((600, 500), (640, 500), (640, 146), (560, 128)), stroke: c, lw: 0.8)
  arr(562, 130, 556, 126, col: c, lw: 0.8, scale: 0.3)
  arr(490, 545, 490, 728, col: c, lw: 0.8, scale: 0.3, dash: (3pt, 2pt))
  arr(490, 560, 490, 728, col: c, lw: 0.8, scale: 0.3)
  arr(490, 800, 490, 818, col: c, lw: 0.8, scale: 0.3)
  // 判断菱形
  pl(((490, 898), (525, 932), (490, 966), (455, 932)), close: true, fill: white, stroke: c, lw: 0.8)
  arr(490, 888, 490, 896, col: c, lw: 0.8, scale: 0.3)
  // YES -> adopted；NO 回 Begin
  arr(455, 932, 337, 952, col: c, lw: 0.8, scale: 0.3)
  txt(400, 922, [[if YES]], px: 18)
  pl(((525, 932), (640, 932), (640, 932), (620, 932)), stroke: c, lw: 0.8)
  txt(560, 912, [[if NO]], px: 18)
  pl(((620, 932), (640, 932), (640, 105), (560, 105)), stroke: c, lw: 0.8)
  arr(562, 105, 558, 105, col: c, lw: 0.8, scale: 0.3)
  // 注释文字
  txt(20, 130, [activity], px: 20, style: "italic")
  pl(((100, 140), (140, 200)), lw: 0.7, dash: (2pt, 2pt))
  arr(138, 198, 142, 204, lw: 0.7, scale: 0.3)
  txt(300, 150, [fork of control], px: 20, style: "italic")
  txt(300, 190, [control flow], px: 20, style: "italic")
  pl(((470, 165), (560, 240)), lw: 0.7, dash: (2pt, 2pt))
  pl(((390, 230), (250, 290)), lw: 0.7)
  arr(254, 288, 248, 290, lw: 0.7, scale: 0.3)
  arr(370, 290, 390, 205, lw: 0.7, scale: 0.3)
  pl(((370, 350), (395, 350), (400, 400), (400, 220)), lw: 0.7, dash: (2pt, 2pt))
  arr(400, 224, 400, 220, lw: 0.7, scale: 0.3)
  txt(420, 255, [object flow], px: 20, style: "italic")
  txt(520, 290, [input value], px: 20, style: "italic")
  txt(440, 430, [join & fork], px: 19, style: "italic")
  txt(455, 465, [of control], px: 19, style: "italic")
  // guard / branch 标注
  txt(290, 850, [guard], px: 20, style: "italic")
  pl(((330, 862), (370, 910)), lw: 0.7, dash: (2pt, 2pt))
  txt(400, 1000, [branch], px: 20, style: "italic")
  pl(((410, 990), (475, 958)), lw: 0.7, dash: (2pt, 2pt))
  // 底部虚线省略
  pl(((225, 1010), (290, 1010)), lw: 0.8, dash: (2pt, 2pt))
})
