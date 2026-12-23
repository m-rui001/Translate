// =====================================================================
// 图 4.53 —— (a) PADA 在两相体系中的浓度随时间变化；
//             (b) 不同表面活性剂体系的扩散系数与黏度
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_53.png（1056×503 px）
//
// 左图 (a)：water/1-dodecene + Marlipal 24/70 + PADA，α = 0.5，γ = 0.075，T = 80 °C；
//   三组实验点：org. Phase（橙色方块）、bic. Phase（灰色三角）、aq. Phase（青色圆点）。
// 右图 (b)：上图为扩散系数（0–3，带温度框 60/80/85/93 °C 四列），
//   下图为黏度（0–2，四个表面活性剂 MNP7 / M24/70 / C4E2 / M24/90）。
// 所有坐标、刻度、网格与数据点均按原图像素位置重绘。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let u = 20 / 1056
#set page(width: 20cm, height: 503 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let lw(px) = px * u * 28.346 * 1pt
#let ink = rgb("#111111")
#let gridc = rgb("#BEBEBE")
#let orange = rgb("#FDB515")
#let cyan = rgb("#1BAEE5")
#let grey = rgb("#8C8C8C")

// ---------------- 数据点图元 ----------------
#let sq(x, y, col, s: 12) = draw.rect(P(x - s / 2, y - s / 2), P(x + s / 2, y + s / 2), fill: col, stroke: none)
#let ci(x, y, col, s: 11, open: false) = draw.circle(P(x, y), radius: s / 2 * u,
  fill: if open { white } else { col }, stroke: stroke(paint: ink, thickness: lw(2.0)))
#let tri(x, y, col, s: 13) = draw.line(P(x, y - s / 2), P(x + s / 2, y + s / 2), P(x - s / 2, y + s / 2), close: true,
  fill: col, stroke: none)
