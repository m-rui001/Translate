// 图 13.2 保护努力所依托的八大“物种保护框架/学科传统”示意图
// 圆形信息图：外圈深蓝环标注八个以学者命名的框架（Keartonian、Linnean、Wallacean、Darwinian、
// Prestonian、Hutchinsonian、Raunkiaeran、Eltonian），内圈八个彩色扇区各配代表性图形：
//   Keartonian：相机—鱼类—等足类—端足类—显微镜（形态/标本记录）
//   Linnean：标本槽（Known vs Unknown）与寄生虫描记
//   Wallacean：地球（红色分布标记）与大型绦虫
//   Darwinian：系统发育树与寄生虫末端
//   Prestonian：Time–Space 轴上的锯齿状曲线与寄生虫体
//   Hutchinsonian：O₂ / pH、分子模型、生理耐受曲线（CV、Optimum）与梯度条
//   Raunkiaeran：生活史对策箭头（Attachment…Reproduction）与寄生虫
//   Eltonian：鱼类宿主、条形码与互作连线、寄生虫
// 几何（圆心 835,835，扇区半径 762，外环 765–829）与配色逐像素取自原图。
#set page(width: 13.0cm, height: 13.0cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1670
#let u = 13.0cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 8pt, weight: "bold", fill: black, anchor: "center", ang: 0deg, style: "normal") = draw.content(
  P(x, y), text(size: size, weight: weight, style: style, fill: fill, rotate(ang, reflow: true, body)), anchor: anchor,
)

// 基本几何常量
#let CX = 835.0
#let CY = 835.0
#let R_SEC = 762.0
#let R_RING = 829.0
#let R_MID = 793.0

// 配色
#let ring-col = rgb(70, 77, 121)
#let ink = rgb(22, 20, 22)
#let pink = rgb(247, 176, 171)
#let pink-out = rgb(58, 40, 40)
#let navy = rgb(61, 87, 128)
#let teal = rgb(91, 198, 198)

// 极坐标（数学角：0°=右，逆时针为正）
#let pol(ang, r) = {
  let a = ang * 1deg
  (CX + r * calc.cos(a), CY - r * calc.sin(a))
}

// 扇区色块（中心 + 圆弧多边形）
#let sector(a0, a1, n, fill) = {
  let pts = (P(CX, CY),)
  for i in range(n + 1) {
    let a = a0 + (a1 - a0) * i / n
    let (x, y) = pol(a, R_SEC)
    pts.push(P(x, y))
  }
  draw.line(..pts, close: true, fill: fill, stroke: none)
}

// 局部旋转坐标 → CeTZ 点
#let RP(cx, cy, ang, px, py) = {
  let a = ang * 1deg
  P(cx + px * calc.cos(a) - py * calc.sin(a), cy + px * calc.sin(a) + py * calc.cos(a))
}

// 沿平滑折线的“分节管”（用一串相互叠压的描边圆模拟分节虫体）
#let tube(pts, r0, r1, fill: pink) = {
  // Catmull-Rom 采样
  let samples = ()
  let n = pts.len()
  for i in range(n - 1) {
    let p0 = pts.at(calc.max(0, i - 1))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(n - 1, i + 2))
    for k in range(0, 8) {
      let t = k / 8.0
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * ((2 * p1.at(0)) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * ((2 * p1.at(1)) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      samples.push((x, y))
    }
  }
  samples.push(pts.at(n - 1))
  let m = samples.len()
  for (i, s) in samples.enumerate() {
    let f = if m > 1 { i / (m - 1) } else { 0 }
    let r = r0 + (r1 - r0) * f
    draw.circle(P(s.at(0), s.at(1)), radius: r * u, fill: fill, stroke: (paint: pink-out, thickness: 0.55pt))
  }
}

