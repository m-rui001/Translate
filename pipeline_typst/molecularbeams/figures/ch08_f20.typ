// 图 8.20：法兰克福物理学会大楼墙上的 Stern–Gerlach 实验纪念铜牌（含两位物理学家浮雕与实验示意图）
// 原图 1452×763 px；灰白墙面为矢量纹理近似，两块铜牌、浮雕肖像与示意图按原位置重绘。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1452
#let H = 763
#let w-cm = 15
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")

#let rv(k) = calc.rem(calc.abs(k * 1103515245 + 12345), 2147483648) / 2147483648
#let brass = rgb("#e9e2a8")
#let brassD = rgb("#b9ae6e")
#let brassL = rgb("#f6f1ca")
#let relief = rgb("#8d8a7c")

#context canvas({
  // 椭圆辅助（CeTZ 0.5.3 无 draw.ellipse；以 48 边折线逼近，坐标均为 Canvas 单位）
  let ell(c, rx, ry, fill: none, stroke: none) = {
    let pts = ()
    for k in range(0, 49) {
      let t = 2 * calc.pi * k / 48
      pts.push((c.at(0) + rx * calc.cos(t), c.at(1) + ry * calc.sin(t)))
    }
    draw.line(..pts, close: true, fill: fill, stroke: stroke)
  }
  // ---- 灰白粗糙墙面（矢量颗粒纹理近似） ----
  draw.rect(P(0, 0), P(W, H), fill: rgb("#b9b9b2"), stroke: none)
  for k in range(0, 900) {
    let x = rv(k * 3 + 1) * W
    let y = rv(k * 3 + 2) * H
    let s = 4 + rv(k * 3 + 3) * 16
    let c = luma(0.62 + 0.3 * rv(k + 500))
    draw.circle(P(x, y), radius: s * u, fill: c, stroke: none)
  }

  // ---- 下方大铜牌 ----
  draw.line(P(168, 392), P(1318, 386), P(1322, 690), P(164, 696), close: true, fill: brass, stroke: brassD + 2pt)
  draw.line(P(180, 408), P(1306, 400), P(1310, 676), P(176, 682), close: true, fill: brassL, stroke: rgb("#d6cc8a") + 0.8pt)
  // 固定卡扣（顶部与底部）
  for (x0, y0, x1, y1) in ((480, 356, 602, 380), (856, 352, 978, 376), (470, 694, 560, 730), (900, 690, 990, 726)) {
    draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, fill: brassD, stroke: rgb("#7a7040") + 1pt)
  }
  // 铭文
  let txt = (
    "IM FEBRUAR 1922 WURDE IN DIESEM GEBÄUDE DES",
    "PHYSIKALISCHEN VEREINS, FRANKFURT AM MAIN,",
    "VON OTTO STERN UND WALTHER GERLACH DIE",
    "FUNDAMENTALE ENTDECKUNG DER RAUMQUANTISIERUNG",
    "DER MAGNETISCHEN MOMENTE IN ATOMEN GEMACHT.",
    "AUF DEM STERN-GERLACH-EXPERIMENT BERUHEN WICHTIGE",
    "PHYSIKALISCH-TECHNISCHE ENTWICKLUNGEN DES 20. JHDTS.,",
    "WIE KERNSPINRESONANZMETHODE, ATOMUHR ODER LASER.",
    "OTTO STERN WURDE 1943 FÜR DIESE ENTDECKUNG",
    "DER NOBELPREIS VERLIEHEN.",
  )
  for (i, line) in txt.enumerate() {
    draw.content(P(742, 436 + i * 25.2), text(size: 11.5pt, font: "Arial", fill: rgb("#3a3524"))[#line])
  }

  // ---- 上方小铜牌（实验示意图） ----
  draw.line(P(440, 78), P(1042, 70), P(1046, 360), P(438, 366), close: true, fill: brass, stroke: brassD + 2pt)
  draw.line(P(452, 92), P(1030, 84), P(1034, 348), P(450, 354), close: true, fill: brassL, stroke: rgb("#d6cc8a") + 0.8pt)
  // 顶部卡扣
  for (x0, x1) in ((576, 606), (884, 914)) {
    draw.line(P(x0, 34), P(x1, 34), P(x1, 76), P(x0, 78), close: true, fill: brassD, stroke: rgb("#7a7040") + 1pt)
  }

  // 示意：两块长磁极（等轴测）
  let ink = rgb("#4a4636")
  // 上磁极 N（长条横块）
  draw.line(P(640, 196), P(742, 186), P(748, 226), P(646, 238), close: true, fill: brass, stroke: ink + 1.2pt)
  draw.line(P(646, 238), P(748, 226), P(760, 212), P(658, 224), close: true, fill: rgb("#ded6a0"), stroke: ink + 1.0pt)
  draw.line(P(640, 196), P(742, 186), P(754, 172), P(652, 182), close: true, fill: brassL, stroke: ink + 1.0pt)
  draw.content(P(688, 204), text(size: 8pt, fill: ink)[N])
  // 下磁极 S（带凹槽）
  draw.line(P(602, 288), P(728, 276), P(734, 320), P(608, 332), close: true, fill: brass, stroke: ink + 1.2pt)
  draw.line(P(608, 332), P(734, 320), P(748, 304), P(622, 316), close: true, fill: rgb("#ded6a0"), stroke: ink + 1.0pt)
  draw.line(P(602, 288), P(728, 276), P(742, 262), P(616, 274), close: true, fill: brassL, stroke: ink + 1.0pt)
  draw.content(P(650, 294), text(size: 8pt, fill: ink)[S])
  // 极尖之间的场线与束流
  for k in range(0, 5) {
    draw.line(P(658 + k * 16, 232), P(650 + k * 16, 280), stroke: 0.9pt + ink)
  }
  // 原子束（自左下方小缝进入，斜向上穿过磁极到屏）
  draw.line(P(536, 316), P(626, 270), stroke: 1.6pt + ink)
  // 准直缝（左下角矩形框 + 狭缝）
  draw.line(P(516, 306), P(566, 300), P(570, 336), P(520, 342), close: true, stroke: ink + 1.2pt, fill: brass)
  draw.line(P(534, 304), P(538, 340), stroke: 1.2pt + ink)
  draw.line(P(552, 302), P(556, 338), stroke: 1.2pt + ink)
  // 中间狭缝 S1
  draw.line(P(580, 248), P(590, 246), P(594, 280), P(584, 282), close: true, stroke: ink + 1.0pt, fill: brass)
  // 屏上分裂的两条曲线（右侧竖屏）
  draw.line(P(828, 168), P(846, 166), P(850, 330), P(832, 332), close: true, fill: brassL, stroke: ink + 1.2pt)
  draw.line(P(846, 172), P(852, 172), P(856, 326), P(850, 326), stroke: 0.9pt + ink)
  draw.line(P(846, 190), P(896, 188), P(900, 320), P(850, 322), stroke: 0.8pt + ink)
  // 屏上的双峰曲线
  let c1 = ()
  let c2 = ()
  for k in range(0, 30) {
    let yy = 206 + k * 3.4
    let xx = 868 + 34 * calc.exp(-calc.pow((yy - 236) / 12, 2)) + 14 * calc.exp(-calc.pow((yy - 266) / 10, 2))
    c1.push(P(xx, yy))
  }
  for k in range(0, 30) {
    let yy = 206 + k * 3.4
    let xx = 868 + 16 * calc.exp(-calc.pow((yy - 232) / 11, 2)) + 36 * calc.exp(-calc.pow((yy - 262) / 12, 2))
    c2.push(P(xx, yy))
  }
  draw.line(..c1, stroke: 1.2pt + ink)
  draw.line(..c2, stroke: 1.2pt + ink)
  // 坐标轴 z 与 ∂B/∂z
  draw.line(P(806, 152), P(806, 258), stroke: 0.9pt + ink)
  draw.line(P(806, 258), P(852, 258), stroke: 0.9pt + ink)
  draw.content(P(812, 148), text(size: 8pt, fill: ink, style: "italic")[z])
  draw.line(P(750, 176), P(750, 232), stroke: 0.9pt + ink)
  draw.line(P(838, 176), P(838, 232), stroke: 0.9pt + ink)
  draw.line(P(750, 232), P(838, 230), stroke: 0.9pt + ink)
  // 三维坐标框（中上部）
  draw.line(P(794, 140), P(796, 238), P(840, 226), P(840, 148), close: true, stroke: 0.8pt + ink)
  draw.line(P(794, 140), P(842, 126), P(884, 138), P(840, 148), stroke: 0.8pt + ink)
  draw.line(P(842, 126), P(844, 220), stroke: 0.8pt + ink)
  // 标注文字
  draw.content(P(572, 166), text(size: 8pt, fill: ink, tracking: 1.5pt)[SCHNEIDE])
  draw.content(P(548, 224), text(size: 9pt, fill: ink)[∂B/∂z])
  draw.content(P(748, 290), text(size: 8pt, fill: ink, tracking: 1.5pt)[RINNE])
  draw.content(P(648, 336), text(size: 8pt, fill: ink, tracking: 1.5pt)[ATOMSTRAHL])
  draw.content(P(878, 136), text(size: 8pt, fill: ink, style: "italic")[z])
  draw.content(P(900, 260), text(size: 8pt, fill: ink)[→])

  // ---- 左右两幅浮雕肖像 ----
  // 左：Otto Stern（灰银浮雕）
  let lx = 216
  let ly = 130
  let lw = 236
  let lh = 240
  draw.line(P(lx, ly), P(lx + lw, ly + 4), P(lx + lw + 6, ly + lh), P(lx + 4, ly + lh - 6), close: true, fill: relief, stroke: rgb("#5c5a50") + 1.6pt)
  draw.line(P(lx + 12, ly + 12), P(lx + lw - 10, ly + 16), P(lx + lw - 6, ly + lh - 14), P(lx + 16, ly + lh - 18), close: true, fill: rgb("#a8a596"), stroke: none)
  // 浮雕人像（头 + 肩）
  draw.circle(P(lx + 118, ly + 86), radius: 50 * u, fill: rgb("#b9b6a6"), stroke: none)
  draw.line(P(lx + 96, ly + 74), P(lx + 110, ly + 72), stroke: 4pt + rgb("#7a786a"))
  draw.line(P(lx + 130, ly + 72), P(lx + 146, ly + 74), stroke: 4pt + rgb("#7a786a"))
  draw.line(P(lx + 106, ly + 106), P(lx + 132, ly + 106), stroke: 4pt + rgb("#6a685c"))
  ell(P(lx + 118, ly + 190), 86 * u, 46 * u, fill: rgb("#b9b6a6"), stroke: none)
  draw.line(P(lx + 86, ly + 120), P(lx + 80, ly + 176), stroke: 3pt + rgb("#8a8878"))
  draw.line(P(lx + 150, ly + 120), P(lx + 156, ly + 176), stroke: 3pt + rgb("#8a8878"))

  // 右：Walther Gerlach
  let rx = 1006
  let ry = 128
  let rw = 228
  let rh = 236
  draw.line(P(rx, ry), P(rx + rw, ry + 6), P(rx + rw - 4, ry + rh), P(rx + 2, ry + rh - 4), close: true, fill: relief, stroke: rgb("#5c5a50") + 1.6pt)
  draw.line(P(rx + 12, ry + 14), P(rx + rw - 12, ry + 18), P(rx + rw - 14, ry + rh - 14), P(rx + 14, ry + rh - 16), close: true, fill: rgb("#a8a596"), stroke: none)
  draw.circle(P(rx + 112, ry + 84), radius: 48 * u, fill: rgb("#b9b6a6"), stroke: none)
  draw.line(P(rx + 90, ry + 72), P(rx + 104, ry + 70), stroke: 4pt + rgb("#7a786a"))
  draw.line(P(rx + 124, ry + 70), P(rx + 140, ry + 72), stroke: 4pt + rgb("#7a786a"))
  draw.line(P(rx + 100, ry + 104), P(rx + 128, ry + 102), stroke: 4pt + rgb("#6a685c"))
  ell(P(rx + 112, ry + 188), 84 * u, 46 * u, fill: rgb("#b9b6a6"), stroke: none)
  draw.circle(P(rx + 152, ry + 96), radius: 8 * u, fill: none, stroke: 2pt + rgb("#8a8878"))
})
