// 图 11.1 水生寄生虫基因流的预测方向（箭头）与强度（线粗）
// (a) 沿河流连续体：蓝箭头示水流方向，黑/红箭头示异源/自源生活史基因流；
// (b) 大陆景观上湖泊之间：三个湖泊（浅蓝块）间黑（Allogenic）与红（Autogenic）双向箭头；
// (c) 沿海海洋环境放大：河岸（带岸线短须）附近红色（逆流/近岸）与黑色（顺流）扩散箭头；
// (d) 受洋流影响的更大海洋连续体：弯曲主河道、洋流蓝箭头及黑/红基因流箭头。
// 图例：红 = Autogenic life cycle；黑 = Allogenic life cycle。
#set page(width: 15.0cm, height: 7.877cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 877
#let u = 15.0cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, weight: "bold", anchor: "center") = draw.content(P(x, y), text(size: size, weight: weight, fill: black, body), anchor: anchor)

#let water = rgb(192, 227, 233)
#let darkblue = rgb(67, 102, 142)
#let landedge = rgb(70, 85, 133)
#let redc = rgb(225, 105, 104)
#let blk = rgb(33, 29, 30)

#context canvas({
  draw.rect((0pt, 0pt), (15.0cm, -7.877cm), fill: white, stroke: none)

  // 箭头：实心或空心三角头，可选弯曲（bezier）
  let arrow_solid(pts, col, th: 2.2pt, hs: 1.0) = {
    let n = pts.len()
    let p1 = pts.at(n - 2)
    let p2 = pts.at(n - 1)
    let ang = calc.atan2(p2.at(1) - p1.at(1), p2.at(0) - p1.at(0))
    let bx = p2.at(0) - 28 * hs * calc.cos(ang)
    let by = p2.at(1) - 28 * hs * calc.sin(ang)
    let px = -calc.sin(ang) * 13 * hs
    let py = calc.cos(ang) * 13 * hs
    let path = pts.slice(0, n - 1).map(p => P(p.at(0), p.at(1)))
    path.push(P(bx, by))
    if n == 2 {
      draw.line(..path, stroke: (paint: col, thickness: th))
    } else {
      draw.catmull(..path, stroke: (paint: col, thickness: th))
    }
    draw.line(P(p2.at(0), p2.at(1)), P(bx + px, by + py), P(bx - px, by - py), close: true, fill: col, stroke: none)
  }
  let arrow_open(pts, col, th: 1.8pt, hs: 1.0) = {
    let n = pts.len()
    let p1 = pts.at(n - 2)
    let p2 = pts.at(n - 1)
    let ang = calc.atan2(p2.at(1) - p1.at(1), p2.at(0) - p1.at(0))
    let bx = p2.at(0) - 24 * hs * calc.cos(ang)
    let by = p2.at(1) - 24 * hs * calc.sin(ang)
    let px = -calc.sin(ang) * 11 * hs
    let py = calc.cos(ang) * 11 * hs
    let path = pts.slice(0, n - 1).map(p => P(p.at(0), p.at(1)))
    path.push(P(bx, by))
    if n == 2 {
      draw.line(..path, stroke: (paint: col, thickness: th))
    } else {
      draw.catmull(..path, stroke: (paint: col, thickness: th))
    }
    draw.line(P(p2.at(0), p2.at(1)), P(bx + px, by + py), P(bx - px, by - py), close: true, fill: white, stroke: (paint: col, thickness: th))
  }
  let arcarrow(a, mid, b, col, solid: true, th: 2.2pt, hs: 1.0) = {
    if solid { arrow_solid((a, mid, b), col, th: th, hs: hs) } else { arrow_open((a, mid, b), col, th: th, hs: hs) }
  }

  // ---------- 面板字母 ----------
  T(125, 25, [a], size: 18pt)
  T(520, 25, [b], size: 18pt)
  T(890, 25, [c], size: 18pt)
  T(1345, 25, [d], size: 18pt)

  // ================= 面板 a：沿河连续体 =================
  let riverA = ((80, 55), (100, 58), (130, 56), (170, 52), (160, 140), (148, 220), (150, 300),
    (152, 380), (150, 450), (160, 520), (166, 600), (185, 710), (200, 800), (203, 855),
    (110, 852), (25, 858), (8, 840), (28, 730), (40, 610), (43, 520), (50, 430),
    (60, 340), (58, 250), (68, 160), (76, 90))
  draw.catmull(..riverA.map(p => P(p.at(0), p.at(1))), close: true, fill: water, stroke: (paint: landedge, thickness: 1.8pt))
  // 水流主箭头（蓝色实心）
  arrow_solid(((120, 35), (122, 150)), darkblue, th: 3.2pt, hs: 1.1)
  arrow_solid(((90, 755), (90, 850)), darkblue, th: 3.2pt, hs: 1.1)
  // 自源（红）与异源（黑）基因流箭头
  arcarrow((88, 360), (86, 290), (86, 215), redc, solid: false)
  arcarrow((115, 215), (115, 285), (115, 352), redc, solid: true, th: 2.4pt)
  arcarrow((86, 690), (85, 590), (85, 470), blk, solid: false)
  arcarrow((120, 470), (120, 550), (120, 620), blk, solid: true, th: 2.4pt)

  // ================= 面板 b：湖泊网络 =================
  let lake(pts) = draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: water, stroke: (paint: landedge, thickness: 1.8pt))
  lake(((370, 100), (405, 68), (450, 60), (490, 75), (525, 72), (550, 105), (548, 150), (535, 185), (540, 225), (520, 270), (490, 298), (470, 305), (445, 318), (415, 305), (395, 285), (370, 270), (345, 240), (340, 200), (350, 165), (342, 130)))
  lake(((630, 330), (655, 312), (695, 315), (725, 335), (748, 370), (752, 410), (742, 445), (748, 480), (742, 520), (728, 555), (708, 580), (685, 588), (665, 578), (650, 565), (635, 555), (610, 545), (595, 520), (590, 480), (598, 445), (615, 415), (618, 380), (615, 350)))
  lake(((360, 520), (390, 495), (430, 488), (465, 500), (490, 515), (508, 540), (512, 575), (505, 610), (500, 640), (505, 670), (495, 705), (470, 735), (440, 750), (410, 745), (385, 735), (360, 720), (340, 700), (338, 665), (345, 630), (350, 590), (352, 550)))
  // 顶部两湖之间
  arcarrow((735, 255), (655, 170), (585, 135), blk, solid: false)
  arcarrow((660, 250), (610, 190), (568, 158), redc, solid: false)
  arcarrow((558, 192), (608, 232), (654, 272), redc, solid: false)
  arcarrow((545, 245), (590, 285), (628, 320), blk, solid: false)
  // 左侧两湖之间
  arcarrow((378, 402), (345, 330), (335, 262), blk, solid: false)
  arcarrow((402, 395), (378, 335), (365, 282), redc, solid: false)
  arcarrow((422, 292), (400, 340), (378, 388), redc, solid: false)
  arcarrow((442, 285), (455, 345), (463, 400), blk, solid: false)
  // 底部两湖之间
  arcarrow((742, 432), (610, 455), (488, 526), blk, solid: false)
  arcarrow((632, 480), (570, 510), (512, 545), redc, solid: false)
  arcarrow((482, 552), (570, 520), (658, 497), redc, solid: false)
  arcarrow((476, 568), (580, 560), (686, 534), blk, solid: false)

  // ================= 面板 c：近岸海洋（放大） =================
  let c1 = (1018.0, 276.0)
  let r1 = 205.0
  draw.circle(P(c1.at(0), c1.at(1)), radius: r1 * u, fill: water, stroke: none)
  // 左岸陆地（白）：岸线 + 圆左弧
  let bank = ((972, 75), (965, 130), (958, 185), (950, 240), (942, 300), (932, 350), (920, 390), (910, 430), (900, 470))
  let landpts = bank.map(p => P(p.at(0), p.at(1)))
  // 沿圆弧从下端点（约 239°）到上端点（约 103°）
  for i in range(0, 25) {
    let a = (239 - i * (239 - 103) / 24) * 1deg
    landpts.push(P(1018 + 205 * calc.cos(a), 276 - 205 * calc.sin(a)))
  }
  draw.line(..landpts, close: true, fill: white, stroke: none)
  // 岸线（深蓝）与岸须
  draw.catmull(..bank.map(p => P(p.at(0), p.at(1))), stroke: (paint: landedge, thickness: 3pt))
  for i in range(0, 17) {
    let t = i / 16.0
    let yy = 100 + t * 350
    let xx = 970 - t * 68
    draw.line(P(xx, yy), P(xx - 18, yy - 6), stroke: (paint: landedge, thickness: 1.4pt))
  }
  // 红色近岸/逆流小箭头
  arrow_open(((1046, 155), (1052, 132), (1062, 108)), redc, th: 0.9pt, hs: 0.6)
  arrow_open(((1078, 158), (1094, 140), (1110, 124)), redc, th: 0.9pt, hs: 0.6)
  arrow_open(((1042, 208), (1064, 228), (1088, 245)), redc, th: 0.9pt, hs: 0.6)
  arrow_open(((1058, 212), (1078, 216), (1100, 222)), redc, th: 0.9pt, hs: 0.6)
  // 黑色顺流小箭头
  arrow_solid(((1022, 332), (1008, 314), (996, 296)), blk, th: 1.1pt, hs: 0.55)
  arrow_solid(((1034, 356), (1050, 336), (1064, 318)), blk, th: 1.1pt, hs: 0.55)
  arrow_solid(((1002, 392), (986, 408), (970, 424)), blk, th: 1.1pt, hs: 0.55)
  arrow_solid(((1026, 392), (1040, 406), (1054, 420)), blk, th: 1.1pt, hs: 0.55)
  // 大红圈
  draw.circle(P(c1.at(0), c1.at(1)), radius: r1 * u, stroke: (paint: rgb(226, 118, 118), thickness: 3pt))

  // 小圆圈及其内容（位置 1271,497 r=76）
  draw.line(P(1190, 420), P(1232, 462), stroke: (paint: rgb(226, 118, 118), thickness: 3pt))
  let c2 = (1271.0, 497.0)
  let r2 = 76.0
  draw.circle(P(c2.at(0), c2.at(1)), radius: r2 * u, fill: water, stroke: none)
  let bank2 = ((1252, 425), (1246, 455), (1240, 485), (1236, 515), (1232, 548), (1228, 570))
  let lp2 = bank2.map(p => P(p.at(0), p.at(1)))
  for i in range(0, 20) {
    let a = (228 - i * (228 - 110) / 19) * 1deg
    lp2.push(P(1271 + 76 * calc.cos(a), 497 - 76 * calc.sin(a)))
  }
  draw.line(..lp2, close: true, fill: white, stroke: none)
  draw.catmull(..bank2.map(p => P(p.at(0), p.at(1))), stroke: (paint: landedge, thickness: 2pt))
  // 极小的红/黑箭头
  arrow_open(((1282, 462), (1290, 448), (1298, 436)), redc, th: 0.5pt, hs: 0.35)
  arrow_open(((1276, 466), (1282, 456), (1290, 446)), redc, th: 0.5pt, hs: 0.35)
  arrow_solid(((1252, 512), (1262, 504), (1272, 496)), blk, th: 0.7pt, hs: 0.35)
  arrow_solid(((1258, 522), (1268, 516), (1278, 510)), blk, th: 0.7pt, hs: 0.35)
  draw.circle(P(c2.at(0), c2.at(1)), radius: r2 * u, stroke: (paint: rgb(226, 118, 118), thickness: 3pt))

  // ================= 面板 d：海洋连续体 =================
  let riverD = ((1455, 55), (1420, 110), (1400, 165), (1388, 210), (1350, 255), (1305, 300), (1278, 345),
    (1265, 390), (1258, 430), (1245, 480), (1230, 540), (1212, 610), (1192, 690), (1165, 770), (1140, 845),
    (1665, 855), (1665, 60))
  draw.line(..riverD.map(p => P(p.at(0), p.at(1))), close: true, fill: water, stroke: none)
  draw.catmull(..riverD.slice(0, 15).map(p => P(p.at(0), p.at(1))), stroke: (paint: landedge, thickness: 2.2pt))
  // 弯曲的蓝色主流箭头
  draw.catmull(..((1568, 70), (1552, 150), (1525, 230), (1480, 300), (1435, 380), (1408, 440)).map(p => P(p.at(0), p.at(1))), stroke: (paint: darkblue, thickness: 3.2pt))
  arrow_solid(((1408, 440), (1415, 470)), darkblue, th: 3.2pt, hs: 1.2)
  // 主流下段大蓝箭头
  draw.catmull(..((1428, 500), (1405, 620), (1385, 760), (1372, 840)).map(p => P(p.at(0), p.at(1))), stroke: (paint: darkblue, thickness: 5pt))
  arrow_solid(((1372, 830), (1372, 860)), darkblue, th: 5pt, hs: 1.6)
  // 红色与黑色基因流箭头
  arrow_open(((1425, 355), (1480, 290), (1540, 228)), redc, th: 1.6pt)
  arrow_open(((1575, 265), (1520, 330), (1470, 390)), redc, th: 1.6pt)
  arrow_open(((1275, 710), (1290, 620), (1310, 555)), blk, th: 1.8pt)
  arrow_solid(((1328, 470), (1340, 580), (1350, 660)), blk, th: 2.8pt)
  arrow_solid(((1328, 540), (1340, 620), (1348, 690)), blk, th: 2.8pt)

  // 小圆圈重绘于面板 d 水面之上（原图中它标注在 d 的河道上）
  draw.line(P(1190, 420), P(1232, 462), stroke: (paint: rgb(226, 118, 118), thickness: 3pt))
  draw.circle(P(1271, 497), radius: 76 * u, fill: water, stroke: none)
  draw.catmull(..bank2.map(p => P(p.at(0), p.at(1))), stroke: (paint: landedge, thickness: 2pt))
  let lp2b = bank2.map(p => P(p.at(0), p.at(1)))
  for i in range(0, 20) {
    let a = (228 - i * (228 - 110) / 19) * 1deg
    lp2b.push(P(1271 + 76 * calc.cos(a), 497 - 76 * calc.sin(a)))
  }
  draw.line(..lp2b, close: true, fill: water, stroke: none)
  draw.catmull(..bank2.map(p => P(p.at(0), p.at(1))), stroke: (paint: landedge, thickness: 2pt))
  arrow_open(((1282, 462), (1290, 448), (1298, 436)), redc, th: 0.5pt, hs: 0.35)
  arrow_open(((1276, 466), (1282, 456), (1290, 446)), redc, th: 0.5pt, hs: 0.35)
  arrow_solid(((1252, 512), (1262, 504), (1272, 496)), blk, th: 0.7pt, hs: 0.35)
  arrow_solid(((1258, 522), (1268, 516), (1278, 510)), blk, th: 0.7pt, hs: 0.35)
  draw.circle(P(1271, 497), radius: 76 * u, stroke: (paint: rgb(226, 118, 118), thickness: 3pt))

  // ================= 图例 =================
  draw.rect(P(700, 690), P(742, 735), fill: redc, stroke: none)
  T(760, 714, [自源生活史], size: 11.5pt, weight: "bold", anchor: "west")
  draw.rect(P(700, 771), P(742, 816), fill: blk, stroke: none)
  T(760, 795, [异源生活史], size: 11.5pt, weight: "bold", anchor: "west")
})
