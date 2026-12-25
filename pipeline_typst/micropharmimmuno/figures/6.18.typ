// =====================================================================
// 图 6.18 —— 未治疗 HIV 感染的典型自然病程：
//   CD4+ T 淋巴细胞计数(左轴，线性)与血浆 HIV RNA 拷贝数(右轴，对数)
//   随感染时间(周/年)的变化：急性期、临床潜伏期、机会性感染与死亡
// 原图：6.18.jpg（768×480）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 768
#let H = 480
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.8pt, lang: "zh")

// 坐标系：绘图区 x0..x1 = 168..690；y0..y1 = 60..430
#let x0 = 168
#let x1 = 690
#let yt = 60
#let yb = 430
// 左轴 0..1200（每 100 一格，每格高 330/12）
#let yl(v) = yb - v / 1200 * 330
// 右轴 log10：10^2 在底部，10^7 在顶部（每 10 倍约 66）
#let yr(d) = yb - (d - 2) / 5 * 330
// x 轴分段：9 周到 break 处（x=300），之后年刻度 1..11（x=330 起，每年 32）
#let xw(w) = x0 + w * (300 - x0) / 9
#let xy(y) = 330 + (y - 1) * 32

#let c-cd4 = rgb("#6a7ab8")
#let c-rna = rgb("#b85838")
#let gridc = rgb("#dcdcdc")
#let axis = rgb("#3a3a3a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 网格线（横向，每 100 计数）----
  for v in range(100, 1200, step: 100) {
    draw.line(P(x0, yl(v)), P(x1, yl(v)), stroke: st(gridc, 0.8pt))
  }
  // ---- 坐标轴 ----
  // 左轴（带向上箭头）
  draw.line(P(x0, yb), P(x0, 34), stroke: st(axis, 1.8pt), mark: (end: "triangle", fill: axis, scale: 1.8))
  // 右轴（带向上箭头）
  draw.line(P(x1, yb), P(x1, 34), stroke: st(axis, 1.8pt), mark: (end: "triangle", fill: axis, scale: 1.8))
  // 下轴
  draw.line(P(x0, yb), P(714, yb), stroke: st(axis, 1.8pt))
  // 左轴刻度与标签
  for v in range(0, 1300, step: 100) {
    if v <= 1200 {
      draw.line(P(x0 - 5, yl(v)), P(x0, yl(v)), stroke: st(axis, 1.4pt))
      txt(x0 - 8, yl(v), [#v], size: 7.6pt, anchor: "east")
    }
  }
  // 右轴刻度与标签（10^2..10^7）
  for d in range(2, 8, step: 1) {
    let yy = yr(d)
    draw.line(P(x1, yy), P(x1 + 5, yy), stroke: st(axis, 1.4pt))
    txt(x1 + 8, yy, text(size: 7.6pt)[10#text(size: 5pt)[#d]], anchor: "west")
  }
  // 轴标题
  txt(30, 244, [CD4 T 淋巴细胞计数（个/mm#super[3]）], size: 7.6pt, weight: "bold", angle: -90deg)
  // 旋转右轴标题（竖排字符实现）
  let rlab = "血浆 HIV RNA 拷贝数/毫升"
  for (i, ch) in rlab.clusters().enumerate() {
    txt(748, 100 + i * 18, ch, size: 8.0pt, anchor: "center")
  }

  // ---- x 轴刻度 ----
  // 周：0,3,6,9,12
  for w in (0, 3, 6, 9, 12) {
    let xx = xw(w)
    draw.line(P(xx, yb), P(xx, yb + 6), stroke: st(axis, 1.4pt))
    txt(xx, yb + 14, [#w], size: 7.8pt)
  }
  // 年：1..11
  for y in range(1, 12) {
    let xx = xy(y)
    draw.line(P(xx, yb), P(xx, yb + 6), stroke: st(axis, 1.4pt))
    txt(xx, yb + 14, [#y], size: 7.8pt)
  }
  // 轴中断符号（//，位于 9 周与 1 年之间）
  draw.line(P(314, yb - 8), P(322, yb + 8), stroke: st(axis, 1.8pt))
  draw.line(P(324, yb - 8), P(332, yb + 8), stroke: st(axis, 1.8pt))
  // 周 / 年 标签
  txt(234, yb + 36, [周], size: 8.4pt, weight: "bold")
  txt(510, yb + 36, [年], size: 8.4pt, weight: "bold")

  // ================= 曲线 =================
  // ---- CD4 曲线（蓝色）----
  // 周内：0周 ~1000 → 3周 740 → 6周 500（最低）→ 9周 560 → 12周 670 → 9周后中断 → 1年 620 → 逐年下降至 11年 ~10
  let cd4 = ()
  for (w, v) in ((0.0, 1000), (1.0, 900), (2.0, 800), (3.0, 720), (4.0, 640), (5.0, 560),
                 (6.0, 500), (7.0, 540), (8.0, 580), (9.0, 640), (10.0, 660), (11.0, 668), (12.0, 655)) {
    cd4.push((xw(w), yl(v)))
  }
  curve(cd4, stroke: st(c-cd4, 2.6pt))

  // 年段：1年 620 → 2年 580 → 3年 540 → 4年 500 → 5年 460 → 6年 400 → 7年 300 → 8年 200 → 9年 100 → 10年 20 → 11年 10
  let cd4y = ()
  for (y, v) in ((1.0, 620), (2.0, 585), (3.0, 550), (4.0, 510), (5.0, 468), (6.0, 400),
                 (7.0, 300), (8.0, 200), (9.0, 100), (9.8, 40), (10.4, 15), (11.0, 10)) {
    cd4y.push((xy(y), yl(v)))
  }
  curve(cd4y, stroke: st(c-cd4, 2.6pt))
  // 中断符（CD4 曲线上，约在 1 年前后）
  draw.line(P(298, yl(645) - 7), P(306, yl(645) + 7), stroke: st(c-cd4, 2.4pt))
  draw.line(P(308, yl(645) - 7), P(316, yl(645) + 7), stroke: st(c-cd4, 2.4pt))

  // ---- HIV RNA 曲线（红棕）----
  // 周内：2.7周 log10=2.2 → 3周 3.0 → 4周 4.3 → 5周 5.2 → 6.2周 6.05（峰）→ 7周 5.9 → 8周 5.0 → 9周 3.9 → 10周 3.35 → 12周 3.15
  let rna = ()
  for (w, d) in ((2.7, 2.15), (3.0, 2.7), (3.5, 3.45), (4.0, 4.35), (4.5, 4.95), (5.0, 5.35),
                 (5.6, 5.72), (6.2, 6.05), (6.6, 5.95), (7.0, 5.62), (7.6, 5.0), (8.2, 4.35),
                 (9.0, 3.7), (10.0, 3.32), (11.0, 3.2), (12.0, 3.16)) {
    rna.push((xw(w), yr(d)))
  }
  curve(rna, stroke: st(c-rna, 2.8pt))

  // 年段：1年 3.18 → 2年 3.25 → 3年 3.32 → 4年 3.38 → 5年 3.45 → 6年 3.52 → 7年 3.6 → 7.8年 3.72 → 8.4年 3.8 → 9年 4.5 → 9.5年 5.0 → 10年 5.75 → 10.5年 6.2 → 11年 6.35
  let rnay = ()
  for (y, d) in ((1.0, 3.18), (2.0, 3.25), (3.0, 3.32), (4.0, 3.38), (5.0, 3.45), (6.0, 3.52),
                 (7.0, 3.6), (7.8, 3.72), (8.3, 3.78), (8.8, 4.05), (9.2, 4.6), (9.6, 5.05),
                 (10.0, 5.8), (10.5, 6.22), (11.0, 6.35)) {
    rnay.push((xy(y), yr(d)))
  }
  curve(rnay, stroke: st(c-rna, 2.8pt))
  // 中断符（RNA 曲线上，约在 1 年后）
  draw.line(P(298, yr(3.12) - 7), P(306, yr(3.12) + 7), stroke: st(c-rna, 2.4pt))
  draw.line(P(308, yr(3.12) - 7), P(316, yr(3.12) + 7), stroke: st(c-rna, 2.4pt))

  // ================= 注释 =================
  // 顶部：急性 HIV 综合征（圆点列表）
  for (i, ln) in ([急性 HIV 综合征], [病毒广泛播散], [淋巴器官播散]).enumerate() {
    txt(282, 20 + i * 17, ln, size: 8.0pt, anchor: "west")
    circle(272, 22 + i * 17, 2.2, fill: ink, stroke: none)
  }
  // 上方大括号（周段）：从 x=206 到 300，y=78
  curve(((206, 92), (206, 82), (240, 80), (253, 80)), stroke: st(ink, 1.4pt))
  curve(((300, 92), (300, 82), (266, 80), (253, 80)), stroke: st(ink, 1.4pt))
  draw.line(P(253, 80), P(253, 70), stroke: st(ink, 1.4pt))
  draw.line(P(253, 94), P(190, 46), stroke: st(ink, 1.6pt))
  // primary infection 箭头（指向 CD4 曲线起点上方）
  txt(130, 42, [初次], size: 8.2pt, anchor: "east")
  txt(130, 56, [感染], size: 8.2pt, anchor: "east")
  draw.line(P(134, 48), P(180, 100), stroke: st(ink, 1.6pt), mark: (end: "triangle", fill: ink, scale: 1.4))

  // classical latency 大括号（年段 1.5..7.3 年）
  let bl = xy(1.5)
  let br = xy(7.3)
  let by = 86
  curve(((bl, by + 12), (bl, by + 2), (bl + 40, by), ((bl + br) / 2 - 8, by)), stroke: st(ink, 1.4pt))
  curve(((br, by + 12), (br, by + 2), (br - 40, by), ((bl + br) / 2 + 8, by)), stroke: st(ink, 1.4pt))
  draw.line(P((bl + br) / 2, by), P((bl + br) / 2, by - 12), stroke: st(ink, 1.4pt))
  txt((bl + br) / 2, by - 20, [经典潜伏期], size: 8.2pt)
  draw.line(P(bl, by + 14), P(bl, by + 24), stroke: st(ink, 1.4pt))
  draw.line(P(br, by + 14), P(br, by + 24), stroke: st(ink, 1.4pt))

  // opportunistic diseases（指向 RNA 上升段）
  txt(648, 150, [机会性], size: 8.2pt, anchor: "east")
  txt(648, 164, [疾病], size: 8.2pt, anchor: "east")
  draw.line(P(636, 172), P(622, 240), stroke: st(ink, 1.6pt), mark: (end: "triangle", fill: ink, scale: 1.4))

  // constitutional symptoms（指向 RNA 曲线约 7.6 年处）
  txt(534, 216, [全身性], size: 8.2pt)
  txt(534, 230, [症状], size: 8.2pt)
  draw.line(P(556, 238), P(556, 300), stroke: st(ink, 1.6pt))

  // death（最右侧箭头指向 RNA 曲线顶端）
  txt(660, 42, [死亡], size: 8.2pt)
  draw.line(P(662, 52), P(684, 104), stroke: st(ink, 1.6pt), mark: (end: "triangle", fill: ink, scale: 1.4))
})