#let dia(x, y, s: 12) = {
  let r = s / 2
  draw.line(P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y), close: true, fill: white, stroke: stroke(paint: ink, thickness: lw(2.0)))
}
// 面板圆圈标记 (a)/(b)
#let tag(x, y, letter) = {
  draw.circle(P(x, y), radius: 16 * u, fill: none, stroke: stroke(paint: ink, thickness: lw(2.0)))
  draw.content(P(x, y + 1), text(size: 14pt, style: "italic", weight: "bold", letter), anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(1056, 503), fill: white, stroke: none)
  tag(30, 30, "a")
  tag(546, 30, "b")

  // =====================================================================
  // (a) 左图：PADA 浓度 – 时间
  // =====================================================================
  // 坐标框 (96,95)–(508,432)；x: t=0..240；y: c=0.0..3.0
  // 网格：竖向 t=60,120,180；横向 c=0.5..2.5
  for t in (60, 120, 180) {
    let xx = 99 + t * 1.6688
    draw.line(P(xx, 95), P(xx, 432), stroke: stroke(paint: gridc, thickness: lw(1.2)))
  }
  for k in range(1, 6) {
    let yy = 432 - k * 0.5 / 3.0 * 337
    draw.line(P(96, yy), P(508, yy), stroke: stroke(paint: gridc, thickness: lw(1.2)))
  }
  // 外框
  draw.rect(P(96, 95), P(508, 432), fill: none, stroke: stroke(paint: ink, thickness: lw(2.2)))
  // 横轴：主刻度每 60，次刻度每 10
  for t in range(0, 241, step: 10) {
    let xx = 99 + t * 1.6688
    let major = calc.rem(t, 60) == 0
    draw.line(P(xx, 432), P(xx, 432 + if major { 8 } else { 4 }), stroke: stroke(paint: ink, thickness: lw(if major { 1.6 } else { 1.0 })))
    if major {
      draw.content(P(xx, 457), text(size: 9pt)[#t], anchor: "center")
    }
  }
  // 纵轴：主刻度 0.5，次刻度 0.1
  for k in range(0, 31) {
    let yy = 432 - k * 0.1 / 3.0 * 337
    let major = calc.rem(k, 5) == 0
    draw.line(P(96, yy), P(96 - if major { 8 } else { 4 }, yy), stroke: stroke(paint: ink, thickness: lw(if major { 1.6 } else { 1.0 })))
    if major {
      draw.content(P(82, yy), text(size: 9pt, ("0,0", "0,5", "1,0", "1,5", "2,0", "2,5", "3,0").at(calc.quo(k, 5))), anchor: "east")
    }
  }
  // 轴标题
  draw.content(P(300, 480), text(size: 10pt)[Time t [min]], anchor: "center")
  draw.content(P(26, 264), box(width: 14pt, height: 190pt,
    align(center + horizon, rotate(-90deg, origin: center,
      box(width: 190pt, text(size: 10pt)[PADA concentration c#sub[PADA] [mg L#super[-1]]])))), anchor: "center")

  // 数据点（直接采用原图像素坐标）
  // org. Phase：橙色方块
  for (x, y) in ((94, 432), (102, 431), (164, 410), (198, 408), (231, 406), (300, 402), (400, 402), (500, 402)) {
    sq(x, y, orange)
  }
  // bic. Phase：灰色三角
  for (x, y) in ((99, 433), (107, 433), (114, 402), (123, 363), (135, 360), (165, 349), (199, 349), (232, 349), (300, 349), (400, 349), (502, 348)) {
    tri(x, y, grey, s: 14)
  }
  // aq. Phase：青色圆点
  for (x, y) in ((96, 146), (105, 298), (114, 339), (122, 373), (130, 397), (164, 416), (199, 433), (231, 432), (299, 433), (400, 432), (501, 433)) {
    ci(x, y, cyan, s: 11)
  }

  // 图例框（覆盖在坐标区右上）
  draw.rect(P(311, 79), P(508, 330), radius: 9 * u, fill: white, stroke: stroke(paint: ink, thickness: lw(2.0)))
  let leg-lines = ("water/1-dodecene", "Marlipal 24/70", "PADA", "α = 0.5", "γ = 0.075", "T = 80 °C")
  for (i, t) in leg-lines.enumerate() {
    draw.content(P(326, 97 + i * 18), text(size: 9.5pt, t), anchor: "west")
  }
  sq(341, 241, orange, s: 12)
  draw.content(P(382, 241), text(size: 9.5pt)[org. Phase], anchor: "west")
  tri(341, 272, grey, s: 14)
  draw.content(P(382, 272), text(size: 9.5pt)[bic. Phase], anchor: "west")
  ci(341, 300, cyan, s: 11)
  draw.content(P(382, 300), text(size: 9.5pt)[aq. Phase], anchor: "west")

  // =====================================================================
  // (b) 右图：扩散系数（上）与黏度（下）
  // =====================================================================
  // 四个体系的列坐标
  let cols = (725, 804, 882, 962)
  // ---- 上图：扩散系数 ----
  // 坐标框 (645,74)–(1040,295)；y: 0–3.4（刻度 0..3）
  for x in cols {
    draw.line(P(x, 74), P(x, 295), stroke: stroke(paint: gridc, thickness: lw(1.2)))
  }
  for v in (1, 2) {
    let yy = 295 - v * 65.5
    draw.line(P(645, yy), P(1040, yy), stroke: stroke(paint: gridc, thickness: lw(1.2)))
  }
  draw.rect(P(645, 74), P(1040, 295), fill: none, stroke: stroke(paint: ink, thickness: lw(2.2)))
  // 纵轴刻度 0..3
  for v in range(0, 4) {
    let yy = 295 - v * 65.5
    draw.line(P(645, yy), P(638, yy), stroke: stroke(paint: ink, thickness: lw(1.6)))
    draw.content(P(630, yy), text(size: 9pt)[#v], anchor: "east")
  }
  // 右侧与顶部短刻度（每 0.2）
  for k in range(0, 17) {
    let yy = 295 - k * 0.2 * 65.5
    draw.line(P(1040, yy), P(1046, yy), stroke: stroke(paint: ink, thickness: lw(1.0)))
  }
  for x in cols {
    draw.line(P(x, 295), P(x, 302), stroke: stroke(paint: ink, thickness: lw(1.4)))
  }
  // 顶部温度标签框（原图中相对数据列略向右偏，按原图位置照绘）
  let tboxes = ((689, 771, "60°C"), (783, 865, "80°C"), (870, 952, "85°C"), (957, 1039, "93°C"))
  for (x0, x1, t) in tboxes {
    draw.rect(P(x0, 75), P(x1, 116), radius: 9 * u, fill: white, stroke: stroke(paint: ink, thickness: lw(2.0)))
    draw.content(P((x0 + x1) / 2, 95), text(size: 10pt, t), anchor: "center")
  }
  // 数据点：黑实心圆（bic. phase）、空心圆（1-dodecene）、空心菱形（water）
  let yv(v) = 295 - v * 65.5
  for (i, v) in (0.47, 0.41, 0.70, 0.69).enumerate() {
    draw.circle(P(cols.at(i), yv(v)), radius: 7 * u, fill: ink, stroke: none)
  }
  for (i, v) in (1.45, 2.06, 2.24, 2.56).enumerate() {
    ci(cols.at(i), yv(v), white, s: 14, open: true)
  }
  for (i, v) in (1.30, 1.79, 1.88, 2.11).enumerate() {
    dia(cols.at(i), yv(v), s: 13)
  }
  // 上图纵轴标题
  draw.content(P(563, 185), rotate(-90deg, origin: center,
    text(size: 9.5pt)[Diffusion coefficient x10#super[-9] \
      D#sub[PADA,bik] [m#super[2] s#super[-1]]]), anchor: "center")

  // ---- 中间图例框 ----
  draw.rect(P(645, 304), P(1040, 363), fill: white, stroke: stroke(paint: ink, thickness: lw(2.0)))
  draw.circle(P(668, 319), radius: 7 * u, fill: ink, stroke: none)
  draw.content(P(683, 319), text(size: 9.5pt)[PADA in bic. phase], anchor: "west")
  tri(862, 319, ink, s: 14)
  draw.content(P(880, 319), text(size: 9.5pt)[Viscosity], anchor: "west")
  ci(668, 348, white, s: 14, open: true)
  draw.content(P(683, 348), text(size: 9.5pt)[PADA in 1-dodecene], anchor: "west")
  dia(862, 348, s: 13)
  draw.content(P(880, 348), text(size: 9.5pt)[PADA in water], anchor: "west")

  // ---- 下图：黏度 ----
  // 坐标框 (645,370)–(1040,450)；y: 0 在 450，1 在 420，2 在 389
  for x in cols {
    draw.line(P(x, 370), P(x, 450), stroke: stroke(paint: gridc, thickness: lw(1.2)))
  }
  for v in (1, 2) {
    let yy = 450 - v * 30.5
    draw.line(P(645, yy), P(1040, yy), stroke: stroke(paint: gridc, thickness: lw(1.2)))
  }
  draw.rect(P(645, 370), P(1040, 450), fill: none, stroke: stroke(paint: ink, thickness: lw(2.2)))
  // 纵轴刻度 0,1,2 与次刻度 0.2
  for k in range(0, 13) {
    let yy = 450 - k * 0.2 * 30.5
    let major = calc.rem(k, 5) == 0
    draw.line(P(645, yy), P(645 - if major { 8 } else { 4 }, yy), stroke: stroke(paint: ink, thickness: lw(if major { 1.6 } else { 1.0 })))
    if major {
      draw.content(P(630, yy), text(size: 9pt, ("0", "1", "2").at(calc.quo(k, 5))), anchor: "east")
    }
  }
  // 数据点：黑色三角（黏度）
  for (i, v) in (0.69, 0.46, 0.16, 2.33).enumerate() {
    tri(cols.at(i), 450 - v * 30.5, ink, s: 14)
  }
  // 下图纵轴标题
  draw.content(P(563, 410), rotate(-90deg, origin: center,
    text(size: 9.5pt)[Viscosity x10#super[-2] \
      η [Pa s]]), anchor: "center")

  // 底部四个体系名称
  let names = ([MNP7], [M24/70], [C#sub[4]E#sub[2]], [M24/90])
  for (i, x) in cols.enumerate() {
    draw.content(P(x, 475), text(size: 10pt, names.at(i)), anchor: "center")
  }
})
