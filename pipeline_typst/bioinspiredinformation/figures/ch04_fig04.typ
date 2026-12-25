// =====================================================================
//  图 ch04_fig04 —— 四类浮栅/单电子非易失存储单元结构：
//  中央四象限（FLOTOX、SONOS、Y-Gate、Quantum Dot）及对应的
//  左上 FLOTOX 剖面、右上 SONOS 叠层与 erase/set、左下 Y-Gate 剖面、
//  右下量子点器件俯视示意
//  原图：figures/ch04_fig04.png（685×292），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 292, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 292 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let gdg = rgb("#3f6b2a")
#let gmd = rgb("#5f9a48")
#let glt = rgb("#a9c79a")
#let gsub = rgb("#9cc886")

// 四分之一圆扇形（中心 cx,cy，半径 r，起止角 度）
#let sector(cx, cy, r, a0, a1, fillc) = {
  let pts = ((cx, cy),)
  let n = 40
  for k in range(n + 1) {
    let a = (a0 + (a1 - a0) * k / n) * 1deg
    pts.push((cx + r * calc.cos(a), cy - r * calc.sin(a)))
  }
  pl(pts, close: true, fill: fillc, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, 292), fill: white, stroke: none)

  // ================= 中央圆盘：四个象限 =================
  let ccx = 70 + 275 / 2 + 0
  let ccx = 344
  let ccy = 150
  let R = 118
  sector(ccx, ccy, R, 1.5, 88.5, glt)
  sector(ccx, ccy, R, 91.5, 178.5, glt)
  sector(ccx, ccy, R, 181.5, 268.5, glt)
  sector(ccx, ccy, R, 271.5, 358.5, glt)
  // 中间白色分隔
  draw.rect(P(ccx - 2, ccy - R - 2), P(ccx + 2, ccy + R + 2), fill: white, stroke: none)
  draw.rect(P(ccx - R - 2, ccy - 2), P(ccx + R + 2, ccy + 2), fill: white, stroke: none)
  txt(278, 112, [FLOTOX], size: 14pt, fill: rgb("#2f6f3f"))
  txt(444, 112, [SONOS], size: 14pt, fill: rgb("#2f6f3f"))
  txt(278, 210, [Y 栅], size: 14pt, fill: rgb("#2f6f3f"))
  txt(450, 194, [量子], size: 14pt, fill: rgb("#2f6f3f"))
  txt(450, 214, [点], size: 14pt, fill: rgb("#2f6f3f"))

  // 中央小器件剖面对比框
  rect(258, 150, 426, 206, fill: white, stroke: st(ink, 1.0pt), radius: 5pt)
  // 微型三层栅剖面
  draw.rect(P(288, 162), P(316, 166), fill: ink, stroke: none)
  draw.rect(P(280, 168), P(322, 174), fill: gdg, stroke: none)
  draw.rect(P(274, 178), P(330, 184), fill: gmd, stroke: none)
  draw.rect(P(268, 186), P(338, 191), fill: glt, stroke: none)
  draw.rect(P(258, 192), P(352, 200), fill: gsub, stroke: none)
  draw.rect(P(368, 182), P(420, 190), fill: glt, stroke: none)
  draw.rect(P(368, 192), P(420, 200), fill: gsub, stroke: none)
  draw.line(P(320, 160), P(322, 168), stroke: st(ink, 0.6pt))
  draw.line(P(332, 160), P(330, 178), stroke: st(ink, 0.6pt))
  draw.line(P(340, 160), P(338, 190), stroke: st(ink, 0.6pt))

  // ================= 左上：FLOTOX 剖面 =================
  draw.rect(P(2, 40), P(202, 78), fill: gsub, stroke: none)
  draw.rect(P(6, 34), P(198, 40), fill: glt, stroke: none)
  draw.rect(P(16, 22), P(70, 34), fill: gdg, stroke: none)
  draw.rect(P(132, 22), P(186, 34), fill: gdg, stroke: none)
  txt(120, 20, [控制栅], size: 8pt)
  draw.rect(P(18, 40), P(184, 52), fill: gmd, stroke: none)
  txt(100, 46, [浮栅], size: 8pt, fill: white)
  // source/drain 区
  draw.rect(P(2, 52), P(50, 78), fill: gmd, stroke: none)
  draw.rect(P(160, 52), P(202, 78), fill: gmd, stroke: none)
  txt(22, 68, [源极], size: 8pt)
  txt(174, 68, [漏极], size: 8pt)
  draw.rect(P(22, 40), P(44, 44), fill: ink, stroke: none)
  draw.rect(P(152, 40), P(180, 44), fill: ink, stroke: none)

  // ================= 右上：SONOS 三维叠层 =================
  txt(394, 18, [a)], size: 8pt)
  // 衬底（灰色，带 n+ 区）
  pl(((392, 66), (540, 62), (560, 70), (560, 90), (412, 94), (392, 86)), fill: rgb("#8a8a8a"), stroke: st(ink, 0.5pt), close: true)
  pl(((400, 76), (436, 74), (436, 90), (400, 92)), fill: rgb("#6aa84f"), stroke: none, close: true)
  pl(((472, 70), (516, 68), (516, 86), (472, 88)), fill: rgb("#6aa84f"), stroke: none, close: true)
  txt(410, 84, [n+], size: 7pt)
  txt(486, 80, [n+], size: 7pt)
  txt(540, 84, [p-Si], size: 7pt, fill: white)
  // S/O/N/O/S 叠层
  pl(((430, 44), (545, 42), (556, 48), (444, 50)), fill: rgb("#2f6f8f"), stroke: none, close: true)
  pl(((430, 49), (542, 47), (556, 53), (444, 55)), fill: rgb("#d9d9d9"), stroke: none, close: true)
  pl(((430, 54), (542, 52), (556, 58), (444, 60)), fill: rgb("#4f9a4f"), stroke: none, close: true)
  pl(((430, 59), (542, 57), (556, 63), (444, 65)), fill: rgb("#d9d9d9"), stroke: none, close: true)
  pl(((430, 64), (542, 62), (556, 68), (444, 70)), fill: rgb("#2f6f8f"), stroke: none, close: true)
  txt(428, 58, [S], size: 6pt, anchor: "east", fill: white)
  txt(428, 68, [O], size: 6pt, anchor: "east")
  // 顶层 gate 小方块
  pl(((448, 36), (482, 35), (492, 40), (458, 42)), fill: gdg, stroke: none, close: true)
  ln((470, 36), (470, 26), stroke: st(ink, 0.7pt))
  txt(476, 22, [栅极], size: 7pt)
  txt(408, 52, [源极], size: 7pt, anchor: "east")
  txt(566, 52, [漏极], size: 7pt)

  // ---- b) erase / set 小图 ----
  txt(610, 8, [擦除], size: 7pt)
  draw.rect(P(600, 12), P(672, 22), fill: glt, stroke: none)
  draw.rect(P(600, 22), P(672, 34), fill: rgb("#2f6f8f"), stroke: none)
  draw.rect(P(600, 34), P(672, 42), fill: rgb("#d9d9d9"), stroke: none)
  draw.rect(P(600, 42), P(672, 52), fill: glt, stroke: none)
  for x in (614, 640, 660) { circle(x, 26, 4, fill: white, stroke: st(ink, 0.5pt)); txt(x, 26, [−], size: 6pt) }
  for x in (610, 630, 654) { circle(x, 46, 4, fill: white, stroke: st(ink, 0.5pt)); txt(x, 46, [+], size: 6pt) }
  txt(610, 62, [置位], size: 7pt)
  draw.rect(P(600, 66), P(672, 76), fill: glt, stroke: none)
  draw.rect(P(600, 76), P(672, 88), fill: rgb("#2f6f8f"), stroke: none)
  draw.rect(P(600, 88), P(672, 96), fill: rgb("#d9d9d9"), stroke: none)
  draw.rect(P(600, 96), P(672, 106), fill: glt, stroke: none)
  for x in (614, 640, 660) { circle(x, 80, 4, fill: white, stroke: st(ink, 0.5pt)); txt(x, 80, [+], size: 6pt) }
  for x in (610, 630, 654) { circle(x, 100, 4, fill: white, stroke: st(ink, 0.5pt)); txt(x, 100, [−], size: 6pt) }
  txt(610, 114, [b)], size: 8pt)

  // ================= 左下：Y-Gate 剖面 =================
  let ygx0 = 2
  let ygx1 = 240
  // 顶部括号及标签
  txt(46, 168, [读], size: 7pt)
  txt(40, 178, [晶体管], size: 7pt)
  draw.line(P(14, 190), P(90, 190), stroke: st(ink, 0.7pt))
  ln((14, 190), (14, 198), stroke: st(ink, 0.7pt))
  ln((90, 190), (90, 198), stroke: st(ink, 0.7pt))
  txt(160, 168, [注入], size: 7pt)
  txt(160, 178, [晶体管], size: 7pt)
  draw.line(P(106, 190), P(228, 190), stroke: st(ink, 0.7pt))
  ln((106, 190), (106, 198), stroke: st(ink, 0.7pt))
  ln((228, 190), (228, 198), stroke: st(ink, 0.7pt))
  // 多晶硅浮栅（粉红）
  draw.rect(P(ygx0, 200), P(ygx1, 226), fill: rgb("#f4b8c8"), stroke: st(ink, 0.5pt))
  txt(104, 213, [多晶浮栅], size: 9pt)
  // 栅氧与沟道区域
  draw.rect(P(ygx0, 226), P(ygx1, 232), fill: rgb("#f7d7b8"), stroke: none)
  draw.rect(P(ygx0, 232), P(ygx1, 240), fill: rgb("#e8a86a"), stroke: none)
  txt(104, 236, [栅氧化层（120 Å）], size: 8pt, fill: rgb("#7a3010"))
  // 两个晶体管符号（栅极竖线 + 沟道）
  let trsym(x, y) = {
    draw.line(P(x, y), P(x + 26, y), stroke: st(ink, 1.0pt))
    draw.line(P(x + 13, y - 8), P(x + 13, y + 8), stroke: st(ink, 1.0pt))
    draw.line(P(x, y + 6), P(x + 13, y + 6), stroke: st(ink, 1.0pt))
    draw.line(P(x + 13, y + 6), P(x + 26, y + 6), stroke: st(ink, 1.0pt))
  }
  trsym(30, 210)
  trsym(150, 210)
  // 沟道下各层
  draw.rect(P(ygx0, 240), P(90, 248), fill: rgb("#d9d9d9"), stroke: st(ink, 0.4pt))
  draw.rect(P(106, 240), P(240, 248), fill: rgb("#d9d9d9"), stroke: st(ink, 0.4pt))
  txt(40, 254, [$\\mu m$], size: 6.5pt)
  txt(10, 246, [0.6], size: 6.5pt)
  txt(178, 246, [$⁺$ 1 $\\mu m$], size: 7pt)
  txt(132, 246, [漏极（n], size: 6.5pt)
  txt(222, 252, [0.3], size: 6.5pt)
  // 衬底
  draw.rect(P(ygx0, 260), P(ygx1, 282), fill: rgb("#8a8a8a"), stroke: none)
  txt(104, 270, [衬底], size: 8pt, fill: white)
  // 底部引出
  ln((28, 248), (28, 278), stroke: st(ink, 0.8pt))
  ln((160, 248), (160, 278), stroke: st(ink, 0.8pt))
  txt(34, 288, [读取源（n⁺）], size: 7pt, anchor: "west")
  txt(170, 288, [注入源（n⁺）], size: 7pt, anchor: "west")

  // ================= 右下：量子点器件俯视 =================
  rect(404, 158, 582, 274, stroke: st(ink, 0.9pt), fill: white)
  // 背景（橙色沟道区）与蓝色介质区
  draw.rect(P(408, 162), P(578, 270), fill: rgb("#c9743f"), stroke: none)
  draw.rect(P(452, 166), P(556, 250), fill: rgb("#2f5f9f"), stroke: none)
  // 黄色环形量子点
  draw.line(P(500, 188), P(536, 188), stroke: st(rgb("#f4d020"), 3.2pt))
  draw.line(P(536, 188), P(536, 222), stroke: st(rgb("#f4d020"), 3.2pt))
  draw.line(P(536, 222), P(500, 222), stroke: st(rgb("#f4d020"), 3.2pt))
  draw.line(P(500, 222), P(500, 188), stroke: st(rgb("#f4d020"), 3.2pt))
  // 栅极金属（灰色）与标签
  draw.rect(P(414, 168), P(446, 186), fill: rgb("#9a9a9a"), stroke: none)
  draw.rect(P(500, 160), P(548, 178), fill: rgb("#9a9a9a"), stroke: none)
  draw.rect(P(414, 232), P(470, 250), fill: rgb("#9a9a9a"), stroke: none)
  draw.rect(P(490, 228), P(540, 246), fill: rgb("#9a9a9a"), stroke: none)
  draw.rect(P(440, 190), P(468, 236), fill: rgb("#b9b9b9"), stroke: none)
  txt(430, 178, [栅极], size: 8pt)
  txt(520, 172, [栅极], size: 8pt)
  txt(442, 260, [栅极], size: 8pt)
  txt(516, 240, [栅极], size: 8pt)
  // QD 与标尺
  txt(520, 196, [QD], size: 7pt, fill: white)
  draw.line(P(486, 258), P(530, 258), stroke: st(ink, 1.4pt))
  txt(508, 252, [250 nm], size: 7pt)
  // 左端 V_b 与 R
  circle(400, 168, 4, fill: white, stroke: st(ink, 0.8pt))
  txt(390, 160, [$V_b$], size: 8pt)
  ln((400, 172), (400, 190), stroke: st(ink, 0.9pt))
  ln((400, 190), (414, 190), stroke: st(ink, 0.9pt))
  rect(390, 190, 410, 214, fill: white, stroke: st(ink, 0.8pt))
  txt(400, 202, [R], size: 7pt)
  ln((400, 214), (400, 240), stroke: st(ink, 0.9pt))
  ln((400, 240), (414, 240), stroke: st(ink, 0.9pt))
  // 右端接地
  ln((578, 190), (590, 190), stroke: st(ink, 0.9pt))
  ln((590, 182), (590, 198), stroke: st(ink, 0.9pt))
  ln((596, 186), (596, 194), stroke: st(ink, 0.9pt))
  ln((602, 189), (602, 191), stroke: st(ink, 0.9pt))
  // 中央框到右下角的虚线引线
  draw.line(P(426, 206), P(404, 200), stroke: st(ink, 0.6pt, dash: "dashed"))
})
