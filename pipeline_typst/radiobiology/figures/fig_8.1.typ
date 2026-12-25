// =====================================================================
// 图 8.1 —— 外照射、外污染与内污染三种辐射暴露方式对比
// 原图：fig_8.1.png（1247×862 px）
// 纯 CeTZ 手绘：三具人体轮廓（左：透明肺/肠 + 穿透波浪射线；
// 中：着装人物 + 体表污染放射标识与来源框 AIR/SOLID/LIQUID；
// 右：体内器官 + 沉积污染标识及吸入/食入/伤口箭头）；底部说明框与图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1247
#let H = 862
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 放射标识（黄色圆 + 黑色三叶草）
#let rad(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#f2d24a"), stroke: (paint: black, thickness: 1.6pt))
  for k in range(3) {
    let a0 = (-90 + k * 120 - 30) * 1deg
    let a1 = (-90 + k * 120 + 30) * 1deg
    let pts = (P(cx, cy), P(cx + r * 0.68 * calc.cos(a0), cy + r * 0.68 * calc.sin(a0)))
    for j in range(1, 7) {
      let a = a0 + (a1 - a0) * j / 6
      pts.push(P(cx + r * 0.68 * calc.cos(a), cy + r * 0.68 * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: black, stroke: none)
  }
  draw.circle(P(cx, cy), radius: r * 0.16 * u, fill: rgb("#f2d24a"), stroke: none)
}

// 人体轮廓（简化剪影）
#let human(cx, top, skin: rgb("#f2f2f2"), outline: rgb("#c8c8c8"), shirt: none, pants: none, female: false) = {
  // 头
  draw.circle(P(cx, top + 52), radius: 42 * u, fill: skin, stroke: outline)
  // 颈
  draw.rect(P(cx - 18, top + 88), P(cx + 18, top + 112), fill: skin, stroke: outline)
  // 躯干
  let bw = if female { 78 } else { 86 }
  let torso = (
    P(cx - 24, top + 104), P(cx - bw, top + 132), P(cx - bw - 30, top + 180), P(cx - bw - 40, top + 300),
    P(cx - bw + 16, top + 330), P(cx + bw - 16, top + 330), P(cx + bw + 40, top + 300),
    P(cx + bw + 30, top + 180), P(cx + bw, top + 132), P(cx + 24, top + 104),
  )
  draw.line(..torso, close: true, fill: (if shirt != none { shirt } else { skin }), stroke: outline)
  // 手臂
  draw.line(P(cx - bw - 20, top + 164), P(cx - bw - 74, top + 250), P(cx - bw - 92, top + 380), stroke: (paint: (if shirt != none { shirt } else { skin }), thickness: 34pt, cap: "round"))
  draw.line(P(cx + bw + 20, top + 164), P(cx + bw + 74, top + 250), P(cx + bw + 92, top + 380), stroke: (paint: (if shirt != none { shirt } else { skin }), thickness: 34pt, cap: "round"))
  // 手
  draw.circle(P(cx - bw - 94, top + 398), radius: 15 * u, fill: skin, stroke: outline)
  draw.circle(P(cx + bw + 94, top + 398), radius: 15 * u, fill: skin, stroke: outline)
  // 腿
  let legcol = if pants != none { pants } else { skin }
  draw.line(P(cx - 40, top + 320), P(cx - 44, top + 500), P(cx - 44, top + 676), stroke: (paint: legcol, thickness: 42pt, cap: "round"))
  draw.line(P(cx + 40, top + 320), P(cx + 44, top + 500), P(cx + 44, top + 676), stroke: (paint: legcol, thickness: 42pt, cap: "round"))
  // 脚
  draw.circle(P(cx - 44, top + 700), radius: 22 * u, fill: skin, stroke: outline)
  draw.circle(P(cx + 44, top + 700), radius: 22 * u, fill: skin, stroke: outline)
}