// 叶状寄生虫（吸虫/扁虫）：椭圆体 + 内部吸盘/卵黄腺点
#let flatworm(cx, cy, ang, rx, ry, out: pink-out) = {
  let body = ((-1.0, 0.0), (-0.72, -0.62), (-0.25, -0.82), (0.35, -0.8), (0.85, -0.45), (1.0, 0.0),
              (0.85, 0.45), (0.35, 0.8), (-0.25, 0.82), (-0.72, 0.62))
  let pts = body.map(q => RP(cx, cy, ang, q.at(0) * rx, q.at(1) * ry))
  draw.catmull(..pts, close: true, fill: pink, stroke: (paint: out, thickness: 1pt))
  // 内部结构：前端吸盘与中轴管道
  draw.circle(RP(cx, cy, ang, -0.55 * rx, 0), radius: ry * 0.28 * u, fill: white, stroke: (paint: out, thickness: 0.7pt))
  draw.line(RP(cx, cy, ang, -0.3 * rx, 0), RP(cx, cy, ang, 0.65 * rx, 0), stroke: (paint: out, thickness: 0.7pt))
  for s in (-0.15, 0.15) {
    draw.circle(RP(cx, cy, ang, 0.25 * rx, s * ry), radius: ry * 0.18 * u, fill: rgb(235, 150, 140), stroke: (paint: out, thickness: 0.5pt))
  }
}
// 细长绦虫/线虫：粗描边曲线
#let worm_line(pts, w: 4pt) = {
  let pp = pts.map(p => P(p.at(0), p.at(1)))
  draw.catmull(..pp, stroke: (paint: pink-out, thickness: w + 1.6pt))
  draw.catmull(..pp, stroke: (paint: pink, thickness: w))
}

