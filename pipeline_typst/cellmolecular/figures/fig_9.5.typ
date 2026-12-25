// =====================================================================
// 图 9.5 -- DNA 链的延伸机制(Extension of a DNA Chain)
// 原图:figures/fig_9.5.png(871×505)
// 上半:DNA 聚合酶沿模板移动,将核苷三磷酸(dNTP)逐个加到新生链 3' 端;
// 下半:继续延伸,释放焦磷酸 PPi,合成方向 5' -> 3'。
// 示意采用:黄色圆圈 P = 磷酸,橙色圆角块 = 脱氧核糖,彩色块 = 碱基。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 871
#let H = 505
#let U = 0.03 * 1cm
#let P(x, y) = (x * U, -y * U)
#let yel = rgb("#f5e642")
#let org = rgb("#f5c05a")
#let polc = rgb("#bdbdbd")

// 碱基配色与形状(与原图一致:A 绿、T 紫、G 蓝、C 橙)
#let bcol(l) = {
  if l == "A" { rgb("#6fd66f") }
  else if l == "T" { rgb("#c07fe0") }
  else if l == "G" { rgb("#7f9fe8") }
  else { rgb("#f5b06a") }
}

// 画一个磷脂-糖-碱基单元:cy 为链中心 y;base-dy 为碱基相对链的偏移(向配对侧伸出)
#let nuc(x, cy, l, base-dy: 0) = {
  // 磷酸基(黄色圆)
  draw.circle(P(x - 22, cy), radius: 10pt, fill: yel, stroke: (paint: black, thickness: 1pt))
  draw.content(P(x - 22, cy), text(size: 11pt, weight: "bold")[P])
  // 脱氧核糖(橙色圆角块)
  draw.rect(P(x - 8, cy - 10), (14 * U, -20 * U), radius: 3pt, fill: org, stroke: (paint: black, thickness: 1pt))
  // 碱基块
  draw.rect(P(x, cy - 18), (22 * U, -36 * U), radius: 2pt, fill: bcol(l), stroke: (paint: black, thickness: 1pt))
  draw.content(P(x + 11, cy - 18), text(size: 13pt, weight: "bold")[#l])
}

// 画一段带碱基配对的双链
#let duplex(xs, top, bottom, y-top, y-bot, gap-idx: -1) = {
  for (i, x) in xs.enumerate() {
    if i != gap-idx {
      nuc(x, y-top, top.at(i))
      nuc(x, y-bot, bottom.at(i))
    } else {
      nuc(x, y-bot, bottom.at(i))
    }
  }
}

