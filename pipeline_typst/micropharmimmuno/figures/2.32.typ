// =====================================================================
// 图 2.32 —— 螺旋体(spirochete)的结构：
//   左：暗视野/染色显微照片示意（蓝色背景中的白色螺旋菌体）；
//   中上：TEM 横切面；右上：横切面彩色结构图（轴丝、内鞭毛、细胞膜、
//   周质间隙、外膜、核区、细胞质）；中下：SEM 扫描电镜；
//   右下：三维螺旋体模型（轴丝与旋转）
// 原图：2.32.jpg（924×660）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 924
#let H = 660
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.8pt, lang: "zh")

#let redl = rgb("#b83030")
#let bgb = rgb("#2a68b2")

// 螺旋体（白色小波浪，在蓝色背景上）
#let spiro(cx, cy, len: 46, ang: 0deg, nwave: 3.2, thick: 3.6pt) = {
  let pts = ()
  for i in range(25) {
    let t = i / 24
    let along = (t - 0.5) * len
    let perp = 4.2 * calc.sin(t * nwave * calc.pi * 2)
    pts.push((cx + along * calc.cos(ang) - perp * calc.sin(ang), cy + along * calc.sin(ang) + perp * calc.cos(ang)))
  }
  curve(pts, stroke: st(rgb("#e8f4ff"), thick))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：蓝色圆形显微视野 =================
  circle(160, 350, 150, fill: bgb, stroke: st(rgb("#1a4880"), 2pt))
  // 背景明暗（中央略亮）
  circle(150, 340, 120, fill: rgb("#3272bc"), stroke: none)
  circle(120, 300, 80, fill: rgb("#3a7cc8"), stroke: none)
  // 亮斑
  circle(130, 200, 16, fill: rgb("#c8e0f8"), stroke: none)
  circle(170, 420, 10, fill: rgb("#8ab8e8"), stroke: none)
  circle(215, 280, 8, fill: rgb("#7ab0e4"), stroke: none)
  // 白色螺旋体（散布）
  spiro(128, 212, len: 60, ang: -38deg)
  spiro(96, 236, len: 34, ang: 20deg)
  spiro(88, 270, len: 44, ang: -70deg)
  spiro(64, 300, len: 34, ang: -40deg)
  spiro(190, 268, len: 34, ang: -48deg)
  spiro(228, 286, len: 52, ang: -42deg)
  spiro(214, 322, len: 42, ang: -55deg)
  spiro(132, 345, len: 46, ang: -50deg)
  spiro(112, 400, len: 44, ang: -46deg)
  spiro(166, 416, len: 34, ang: -48deg)
  spiro(70, 352, len: 32, ang: -40deg)
  spiro(238, 236, len: 30, ang: -58deg)
  spiro(154, 456, len: 26, ang: -50deg)
  // 红色圈出目标菌体
  circle(120, 206, 42, fill: none, stroke: st(redl, 2.4pt))
  // 两条红色引线（→ TEM、→ SEM）
  draw.line(P(88, 182), P(330, 40), stroke: st(redl, 1.8pt))
  draw.line(P(150, 234), P(378, 420), stroke: st(redl, 1.8pt))

  // ================= 中上：TEM 横切面 =================
  txt(328, 14, [透射电镜横切面], size: 9.4pt, anchor: "west")
  draw.rect(P(404, 28), P(516, 264), fill: rgb("#d0d0d0"), stroke: st(rgb("#8a8a8a"), 1.4pt))
  // TEM 噪声纹理
  for i in range(90) {
    circle(408 + calc.rem(i * 37, 104), 32 + calc.rem(i * 53, 228), 1.4, fill: rgb("#b8b8b8"), stroke: none)
  }
  // 外膜（深色环）
  circle(462, 150, 52, fill: rgb("#4a4a4a"), stroke: st(rgb("#2a2a2a"), 2pt))
  circle(462, 150, 47, fill: rgb("#d8d8d8"), stroke: none)
  circle(462, 150, 44, fill: rgb("#e8e8e8"), stroke: st(rgb("#8a8a8a"), 1.4pt))
  // 原生质柱（内部颗粒状）
  circle(462, 160, 34, fill: rgb("#b8b8b8"), stroke: st(rgb("#6a6a6a"), 1.6pt))
  for i in range(36) {
    circle(434 + calc.rem(i * 29, 56), 132 + calc.rem(i * 41, 56), 1.8, fill: rgb("#8a8a8a"), stroke: none)
  }
  // 左上内鞭毛横切（小暗点列，围绕轴丝）
  for i in range(12) {
    let a = 175deg + i * 15deg
    circle(462 + 44 * calc.cos(a), 150 + 44 * calc.sin(a), 2.2, fill: rgb("#3a3a3a"), stroke: none)
  }
  circle(452, 150, 2.4, fill: rgb("#3a3a3a"), stroke: none)
  // TEM 引线（指向右侧彩色图的同名结构线，示意）
  draw.line(P(516, 44), P(700, 44), stroke: st(ink, 1.2pt))
  draw.line(P(516, 74), P(690, 74), stroke: st(ink, 1.2pt))
  draw.line(P(516, 130), P(650, 130), stroke: st(ink, 1.2pt))
  draw.line(P(516, 172), P(650, 172), stroke: st(ink, 1.2pt))
  draw.line(P(516, 228), P(672, 228), stroke: st(ink, 1.2pt))

  // ================= 右上：横切面彩色示意图 =================
  // 外形：圆角肾形（左上突出包绕内鞭毛）
  let body = ((726, 42), (790, 32), (858, 46), (900, 92), (906, 156), (884, 214), (832, 250),
              (770, 252), (716, 224), (690, 174), (688, 118), (700, 74))
  curve(body, fill: rgb("#e8d49a"), stroke: st(rgb("#3a3228"), 3pt), close: true)
  // 外膜内圈（双层线）
  let body2 = ((730, 50), (788, 40), (852, 54), (890, 96), (896, 154), (876, 208), (828, 242),
               (772, 244), (722, 218), (700, 172), (698, 118), (708, 78))
  curve(body2, fill: rgb("#f4e4b4"), stroke: st(rgb("#8a7a50"), 2pt), close: true)
  // 周质间隙（外膜与细胞膜之间浅色带已由 f4e4b4 表示）
  // 细胞膜 + 细胞质（内部黄色椭圆）
  let cyto = ((740, 66), (790, 58), (840, 70), (872, 106), (880, 152), (862, 196), (822, 222),
              (776, 226), (740, 204), (722, 166), (720, 118), (726, 86))
  curve(cyto, fill: rgb("#f8e8a8"), stroke: st(rgb("#6a5a30"), 2.4pt), close: true)
  // 核区（中央淡紫灰色不规则区）
  let nucl = ((774, 116), (802, 108), (824, 120), (832, 146), (826, 174), (808, 190), (786, 186),
              (766, 168), (762, 142), (768, 124))
  curve(nucl, fill: rgb("#d8d0e0"), stroke: none, close: true)
  // 左上叶：轴丝 + 内鞭毛横切（一圈橙色小圆）
  let lobe = ((712, 42), (748, 28), (790, 34), (800, 62), (788, 88), (756, 94), (726, 82), (708, 62))
  curve(lobe, fill: rgb("#f0e0a8"), stroke: st(rgb("#3a3228"), 2.6pt), close: true)
  // 内鞭毛小圆（约 20 个，沿椭圆环排列）
  for i in range(22) {
    let a = i * 16.4deg
    circle(754 + 30 * calc.cos(a), 58 + 22 * calc.sin(a), 4.2, fill: rgb("#e8a070"), stroke: st(rgb("#8a4a20"), 1.2pt))
  }
  // 轴丝（中心细线/小点）
  circle(754, 58, 3.4, fill: rgb("#c05030"), stroke: st(rgb("#7a2a10"), 1pt))

  // 标注：右上引线末端文字
  txt(702, 44, [轴丝], size: 8.8pt, anchor: "west")
  txt(690, 74, [内鞭毛], size: 8.8pt, anchor: "west")
  txt(650, 130, [细胞膜], size: 8.8pt, anchor: "east")
  txt(650, 172, [周质], size: 8.8pt, anchor: "east")
  txt(650, 188, [间隙], size: 8.8pt, anchor: "east")
  txt(672, 228, [外膜], size: 8.8pt, anchor: "east")
  // nucleoid / cytoplasm（底部）
  txt(770, 266, [拟核], size: 8.8pt)
  draw.line(P(770, 256), P(792, 196), stroke: st(ink, 1.2pt))
  txt(862, 266, [细胞质], size: 8.8pt)
  draw.line(P(862, 256), P(840, 214), stroke: st(ink, 1.2pt))

  // ================= 中下：SEM 扫描电镜 =================
  draw.rect(P(392, 332), P(516, 634), fill: rgb("#7a7a7a"), stroke: st(rgb("#5a5a5a"), 1.4pt))
  // 电镜背景颗粒
  for i in range(80) {
    circle(396 + calc.rem(i * 41, 116), 336 + calc.rem(i * 59, 294), 1.6, fill: rgb("#8a8a8a"), stroke: none)
  }
  // 螺旋菌体（浅灰白，竖直波浪）
  let sp = ()
  for i in range(60) {
    let t = i / 59
    let y = 334 + t * 298
    let x = 456 + 16 * calc.sin(t * 5.4 * calc.pi)
    sp.push((x, y))
  }
  curve(sp, stroke: st(rgb("#4a4a4a"), 18pt))
  curve(sp, stroke: st(rgb("#d8d8d8"), 12pt))
  curve(sp, stroke: st(rgb("#f4f4f4"), 5pt))
  // 侧面小泡（外膜囊泡）
  circle(478, 502, 10, fill: rgb("#c8c8c8"), stroke: st(rgb("#5a5a5a"), 1.6pt))
  txt(338, 642, [扫描电镜], size: 9.4pt)

  // ================= 右下：三维螺旋体模型 =================
  // 两条米黄色扭转带 + 中间红色轴丝带，组成螺旋体
  let base = ((624, 640), (710, 560), (786, 476), (860, 386))
  // 外带（浅黄，宽）
  curve(base, stroke: st(rgb("#b89860"), 34pt))
  curve(base, stroke: st(rgb("#f4e0b0"), 28pt))
  // 红色轴丝（细带，缠绕）
  let ax = ()
  for i in range(31) {
    let t = i / 30
    let x = 624 + (860 - 624) * t
    let y = 640 + (386 - 640) * t
    let perp = 22 * calc.sin(t * 3.2 * calc.pi)
    ax.push((x - perp * 0.65, y - perp * 0.76))
  }
  curve(ax, stroke: st(rgb("#c05040"), 12pt))
  curve(ax, stroke: st(rgb("#f09080"), 4pt))
  // 旋转箭头（环形弧线，中部）
  for i in range(0, 22) {
    let a = 200deg + i * 11deg
    let a2 = a + 8deg
    draw.line(P(766 + 26 * calc.cos(a), 498 + 18 * calc.sin(a)),
              P(766 + 26 * calc.cos(a2), 498 + 18 * calc.sin(a2)), stroke: st(redl, 2.6pt))
  }
  draw.line(P(752, 464), P(762, 474), stroke: st(redl, 2.6pt), mark: (end: "triangle", fill: redl, scale: 1.3))

  // axial filament 标注（同时指 SEM 与三维模型）
  txt(600, 452, [轴丝], size: 9pt, anchor: "east")
  draw.line(P(604, 452), P(516, 452), stroke: st(ink, 1.3pt))
  draw.line(P(604, 452), P(756, 492), stroke: st(ink, 1.3pt))
})
