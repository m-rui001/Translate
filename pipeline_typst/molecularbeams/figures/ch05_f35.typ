// 图 5.35　分子束学派谱系（Descent of molecular beam schools）手绘关系图
// 中心 COLUMBIA（Rabi）与 HAMBURG（Stern/Knauer）两大学派，箭头指向各校后继者。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1360
#let H = 1201
#let w-cm = 14
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Times New Roman"), size: 6.4pt)
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#222222")
  // 标题（手写体）
  draw.content(P(680, 42), text(size: 13.6pt, style: "italic", fill: ink)[Descent of molecular beam schools])
  // 通用：带箭头连线
  let arr(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.55))
  // 节点文字（学校名 + 人名）
  let node(x, y, school, people: "", sz: 8.8pt) = {
    draw.content(P(x, y), text(size: sz, weight: "bold", fill: ink)[#school], anchor: "center")
    if people != "" {
      draw.content(P(x, y + 24), text(size: sz - 2pt, style: "italic", fill: ink)[#people], anchor: "center")
    }
  }
  // 中心节点
  node(690, 412, "COLUMBIA", people: "Rabi", sz: 14.4pt)
  node(690, 865, "HAMBURG", people: "Stern", sz: 14.4pt)
  draw.content(P(690, 810), text(size: 8.8pt, style: "italic")[Knauer])
  draw.content(P(585, 830), text(size: 8pt, style: "italic")[Knauer])

  // 上部：COLUMBIA 放射出的各校
  node(245, 215, "PRINCETON", people: "Hamilton")
  node(480, 175, "YALE", people: "V.W.Hughes")
  node(620, 128, "HARVARD", people: "Ramsey")
  node(880, 138, "BROOKHAVEN", people: "Cohen")
  node(1105, 170, "SYRACUSE", people: "Trischka")
  node(420, 340, "CALIFORNIA", people: "Nierenberg")
  node(1105, 300, "OTTAWA", people: "Lew")
  node(975, 390, "M.I.T.", people: "Zacharias")
  node(1035, 438, "I.B.M", people: "Lurio")
  node(1150, 560, "OXFORD", people: "Woodgate")
  node(915, 820, "CAMBRIDGE", people: "Frisch")
  // ARGONNE 方括号框
  node(285, 108, "ARGONNE", people: "Goodman")
  draw.line(P(228, 88), P(228, 150), P(322, 150), P(322, 88), stroke: 1.1pt + ink)
  // COLUMBIA 箭头
  arr(640, 385, 360, 260)
  arr(655, 360, 495, 205)
  arr(690, 350, 675, 165)
  arr(725, 360, 845, 190)
  arr(740, 380, 960, 300)
  arr(760, 405, 950, 385)
  arr(770, 420, 985, 432)
  arr(775, 440, 1040, 540)
  arr(615, 440, 470, 355)
  // CALIFORNIA 与 HAMBURG 之间
  node(420, 655, "CARNEGIE", people: "I.T. / Stern / Estermann")
  arr(635, 470, 430, 620)
  arr(360, 505, 560, 470)
  draw.content(P(350, 540), text(size: 8pt, style: "italic")[Stern])
  draw.content(P(350, 575), text(size: 8pt, style: "italic")[Estermann])
  // 左侧：OAK RIDGE、McMASTERS、UPPSALA/DONN/HEIDELBERG/GÖTTINGEN 框
  node(100, 405, "OAK RIDGE", people: "E. Taylor / Sherwood", sz: 8pt)
  node(150, 285, "McMASTERS", people: "Summers-Gill", sz: 8pt)
  arr(330, 370, 180, 295)
  arr(360, 480, 150, 415)
  // 左侧方括号框内：UPPSALA、DONN、HEIDELBERG、GÖTTINGEN
  draw.line(P(18, 520), P(18, 840), P(10, 840), stroke: 1.1pt + ink)
  draw.line(P(292, 520), P(292, 840), P(300, 840), stroke: 1.1pt + ink)
  node(200, 548, "UPPSALA", people: "Lindgren", sz: 8pt)
  node(80, 610, "DONN", people: "Paul", sz: 8pt)
  node(190, 690, "HEIDELBERG", people: "Kopfermann", sz: 8pt)
  node(110, 790, "GÖTTINGEN", sz: 8pt)
  arr(150, 625, 165, 665)
  arr(110, 760, 70, 635)
  arr(150, 760, 180, 710)
  arr(420, 630, 255, 540)
  // 中间偏下：FRANKLIN INSTITUTE、ILLINOIS、IOWA
  node(122, 860, "FRANKLIN", people: "INSTITUTE / Johnson", sz: 8.8pt)
  draw.line(P(68, 828), P(68, 905), P(188, 905), P(188, 828), stroke: 1.1pt + ink)
  node(520, 800, "ILLINOIS", people: "Phipps / I. Taylor", sz: 8pt)
  arr(610, 760, 700, 560)
  node(870, 800, "IOWA", people: "Ellett", sz: 8pt)
  draw.line(P(820, 775), P(820, 850), P(935, 850), P(935, 775), stroke: 1.1pt + ink)
  arr(720, 820, 815, 800)
  // HAMBURG 周围
  arr(620, 885, 360, 730)
  arr(740, 885, 900, 840)
  arr(660, 850, 640, 640)
  draw.content(P(560, 720), text(size: 7.2pt, style: "italic")[Simpson])
  node(280, 1090, "FRANKFURT", people: "Stern / Gerlach", sz: 8.8pt)
  node(430, 1010, "ROSTOCK", sz: 8pt)
  node(440, 1120, "Knudsen", sz: 8pt)
  node(600, 1172, "Dunoyer", sz: 8pt)
  node(740, 1100, "Nernst", sz: 8pt)
  node(900, 1070, "Einstein", sz: 8pt)
  arr(455, 1030, 620, 870)
  arr(440, 1100, 630, 895)
  arr(600, 1140, 665, 905)
  arr(730, 1060, 715, 900)
  arr(880, 1030, 750, 885)
  arr(330, 1050, 600, 880)
  arr(735, 845, 1100, 735)
  arr(1085, 775, 1005, 845)
})
