// =====================================================================
// 图 17.2 —— 褐鳟（Salmo trutta）体长—三种寄生蠕虫感染强度关系
// 原图：figures/fig17_2.png（1670 × 754 px）
//   · 左上方：一幅褐鳟侧视插图（头向左，体侧具黑色与红色斑点、
//     背鳍/脂鳍/胸鳍/腹鳍/臀鳍/尾鳍及鳍条），横跨图幅上半部；
//   · 双纵轴：左轴为 Hysterothylacium sp. 与 C. australis（0–160），
//     右轴为 G. carvajalregorum（0–160），每 20 一标；
//   · 横轴：11 个鱼类体长组（3–5 cm），每组 3 根柱：
//     深蓝 = Hysterothylacium sp.，白色 = Corynosoma australe，
//     青绿 = Grillotia carvajalregorum；
//   · 两个红色椭圆分别圈出第 9 组（G. carvajalregorum 升高）与第 11 组
//     （三种寄生虫均明显升高）的柱形；底部为 3 项图例。
// 柱高按原图像素量取（基线 y = 551，160 对应 y = 15）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 754
#let u = 14.0 / W
#let S(x) = x * u * 1cm
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(34), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(34), fill: black, anchor: "center", ang: 0deg, weight: "regular", style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, style: style, rotate(ang, reflow: true, body)), anchor: anchor)

// 平滑闭合轮廓（Catmull-Rom → 三次贝塞尔）
#let blob(pts) = {
  let n = pts.len()
  let cmds = (("M", P(pts.at(0).at(0), pts.at(0).at(1))),)
  for i in range(0, n) {
    let p0 = pts.at(calc.rem(i - 1 + n, n))
    let p1 = pts.at(i)
    let p2 = pts.at(calc.rem(i + 1, n))
    let p3 = pts.at(calc.rem(i + 2, n))
    let c1 = (p1.at(0) + (p2.at(0) - p0.at(0)) / 6, p1.at(1) + (p2.at(1) - p0.at(1)) / 6)
    let c2 = (p2.at(0) - (p3.at(0) - p1.at(0)) / 6, p2.at(1) - (p3.at(1) - p1.at(1)) / 6)
    cmds.push(("C", P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), P(p2.at(0), p2.at(1))))
  }
  cmds.push(("Z",))
  cmds
}
#let shape(pts, fill: none, stroke: none) = draw.svg-path(..blob(pts), fill: fill, stroke: stroke)
#let poly(pts, fill: none, stroke: none) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, th: 2, col: black) = {
  let n = pts.len()
  let cmds = (("M", P(pts.at(0).at(0), pts.at(0).at(1))),)
  for i in range(0, n - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i); let p2 = pts.at(i + 1)
    let p3 = if i + 2 >= n { pts.at(n - 1) } else { pts.at(i + 2) }
    let c1 = (p1.at(0) + (p2.at(0) - p0.at(0)) / 6, p1.at(1) + (p2.at(1) - p0.at(1)) / 6)
    let c2 = (p2.at(0) - (p3.at(0) - p1.at(0)) / 6, p2.at(1) - (p3.at(1) - p1.at(1)) / 6)
    cmds.push(("C", P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), P(p2.at(0), p2.at(1))))
  }
  draw.svg-path(..cmds, stroke: (paint: col, thickness: S(th)), fill: none)
}

