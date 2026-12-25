// 图 11.5 Lamellodiscus 属单殖吸虫与其鱼类宿主的协同系统发育缠结图（tanglegram）
// 左：20 种 Lamellodiscus 寄生虫的系统发育树（左上角为虫体形态图）；
// 右：16 种鱼类宿主的系统发育树（右上角为鱼体形态图）；
// 中间彩色连线表示寄生虫—宿主对应关系（红、蓝、青、黄、黑五色分组）。
// 两侧物种名称与行位置（像素 y 坐标）均按原图逐行量取；树形与连接线按原图拓扑近似重绘。
#set page(width: 12.5cm, height: 8.95cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1196
#let u = 12.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 8pt, weight: "regular", style: "italic", anchor: "west") = draw.content(P(x, y), text(size: size, weight: weight, style: style, fill: black, body), anchor: anchor)

#let ink = rgb(18, 16, 18)
#let redc = rgb(232, 102, 102)
#let bluec = rgb(61, 90, 130)
#let cyanc = rgb(60, 191, 174)
#let yellc = rgb(240, 195, 106)

#context canvas({
  draw.rect((0pt, 0pt), (12.5cm, -8.95cm), fill: white, stroke: none)

  // 物种行 y 坐标
  let ly = (15, 74, 134, 195, 260, 318, 379, 444, 505, 560, 624, 688, 746, 807, 856, 933, 991, 1056, 1114, 1178)
  let ry = (43, 100, 183, 255, 331, 404, 481, 562, 635, 715, 790, 867, 947, 1020, 1101, 1177)
  let lnames = ("L. elegans", "L. coronatus", "L. furcosus", "L. echeneis", "L. mormyri", "L. verberis",
    "L. drummondi", "L. virgula", "L. impervius", "L. parisi", "L. mirandus", "L. gracilis", "L. bidens",
    "L. hilii", "L. knoeppfleri", "L. ergensi", "L. fraternus", "L. ignoratus", "L. baeri", "L. erythrini")
  let rnames = ("S. cantharus", "B. boops", "S. salpa", "L. mormyrus", "D. sargus", "D. cervinus",
    "O. melanura", "D. puntazzo", "D. annularis", "D. vulgaris", "S. aurata", "P. acarne",
    "P. bogaraveo", "D. dentex", "P. pagrus", "P. erythrinus")

  // 树线
  let tr = (paint: ink, thickness: 2.4pt)
  let edge(pts) = {
    let p = pts.map(q => P(q.at(0), q.at(1)))
    // 折线用直线段连接（系统发育树为直角折线）
    for i in range(0, p.len() - 1) {
      draw.line(p.at(i), p.at(i + 1), stroke: tr)
    }
  }

  // ============ 左树（寄生虫）：梳状系统发育树（根在左，叶在右） ============
  // 叶端短枝：从主干 (x=400) 到名称前 (x=438)
  for y in ly { edge(((400, y), (438, y))) }
  // 垂直主干与根连接
  edge(((400, 15), (400, 1178)))
  edge(((12, 595), (400, 15)))
  edge(((12, 595), (400, 505)))
  edge(((12, 595), (400, 1178)))

  // ============ 右树（鱼类宿主）：梳状系统发育树（根在右，叶在左） ============
  // 叶端短枝：从名称后 (x=1182) 到主干 (x=1245)
  for y in ry { edge(((1182, y), (1245, y))) }
  edge(((1245, 43), (1245, 1177)))
  edge(((1620, 628), (1245, 43)))
  edge(((1620, 628), (1245, 628)))
  edge(((1620, 628), (1245, 1177)))

  // ============ 彩色对应连线 ============
  let link(i, j, col) = {
    draw.line(P(660, ly.at(i)), P(968, ry.at(j)), stroke: (paint: col, thickness: 1.8pt))
  }
  // 红
  let reds = ((0, 0), (5, 4), (5, 5), (10, 4), (10, 7), (10, 8), (15, 5), (15, 9))
  for (i, j) in reds { link(i, j, redc) }
  // 蓝
  let blues = ((1, 4), (1, 5), (6, 7), (6, 8), (9, 6), (11, 4), (11, 6), (16, 8), (19, 1), (19, 9))
  for (i, j) in blues { link(i, j, bluec) }
  // 青
  let cyans = ((2, 4), (2, 8), (7, 3), (7, 5), (7, 9), (12, 8), (12, 11), (16, 9), (16, 11))
  for (i, j) in cyans { link(i, j, cyanc) }
  // 黄
  let yels = ((4, 7), (8, 9), (13, 7), (18, 14))
  for (i, j) in yels { link(i, j, yellc) }
  // 黑
  let blacks = ((4, 3), (9, 2), (13, 0), (19, 15))
  for (i, j) in blacks { link(i, j, ink) }

  // ============ 物种名称 ============
  for (i, nm) in lnames.enumerate() {
    T(445, ly.at(i), nm, size: 8pt, weight: "bold", anchor: "west")
  }
  for (j, nm) in rnames.enumerate() {
    T(1160, ry.at(j), nm, size: 8pt, weight: "bold", anchor: "east")
  }

  // ============ 左上角寄生虫形态图 ============
  let worm_pts = ((52, 42), (78, 38), (104, 45), (112, 75), (105, 110), (100, 150), (110, 190), (112, 225), (108, 270), (112, 305), (95, 330), (72, 342), (48, 345), (30, 320), (28, 285), (34, 250), (30, 210), (35, 170), (42, 130), (38, 95), (40, 65))
  draw.catmull(..worm_pts.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb(240, 232, 204), stroke: (paint: rgb(60, 52, 40), thickness: 1pt))
  // 内部器官（咽、肠支、卵黄腺与后吸器夹片）
  draw.circle(P(78, 80), radius: 20 * u, fill: rgb(224, 212, 180), stroke: (paint: rgb(70, 60, 45), thickness: 0.8pt))
  draw.circle(P(74, 78), radius: 8 * u, fill: rgb(190, 176, 140), stroke: (paint: rgb(70, 60, 45), thickness: 0.6pt))
  for i in range(0, 5) {
    draw.circle(P(60 + i * 9, 120 + i * 26), radius: 4.5 * u, fill: rgb(150, 130, 90), stroke: none)
  }
  draw.bezier(P(58, 150), P(66, 220), P(62, 280), P(76, 315), stroke: (paint: rgb(110, 92, 60), thickness: 1pt))
  draw.bezier(P(95, 150), P(90, 220), P(94, 280), P(82, 315), stroke: (paint: rgb(110, 92, 60), thickness: 1pt))
  for i in range(0, 5) {
    draw.circle(P(58 + i * 10, 300 + calc.rem(i, 2) * 9), radius: 5 * u, fill: rgb(232, 226, 206), stroke: (paint: rgb(70, 60, 45), thickness: 0.7pt))
  }

  // ============ 右上角鱼体形态图 ============
  let fx = 1500.0
  let fy = 130.0
  let fb = ((fx - 150, fy + 2), (fx - 120, fy - 35), (fx - 60, fy - 62), (fx + 10, fy - 66), (fx + 75, fy - 46), (fx + 115, fy - 18), (fx + 130, fy),
    (fx + 115, fy + 22), (fx + 75, fy + 48), (fx + 10, fy + 62), (fx - 60, fy + 55), (fx - 120, fy + 32))
  // 尾鳍
  draw.line(..((fx + 122, fy), (fx + 182, fy - 42), (fx + 190, fy), (fx + 182, fy + 44)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb(196, 200, 202), stroke: (paint: rgb(90, 92, 96), thickness: 1pt))
  // 背鳍与臀鳍
  draw.line(..((fx - 70, fy - 58), (fx - 10, fy - 96), (fx + 66, fy - 80), (fx + 86, fy - 46)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb(204, 208, 210), stroke: (paint: rgb(90, 92, 96), thickness: 1pt))
  draw.line(..((fx - 30, fy + 58), (fx + 20, fy + 82), (fx + 52, fy + 52)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb(200, 204, 206), stroke: (paint: rgb(90, 92, 96), thickness: 1pt))
  // 鱼体
  draw.catmull(..fb.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb(216, 218, 218), stroke: (paint: rgb(80, 82, 86), thickness: 1.2pt))
  // 体侧细条纹
  for i in range(0, 5) {
    let yy = fy - 35 + i * 16
    draw.catmull(..((fx - 120, yy * 1.0), (fx - 60, yy + 4), (fx + 10, yy), (fx + 80, yy - 4)).map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb(168, 172, 176), thickness: 0.8pt))
  }
  // 眼
  draw.circle(P(fx - 128, fy - 10), radius: 10 * u, fill: rgb(240, 238, 230), stroke: (paint: rgb(70, 70, 74), thickness: 1pt))
  draw.circle(P(fx - 128, fy - 10), radius: 5.5 * u, fill: ink, stroke: none)
  // 鳃盖线
  draw.bezier(P(fx - 100, fy - 34), P(fx - 92, fy), P(fx - 100, fy + 30), P(fx - 90, fy + 40), stroke: (paint: rgb(110, 112, 116), thickness: 0.9pt))
})
