// =====================================================================
// 图 16.10 —— “真菌环（Mycoloop）”示意图：硅藻–壶菌–轮虫–沉降与再循环
// 原图：figures/fig16_10.png（1670 × 1310 px）
// 语义结构：
//   · 左上 ¹⁵N-labelling 大箭头指向硅藻 Synedra 群体（8 个纺锤形硅藻细胞
//     相互交叉成簇）；
//   · “Chytrids infection” 蓝色箭头 → 被壶菌感染后的硅藻群体（细胞内出现
//     红色孢子囊/游动孢子囊）；
//   · 向下箭头 → “Chytrids zoospore”（11 个带鞭毛的游动孢子，球形、内含
//     青色团块，外伸波浪形鞭毛）；
//   · 游动孢子经斜向蓝箭头被轮虫（Rotifers，4 只背面观：纤毛冠、躯干、
//     足与趾）摄食；
//   · “Inedible to the rotifers”说明未感染硅藻对轮虫不可食，上方虚线弧
//     与粉色大 X 表示此路径不通；
//   · “Sinking”黑色粗箭头表示硅藻沉降（底部另一簇硅藻）；
//   · 红色弧线与箭头“Mycoloop”表示经由壶菌–游动孢子–轮虫途径把碳/氮
//     重新送回水体食物网的真菌环。
// 所有形态（纺锤形硅藻、游动孢子、轮虫）均为手工坐标绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1310
#let u = 14.0 / W
#let S(x) = x * u * 1cm
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(34), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(34), fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor)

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

#let teal = rgb("#4ec9c0")
#let redsp = rgb("#e2645f")
#let blue = rgb("#4a6a9a")

// 硅藻（Synedra）纺锤形细胞：中心 (cx,cy)，长 L、宽 Wd、倾角 ang（度），
// spots 为沿体轴的红色孢子囊位置（-0.4..0.4 的比例），每个元素为 (位置, 半径)
#let spindle(cx, cy, L, Wd, ang, spots: ()) = {
  let a = ang
  let ca = calc.cos(a)
  let sa = calc.sin(a)
  let pt(u, v) = (cx + u * ca - v * sa, cy + u * sa + v * ca)
  let pts = ()
  for (uu, vv) in ((-0.48, 0.0), (-0.36, -0.34), (-0.14, -0.50), (0.14, -0.50),
                   (0.36, -0.34), (0.48, 0.0), (0.36, 0.34), (0.14, 0.50),
                   (-0.14, 0.50), (-0.36, 0.34)) {
    let q = pt(uu * L, vv * Wd)
    pts.push(q)
  }
  shape(pts, fill: teal, stroke: (paint: black, thickness: S(3.4)))
  // 中央白色纵带（硅藻壳缝/细胞质带）
  let w1 = pt(-0.40 * L, 0)
  let w2 = pt(0.40 * L, 0)
  draw.line(P(w1.at(0), w1.at(1)), P(w2.at(0), w2.at(1)), stroke: (paint: white, thickness: S(Wd * 0.30), cap: "round"))
  // 红色孢子囊
  for s in spots {
    let q = pt(s.at(0) * L, 0)
    draw.circle(P(q.at(0), q.at(1)), radius: S(s.at(1)), fill: redsp, stroke: none)
  }
}