// 鱼鳍（扇形，带鳍条）：base 为基部两点，tip 方向端点列表
#let fin(base1, base2, tips, fill, edge: rgb("#6a4a20")) = {
  // 以直线折线勾勒鳍外形（鳍条呈放射状）
  let all = (base1,) + tips + (base2,)
  poly(all, fill: fill, stroke: (paint: edge, thickness: S(2.6)))
  // 鳍条（自基部中点向各 tips 的细线）
  let bx = (base1.at(0) + base2.at(0)) / 2
  let by = (base1.at(1) + base2.at(1)) / 2
  for t in tips {
    draw.line(P(bx, by), P(t.at(0), t.at(1)), stroke: (paint: edge, thickness: S(1.5)))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 褐鳟插图 =====================
  // 尾鳍（先画，位于体后）
  fin((822, 180), (822, 208), ((880, 130), (940, 96), (988, 72), (1002, 104), (984, 148), (996, 190), (986, 232), (1000, 282), (950, 276), (890, 250)),
      rgb("#c08a3a"), edge: rgb("#6d4a1c"))
  // 尾柄上的深色斑点
  for p in ((850, 186, 5), (862, 198, 6), (846, 202, 4), (874, 190, 5), (868, 206, 4)) {
    draw.circle(P(p.at(0), p.at(1)), radius: S(p.at(2)), fill: rgb("#5a3c1a"), stroke: none)
  }
  // 背鳍（带棘）
  fin((470, 122), (650, 124), ((490, 100), (516, 82), (548, 66), (584, 58), (614, 66), (636, 84), (650, 104)), rgb("#d9b75a"), edge: rgb("#6d4a1c"))
  // 脂鳍
  shape(((686, 128), (700, 104), (716, 100), (724, 122)), fill: rgb("#c9a04e"), stroke: (paint: rgb("#6d4a1c"), thickness: S(2.4)))
  // 臀鳍
  fin((636, 254), (678, 262), ((686, 284), (708, 300), (682, 306), (652, 286)), rgb("#d9b75a"), edge: rgb("#6d4a1c"))
  // 腹鳍
  fin((512, 268), (548, 282), ((532, 300), (488, 318), (480, 300)), rgb("#d9b75a"), edge: rgb("#6d4a1c"))

  // 体干（含头、躯干）
  let body = (
    (294, 168), (306, 148), (338, 130), (388, 118), (448, 112), (516, 112),
    (584, 118), (650, 128), (712, 144), (762, 160), (802, 174), (826, 182),
    (826, 204), (802, 212), (762, 226), (712, 244), (654, 258), (592, 268),
    (522, 274), (456, 272), (398, 262), (352, 246), (320, 226), (300, 200),
    (294, 182),
  )
  shape(body, fill: rgb("#b9a469"), stroke: (paint: rgb("#6b5a2c"), thickness: S(3)))
  // 背部橄榄褐色带
  shape(((310, 152), (360, 126), (440, 114), (530, 113), (620, 120), (700, 138), (770, 160), (810, 176),
         (820, 184), (770, 178), (700, 164), (630, 152), (550, 148), (470, 148), (400, 154), (350, 168), (320, 180)),
        fill: rgb("#8d7c46"), stroke: none)
  // 腹部淡黄色
  shape(((330, 232), (390, 252), (460, 264), (540, 266), (620, 260), (690, 246), (760, 222), (808, 206),
         (790, 214), (740, 232), (680, 250), (610, 264), (530, 270), (450, 268), (390, 256), (350, 240)),
        fill: rgb("#ead9a8"), stroke: none)
  // 体侧粉红色纵带（侧线附近）
  shape(((420, 196), (520, 190), (620, 186), (710, 188), (770, 194), (800, 198),
         (770, 206), (710, 202), (620, 200), (520, 204), (430, 210)),
        fill: rgb("#cf9f8c"), stroke: none)
  // 侧线（细弧线）
  curve(((408, 182), (470, 174), (560, 168), (650, 166), (730, 170), (800, 180), (824, 192)), th: 2.2, col: rgb("#7a6330"))
  // 鳃盖弧线（头部后缘）
  curve(((398, 130), (410, 160), (414, 196), (402, 228), (384, 244)), th: 3.2, col: rgb("#5a4a22"))
  // 口（微张，下颌略突出）
  draw.line(P(296, 168), P(322, 176), P(348, 186), stroke: (paint: rgb("#4a3418"), thickness: S(4)))
  draw.line(P(300, 186), P(330, 190), stroke: (paint: rgb("#4a3418"), thickness: S(3)))
  // 眼
  draw.circle(P(350, 152), radius: S(15), fill: rgb("#e9dcc0"), stroke: (paint: rgb("#3a2c12"), thickness: S(3)))
  draw.circle(P(351, 152), radius: S(8), fill: rgb("#1a1408"), stroke: none)
  draw.circle(P(348, 149), radius: S(2.6), fill: white, stroke: none)
  // 胸鳍（覆盖体侧）
  fin((444, 202), (472, 214), ((452, 240), (426, 258), (404, 252)), rgb("#d9b75a"), edge: rgb("#6d4a1c"))

  // 体侧黑斑与红斑（手工点位，模拟原图斑点分布）
  let spots = (
    (370, 140, 4), (392, 132, 5), (414, 146, 4), (432, 128, 4), (452, 138, 5),
    (470, 124, 4), (486, 144, 5), (504, 130, 4), (524, 140, 6), (540, 124, 4),
    (560, 138, 5), (580, 128, 4), (598, 146, 5), (616, 132, 4), (636, 150, 6),
    (654, 136, 4), (672, 156, 5), (692, 146, 4), (708, 164, 5), (730, 152, 4),
    (748, 172, 5), (768, 162, 4), (786, 180, 4), (800, 172, 3),
    (366, 170, 3), (384, 160, 4), (404, 172, 4), (444, 166, 4), (466, 158, 3),
    (490, 166, 4), (516, 158, 3), (546, 162, 4), (574, 158, 3), (604, 164, 4),
    (632, 160, 3), (662, 166, 4), (690, 164, 3), (720, 170, 4), (752, 176, 3),
    (780, 178, 3), (806, 182, 3),
    (438, 184, 3), (470, 178, 3), (502, 174, 3), (534, 170, 3), (566, 170, 3),
    (598, 174, 3), (630, 172, 3), (662, 176, 3), (694, 180, 3), (726, 184, 3),
    (758, 190, 3), (786, 192, 3),
    (420, 210, 3), (452, 208, 4), (482, 202, 3), (512, 200, 4), (542, 196, 3),
    (572, 198, 4), (602, 198, 3), (632, 200, 4), (662, 204, 3), (692, 208, 4),
    (724, 210, 3), (756, 216, 3), (786, 214, 3),
    (474, 224, 3), (506, 222, 4), (538, 220, 3), (570, 220, 4), (602, 222, 3),
    (634, 224, 4), (666, 228, 3), (698, 232, 3), (730, 236, 3), (762, 232, 3),
    (500, 244, 3), (534, 244, 4), (568, 246, 3), (602, 246, 3), (636, 246, 4),
    (670, 248, 3), (704, 244, 3),
  )
  for s in spots {
    draw.circle(P(s.at(0), s.at(1)), radius: S(s.at(2)), fill: rgb("#4a381c"), stroke: none)
  }
  // 红色斑点（沿侧线分布）
  for s in ((456, 190, 4), (494, 180, 4), (530, 186, 4), (566, 180, 4), (604, 184, 4),
            (640, 182, 4), (678, 186, 4), (714, 190, 4), (748, 196, 4), (782, 200, 4)) {
    draw.circle(P(s.at(0), s.at(1)), radius: S(s.at(2)), fill: rgb("#b9583a"), stroke: none)
  }

  // ===================== 坐标轴 =====================
  // 左轴、右轴、底轴
  draw.line(P(147, 15), P(147, 552), stroke: (paint: black, thickness: S(5)))
  draw.line(P(1536, 15), P(1536, 552), stroke: (paint: black, thickness: S(5)))
  draw.line(P(147, 552), P(1536, 552), stroke: (paint: black, thickness: S(5)))
  // 纵轴刻度与数字（0–160，每 20）
  for v in range(0, 161, step: 20) {
    let y = 550 - v * 3.344
    draw.line(P(147, y), P(132, y), stroke: (paint: black, thickness: S(4)))
    draw.line(P(1536, y), P(1551, y), stroke: (paint: black, thickness: S(4)))
    T(124, y, str(v), size: S(32), anchor: "east", weight: "bold")
    T(1560, y, str(v), size: S(32), anchor: "west", weight: "bold")
  }
  // 纵轴标题（斜体）
  T(28, 330, [Hysterothylacium sp. C. australe], size: S(36), ang: -90deg, style: "italic")
  T(1648, 300, [G. carvajalregorum], size: S(36), ang: -90deg, style: "italic")

  // 横轴分组与刻度
  let bx0 = 181
  for i in range(0, 11) {
    let xc = bx0 + i * 121 + 36
    draw.line(P(xc - 3, 552), P(xc - 3, 566), stroke: (paint: black, thickness: S(4)))
    draw.line(P(xc + 45, 552), P(xc + 45, 566), stroke: (paint: black, thickness: S(4)))
    T(xc + 21, 590, [3–5], size: S(32), weight: "bold")
  }
  T(820, 642, [全长 (cm)], size: S(42), weight: "bold")

  // ===================== 柱形 =====================
  // 每一组：蓝色（左）、白色（中）、青绿（右），柱宽 24，基线 551
  let tops = (
    (550, 550, 546), (550, 550, 544), (550, 550, 533), (550, 546, 521),
    (543, 550, 512), (524, 546, 483), (531, 542, 479), (529, 531, 466),
    (519, 508, 417), (456, 441, 257), (419, 173, 63),
  )
  let cols = (rgb("#435e8e"), white, rgb("#2bb8b2"))
  for i in range(0, 11) {
    let xb = bx0 + i * 121
    for k in range(0, 3) {
      let top = tops.at(i).at(k)
      if top < 550 {
        draw.rect(P(xb + k * 24, top), P(xb + k * 24 + 24, 551), fill: cols.at(k),
                  stroke: (paint: black, thickness: S(3.2)))
      }
    }
  }

  // 两个红色椭圆（强调第 9 组与第 11 组）
  draw.circle(P(1187.5, 454.5), radius: (S(76), S(120)), fill: none, stroke: (paint: rgb("#d84a45"), thickness: S(5)))
  draw.circle(P(1430, 301.5), radius: (S(76), S(276)), fill: none, stroke: (paint: rgb("#d84a45"), thickness: S(5)))

  // ===================== 底部图例 =====================
  let ly = 722
  draw.rect(P(4, ly - 18), P(44, ly + 18), fill: rgb("#435e8e"), stroke: (paint: black, thickness: S(3.2)))
  T(58, ly, [Hysterothylacium sp.], size: S(30), anchor: "west", weight: "bold", style: "italic")
  draw.rect(P(520, ly - 18), P(560, ly + 18), fill: white, stroke: (paint: black, thickness: S(3.2)))
  T(574, ly, [Corynosoma australe], size: S(34), anchor: "west", weight: "bold", style: "italic")
  draw.rect(P(1040, ly - 18), P(1080, ly + 18), fill: rgb("#2bb8b2"), stroke: (paint: black, thickness: S(3.2)))
  T(1094, ly, [Grillotia carvajalregorum], size: S(34), anchor: "west", weight: "bold", style: "italic")
})