// 肺与肠（内照射/透视用）
#let organs(cx, top) = {
  // 气管
  draw.line(P(cx, top + 116), P(cx, top + 250), stroke: (paint: rgb("#8ab0d8"), thickness: 10pt))
  // 肺（粉）
  for sx in (-1, 1) {
    let pts = ()
    for i in range(28) {
      let a = i / 28 * 360deg
      pts.push(P(cx + sx * 48 + 38 * calc.cos(a), top + 190 + 68 * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: rgb("#e8a0a8"), stroke: rgb("#c07a82"))
  }
  // 肝/胃（红褐）
  draw.circle(P(cx - 34, top + 292), radius: 42 * u, fill: rgb("#c97070"), stroke: rgb("#a04a4a"))
  draw.circle(P(cx + 40, top + 300), radius: 32 * u, fill: rgb("#d98a6a"), stroke: rgb("#a05a3a"))
  // 肠（粉红盘绕）
  for k in range(5) {
    let pts = ()
    for i in range(18) {
      let t = i / 17
      pts.push(P(cx - 70 + t * 140, top + 360 + k * 14 + 10 * calc.sin(t * 900deg)))
    }
    draw.line(..pts, stroke: (paint: rgb("#e8a0a0"), thickness: 12pt, cap: "round"))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 竖分隔线
  draw.line(P(378, 10), P(378, 820), stroke: (paint: rgb("#555555"), thickness: 2pt))

  // ================= 左：External exposure =================
  draw.rect(P(62, 16), P(330, 56), fill: white, stroke: (paint: rgb("#7a5a9a"), thickness: 2pt))
  T(196, 36, [外照射], size: 12pt)
  human(196, 62, skin: rgb("#f6f6f6"), shirt: none, pants: none)
  organs(196, 62)
  // 紫色波浪射线穿过人体（左→右）
  for k in range(4) {
    let pts = ()
    for i in range(50) {
      let t = i / 49
      pts.push(P(36 + t * 300, 190 + k * 72 + t * 72 + 12 * calc.sin(t * 900deg)))
    }
    draw.line(..pts, stroke: (paint: rgb("#4a2a6a"), thickness: 3.4pt))
    // 箭头
    let ex = 336
    let ey = 190 + k * 72 + 72
    draw.line(P(ex, ey), P(ex - 14, ey - 8), stroke: (paint: rgb("#4a2a6a"), thickness: 3.4pt))
    draw.line(P(ex, ey), P(ex - 12, ey + 8), stroke: (paint: rgb("#4a2a6a"), thickness: 3.4pt))
  }
  // 底部说明
  draw.rect(P(30, 714), P(366, 822), fill: rgb("#e6d8ec"), stroke: none)
  T(42, 740, [辐射穿过身体，], size: 11pt, anchor: "west")
  T(42, 764, [造成损伤，但], size: 11pt, anchor: "west")
  T(42, 788, [不残留任何], size: 11pt, anchor: "west")
  T(42, 812, [放射性], size: 11pt, anchor: "west")

  // ================= 中：External contamination =================
  draw.rect(P(434, 16), P(734, 56), fill: white, stroke: (paint: rgb("#2a4a9a"), thickness: 2pt))
  T(584, 36, [体外污染], size: 12pt)
  human(590, 70, skin: rgb("#e8ecf0"), shirt: rgb("#b8c8e0"), pants: rgb("#5a5a68"))
  // 头、肩、手、脚上的污染标识
  for (x, y, r) in ((574, 96, 11), (598, 100, 11), (664, 228, 12), (686, 252, 12), (486, 390, 11), (512, 402, 11), (692, 430, 11), (666, 412, 11), (648, 684, 12), (678, 690, 12), (584, 692, 11), (612, 698, 11)) {
    rad(x, y, r)
  }
  // 来源框
  draw.rect(P(730, 262), P(850, 600), fill: white, stroke: (paint: rgb("#c9a02a"), thickness: 2.4pt))
  T(790, 242, [放射性物质], size: 11pt, fill: rgb("#c9a02a"), weight: "bold")
  T(790, 224, [（来源）], size: 11pt, fill: rgb("#c9a02a"), weight: "bold")
  // AIR
  rad(776, 318, 16)
  for (x, y, r) in ((756, 300, 12), (800, 298, 12), (804, 330, 12), (760, 336, 10)) {
    draw.circle(P(x, y), radius: r * u, fill: rgb("#e2e2e2"), stroke: rgb("#c8c8c8"))
  }
  T(790, 358, [空气], size: 11pt)
  // SOLID
  draw.line(P(764, 420), P(790, 400), P(816, 420), P(810, 452), P(770, 452), close: true, fill: rgb("#c8c0c0"), stroke: rgb("#8a8080"))
  rad(790, 432, 13)
  T(790, 474, [固体], size: 11pt)
  // LIQUID（锥形瓶）
  draw.line(P(778, 510), P(766, 560), P(814, 560), P(802, 510), close: true, fill: rgb("#e8f2f8"), stroke: rgb("#8aa0b0"))
  draw.line(P(780, 530), P(800, 530), stroke: (paint: rgb("#8aa0b0"), thickness: 2pt))
  rad(790, 550, 12)
  T(790, 580, [液体], size: 11pt)
  // 曲线箭头（来源→人体部位）
  let carrow(x1, y1, x2, y2) = {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#6a6a6a"), thickness: 2pt))
    draw.line(P(x2, y2), P(x2 - 10, y2 - 8), stroke: 2pt)
    draw.line(P(x2, y2), P(x2 - 6, y2 + 8), stroke: 2pt)
  }
  carrow(730, 330, 610, 104)
  carrow(730, 410, 684, 250)
  carrow(730, 440, 696, 420)
  carrow(730, 540, 650, 680)
  // 底部说明
  draw.rect(P(430, 714), P(736, 822), fill: rgb("#d6e6f6"), stroke: none)
  T(444, 740, [皮肤、毛发或], size: 11pt, anchor: "west")
  T(444, 764, [衣物表面的], size: 11pt, anchor: "west")
  T(444, 788, [放射性污染], size: 11pt, anchor: "west")

  // ================= 右：Internal Contamination =================
  draw.rect(P(934, 16), P(1214, 56), fill: white, stroke: (paint: rgb("#7a3a8a"), thickness: 2pt))
  T(1074, 36, [体内污染], size: 12pt)
  human(1074, 62, skin: rgb("#f6f6f6"), shirt: none, pants: none, female: true)
  organs(1074, 62)
  // 体内污染标识
  for (x, y, r) in ((1074, 110, 11), (1010, 260, 11), (1060, 246, 11), (1100, 262, 11), (1030, 300, 11), (1106, 300, 11), (1078, 340, 11), (1012, 360, 11), (1042, 366, 11), (1100, 370, 11), (1074, 384, 11), (1064, 456, 11), (1056, 480, 11)) {
    rad(x, y, r)
  }
  // 三个箭头：吸入、食入、伤口
  carrow(980, 150, 1066, 112)
  carrow(946, 214, 1050, 250)
  carrow(916, 356, 986, 366)
  // 伤口（红块）
  draw.circle(P(996, 366), radius: 14 * u, fill: rgb("#c94a4a"), stroke: rgb("#8a2a2a"))
  // 底部说明
  draw.rect(P(908, 714), P(1232, 822), fill: rgb("#e6d8ec"), stroke: none)
  T(922, 740, [放射性物质经], size: 11pt, anchor: "west")
  T(922, 764, [吸入、食入或], size: 11pt, anchor: "west")
  T(922, 788, [开放性伤口], size: 11pt, anchor: "west")
  T(922, 812, [进入体内], size: 11pt, anchor: "west")

  // ================= 底部图例 =================
  rad(700, 846, 11)
  T(720, 846, [放射性污染], size: 10pt, anchor: "west")
})