// 游动孢子：中心 (x,y)、半径 r、鞭毛方向角 fdir（度）及弯曲方向 cur（±1）
#let zoospore(x, y, r, fdir, cur: 1) = {
  draw.circle(P(x, y), radius: S(r), fill: white, stroke: (paint: black, thickness: S(4.2)))
  // 内部青色团块（占据一侧的新月/豆形）
  let a = fdir * 1deg
  let cx2 = x + r * 0.30 * calc.cos(a)
  let cy2 = y + r * 0.30 * calc.sin(a)
  shape(((cx2 - r * 0.55, cy2 - r * 0.35), (cx2 + r * 0.10, cy2 - r * 0.62),
         (cx2 + r * 0.62, cy2 - r * 0.10), (cx2 + r * 0.50, cy2 + r * 0.45),
         (cx2 - r * 0.10, cy2 + r * 0.62), (cx2 - r * 0.58, cy2 + r * 0.30)),
        fill: teal, stroke: none)
  // 鞭毛：从球缘出发的两段波状细线
  let bx = x + r * 0.95 * calc.cos(a)
  let by = y + r * 0.95 * calc.sin(a)
  let nx = -calc.sin(a) * cur
  let ny = calc.cos(a) * cur
  let ex = bx + 46 * calc.cos(a) + 12 * nx
  let ey = by + 46 * calc.sin(a) + 12 * ny
  let mx = bx + 22 * calc.cos(a) + 16 * nx
  let my = by + 22 * calc.sin(a) + 16 * ny
  let mx2 = bx + 36 * calc.cos(a) - 8 * nx
  let my2 = by + 36 * calc.sin(a) - 8 * ny
  draw.line(P(bx, by), P(mx, my), P(mx2, my2), P(ex, ey), stroke: (paint: black, thickness: S(3)))
}

// 轮虫（背面观）：以躯干中心 (cx,cy) 定位，s 为缩放
#let rotifer(cx, cy, s: 1.0, corona: true) = {
  let A(pts) = pts.map(p => (cx + p.at(0) * s, cy + p.at(1) * s))
  // 足与趾（青绿色）
  draw.line(P(cx, cy + 78 * s), P(cx, cy + 104 * s), stroke: (paint: teal, thickness: S(16 * s)))
  draw.circle(P(cx, cy + 108 * s), radius: (S(10 * s), S(14 * s)), fill: teal, stroke: (paint: black, thickness: S(3 * s)))
  draw.line(P(cx, cy + 112 * s), P(cx - 13 * s, cy + 128 * s), stroke: (paint: black, thickness: S(4 * s)))
  draw.line(P(cx, cy + 112 * s), P(cx + 13 * s, cy + 128 * s), stroke: (paint: black, thickness: S(4 * s)))
  // 躯干（大卵形，白色填充）
  shape(A(((-38, -55), (0, -68), (38, -55), (48, -10), (44, 40), (30, 68), (0, 78), (-30, 68), (-44, 40), (-48, -10))),
        fill: white, stroke: (paint: black, thickness: S(4 * s)))
  // 体内虚线轮廓
  draw.svg-path(
    ("M", P(cx - 32 * s, cy - 54 * s)),
    ("C", P(cx - 40 * s, cy - 10 * s), P(cx - 34 * s, cy + 40 * s), P(cx - 6 * s, cy + 68 * s)),
    stroke: (paint: black, thickness: S(2.2 * s)))
  // 上段（颈部）
  shape(A(((-22, -68), (-24, -104), (0, -116), (24, -104), (22, -68), (0, -74))),
        fill: white, stroke: (paint: black, thickness: S(4 * s)))
  // 冠状头（青绿色两叶）
  if corona {
    shape(A(((-34, -114), (-38, -140), (-20, -152), (-4, -146), (0, -138), (4, -146), (20, -152), (38, -140), (34, -114), (0, -122))),
          fill: teal, stroke: (paint: black, thickness: S(4 * s)))
    // 纤毛（沿两叶顶缘的梳状短刺）
    for k in range(-10, 11) {
      let q = k / 10
      let cxx = cx + 32 * s * q
      let cyy = cy - 150 * s + 16 * s * q * q
      let tilt = 4 * s * q
      draw.line(P(cxx, cyy), P(cxx + tilt, cyy - 13 * s), stroke: (paint: black, thickness: S(2.2 * s)))
    }
  }
}

