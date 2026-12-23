// =====================================================================
// 图 4.96 —— 五种 Pickering 乳液体系的荧光显微照片（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_96.png（1062×239 px）
//
// 原图为 5 幅并排的荧光显微照片（绿色荧光 / 黑色背景），此处用矢量
// 圆斑、圆环与半透明光晕重绘其可见形貌；
//   HNT           : 连续绿色荧光相 + 中央大油滴（暗斑）
//   HDK®H20       : 黑色背景上分散的亮绿色球形液滴
//   50TMES        : 绿色连续相中若干大尺寸暗色液滴
//   50C18n-       : 黑色背景上分散的亮斑与少量荧光圆环（w/o）
//   50C18n+       : 黑色背景上大量荧光圆环（w/o）
// 每幅图下方标注乳液类型（o/w 或 w/o，w 为绿色斜体），
// 右下/左下角为白底比例尺（10 μm 或 25 μm）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：18 cm 宽，按原图比例 1062 : 239
#let W = 18
#let u = W / 1062
#set page(width: W * 1cm, height: 239 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板（取自原图）
#let c-ink   = rgb("#141414") // 标题与 o/ 文字
#let c-green = rgb("#89C763") // w 文字与荧光标记绿色
#let c-fluor = rgb("#7EDB6E") // 荧光亮斑
#let c-fluor-bright = rgb("#A6EE96") // 亮斑中心
#let c-dark  = rgb("#06090D") // 显微图黑色背景
#let c-darkblob = rgb("#0C2416") // 暗色液滴

// 文字样式
#let title-text(body) = text(size: 13pt, weight: "bold", fill: c-ink, body)
#let ratio-text(body) = text(size: 11.5pt, fill: c-ink, body)
// “w” 用绿色斜体，其余（o、/）为黑色正体
#let w-green(body) = text(size: 11.5pt, style: "italic", fill: c-green, body)

// ---------------------------------------------------------------------
// 通用绘制辅助函数
// ---------------------------------------------------------------------
// 荧光光斑：由外向内叠加若干半透明圆，模拟弥散荧光
//   x,y：中心像素；r：核心半径；col：荧光颜色
#let glow-dot(x, y, r, col) = {
  draw.circle(P(x, y), radius: r * 2.1 * u, fill: col.transparentize(88%), stroke: none)
  draw.circle(P(x, y), radius: r * 1.55 * u, fill: col.transparentize(72%), stroke: none)
  draw.circle(P(x, y), radius: r * 1.15 * u, fill: col.transparentize(45%), stroke: none)
  draw.circle(P(x, y), radius: r * u, fill: col, stroke: none)
  draw.circle(P(x - r * 0.2, y - r * 0.2), radius: r * 0.45 * u,
    fill: c-fluor-bright.transparentize(30%), stroke: none)
}

// 荧光圆环（w/o 体系中的空心液滴）：亮边 + 暗心 + 外晕
#let glow-ring(x, y, r, col, bg) = {
  draw.circle(P(x, y), radius: r * 1.9 * u, fill: col.transparentize(86%), stroke: none)
  draw.circle(P(x, y), radius: r * 1.35 * u, fill: col.transparentize(60%), stroke: none)
  draw.circle(P(x, y), radius: r * u, fill: col, stroke: none)
  draw.circle(P(x, y), radius: r * 0.62 * u, fill: bg, stroke: none)
  // 环上局部高亮
  draw.arc(
    P(x, y),
    start: 110deg,
    stop: 250deg,
    radius: r * 0.8 * u,
    stroke: stroke(paint: c-fluor-bright.transparentize(25%), thickness: 0.9pt),
  )
}

