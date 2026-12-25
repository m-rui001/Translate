// =====================================================================
// 图 5.5 —— 治疗指数（Therapeutic index）：肿瘤控制 vs 正常组织耐受
// 原图：fig_5.5.png（933×653 px）
// 纯 CeTZ 手绘：左侧人体（肺、气道与纵隔肿瘤）、上方辐射标识与闪电、
// 右侧剂量-效应图（蓝色肿瘤治疗效应曲线、粉色正常组织曲线、
// ED50/TD50 虚线与 50% 水平线、治疗指数双向箭头）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 653
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧人体 =================
  // 肩与躯干
  let torso = (
    P(24, 260), P(64, 228), P(112, 212), P(140, 204), P(146, 186), P(190, 186), P(196, 204),
    P(224, 212), P(272, 228), P(312, 260), P(330, 340), P(344, 470), P(356, 600), P(20, 600),
    P(10, 470), P(6, 340),
  )
  draw.line(..torso, close: true, fill: rgb("#f4f4f4"), stroke: rgb("#c8c8c8"))
  // 头
  draw.circle(P(168, 150), radius: 44 * u, fill: rgb("#ededed"), stroke: rgb("#c0c0c0"))
  // 头发
  draw.line(P(128, 140), P(136, 106), P(166, 96), P(200, 110), P(212, 140), stroke: (paint: rgb("#6a6a6a"), thickness: 10pt))
  // 五官
  draw.line(P(150, 144), P(160, 144), stroke: 1.8pt)
  draw.line(P(178, 144), P(188, 144), stroke: 1.8pt)
  draw.line(P(168, 148), P(166, 166), stroke: 1.4pt)
  draw.line(P(160, 178), P(176, 178), stroke: 1.4pt)
  // 颈
  draw.rect(P(150, 180), P(190, 214), fill: rgb("#eeeeee"), stroke: rgb("#c8c8c8"))
  // 气管
  draw.line(P(170, 214), P(168, 330), stroke: (paint: rgb("#7a8a9a"), thickness: 10pt))
  // 肺（左右叶）
  for sx in (-1, 1) {
    let cx = 168 + sx * 42
    let pts = ()
    for i in range(40) {
      let a = i / 40 * 360deg
      pts.push(P(cx + 30 * calc.cos(a), 348 + 66 * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: rgb("#bfc8d0"), stroke: rgb("#8a98a8"))
    // 支气管树
    for k in range(6) {
      let a = sx * (20 + k * 22) * 1deg
      draw.line(P(168, 336 + k * 10), P(cx + sx * 8, 342 + k * 16), P(cx + sx * 22, 330 + k * 20), stroke: (paint: rgb("#6a7a8a"), thickness: 1.6pt))
    }
  }
  // 中央纵隔肿瘤（紫红）
  draw.circle(P(196, 390), radius: 24 * u, fill: rgb("#c23a8a"), stroke: rgb("#8a2a6a"))
  for k in range(8) {
    let a = k * 45deg
    draw.circle(P(196 + 13 * calc.cos(a), 390 + 13 * calc.sin(a)), radius: 5 * u, fill: rgb("#d95aa8"), stroke: none)
  }

  // ================= 上方辐射标识 =================
  T(295, 22, [放射], size: 11pt)
  draw.circle(P(295, 68), radius: 34 * u, fill: rgb("#f2d64b"), stroke: (paint: black, thickness: 2pt))
  for k in range(3) {
    let a0 = (-90 + k * 120 - 28) * 1deg
    let a1 = (-90 + k * 120 + 28) * 1deg
    let pts = (P(295, 68), P(295 + 24 * calc.cos(a0), 68 + 24 * calc.sin(a0)))
    for j in range(1, 7) {
      let a = a0 + (a1 - a0) * j / 6
      pts.push(P(295 + 24 * calc.cos(a), 68 + 24 * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: black, stroke: none)
  }
  draw.circle(P(295, 68), radius: 7 * u, fill: black, stroke: none)
  // 橙色闪电
  draw.line(P(300, 118), P(262, 226), P(292, 226), P(250, 356), P(286, 282), P(258, 282), P(292, 190), P(272, 190), close: true, fill: rgb("#f08a2a"), stroke: none)

  // 虚线放大线（肿瘤 → 右侧图）
  draw.line(P(220, 366), P(414, 168), stroke: (paint: black, thickness: 2pt, dash: (4pt, 4pt)))
  draw.line(P(218, 414), P(414, 636), stroke: (paint: black, thickness: 2pt, dash: (4pt, 4pt)))

  // ================= 右侧剂量-效应图 =================
  let bx0 = 414
  let bx1 = 918
  let by0 = 162
  let by1 = 638
  draw.rect(P(bx0, by0), P(bx1, by1), fill: white, stroke: (paint: black, thickness: 2.4pt))
  // 坐标轴
  let ax0 = 438
  let ax1 = 890
  let az = 590
  draw.line(P(ax0, 596), P(ax1, 596), stroke: (paint: black, thickness: 2pt))
  // 50% 水平线和箭头
  draw.line(P(ax0, 372), P(888, 372), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(ax0, 372), P(ax0 + 12, 364), stroke: 1.4pt)
  draw.line(P(ax0, 372), P(ax0 + 12, 380), stroke: 1.4pt)
  T(414, 366, [50%], size: 11pt, anchor: "east")
  // 纵轴标题（旋转）
  draw.content(P(383, 390), text(size: 10.5pt, rotate(-90deg, reflow: true)[肿瘤控制]), anchor: "center")

  // 蓝色肿瘤治疗效应 S 曲线
  let X(t) = ax0 + t * 412
  let Y(v) = 592 - v * 420
  let spts = ()
  for i in range(0, 101) {
    let t = i / 100
    // 逻辑曲线，中心在 0.33，陡峭
    let v = 0.94 / (1 + calc.exp(-16 * (t - 0.30)))
    spts.push(P(X(t), Y(v)))
  }
  draw.line(..spts, stroke: (paint: rgb("#1f6fb5"), thickness: 3pt))
  // 粉色正常组织曲线（中心 0.62）
  let ppts = ()
  for i in range(0, 101) {
    let t = i / 100
    let v = 0.94 / (1 + calc.exp(-16 * (t - 0.62)))
    ppts.push(P(X(t), Y(v)))
  }
  draw.line(..ppts, stroke: (paint: rgb("#c23a8a"), thickness: 3pt))

  // 竖直虚线 ED50 / TD50
  for (t, lab, col) in ((0.30, [ED_50], rgb("#1f6fb5")), (0.62, [TD_50], rgb("#c23a8a"))) {
    for j in range(19) {
      let y = 380 + j * 11
      draw.line(P(X(t), y), P(X(t), y + 6), stroke: (paint: black, thickness: 1.2pt))
    }
    T(X(t), 618, lab, size: 10.5pt, fill: col)
  }
  T(X(0.47), 620, [辐射剂量], size: 11pt)

  // 治疗指数双向箭头
  draw.line(P(X(0.30), 372), P(X(0.62), 372), stroke: (paint: black, thickness: 2pt))
  draw.line(P(X(0.30), 372), P(X(0.30) + 12, 363), stroke: 2pt)
  draw.line(P(X(0.30), 372), P(X(0.30) + 12, 381), stroke: 2pt)
  draw.line(P(X(0.62), 372), P(X(0.62) - 12, 363), stroke: 2pt)
  draw.line(P(X(0.62), 372), P(X(0.62) - 12, 381), stroke: 2pt)
  T(560, 310, [治疗指数], size: 11pt, weight: "bold")

  // 曲线标签
  T(560, 198, [治疗效果], size: 11pt, fill: rgb("#1f6fb5"), weight: "bold")
  T(816, 248, [正常组织], size: 11pt, fill: rgb("#c23a8a"), weight: "bold")
})