// 蓝色粗箭头（方向角 ang，起点 x,y，轴长 L，头长 hl，轴半宽 hw，头半宽 hh）
#let block-arrow(x, y, ang, L, hl: 46, hw: 16, hh: 30, col: blue) = {
  let a = ang * 1deg
  let dx = calc.cos(a); let dy = calc.sin(a)
  let nx = -dy; let ny = dx
  let sx = L - hl
  let shaft = (
    (x + hw * nx, y + hw * ny),
    (x + sx * dx + hw * nx, y + sx * dy + hw * ny),
    (x + sx * dx + hh * nx, y + sx * dy + hh * ny),
    (x + L * dx, y + L * dy),
    (x + sx * dx - hh * nx, y + sx * dy - hh * ny),
    (x + sx * dx - hw * nx, y + sx * dy - hw * ny),
    (x - hw * nx, y - hw * ny),
  )
  draw.line(..shaft.map(p => P(p.at(0), p.at(1))), close: true, fill: col, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 顶部：不可食说明、粉色 X、虚线弧 =====================
  T(965, 26, [轮虫无法摄食], size: S(40), weight: "bold")
  // 粉色大 X
  for ang in (-45, 45) {
    let a = ang * 1deg
    draw.line(P(963 - 32 * calc.cos(a), 148 - 32 * calc.sin(a)), P(963 + 32 * calc.cos(a), 148 + 32 * calc.sin(a)),
              stroke: (paint: rgb("#e38484"), thickness: S(15), cap: "round"))
  }
  // 虚线弧（抛物线近似）：从 Synedra 上方绕到 Rotifers 上方
  let arc-y(xx) = 160 + ((xx - 965) / 515) * ((xx - 965) / 515) * 295
  let xx = 432
  while xx < 1492 {
    let x2 = calc.min(xx + 19, 1492)
    draw.line(P(xx, arc-y(xx)), P(x2, arc-y(x2)), stroke: (paint: black, thickness: S(4)))
    xx += 31
  }
  // 弧末端空心箭头（指向右下方 Rotifers）
  let tip = (1502, 478)
  let w1 = (1472, 462)
  let w2 = (1488, 448)
  draw.line(P(tip.at(0), tip.at(1)), P(w1.at(0), w1.at(1)), P((w1.at(0) + w2.at(0)) / 2, (w1.at(1) + w2.at(1)) / 2), P(w2.at(0), w2.at(1)),
            stroke: (paint: black, thickness: S(3.8)))

  // ===================== 左侧：¹⁵N 标记与 Synedra =====================
  draw.content(P(24, 400), text(size: S(48), weight: "bold")[#super[15]N 标记], anchor: "west")
  block-arrow(34, 452, 42, 200, hl: 56, hw: 19, hh: 36)
  T(300, 462, [Synedra], size: S(38), weight: "bold")
  // Synedra 群体：8 个交叉纺锤形细胞
  let syn = (
    (256, 578, 440, 672), (252, 628, 452, 612), (252, 668, 448, 640), (258, 600, 430, 705),
    (280, 715, 448, 625), (270, 660, 440, 690), (255, 645, 452, 660), (300, 575, 430, 705),
  )
  for (x1, y1, x2, y2) in syn {
    let cx = (x1 + x2) / 2; let cy = (y1 + y2) / 2
    let dx = x2 - x1; let dy = y2 - y1
    let L = calc.sqrt(dx * dx + dy * dy)
    spindle(cx, cy, L, 36, calc.atan2(dx, dy))
  }

  // ===================== 中部：壶菌感染 =====================
  T(640, 462, [壶菌感染], size: S(36), weight: "bold")
  block-arrow(534, 548, 0, 150, hl: 44, hw: 15, hh: 29)
  // 被感染硅藻群体（同上 8 个细胞 + 红色孢子囊）
  let inf = (
    (753, 578, 937, 672, ((0.05, 8), (0.18, 5), (0.30, 5), (-0.12, 4))),
    (749, 628, 949, 612, ((0.10, 4), (-0.02, 6), (-0.22, 5), (0.34, 4))),
    (749, 668, 945, 640, ((0.06, 6), (-0.10, 5), (0.24, 5), (0.38, 8))),
    (755, 600, 927, 705, ((0.04, 7), (-0.14, 4), (0.28, 4))),
    (777, 715, 945, 625, ((0.20, 5), (0.34, 6))),
    (767, 660, 937, 690, ((-0.20, 5), (0.12, 4))),
    (752, 645, 949, 660, ((0.10, 5), (0.34, 4))),
    (797, 575, 927, 705, ((0.02, 5), (-0.08, 8), (0.16, 6))),
  )
  for cell in inf {
    let (x1, y1, x2, y2, sp) = cell
    let cx = (x1 + x2) / 2; let cy = (y1 + y2) / 2
    let dx = x2 - x1; let dy = y2 - y1
    let L = calc.sqrt(dx * dx + dy * dy)
    spindle(cx, cy, L, 36, calc.atan2(dx, dy), spots: sp)
  }

  // ===================== 向下：游动孢子 =====================
  T(990, 958, [壶菌游动孢子], size: S(38), weight: "bold")
  block-arrow(900, 728, 90, 152, hl: 46, hw: 15, hh: 29)
  // 11 个游动孢子（位置、半径、鞭毛方向、弯曲方向）
  let zoos = (
    (908, 1060, 17, 185, -1), (947, 1041, 16, 105, 1), (991, 1044, 17, 110, 1),
    (1048, 1028, 17, 25, 1), (1120, 1036, 16, 160, 1), (1034, 1098, 17, -60, 1),
    (946, 1124, 16, -20, 1), (1012, 1136, 17, 165, 1), (1072, 1124, 16, -45, -1),
    (1116, 1126, 16, -55, 1), (1158, 1106, 16, 5, 1),
  )
  for z in zoos {
    zoospore(z.at(0), z.at(1), z.at(2), z.at(3), cur: z.at(4))
  }

  // ===================== 左下：沉降（Sinking） =====================
  T(205, 896, [沉降], size: S(38), weight: "bold")
  // 黑色向下粗箭
  draw.rect(P(322, 795), P(346, 1018), fill: black, stroke: none)
  draw.line(P(298, 1014), P(370, 1014), P(334, 1062), close: true, fill: black, stroke: none)
  // 沉降后的硅藻堆（8 个近水平细胞）
  let sink = (
    (300, 1078, 452, 1082), (276, 1094, 442, 1098), (302, 1112, 452, 1116),
    (282, 1130, 444, 1128), (300, 1148, 452, 1150), (280, 1166, 440, 1164),
    (304, 1182, 452, 1180), (286, 1150, 448, 1144),
  )
  for (x1, y1, x2, y2) in sink {
    let cx = (x1 + x2) / 2; let cy = (y1 + y2) / 2
    let dx = x2 - x1; let dy = y2 - y1
    let L = calc.sqrt(dx * dx + dy * dy)
    spindle(cx, cy, L, 30, calc.atan2(dx, dy))
  }

  // ===================== 右侧：轮虫 =====================
  T(1472, 448, [轮虫], size: S(38), weight: "bold")
  rotifer(1395, 668, s: 1.05)
  rotifer(1482, 558, s: 0.50)
  rotifer(1480, 730, s: 0.62)
  rotifer(1580, 620, s: 0.95)
  // 斜向蓝箭头：游动孢子 → 轮虫
  block-arrow(1238, 858, -32, 165, hl: 50, hw: 16, hh: 31)

  // ===================== 红色 Mycoloop 弧线与标签 =====================
  let redc = rgb("#e07a7a")
  let loop = ((545, 738), (548, 900), (640, 1080), (790, 1180), (965, 1225),
              (1140, 1190), (1300, 1080), (1420, 940), (1460, 830), (1468, 775))
  // 平滑红色粗弧（手工贝塞尔控制点）
  draw.svg-path(
    ("M", P(545, 738)),
    ("C", P(545, 900), P(600, 1050), P(760, 1165)),
    ("C", P(880, 1245), P(1050, 1235), P(1170, 1170)),
    ("C", P(1300, 1100), P(1420, 960), P(1462, 830)),
    ("C", P(1470, 805), P(1470, 790), P(1468, 770)),
    stroke: (paint: redc, thickness: S(15), cap: "round"), fill: none)
  // 红色箭头（向上指向轮虫）
  draw.line(P(1468, 742), P(1446, 782), P(1488, 790), close: true, fill: redc, stroke: none)
  T(965, 1278, [菌环], size: S(42), fill: redc, weight: "bold")
})