// 暗色液滴（o/w 体系中油滴遮挡荧光）：由外向内叠加，边缘呈模糊渐变
#let dark-blob(x, y, r, soft: 1) = {
  draw.circle(P(x, y), radius: (r + 7 * soft) * u, fill: c-darkblob.transparentize(80%), stroke: none)
  draw.circle(P(x, y), radius: (r + 4 * soft) * u, fill: c-darkblob.transparentize(55%), stroke: none)
  draw.circle(P(x, y), radius: (r + 1.5 * soft) * u, fill: c-darkblob.transparentize(25%), stroke: none)
  draw.circle(P(x, y), radius: r * u, fill: rgb("#0A1A12"), stroke: none)
}

// 面板的白色遮罩条：遮住溢出面板边界的圆形，保持边界整齐
#let cover-panel(x0, y0, x1, y1) = {
  // 上方一直遮到页面顶（之后标题再画在最上层）
  draw.rect(P(x0 - 12, 0), P(x1 + 12, y0), fill: white, stroke: none)
  // 下方遮住底部标注之前的空白
  draw.rect(P(x0 - 12, y1), P(x1 + 12, y1 + 28), fill: white, stroke: none)
  // 左右只遮住相邻面板之间的一半间隙
  draw.rect(P(x0 - 12, y0), P(x0, y1), fill: white, stroke: none)
  draw.rect(P(x1, y0), P(x1 + 12, y1), fill: white, stroke: none)
}