#canvas({
  draw.rect((0, 0), (W * U, -H * U), fill: white, stroke: none)

  // 原图上下两块之间的黑色分隔带(上缘黑条)
  // 顶部黑色背景条(原图保留的黑边)
  draw.rect((0, 0), (W * U, -10 * U), fill: black, stroke: none)

  // ---------------- 上半:尚未延伸 ----------------
  // 模板链(下, 3' 左 5' 右)与新链(上, 5' 左 3' 右)
  let xs = (120, 190, 260, 330, 400, 470, 540, 610, 680)
  let templ1 = ("A", "C", "C", "T", "C", "A", "C", "C", "C")
  let new1 = ("T", "G", "G", "A", "C", "*", "*", "*", "*")
  // 模板链:全部 9 个碱基
  for (i, x) in xs.enumerate() {
    nuc(x, 245, templ1.at(i))
  }
  // 新生链:前 5 个已掺入(向下与模板配对)
  for i in range(5) {
    // 碱基朝下:用同一 helper,但链位置在上方
    draw.circle(P(xs.at(i) - 22, 200), radius: 10pt, fill: yel, stroke: (paint: black, thickness: 1pt))
    draw.content(P(xs.at(i) - 22, 200), text(size: 11pt, weight: "bold")[P])
    draw.rect(P(xs.at(i) - 8, 190), (14 * U, -20 * U), radius: 3pt, fill: org, stroke: (paint: black, thickness: 1pt))
    draw.rect(P(xs.at(i), 182), (22 * U, -36 * U), radius: 2pt, fill: bcol(new1.at(i)), stroke: (paint: black, thickness: 1pt))
    draw.content(P(xs.at(i) + 11, 164), text(size: 13pt, weight: "bold")[#new1.at(i)])
  }
  // 链间磷酸二酯键连线(相邻磷酸与糖之间的细线)
  for i in range(0, 9) {
    draw.line(P(xs.at(i) - 13, 245), P(xs.at(i) + 3, 245), stroke: (paint: black, thickness: 1.5pt))
  }
  for i in range(0, 4) {
    draw.line(P(xs.at(i) - 13, 200), P(xs.at(i) + 3, 200), stroke: (paint: black, thickness: 1.5pt))
  }
  // 端点标注
  draw.content(P(38, 200), text(size: 24pt, weight: "bold")[5'])
  draw.content(P(38, 250), text(size: 24pt, weight: "bold")[3'])
  draw.content(P(488, 205), text(size: 20pt, weight: "bold")[3'])
  draw.content(P(745, 245), text(size: 24pt, weight: "bold")[5'])

  // DNA 聚合酶(灰色叶状块)
  draw.rect(P(258, 140), (170 * U, -110 * U), radius: 40pt, fill: polc, stroke: (paint: rgb("#999999"), thickness: 1.5pt))
  draw.content(P(343, 170), text(size: 22pt, weight: "bold")[DNA])
  draw.content(P(343, 200), text(size: 22pt, weight: "bold")[聚合酶])

  // 进入的核苷三磷酸(T):三个 P 圆 + 紫色 T 碱基
  draw.line(P(560, 165), P(620, 180), stroke: (paint: black, thickness: 3pt))
  draw.line(P(620, 180), P(675, 160), stroke: (paint: black, thickness: 3pt))
  for (cx, cy) in ((560, 150), (610, 175), (660, 150)) {
    draw.circle(P(cx, cy), radius: 14pt, fill: yel, stroke: (paint: black, thickness: 1.5pt))
    draw.content(P(cx, cy), text(size: 14pt, weight: "bold")[P])
  }
  draw.rect(P(690, 130), (34 * U, -55 * U), radius: 4pt, fill: rgb("#c07fe0"), stroke: (paint: black, thickness: 1.5pt))
  draw.content(P(707, 152), text(size: 18pt, weight: "bold")[T])
  draw.content(P(640, 110), text(size: 20pt, weight: "bold")[核苷三磷酸])
  // 弯箭头:三磷酸核苷进入新生链 3' 端
  draw.line(P(680, 195), P(520, 245), stroke: (paint: black, thickness: 3pt),
    mark: (end: "stealth", scale: 0.8))

  // ---------------- 中间:extension 大箭头 ----------------
  draw.line(P(300, 300), P(490, 300), stroke: (paint: rgb("#dddddd"), thickness: 16pt))
  // 灰色向下大箭头
  draw.line(P(370, 300), P(370, 360), stroke: (paint: rgb("#cccccc"), thickness: 20pt))
  draw.line(P(370, 350), P(320, 360), stroke: (paint: rgb("#cccccc"), thickness: 10pt))
  draw.line(P(370, 350), P(420, 360), stroke: (paint: rgb("#cccccc"), thickness: 10pt))
  draw.content(P(500, 325), text(size: 30pt, weight: "bold")[延伸])

  // ---------------- 下半:延伸后 ----------------
  let xs2 = (110, 180, 250, 320, 390, 460, 530, 600, 670, 740)
  let templ2 = ("A", "C", "C", "T", "A", "G", "A", "C", "C", "C")
  let new2 = ("T", "G", "G", "A", "T", "C", "*", "*", "*", "*")
  for (i, x) in xs2.enumerate() {
    nuc(x, 465, templ2.at(i))
  }
  for i in range(6) {
    draw.circle(P(xs2.at(i) - 22, 420), radius: 10pt, fill: yel, stroke: (paint: black, thickness: 1pt))
    draw.content(P(xs2.at(i) - 22, 420), text(size: 11pt, weight: "bold")[P])
    draw.rect(P(xs2.at(i) - 8, 410), (14 * U, -20 * U), radius: 3pt, fill: org, stroke: (paint: black, thickness: 1pt))
    draw.rect(P(xs2.at(i), 402), (22 * U, -36 * U), radius: 2pt, fill: bcol(new2.at(i)), stroke: (paint: black, thickness: 1pt))
    draw.content(P(xs2.at(i) + 11, 384), text(size: 13pt, weight: "bold")[#new2.at(i)])
  }
  for i in range(0, 10) {
    draw.line(P(xs2.at(i) - 13, 465), P(xs2.at(i) + 3, 465), stroke: (paint: black, thickness: 1.5pt))
  }
  for i in range(0, 5) {
    draw.line(P(xs2.at(i) - 13, 420), P(xs2.at(i) + 3, 420), stroke: (paint: black, thickness: 1.5pt))
  }
  draw.content(P(35, 420), text(size: 24pt, weight: "bold")[5'])
  draw.content(P(35, 470), text(size: 24pt, weight: "bold")[3'])
  draw.content(P(560, 425), text(size: 20pt, weight: "bold")[3'])
  draw.content(P(800, 465), text(size: 24pt, weight: "bold")[5'])

  // 延伸中的聚合酶
  draw.rect(P(390, 360), (160 * U, -100 * U), radius: 40pt, fill: polc, stroke: (paint: rgb("#999999"), thickness: 1.5pt))

  // 释放的焦磷酸 PPi
  for (cx, cy) in ((225, 360), (255, 360)) {
    draw.circle(P(cx, cy), radius: 14pt, fill: yel, stroke: (paint: black, thickness: 1.5pt))
    draw.content(P(cx, cy), text(size: 14pt, weight: "bold")[P])
  }
  draw.line(P(225, 360), P(255, 360), stroke: (paint: black, thickness: 2pt))
  draw.line(P(360, 415), P(240, 378), stroke: (paint: black, thickness: 3pt),
    mark: (end: "stealth", scale: 0.8))

  // 进入的新核苷三磷酸(G)
  draw.line(P(590, 405), P(650, 420), stroke: (paint: black, thickness: 3pt))
  draw.line(P(650, 420), P(705, 400), stroke: (paint: black, thickness: 3pt))
  for (cx, cy) in ((590, 390), (640, 415), (690, 390)) {
    draw.circle(P(cx, cy), radius: 14pt, fill: yel, stroke: (paint: black, thickness: 1.5pt))
    draw.content(P(cx, cy), text(size: 14pt, weight: "bold")[P])
  }
  draw.rect(P(720, 370), (34 * U, -55 * U), radius: 4pt, fill: rgb("#7f9fe8"), stroke: (paint: black, thickness: 1.5pt))
  draw.content(P(737, 392), text(size: 18pt, weight: "bold")[G])
  draw.content(P(690, 345), text(size: 20pt, weight: "bold")[核苷三磷酸])
  draw.line(P(740, 420), P(580, 440), stroke: (paint: black, thickness: 3pt),
    mark: (end: "stealth", scale: 0.8))
})
