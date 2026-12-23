// =====================================================================
// 图 3.39（图注编号 Figure 3.38）—— 二维分布函数预测曲面与组成曲线
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_39.png（726×1407 px）
//
// 画面由上下两幅子图与底部图注构成：
//   1) 上半部：三维"地毯图"（carpet plot），灰色曲面表示预测的二维
//      分布函数 10^11 X_{g,α} 随 ε（纵轴 ε 取值 100–400）和 X_S
//      （0.6–0.9）的变化；曲面在主峰处陡升并超出绘图框上沿。
//   2) 下半部：对数横轴曲线图，纵轴 10^6 X_{C10E8}，横轴 X_{n-octylamine}
//      （1E-8 至约 7E-5），含一条 y = 18 的水平参考虚线。
//   3) 底部英文图注（原图右侧被裁切，此处按可见文字还原并裁剪）。
//
// 绘制约定：坐标直接沿用原图像素值（左上角为原点，y 向下），
// 由 P(x, y) 统一换算到画布（单位 cm，y 向上）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：按原图 726 : 1407 的比例，宽 13 cm
#let W = 13
#let u = W / 726
#set page(width: W * 1cm, height: 1407 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-gray = rgb("#BBBDC0") // 三维曲面灰色
#let c-ink  = rgb("#000000") // 坐标轴、曲线与文字黑色

// 线宽：原图坐标轴线约 2 px → 约 1.0 pt
#let axis-stroke  = stroke(paint: c-ink, thickness: 1.0pt)
#let thin-stroke  = stroke(paint: c-ink, thickness: 0.8pt)
#let frame-stroke = stroke(paint: c-ink, thickness: 1.2pt)

// ---------------------------------------------------------------------
// 上半部：三维地毯图（3D carpet plot）
// ---------------------------------------------------------------------

// 三维坐标框的六个关键顶点（原图像素）
#let A-top  = (129, 44)   // 左后上角（竖轴顶端）
#let B-top  = (436, 12)   // 后上角（顶边折点）
#let C-top  = (715, 50)   // 右后上角
#let A-bot  = (150, 456)  // 左后下角（竖轴底端）
#let F-bot  = (388, 598)  // 前下角（两条底轴交汇处）
#let C-bot  = (689, 480)  // 右下角

// 灰色分布的轮廓点（自原图轮廓量取并按顺时针排列，作填充多边形）
#let blob-pts = (
  (362, 28), (377, 28), (390, 34), (406, 58), (417, 115),
  (442, 349), (467, 366), (525, 494), (527, 522), (518, 550),
  (497, 569), (481, 574), (439, 576), (400, 571), (310, 543),
  (258, 511), (245, 494), (171, 448), (163, 431), (164, 407),
  (184, 388), (264, 363), (298, 375), (332, 68), (343, 41),
)

// 把像素点数组转换为画布坐标数组
#let pts(arr) = arr.map(((x, y)) => P(x, y))

// 平面上的二维向量运算（用于沿轴求刻度点）
#let vadd(a, b) = (a.at(0) + b.at(0), a.at(1) + b.at(1))
#let vmul(a, k) = (a.at(0) * k, a.at(1) * k)
#let lerp(a, b, t) = vadd(a, vmul((b.at(0) - a.at(0), b.at(1) - a.at(1)), t))

// 在一条线段 a→b 上，沿法向 n 画一条长度为 len 的刻度线
#let tick-mark(a, b, t, n, len, stroke-w: thin-stroke) = {
  let p = lerp(a, b, t)
  draw.line(P(p.at(0), p.at(1)), P(p.at(0) + n.at(0) * len, p.at(1) + n.at(1) * len), stroke: stroke-w)
}