#context canvas({
  draw.rect((0pt, 0pt), (13.0cm, -13.0cm), fill: white, stroke: none)

  // ============ 1. 外环底色 + 八个扇区 ============
  draw.circle(P(CX, CY), radius: R_RING * u, fill: ring-col, stroke: none)
  draw.circle(P(CX, CY), radius: R_SEC * u, fill: white, stroke: none)

  let secs = (
    (90, 135, rgb(248, 179, 173)),    // Keartonian
    (45, 90, rgb(220, 174, 210)),     // Linnean
    (0, 45, rgb(191, 179, 215)),      // Wallacean
    (-45, 0, rgb(122, 151, 181)),     // Darwinian
    (-90, -45, rgb(193, 212, 216)),   // Prestonian
    (-135, -90, rgb(179, 231, 227)),  // Hutchinsonian
    (180, 225, rgb(160, 197, 164)),   // Raunkiaeran
    (135, 180, rgb(252, 230, 190)),   // Eltonian
  )
  for (a0, a1, col) in secs { sector(a0, a1, 30, col) }

  // ============ 2. Keartonian（左上粉扇区） ============
  // 相机
  draw.rect(RP(764, 131, 0, -44, -30), RP(764, 131, 0, 44, 30), fill: teal, stroke: (paint: ink, thickness: 1.4pt))
  draw.rect(RP(760, 97, 0, -22, -8), RP(760, 97, 0, 22, 8), fill: teal, stroke: (paint: ink, thickness: 1.4pt))
  draw.circle(P(764, 131), radius: 20 * u, fill: white, stroke: (paint: ink, thickness: 1.8pt))
  draw.circle(P(764, 131), radius: 9 * u, fill: ink, stroke: none)
  // 相机向下的弯箭头
  draw.bezier(P(704, 140), P(710, 162), P(718, 175), P(730, 185), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(730, 185), P(712, 180), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(730, 185), P(722, 168), stroke: (paint: ink, thickness: 1.6pt))
  // 鱼类照片
  draw.rect(P(596, 152), P(846, 300), fill: rgb(232, 236, 238), stroke: (paint: rgb(170, 176, 180), thickness: 0.8pt))
  // 鱼体
  draw.line(..((-1.0, 0.0), (-0.72, -0.65), (-0.2, -0.85), (0.45, -0.75), (0.88, -0.35), (0.95, 0.0), (0.88, 0.35), (0.45, 0.75), (-0.2, 0.85), (-0.72, 0.65)).map(q => P(718 + q.at(0) * 104, 236 + q.at(1) * 50)), close: true, fill: rgb(196, 201, 205), stroke: (paint: rgb(110, 116, 120), thickness: 1pt))
  // 尾鳍、背鳍
  draw.line(P(806, 236), P(844, 205), P(842, 267), close: true, fill: rgb(140, 148, 153), stroke: (paint: rgb(95, 100, 104), thickness: 0.9pt))
  draw.line(P(670, 198), P(748, 192), P(712, 170), close: true, fill: rgb(140, 148, 153), stroke: (paint: rgb(95, 100, 104), thickness: 0.9pt))
  // 眼与体侧斑点
  draw.circle(P(642, 228), radius: 7 * u, fill: white, stroke: (paint: rgb(80, 84, 88), thickness: 0.8pt))
  draw.circle(P(642, 228), radius: 3.5 * u, fill: ink, stroke: none)
  for (dx, dy) in ((0, 10), (20, -8), (35, 12), (55, -10), (70, 15), (85, -5), (30, 22), (60, 24), (10, 28), (95, 8)) {
    draw.circle(P(650 + dx, 226 + dy), radius: 2 * u, fill: rgb(120, 128, 134), stroke: none)
  }
  // 培养皿与等足类
  draw.circle(P(500, 333), radius: (128 * u, 88 * u), fill: rgb(234, 236, 247), stroke: none)
  for i in range(0, 9) {
    let sx = 408 + i * 20
    let sy = 344 - 4 * calc.sin(i / 8.0 * 180deg * 3.0)
    draw.circle(P(sx, sy), radius: (15 * u, 25 * u), fill: rgb(166, 136, 110), stroke: (paint: rgb(78, 60, 46), thickness: 1pt))
  }
  // 头部、触角与足
  draw.circle(P(590, 344), radius: (13 * u, 20 * u), fill: rgb(150, 120, 96), stroke: (paint: rgb(78, 60, 46), thickness: 1pt))
  draw.line(P(600, 334), P(622, 322), stroke: (paint: rgb(78, 60, 46), thickness: 1pt))
  draw.line(P(600, 350), P(624, 358), stroke: (paint: rgb(78, 60, 46), thickness: 1pt))
  for i in range(0, 6) {
    draw.line(P(430 + i * 30, 364), P(426 + i * 30, 382), stroke: (paint: rgb(78, 60, 46), thickness: 0.8pt))
  }
  // 放大镜圈注
  draw.circle(P(592, 308), radius: 50 * u, stroke: (paint: ink, thickness: 2.2pt))
  // 从等足类指向端足类的黄箭头
  draw.bezier(P(662, 330), P(680, 340), P(694, 350), P(706, 364), stroke: (paint: rgb(210, 190, 130), thickness: 2.4pt))
  draw.line(P(706, 364), P(688, 360), stroke: (paint: rgb(210, 190, 130), thickness: 2.4pt))
  draw.line(P(706, 364), P(700, 346), stroke: (paint: rgb(210, 190, 130), thickness: 2.4pt))
  // 端足类（深色椭圆 + 金色虾体）
  draw.circle(P(725, 495), radius: (98 * u, 122 * u), fill: rgb(42, 38, 34), stroke: none)
  let shrimp = ((672, 420), (735, 405), (795, 435), (808, 500), (782, 560), (715, 582), (665, 545))
  let shs = ()
  let sn = shrimp.len()
  for i in range(0, sn - 1) {
    for k in range(0, 6) {
      let t = k / 6.0
      let x = shrimp.at(i).at(0) * (1 - t) + shrimp.at(i + 1).at(0) * t
      let y = shrimp.at(i).at(1) * (1 - t) + shrimp.at(i + 1).at(1) * t
      shs.push((x, y))
    }
  }
  for s in shs {
    draw.circle(P(s.at(0), s.at(1)), radius: 20 * u, fill: rgb(228, 190, 104), stroke: (paint: rgb(110, 84, 40), thickness: 0.9pt))
  }
  for i in range(0, 6) {
    let (px, py) = shs.at(i * 6 + 2)
    draw.line(P(px, py), P(px - 14, py + 22), stroke: (paint: rgb(110, 84, 40), thickness: 0.9pt))
  }
  // 显微镜（底座 + 弯臂 + 镜筒 + 载物台）
  draw.rect(P(742, 688), P(832, 706), fill: teal, stroke: (paint: ink, thickness: 1.3pt))
  draw.bezier(P(806, 690), P(830, 630), P(820, 560), P(780, 540), stroke: (paint: ink, thickness: 14pt))
  draw.bezier(P(806, 690), P(830, 630), P(820, 560), P(780, 540), stroke: (paint: teal, thickness: 10pt))
  draw.rect(RP(768, 560, 8, -18, -46), RP(768, 560, 8, 18, 46), fill: teal, stroke: (paint: ink, thickness: 1.2pt))
  draw.rect(P(745, 618), P(812, 630), fill: teal, stroke: (paint: ink, thickness: 1.2pt))
  draw.circle(P(770, 560), radius: 10 * u, fill: white, stroke: (paint: ink, thickness: 1.2pt))
  // 显微镜旁小弯箭头
  draw.bezier(P(690, 612), P(700, 632), P(716, 642), P(736, 646), stroke: (paint: ink, thickness: 1.6pt))

  // ============ 3. Linnean（右上浅紫扇区） ============
  // 6 个深蓝标本槽（略倾斜的平行四边形）
  let bars = ((865, 125), (870, 230), (895, 348), (925, 470), (950, 590), (975, 700))
  for (bx, by) in bars {
    let q = ((bx, by), (bx + 180, by), (bx + 196, by + 80), (bx + 16, by + 80))
    draw.line(..q.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb(64, 74, 118), stroke: none)
  }
  // 青色分界线：上方 Known，下方 Unknown
  draw.line(P(1150, 115), P(885, 752), stroke: (paint: rgb(124, 224, 222), thickness: 2.2pt))
  T(1090, 160, [已知与未知], size: 8.4pt, ang: 14deg)
  // 寄生虫描记（5 种）
  flatworm(1075, 233, -35, 62, 27)                  // 吸虫
  worm_line(((1000, 322), (1040, 300), (1080, 330), (1055, 365), (1010, 352), (1045, 330), (1095, 345), (1125, 360)), w: 4pt)  // 盘曲线虫
  flatworm(985, 445, 22, 60, 24)                    // 扁虫
  worm_line(((905, 570), (930, 545), (965, 555), (950, 590), (920, 600), (955, 610), (1000, 620)), w: 3.4pt)  // S 形线虫
  flatworm(922, 676, 68, 52, 24)                    // 叶状吸虫

  // ============ 4. Wallacean（右上淡紫扇区） ============
  // 地球
  draw.circle(P(1290, 610), radius: 195 * u, fill: rgb(215, 238, 244), stroke: (paint: navy, thickness: 1.6pt))
  // 大陆（深蓝块面，简化轮廓）
  let conts = (
    ((1188, 545), (1220, 505), (1260, 495), (1282, 530), (1300, 565), (1270, 610), (1240, 650), (1205, 665), (1185, 620), (1200, 585)),
    ((1300, 505), (1330, 470), (1380, 450), (1430, 455), (1465, 490), (1455, 530), (1420, 550), (1380, 570), (1340, 555), (1305, 535)),
    ((1090, 560), (1120, 540), (1150, 555), (1160, 590), (1135, 625), (1105, 605)),
    ((1415, 650), (1450, 638), (1470, 668), (1450, 695), (1418, 690)),
    ((1230, 700), (1265, 690), (1275, 715), (1245, 730)),
  )
  for c in conts {
    draw.line(..c.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb(74, 94, 134), stroke: none)
  }
  // 红色分布标记（十字）
  for (mx, my) in ((1210, 560), (1250, 495), (1365, 475), (1435, 505), (1430, 585), (1310, 620), (1190, 640), (1395, 690)) {
    draw.line(P(mx - 11, my), P(mx + 11, my), stroke: (paint: rgb(206, 60, 58), thickness: 2.6pt))
    draw.line(P(mx, my - 11), P(mx, my + 11), stroke: (paint: rgb(206, 60, 58), thickness: 2.6pt))
  }
  // 大型分节绦虫：两段拱形粗管 + 细颈
  tube(((1035, 715), (1065, 665), (1110, 630), (1160, 630), (1210, 670), (1245, 735), (1272, 778)), 20, 21)
  tube(((1272, 778), (1310, 770), (1345, 720), (1360, 650), (1365, 575), (1362, 510), (1374, 462)), 21, 15)
  tube(((1374, 462), (1395, 460), (1418, 484), (1436, 520), (1440, 552)), 9, 4)
  draw.circle(P(1440, 556), radius: 7 * u, fill: pink, stroke: (paint: pink-out, thickness: 1pt))

  // ============ 5. Darwinian（右下灰蓝扇区） ============
  let tree = (paint: navy, thickness: 2pt)
  draw.line(P(985, 900), P(1245, 1065), stroke: tree)
  draw.line(..((1060, 935), (1050, 882), (1385, 895)).map(p => P(p.at(0), p.at(1))), stroke: tree)
  draw.line(..((1108, 962), (1100, 928), (1340, 945)).map(p => P(p.at(0), p.at(1))), stroke: tree)
  draw.line(..((1168, 1000), (1195, 1038), (1255, 1082)).map(p => P(p.at(0), p.at(1))), stroke: tree)
  draw.line(..((1245, 1065), (1345, 1120)).map(p => P(p.at(0), p.at(1))), stroke: tree)
  flatworm(1432, 922, -20, 64, 27)
  flatworm(1398, 1005, 18, 62, 25)
  flatworm(1292, 1104, 38, 68, 28)
  worm_line(((1385, 1075), (1410, 1065), (1435, 1085), (1440, 1118), (1420, 1132)), w: 4pt)

  // ============ 6. Prestonian（右下淡青扇区） ============
  // 坐标轴（Time 向下、Space 向右下）
  let ax = (paint: ink, thickness: 2.4pt)
  draw.line(P(885, 950), P(885, 1500), stroke: ax)
  draw.line(..((872, 1476), (885, 1508), (898, 1476)).map(p => P(p.at(0), p.at(1))), stroke: ax)
  draw.line(P(885, 950), P(1252, 1326), stroke: ax)
  draw.line(..((1230, 1320), (1258, 1334), (1240, 1306)).map(p => P(p.at(0), p.at(1))), stroke: ax)
  T(848, 1210, [时间], size: 12.5pt, ang: 90deg)
  T(1102, 1128, [空间], size: 12.5pt, ang: 45deg)
  // 两条锯齿状下降曲线
  let purple = (paint: rgb(61, 90, 130), thickness: 2.4pt)
  let magenta = (paint: rgb(212, 106, 160), thickness: 2.4pt)
  draw.line(..((905, 1015), (935, 1055), (918, 1090), (952, 1118), (914, 1158), (952, 1200), (898, 1238), (952, 1268), (918, 1308), (985, 1342), (938, 1372), (988, 1402)).map(p => P(p.at(0), p.at(1))), stroke: purple)
  draw.line(..((898, 995), (928, 1038), (912, 1085), (968, 1118), (920, 1168), (978, 1208), (922, 1250), (992, 1282), (935, 1325), (1020, 1360), (945, 1392), (1062, 1428)).map(p => P(p.at(0), p.at(1))), stroke: magenta)
  // 两枚寄生虫体（紫红描边）
  flatworm(1095, 1338, 62, 70, 28, out: rgb(120, 70, 140))
  flatworm(1168, 1308, 62, 70, 30, out: rgb(100, 80, 150))

  // ============ 7. Hutchinsonian（左下青绿扇区） ============
  T(757, 1000, [O#sub[2]], size: 18pt)
  T(712, 1070, [pH], size: 16pt)
  // 分子模型（右侧大球团 + 左侧小球团）
  let balls = ((768, 1140, 18), (748, 1108, 9), (788, 1110, 9), (742, 1172, 9), (790, 1160, 9))
  for (i, b) in balls.enumerate() {
    if i > 0 {
      draw.line(P(768, 1140), P(b.at(0), b.at(1)), stroke: (paint: rgb(50, 56, 96), thickness: 3pt))
    }
  }
  for (bx, by, br) in balls {
    draw.circle(P(bx, by), radius: br * u, fill: rgb(78, 86, 136), stroke: (paint: ink, thickness: 1.4pt))
  }
  let smalls = ((705, 1152, 9), (685, 1135, 6), (722, 1138, 6), (688, 1168, 6), (720, 1165, 6))
  for (i, b) in smalls.enumerate() {
    if i > 0 { draw.line(P(705, 1152), P(b.at(0), b.at(1)), stroke: (paint: rgb(50, 56, 96), thickness: 2pt)) }
  }
  for (bx, by, br) in smalls {
    draw.circle(P(bx, by), radius: br * u, fill: rgb(78, 86, 136), stroke: (paint: ink, thickness: 1.2pt))
  }
  // 耐受曲线坐标轴与曲线
  draw.line(P(472, 1395), P(565, 1162), stroke: (paint: ink, thickness: 2.6pt))
  draw.line(..((552, 1168), (568, 1158), (566, 1176)).map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 2.6pt))
  draw.line(P(488, 1400), P(690, 1450), stroke: (paint: ink, thickness: 3pt))
  let curve = ((492, 1398), (535, 1394), (560, 1380), (590, 1345), (620, 1300), (650, 1270), (680, 1262), (688, 1270), (692, 1300), (690, 1350), (690, 1400), (692, 1448))
  draw.catmull(..curve.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 3.2pt))
  // 两条虚线 CV 界线与文字
  let dash = (paint: ink, thickness: 1.8pt, dash: (array: (6pt, 4pt), phase: 0pt))
  draw.line(P(543, 1335), P(613, 1212), stroke: dash)
  draw.line(P(692, 1440), P(760, 1270), stroke: dash)
  T(620, 1200, [CV], size: 9pt)
  T(766, 1258, [CV], size: 9pt)
  // Optimum 与峰顶小箭头
  T(733, 1216, [最适], size: 9pt, ang: -14deg)
  draw.line(P(684, 1262), P(680, 1232), stroke: (paint: ink, thickness: 1.8pt))
  draw.line(..((673, 1240), (680, 1228), (690, 1240)).map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 1.8pt))
  // x 轴上的白色小箭头
  for (tx, ty) in ((560, 1388), (672, 1430)) {
    draw.line(..((tx, ty), (tx + 16, ty - 8), (tx + 16, ty + 8)).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: ink, thickness: 1.2pt))
  }
  // 底部梯度条（蓝紫 → 粉红）
  for i in range(0, 70) {
    let f = i / 69.0
    let xx = 455 + i * 2.2
    let yy = 1408 + i * 0.45
    let col = if f < 0.5 { rgb(int(70 + (150 - 70) * f * 2), int(90 + (90 - 90) * f * 2), int(160 + (170 - 160) * f * 2)) } else { rgb(int(150 + (232 - 150) * (f - 0.5) * 2), int(90 + (110 - 90) * (f - 0.5) * 2), int(170 + (150 - 170) * (f - 0.5) * 2)) }
    draw.line(P(xx, yy), P(xx, yy + 18), stroke: (paint: col, thickness: 1.3pt))
  }
  draw.line(P(455, 1408), P(609, 1439), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(455, 1426), P(609, 1457), stroke: (paint: ink, thickness: 1.4pt))

  // ============ 8. Raunkiaeran（左下绿扇区） ============
  // 生活史对策标签
  T(155, 950, [附着], size: 8.6pt, ang: 25deg)
  T(480, 890, [扩散], size: 8.6pt)
  T(672, 940, [存活], size: 8.6pt)
  T(480, 952, [定殖], size: 8.6pt, ang: 10deg)
  T(610, 1138, [持续], size: 8.6pt, ang: 28deg)
  T(175, 1182, [摄食], size: 8.6pt)
  T(415, 1392, [繁殖], size: 8.6pt)
  // 从共同起点发散出的彩色箭头
  let arrow(x0, y0, x1, y1, col, w: 3.2pt) = {
    let a = calc.atan2(y1 - y0, x1 - x0)
    let hx = x1 - 22 * calc.cos(a)
    let hy = y1 - 22 * calc.sin(a)
    draw.line(P(x0, y0), P(hx, hy), stroke: (paint: ink, thickness: w + 1.2pt))
    draw.line(P(x0, y0), P(hx, hy), stroke: (paint: col, thickness: w))
    let px = -calc.sin(a) * 12
    let py = calc.cos(a) * 12
    let head = ((x1, y1), (hx + px, hy + py), (hx - px, hy - py))
    draw.line(..head.map(p => P(p.at(0), p.at(1))), close: true, fill: col, stroke: (paint: ink, thickness: 1.2pt))
  }
  let ox = 438
  let oy = 1248
  arrow(ox, oy, 200, 985, white, w: 4pt)         // Attachment
  arrow(ox, oy, 415, 915, rgb(244, 148, 50))     // Disperse
  arrow(ox, oy, 628, 972, rgb(48, 80, 112))      // Survival
  arrow(ox, oy, 530, 1020, rgb(244, 148, 50))    // Establish
  arrow(ox, oy, 558, 1150, rgb(190, 218, 190))   // Persist
  arrow(ox, oy, 245, 1190, rgb(236, 120, 60))    // Feeding
  arrow(ox, oy, 448, 1352, rgb(212, 106, 160))   // Reproduction
  // 两枚寄生虫
  flatworm(255, 1010, -25, 62, 28)
  flatworm(338, 1258, 22, 66, 28)
  draw.circle(P(320, 1252), radius: 8 * u, fill: rgb(240, 150, 60), stroke: (paint: pink-out, thickness: 1pt))
  draw.circle(P(356, 1264), radius: 8 * u, fill: rgb(240, 150, 60), stroke: (paint: pink-out, thickness: 1pt))

  // ============ 9. Eltonian（左上米黄扇区） ============
  // 三条鱼（蓝/青/蓝灰）
  let fish(cx, cy, col) = {
    let pts = ((cx - 46, cy), (cx - 28, cy - 14), (cx + 2, cy - 17), (cx + 24, cy - 10), (cx + 38, cy), (cx + 24, cy + 10), (cx + 2, cy + 17), (cx - 28, cy + 14))
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: col, stroke: (paint: ink, thickness: 1.2pt))
    draw.line(P(cx + 36, cy), P(cx + 54, cy - 13), P(cx + 54, cy + 13), close: true, fill: col, stroke: (paint: ink, thickness: 1.1pt))
    draw.circle(P(cx - 28, cy - 3), radius: 3.2 * u, fill: ink, stroke: none)
  }
  fish(210, 404, rgb(70, 120, 180))
  fish(310, 392, rgb(120, 190, 200))
  fish(410, 408, rgb(120, 140, 185))
  // 上、下两排条形码
  let barcode(x0, y0, n, seed) = {
    for i in range(0, n) {
      let wt = 5 + calc.rem(i * 7 + seed, 5) * 2
      let gap = 6 + calc.rem(i * 3 + seed, 4) * 2
      let hh = 34 + calc.rem(i * 5 + seed, 3) * 10
      draw.rect(P(x0, y0 + (56 - hh) / 2), P(x0 + wt, y0 + (56 + hh) / 2), fill: rgb(65, 75, 118), stroke: none)
      x0 += wt + gap
    }
  }
  barcode(195, 452, 20, 1)
  barcode(195, 612, 20, 4)
  // 两排之间的彩色互作连线
  let links = ((210, 480, 250, 1), (250, 480, 320, 2), (285, 480, 235, 3), (320, 480, 380, 2), (355, 480, 290, 1), (390, 480, 440, 3), (425, 480, 360, 2), (460, 480, 480, 1), (490, 480, 415, 3), (225, 480, 460, 2), (270, 480, 405, 1), (300, 480, 495, 3), (340, 480, 345, 2), (375, 480, 265, 1), (410, 480, 300, 3), (445, 480, 370, 2), (475, 480, 455, 1))
  for (tx, ty, bx, cid) in links {
    let col = if cid == 1 { rgb(214, 106, 160) } else if cid == 2 { rgb(120, 190, 140) } else { rgb(80, 130, 190) }
    draw.line(P(tx, 494), P(bx, 610), stroke: (paint: col, thickness: 1pt))
  }
  // 三枚寄生虫
  worm_line(((250, 720), (280, 700), (310, 715), (305, 745), (275, 750)), w: 4pt)
  flatworm(372, 700, -10, 56, 25)
  flatworm(462, 712, 14, 58, 26)

  // ============ 10. 扇区间黑色分界线 + 圆环 ============
  for k in range(0, 8) {
    let a = k * 45.0
    let (x0, y0) = pol(a, 88)
    let (x1, y1) = pol(a, R_SEC)
    draw.line(P(x0, y0), P(x1, y1), stroke: (paint: ink, thickness: 1.5pt))
    let (u0, v0) = pol(a, R_SEC)
    let (u1, v1) = pol(a, R_RING)
    draw.line(P(u0, v0), P(u1, v1), stroke: (paint: rgb(30, 32, 48), thickness: 1.2pt))
  }
  draw.circle(P(CX, CY), radius: R_SEC * u, stroke: (paint: ink, thickness: 1.5pt))
  draw.circle(P(CX, CY), radius: R_RING * u, stroke: (paint: ink, thickness: 1.8pt))

  // 外环文字（沿切线方向，顶部朝外）
  let names = (
    ("基顿式", 112.5), ("林奈式", 67.5), ("华莱士式", 22.5), ("达尔文式", -22.5),
    ("普雷斯顿式", -67.5), ("哈钦森式", -112.5), ("劳恩凯尔式", -157.5), ("埃尔顿式", 157.5),
  )
  for (nm, ang) in names {
    let (tx, ty) = pol(ang, R_MID)
    // 切线方向排版，但统一翻正到可读方向（下半环不再倒置）
    let rot = 90deg - ang * 1deg
    if rot > 90deg { rot -= 180deg }
    if rot < -90deg { rot += 180deg }
    T(tx, ty, nm, size: 8.3pt, fill: white, ang: rot)
  }

  // ============ 11. 中心白色圆与 8 支向外箭头 ============
  draw.circle(P(CX, CY), radius: 88 * u, fill: white, stroke: (paint: ink, thickness: 1.8pt))
  for ang in (22.5, 67.5, 112.5, 157.5, 202.5, 247.5, 292.5, 337.5) {
    let a = ang * 1deg
    let dx = calc.cos(a)
    let dy = -calc.sin(a)
    let b0 = (CX + dx * 22, CY + dy * 22)
    let b1 = (CX + dx * 60, CY + dy * 60)
    let head = (
      (CX + dx * 80, CY + dy * 80),
      (CX + dx * 56 - dy * 13, CY + dy * 56 + dx * 13),
      (CX + dx * 56 + dy * 13, CY + dy * 56 - dx * 13),
    )
    draw.line(P(b0.at(0), b0.at(1)), P(b1.at(0), b1.at(1)), stroke: (paint: ink, thickness: 5pt))
    draw.line(P(b0.at(0), b0.at(1)), P(b1.at(0), b1.at(1)), stroke: (paint: white, thickness: 2.4pt))
    draw.line(..head.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: ink, thickness: 1.4pt))
  }
})
