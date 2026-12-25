// 图 2.17 发展中国家的转变阶段（从可预防疾病负担到三重健康负担）
// 左侧“Preventable disease burden”，右侧“Triple health burden”，中间为 “TRANSITION” 箭头。
#import "@preview/cetz:0.5.3"
#set page(width: 16.000cm, height: 9.759cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#cetz.canvas({
  import cetz.draw: *
  let U = 16.0cm / 964
  let P(x, y) = (x * U, -y * U)
  let lw(px) = px * U

  rect(P(0, 0), P(964, 588), fill: white, stroke: none)

  let c-box = rgb("#aab6cf")
  let c-box-line = rgb("#7d8aa6")
  let c-inner = rgb("#ffffff")
  let c-inner-line = rgb("#9aa8c2")
  let c-text = rgb("#1a1a1a")

  // 顶部三阶段标题
  content(P(190, 15), anchor: "north", text(size: 7.4pt, weight: "bold", align(center)[20 世纪及 20 世纪初之前]))
  content(P(190, 35), anchor: "north", text(size: 7.4pt, align(center)[预期寿命：约 30 岁]))
  content(P(474, 15), anchor: "north", text(size: 7.4pt, weight: "bold", align(center)[1940–1960/70]))
  content(P(474, 35), anchor: "north", text(size: 7.4pt, align(center)[预期寿命：30–45 岁]))
  content(P(782, 15), anchor: "north", text(size: 7.4pt, weight: "bold", align(center)[1960/70–2050+]))
  content(P(782, 35), anchor: "north", text(size: 7.4pt, align(center)[预期寿命：45–70+ 岁]))

  // 左侧蓝色外框
  rect(P(8, 150), P(360, 500), fill: c-box, stroke: (paint: c-box-line, thickness: lw(1.5)))
  content(P(18, 168), anchor: "west", text(size: 8.2pt, weight: "bold", [可预防疾病负担]))
  rect(P(28, 178), P(352, 472), fill: c-inner, stroke: (paint: c-inner-line, thickness: lw(1.2)))
  content(P(190, 206), anchor: "center", text(size: 8.2pt, weight: "bold", [旧的疾病谱]))

  // 子弹列表辅助
  let bullet(x, y, body, indent: 0, size: 6.4pt) = {
    content(P(x + indent, y), anchor: "west", text(size: size, fill: c-text, "•"))
    content(P(x + indent + 13, y), anchor: "west",
      text(size: size, fill: c-text, align(left, body)))
  }
  bullet(62, 236, [传染病])
  content(P(107, 257), anchor: "west", text(size: 7.2pt, fill: c-text, "◦"))
  content(P(124, 257), anchor: "west", text(size: 7.2pt, fill: c-text, [流行病]))
  content(P(107, 277), anchor: "west", text(size: 7.2pt, fill: c-text, "◦"))
  content(P(124, 277), anchor: "west", text(size: 7.2pt, fill: c-text, [地方病]))
  bullet(62, 299, [生殖系统发病与死亡])
  bullet(62, 341, [营养缺乏])
  bullet(62, 362, [环境卫生与住房差])
  bullet(62, 383, [个人卫生差])
  bullet(62, 404, [儿童死亡率高])
  bullet(62, 425, [因早死造成的伤残调整生命年（DALY）损失高])
  bullet(62, 463, [贫困])

  // 中间过渡箭头
  let arrow-pts = ((356, 300), (497, 300), (497, 268), (608, 325), (497, 383), (497, 350), (356, 350))
  line(..arrow-pts.map(p => P(p.at(0), p.at(1))), close: true,
    fill: rgb("#8fa1c0"), stroke: (paint: rgb("#6f809f"), thickness: lw(1.2)))
  content(P(445, 326), anchor: "center", text(size: 9.5pt, weight: "bold", fill: white, [转型]))
  content(P(474, 198), anchor: "center", text(size: 7.4pt, align(center)[20 世纪中叶以来快速变化]))
  content(P(474, 425), anchor: "center", text(size: 7.4pt, [流行病消退]))

  // 右侧蓝色外框
  rect(P(605, 68), P(958, 562), fill: c-box, stroke: (paint: c-box-line, thickness: lw(1.5)))
  content(P(782, 90), anchor: "center", text(size: 8.2pt, weight: "bold", [三重疾病负担]))

  rect(P(622, 104), P(944, 250), fill: c-inner, stroke: (paint: c-inner-line, thickness: lw(1.2)))
  content(P(783, 122), anchor: "center", text(size: 8.0pt, weight: "bold", [尚未结束的旧疾病谱]))
  bullet(652, 146, [传染病])
  bullet(652, 167, [生殖系统疾病])
  bullet(652, 188, [营养缺乏])
  bullet(652, 209, [人口快速增长])

  rect(P(622, 252), P(944, 392), fill: c-inner, stroke: (paint: c-inner-line, thickness: lw(1.2)))
  content(P(783, 270), anchor: "center", text(size: 8.0pt, weight: "bold", [不断上升的新疾病谱]))
  bullet(652, 294, [心血管疾病])
  bullet(652, 312, [恶性肿瘤与糖尿病])
  bullet(652, 330, [压力（抑郁）])
  bullet(652, 348, [老龄化与老年疾病])
  bullet(652, 366, [意外事故（交通、工作等）])
  bullet(652, 384, [新发与再发疾病])

  rect(P(622, 420), P(944, 548), fill: c-inner, stroke: (paint: c-inner-line, thickness: lw(1.2)))
  content(P(783, 438), anchor: "center", text(size: 8.0pt, weight: "bold", [医疗卫生滞后]))
  content(P(783, 452), anchor: "north",
    text(size: 6.8pt, align(center)[卫生体系与医学培训难以适应日益上升的慢性病、持续存在的急性病，以及老年人、残疾人和精神疾病患者的长期照护需求。]))
})