#canvas({
  // 铺满整页的白色背景，固定画布边界
  draw.rect(P(0, 0), P(726, 1407), fill: white, stroke: none)

  // ---------------- 三维坐标框 ----------------
  // 竖直轴（左后棱）
  draw.line(P(..A-top), P(..A-bot), stroke: axis-stroke)
  // 顶边折线：A-top → B-top → C-top
  draw.line(P(..A-top), P(..B-top), P(..C-top), stroke: axis-stroke)
  // 后侧竖棱（自后上角向下，被灰色曲面部分遮挡）
  draw.line(P(..B-top), P(436, 400), stroke: axis-stroke)
  // 右侧竖棱
  draw.line(P(..C-top), P(..C-bot), stroke: axis-stroke)
  // 两条底轴：A-bot → F-bot → C-bot
  draw.line(P(..A-bot), P(..F-bot), stroke: axis-stroke)
  draw.line(P(..F-bot), P(..C-bot), stroke: axis-stroke)

  // ---------------- 灰色曲面（填充多边形，位于坐标框之上） ----------------
  draw.line(..pts(blob-pts), closed: true, fill: c-gray, stroke: c-gray)
  // 重新描一遍被曲面底边压住的底轴线段，保证底轴轮廓清晰
  draw.line(P(..A-bot), P(..F-bot), stroke: axis-stroke)
  draw.line(P(..F-bot), P(..C-bot), stroke: axis-stroke)

  // ---------------- 竖轴刻度与标注（0.0 – 1.2） ----------------
  let z-dir = (-10, 0.5) // 竖轴刻度的向外（向左）方向
  for i in range(0, 7) {
    let v = i / 5          // 0.0, 0.2, …, 1.2（用除法避免浮点累积误差）
    let t = v / 1.2
    tick-mark(A-bot, A-top, t, z-dir, 10)
    // 刻度值标签（水平排列在竖轴左侧）
    let p = lerp(A-bot, A-top, t)
    // 固定显示一位小数（6/5 等精确值显示为 1.2，0 显示为 0.0）
    let vs = str(calc.round(v, digits: 1))
    let vs = if vs.contains(".") { vs } else { vs + ".0" }
    draw.content(
      P(p.at(0) - 22, p.at(1)),
      text(size: 10pt, fill: c-ink, [#vs]),
      anchor: "center",
    )
  }
  // 竖轴标题：10^11 X_{g,α}（竖排，自下而上阅读）
  draw.content(
    P(35, 255),
    text(size: 11pt, fill: c-ink, weight: "bold", rotate(-90deg, reflow: true, $10^11 X_(g\,alpha)$)),
    anchor: "center",
  )

  // ---------------- 底左轴：ε 轴（数值 100 – 400） ----------------
  // 轴方向 A-bot → F-bot；向外法向（左下）
  let e-out = (-0.513, 0.859)
  // 线性映射：ε = 60 对应轴起点，ε = 440 对应轴终点
  for e in range(100, 441, step: 20) {
    let t = (e - 60) / 380
    if t >= 0 and t <= 1 {
      let major = calc.rem(e, 100) == 0
      tick-mark(A-bot, F-bot, t, e-out, if major { 10 } else { 6 }, stroke-w: thin-stroke)
      if major {
        let p = lerp(A-bot, F-bot, t)
        draw.content(
          P(p.at(0) + e-out.at(0) * 24, p.at(1) + e-out.at(1) * 24),
          text(size: 10pt, fill: c-ink, rotate(31deg, reflow: true, [#e])),
          anchor: "center",
        )
      }
    }
  }
  // 轴标题 ε（与轴平行倾斜）
  draw.content(
    P(165, 585),
    text(size: 11pt, fill: c-ink, weight: "bold", rotate(31deg, reflow: true, $epsilon$)),
    anchor: "center",
  )

  // ---------------- 底右轴：X_S 轴（数值 0.6 – 0.9） ----------------
  // 轴方向 F-bot → C-bot；向外法向（右下）
  let s-out = (0.365, 0.931)
  for k in range(0, 21) {
    let v = 0.52 + k * 0.02
    let t = (v - 0.52) / 0.39
    if t >= 0 and t <= 1 {
      let major = calc.rem(k, 5) == 0
      tick-mark(F-bot, C-bot, t, s-out, if major { 9 } else { 5 }, stroke-w: thin-stroke)
      if major and v >= 0.6 - 1e-9 and v <= 0.9 + 1e-9 {
        let p = lerp(F-bot, C-bot, t)
        draw.content(
          P(p.at(0) + s-out.at(0) * 22, p.at(1) + s-out.at(1) * 22),
          text(size: 10pt, fill: c-ink, rotate(-20deg, reflow: true, [#calc.round(v, digits: 1)])),
          anchor: "center",
        )
      }
    }
  }
  // 轴标题 X_S
  draw.content(
    P(608, 604),
    text(size: 11pt, fill: c-ink, weight: "bold", rotate(-20deg, reflow: true, $X_S$)),
    anchor: "center",
  )

  // -------------------------------------------------------------------
  // 下半部：半对数曲线图
  // -------------------------------------------------------------------
  // 绘图框（原图像素）
  let x0 = 95.5
  let x1 = 665
  let y0 = 849    // 对应纵值 20
  let y1 = 1312   // 对应纵值 0
  let px-per-y = (y1 - y0) / 20 // 每 1 个纵值对应的像素数
  let ypix(v) = y1 - v * px-per-y

  // 绘图框
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: frame-stroke)

  // 纵轴刻度：0 – 20，主刻度间隔 2，次刻度间隔 1（左右两侧均向内）
  for i in range(0, 21) {
    let y = ypix(i)
    let major = calc.rem(i, 2) == 0
    let len = if major { 13 } else { 7 }
    draw.line(P(x0, y), P(x0 + len, y), stroke: thin-stroke)
    draw.line(P(x1, y), P(x1 - len, y), stroke: thin-stroke)
    if major {
      draw.content(P(x0 - 14, y), text(size: 10pt, fill: c-ink, [#i]), anchor: "center")
    }
  }

  // 横轴：对数坐标，1E-8 位于 x=96，每十倍程 148 px
  let xdec = 96
  let dec-px = 148
  let xpix(dec-exp) = xdec + (dec-exp + 8) * dec-px // 指数 k=-8 → x=96，k=-7 → 244，依次类推
  // 主刻度（整十倍程）与次刻度（2–9 倍）在上下边框均向内绘制
  for k in range(-8, -4) {
    let x = xpix(k)
    draw.line(P(x, y0), P(x, y0 + 14), stroke: thin-stroke)
    draw.line(P(x, y1), P(x, y1 - 14), stroke: thin-stroke)
    // 轴标签：1E-8, 1E-7, 1E-6, 1E-5
    draw.content(P(x, y1 + 27), text(size: 10pt, fill: c-ink, [#("1E" + str(k))]), anchor: "center")
    // 该十倍程内的 2..9 次刻度
    for m in range(2, 10) {
      let xm = x + dec-px * calc.log(float(m), base: 10)
      if xm < x1 - 1 {
        draw.line(P(xm, y0), P(xm, y0 + 7), stroke: thin-stroke)
        draw.line(P(xm, y1), P(xm, y1 - 7), stroke: thin-stroke)
      }
    }
  }

  // 横轴标题：X_{n-octylamine}
  draw.content(
    P(390, 1390),
    text(size: 11pt, fill: c-ink, weight: "bold", $X_("n-octylamine")$),
    anchor: "center",
  )
  // 纵轴标题：10^6 X_{C10E8}（竖排，自下而上）
  draw.content(
    P(30, 1080),
    text(size: 11pt, fill: c-ink, weight: "bold", rotate(-90deg, reflow: true, $10^6 X_("C"_10 "E"_8)$)),
    anchor: "center",
  )

  // y = 18 的水平参考虚线（长虚线，贯穿整个绘图框）
  draw.line(
    P(x0, ypix(18)),
    P(x1 - 1, ypix(18)),
    stroke: stroke(paint: c-ink, thickness: 0.9pt, dash: (9pt, 5pt)),
  )

  // 主曲线：10^6 X_{C10E8} 随 X_{n-octylamine} 的变化
  // 数据点逐点取自原图（像素坐标），高密度折线近似平滑曲线
  let curve-pts = (
    (96, 898), (110, 899), (125, 900), (140, 901), (155, 902),
    (170, 903), (185, 904), (200, 905), (215, 906), (230, 907),
    (245, 907.5), (260, 908), (275, 909), (290, 909.5), (305, 910),
    (320, 910.5), (335, 910.5), (350, 911), (365, 910.5), (380, 910),
    (395, 909.5), (410, 909), (425, 908.5), (440, 908), (455, 908),
    (470, 908), (485, 908.5), (500, 910), (515, 913), (530, 919.5),
    (545, 932.5), (560, 953), (575, 984), (590, 1028), (605, 1074.5),
    (620, 1114.5), (635, 1160), (642, 1186), (648, 1212), (652, 1239),
    (656, 1268), (660, 1291), (664, 1311),
  )
  draw.line(..pts(curve-pts), stroke: stroke(paint: c-ink, thickness: 1.1pt, join: "round"))

  // 底部英文图注（原图右侧被裁切，使用裁剪框还原裁切效果）
// -------------------------------------------------------------------
let cap-size = 12pt
// 第一行：粗体 "Figure 3.38:" + 正文
draw.content(
  P(13, 681),
  block(
    width: 713 * u * 1cm,
    height: 25 * u * 1cm,
    clip: true,
    {
      text(size: cap-size, fill: c-ink, weight: "bold", [Figure 3.38:])
      h(0.25em)
      text(size: cap-size, fill: c-ink, [Predicted two-dimensional distribution function of the fo])
    },
  ),
  anchor: "north-west",
)
// 第二行：含水溶液组成（C10E8 与 n-octylamine 的摩尔分数）
draw.content(
  P(13, 714),
  block(
    width: 713 * u * 1cm,
    height: 25 * u * 1cm,
    clip: true,
    text(
      size: cap-size,
      fill: c-ink,
      [aqueous solution containing C#sub[10]E#sub[8] (X#sub[C#sub[10]E#sub[8]] = 1.68 · 10#super[−5]) and n-octylamine],
    ),
  ),
  anchor: "north-west",
)
// 第三行
draw.content(
  P(13, 747),
  text(size: cap-size, fill: c-ink, [at #emph[T] = 298.15 K [203].]),
  anchor: "north-west",
)
})