// 比例尺：白底小牌 + 上方黑色横条 + 下方数值文字
//   bx0,bx1：白牌左右像素；单位文字在 (cx, 181) 居中
#let scale-bar(bx0, bx1, label) = {
  draw.rect(P(bx0, 163), P(bx1, 190), fill: white, stroke: none)
  draw.rect(P(bx0 + 7, 168), P(bx1 - 7, 171.5), fill: c-ink, stroke: none)
  draw.content(P((bx0 + bx1) / 2, 182), text(size: 7.4pt, fill: c-ink)[#label], anchor: "center")
}

// =====================================================================
// 画布开始
// =====================================================================
#canvas({
  // 白色背景，固定画布边界
  draw.rect(P(0, 0), P(1062, 239), fill: white, stroke: none)

  // =================================================================
  // 面板 1：HNT —— 绿色连续相中的大油滴（o/w）
  // =================================================================
  {
    let x0 = 12
    let x1 = 202
    let y0 = 49
    let y1 = 191
    // 连续绿色荧光相基底
    draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#5FBC55"), stroke: none)
    // 左上角偏亮的渐变（叠加半透明浅绿大圆）
    draw.circle(P(58, 82), radius: 54 * u, fill: rgb("#B4E2AE").transparentize(45%), stroke: none)
    draw.circle(P(74, 86), radius: 34 * u, fill: rgb("#C4EBC0").transparentize(55%), stroke: none)
    // 主体：中央大暗色液滴（边缘略模糊）
    draw.circle(P(97, 130), radius: 52 * u, fill: rgb("#1E5C2C").transparentize(60%), stroke: none)
    dark-blob(97, 130, 43, soft: 1.2)
    // 大液滴内部的颗粒状纹理（固定伪随机小暗斑）
    let h(i) = calc.rem(i * 1103515245 + 12345, 2147483648) / 2147483648
    for i in range(0, 42) {
      let a = h(i) * 360deg
      let rr = calc.sqrt(h(i + 100)) * 30
      let cx = 97 + rr * calc.cos(a)
      let cy = 130 + rr * calc.sin(a)
      let r = 2.2 + h(i + 200) * 3.2
      draw.circle(P(cx, cy), radius: r * u,
        fill: rgb("#07140D").transparentize(35%), stroke: none)
    }
    // 底部被画面裁切的暗色液滴
    draw.circle(P(45, 188), radius: 26 * u, fill: rgb("#08160E"), stroke: none)
    draw.circle(P(100, 196), radius: 22 * u, fill: rgb("#06120B"), stroke: none)
    draw.circle(P(160, 198), radius: 18 * u, fill: rgb("#08160E"), stroke: none)
    // 亮色小斑点（游离荧光/反光）
    draw.circle(P(65, 82), radius: 9 * u, fill: rgb("#BFE9B8").transparentize(35%), stroke: none)
    draw.circle(P(170, 78), radius: 5 * u, fill: rgb("#E4F6E0"), stroke: none)
    draw.circle(P(192, 96), radius: 3.5 * u, fill: rgb("#D8F2D4").transparentize(20%), stroke: none)
    draw.circle(P(150, 74), radius: 3 * u, fill: rgb("#D8F2D4").transparentize(30%), stroke: none)
    // 遮罩与比例尺（右下角）
    cover-panel(x0, y0, x1, y1)
    scale-bar(164, 200, "10 μm")
  }

  // =================================================================
  // 面板 2：HDK®H20 —— 黑色背景上分散的亮绿液滴（w/o）
  // =================================================================
  {
    let x0 = 225
    let x1 = 412
    let y0 = 49
    let y1 = 191
    draw.rect(P(x0, y0), P(x1, y1), fill: c-dark, stroke: none)
    // (x, y, 半径) —— 逐颗量取原图的亮绿色液滴
    let drops = (
      (270, 79, 9), (300, 71, 11), (331, 69, 7), (372, 65, 5),
      (271, 99, 5), (321, 97, 6), (359, 97, 14), (386, 118, 11),
      (378, 147, 7), (300, 149, 12), (321, 157, 8), (383, 166, 7),
      (268, 177, 5), (281, 184, 7), (305, 184, 8), (334, 180, 8),
      (359, 175, 8), (394, 179, 6), (350, 120, 5), (394, 80, 6),
      (255, 140, 6), (240, 120, 4), (342, 140, 5), (290, 120, 4),
      (310, 106, 4), (405, 150, 6), (265, 62, 4), (315, 183, 5),
      (348, 188, 6), (375, 188, 5), (232, 95, 4), (400, 165, 4),
    )
    for (x, y, r) in drops {
      glow-dot(x, y, r, c-fluor)
    }
    cover-panel(x0, y0, x1, y1)
    scale-bar(224, 267, "10 μm")
  }

  // =================================================================
  // 面板 3：50TMES —— 绿色连续相中的大尺寸暗色液滴（o/w）
  // =================================================================
  {
    let x0 = 438
    let x1 = 626
    let y0 = 49
    let y1 = 191
    // 绿色荧光基底，左上亮、向右下渐暗
    draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#5DBB50"), stroke: none)
    draw.circle(P(480, 85), radius: 66 * u, fill: rgb("#9FDD92").transparentize(55%), stroke: none)
    draw.circle(P(575, 165), radius: 42 * u, fill: rgb("#1D6A2B").transparentize(55%), stroke: none)
    // 暗色液滴群（大小不一，边缘带荧光渐变）
    dark-blob(438, 101, 20, soft: 1.4)
    dark-blob(505, 96, 22, soft: 1.2)
    dark-blob(533, 108, 14, soft: 1.0)
    dark-blob(548, 148, 27, soft: 1.3)
    dark-blob(599, 119, 40, soft: 1.3)
    dark-blob(602, 172, 29, soft: 1.2)
    dark-blob(488, 140, 17, soft: 0.9)
    dark-blob(462, 152, 14, soft: 0.8)
    dark-blob(570, 175, 20, soft: 1.0)
    cover-panel(x0, y0, x1, y1)
    scale-bar(440, 479, "25 μm")
  }

  // =================================================================
  // 面板 4：50C18n- —— 黑色背景上的荧光斑与少量圆环（w/o）
  // =================================================================
  {
    let x0 = 650
    let x1 = 838
    let y0 = 49
    let y1 = 191
    draw.rect(P(x0, y0), P(x1, y1), fill: c-dark, stroke: none)
    // 实心荧光斑 (x, y, 半径)
    let blobs = (
      (655, 69, 5), (690, 135, 7), (715, 141, 8), (720, 168, 9),
      (740, 95, 11), (760, 104, 6), (755, 125, 8), (791, 165, 6),
      (836, 128, 5), (825, 150, 8), (661, 181, 14), (701, 180, 6),
      (781, 95, 6), (745, 170, 5), (770, 185, 7), (805, 180, 6),
      (715, 62, 4), (668, 110, 4), (800, 115, 5),
    )
    for (x, y, r) in blobs { glow-dot(x, y, r, c-fluor) }
    // 荧光圆环 (x, y, 半径)
    let rings = (
      (676, 113, 12), (781, 101, 10), (821, 106, 11), (736, 142, 7),
      (848, 165, 7), (663, 140, 6),
    )
    for (x, y, r) in rings { glow-ring(x, y, r, c-fluor, c-dark) }
    cover-panel(x0, y0, x1, y1)
    scale-bar(652, 691, "25 μm")
  }

  // =================================================================
  // 面板 5：50C18n+ —— 黑色背景上大量荧光圆环（w/o）
  // =================================================================
  {
    let x0 = 863
    let x1 = 1048
    let y0 = 49
    let y1 = 191
    draw.rect(P(x0, y0), P(x1, y1), fill: c-dark, stroke: none)
    // 顶部弥散的荧光亮区
    draw.circle(P(900, 58), radius: 38 * u, fill: rgb("#3F9650").transparentize(60%), stroke: none)
    draw.circle(P(950, 58), radius: 28 * u, fill: rgb("#3F9650").transparentize(70%), stroke: none)
    // 荧光圆环 (x, y, 半径) —— 空心液滴的亮边
    let rings = (
      (901, 71, 13), (880, 97, 8), (895, 115, 8), (930, 111, 10),
      (960, 106, 9), (1000, 111, 8), (950, 160, 12), (1000, 145, 10),
      (1010, 172, 8), (980, 130, 7), (1031, 95, 8), (920, 141, 6),
      (1040, 150, 7), (975, 168, 6), (935, 78, 6), (1015, 128, 6),
      (930, 168, 6), (888, 143, 5), (960, 135, 5), (1022, 70, 6),
    )
    for (x, y, r) in rings { glow-ring(x, y, r, c-fluor, c-dark) }
    // 少量实心亮斑
    let dots = ((866, 85, 4), (916, 100, 4), (946, 120, 4), (988, 88, 4), (1010, 155, 4), (872, 172, 4), (1042, 120, 4))
    for (x, y, r) in dots { glow-dot(x, y, r, c-fluor) }
    cover-panel(x0, y0, x1, y1)
    scale-bar(866, 905, "25 μm")
  }

  // 面板之间及两侧的白色间隔，遮住越界光晕（保持各面板边界整齐）
  for (gx0, gx1) in ((0, 12), (202, 225), (412, 438), (626, 650), (838, 863), (1048, 1062)) {
    draw.rect(P(gx0, 49), P(gx1, 191), fill: white, stroke: none)
  }

  // =================================================================
  // 各面板标题（粗体黑字，居中于面板上方）
  // =================================================================
  draw.content(P(107, 22), title-text[HNT], anchor: "center")
  draw.content(P(318, 22), title-text[HDK#super[®]H20], anchor: "center")
  draw.content(P(532, 22), title-text[50TMES], anchor: "center")
  draw.content(P(744, 22), title-text[50C18n-], anchor: "center")
  draw.content(P(955, 22), title-text[50C18n+], anchor: "center")

  // =================================================================
  // 各面板下方的乳液类型标注（o/w 或 w/o）
  // =================================================================
  // o/ 为黑色，“w”为绿色斜体
  draw.content(P(107, 221), ratio-text[o/] + w-green[w], anchor: "center")
  draw.content(P(318, 221), w-green[w] + ratio-text[/o], anchor: "center")
  draw.content(P(532, 221), ratio-text[o/] + w-green[w], anchor: "center")
  draw.content(P(744, 221), w-green[w] + ratio-text[/o], anchor: "center")
  draw.content(P(955, 221), w-green[w] + ratio-text[/o], anchor: "center")
})
