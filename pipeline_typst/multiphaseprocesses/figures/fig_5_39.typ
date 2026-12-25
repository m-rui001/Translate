// =====================================================================
// 图 5.39 —— 三段式分壁反应精馏塔流程示意图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_39.png（966×323 px）
//
// 绘制约定：
//   * 全部图元由 CeTZ 代码显式绘制，文字、配色、连接关系与原图一致；
//   * 坐标沿用原图像素值（左上角为原点，y 向下），经 `P(x, y)` 换算到
//     以 cm 为单位、y 向上的画布坐标，便于逐点核对；
//   * 画面构成：三塔段（segment 1~3）的反应塔、塔顶/塔底集液管、
//     段间循环管、进料与两条循环管线、气/有机相/离子液体分离罐、
//     溶剂-醛分离罐及产品出口。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布比例：966 : 323，宽 16 cm
#let u = 16 / 966
#set page(width: 16cm, height: 323 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-cyan = rgb("#0EAEE5") // 塔顶/塔底集液管及段间循环管的蓝色
#let c-gray = rgb("#BBBDC0") // 分离罐底部离子液体（IL）的灰色
#let c-ink  = rgb("#231F20") // 轮廓线、管线与文字

// 线型常量
#let lw = 0.85pt // 主体管线宽度（原图约 1.8 px）
#let thin = 0.7pt // 细线（内部构件、箭头）
#let line-stroke = stroke(paint: c-ink, thickness: lw)

// ---------------------------------------------------------------------
// 基础辅助函数
// ---------------------------------------------------------------------

// 实心箭头：从 a 指向 b；`hl` 箭头长度、`hw` 半宽（画布单位 cm）
#let arrow(a, b, hl: 0.16, hw: 0.085) = {
  let (ax, ay) = a
  let (bx, by) = b
  let dx = bx - ax
  let dy = by - ay
  let d = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / d, dy / d) // 单位方向向量
  let (px, py) = (-uy, ux)       // 法向量
  // 杆：止于箭头根部，避免穿透箭头
  draw.line(
    a,
    (bx - ux * hl * 0.8, by - uy * hl * 0.8),
    stroke: line-stroke,
  )
  // 箭头三角（实心）
  draw.line(
    (bx, by),
    (bx - ux * hl + px * hw, by - uy * hl + py * hw),
    (bx - ux * hl - px * hw, by - uy * hl - py * hw),
    close: true,
    fill: c-ink,
    stroke: none,
  )
}

// 文字标注：左上对齐于原图像素点 (x, y)
#let lbl(x, y, body, size: 9pt) = draw.content(P(x, y), text(size: size, fill: c-ink, body), anchor: "north-west")

// 单线折线路径（像素坐标列表）
#let poly(pts, stroke: line-stroke) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 圆角矩形容器（原图分离罐为小圆角矩形）
#let box(x0, y0, x1, y1, r: 8, fill: white) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: line-stroke, radius: r * u)
}

// ---------------------------------------------------------------------
// 1. 塔体：三段分壁塔（像素坐标）
// ---------------------------------------------------------------------
// 塔段边界：左段 159–266，中段 269–471，右段 474–616（段间留 2 px 白缝）
#let seg-spans = ((159, 266), (269, 471), (474, 616))
// 塔顶集液管（y 140–147）与塔底集液管（y 221–228），实测高度 8 px
#let top-y0 = 140
#let top-y1 = 147
#let bot-y0 = 221
#let bot-y1 = 228
// 塔内反应段（6 个带 X 的填料/反应区）与 5 个窄填料段
#let bed-x = ((159, 206), (230, 277), (301, 355), (380, 436), (461, 527), (552, 616))
#let pack-x = ((206, 230), (277, 301), (355, 380), (436, 461), (527, 551))
#let bed-y0 = 147
#let bed-y1 = 220
// 段间循环管：每个段界的双管（上伸段 y 129–141，下伸段 y 226–238）
#let stubs = ((258, 266), (269, 276), (464, 471), (474, 481))
#let stub-top = 129
#let stub-bot = 238

// 圆角端点线（用于小箭头杆）
#let small-arrow(x, y0, y1) = {
  // 从 (x, y0) 指向 (x, y1) 的细箭头
  arrow(P(x, y0), P(x, y1), hl: 0.11, hw: 0.055)
}

// 集液管（蓝底黑边）
#let draw-channels() = {
  for (sx0, sx1) in seg-spans {
    draw.rect(P(sx0, top-y0), P(sx1, top-y1), fill: c-cyan, stroke: stroke(paint: c-ink, thickness: thin))
    draw.rect(P(sx0, bot-y0), P(sx1, bot-y1), fill: c-cyan, stroke: stroke(paint: c-ink, thickness: thin))
  }
  // 段间双循环管（上伸 / 下伸）
  for (x0, x1) in stubs {
    draw.rect(P(x0, stub-top), P(x1, top-y0), fill: c-cyan, stroke: stroke(paint: c-ink, thickness: thin))
    draw.rect(P(x0, bot-y1), P(x1, stub-bot), fill: c-cyan, stroke: stroke(paint: c-ink, thickness: thin))
  }
  // 塔段之间的 2 px 白缝
  for gx in (267.5, 472.5) {
    draw.line(P(gx, stub-top), P(gx, top-y1), stroke: stroke(paint: white, thickness: 1.2pt))
    draw.line(P(gx, bot-y0), P(gx, stub-bot), stroke: stroke(paint: white, thickness: 1.2pt))
  }
}

// 塔内反应段：每格画交叉对角线（X），外框由竖壁与水平边线组成
#let draw-beds() = {
  // 上下水平边线
  for (sx0, sx1) in seg-spans {
    draw.line(P(sx0, bed-y0), P(sx1, bed-y0), stroke: line-stroke)
    draw.line(P(sx0, bed-y1), P(sx1, bed-y1), stroke: line-stroke)
  }
  // 6 个 X 反应格
  for (x0, x1) in bed-x {
    draw.rect(P(x0, bed-y0), P(x1, bed-y1), fill: white, stroke: none)
    draw.line(P(x0, bed-y0), P(x1, bed-y1), stroke: thin)
    draw.line(P(x1, bed-y0), P(x0, bed-y1), stroke: thin)
    draw.line(P(x0, bed-y0), P(x0, bed-y1), stroke: line-stroke)
    draw.line(P(x1, bed-y0), P(x1, bed-y1), stroke: line-stroke)
  }
  // 5 个窄填料段：原图为“中央竖线 + 左右两列 45° 斜线”的结构填料符号
  for (x0, x1) in pack-x {
    let xm = (x0 + x1) / 2
    draw.rect(P(x0, bed-y0), P(x1, bed-y1), fill: white, stroke: none)
    draw.line(P(x0, bed-y0), P(x0, bed-y1), stroke: line-stroke)
    draw.line(P(x1, bed-y0), P(x1, bed-y1), stroke: line-stroke)
    draw.line(P(xm, bed-y0), P(xm, bed-y1), stroke: stroke(paint: c-ink, thickness: 0.8pt))
    for k in range(0, 3) {
      let yl = 168 + k * 22
      let yr = 179 + k * 22
      draw.line(P(x0, yl), P(xm, yl - 15), stroke: stroke(paint: c-ink, thickness: 0.8pt))
      draw.line(P(xm, yr), P(x1, yr - 15), stroke: stroke(paint: c-ink, thickness: 0.8pt))
    }
  }
  // 段界处塔壁（与段间白缝对齐的竖直边）
  for x in (159, 266, 269, 471, 474, 616) {
    draw.line(P(x, bed-y0), P(x, bed-y1), stroke: line-stroke)
  }
}

// 段间箭头：左段界（x 262、272）上方↑、下方↓；右段界（x 468、478）上方↓、下方↑
#let draw-stub-arrows() = {
  for x in (262, 272) {
    small-arrow(x, 127, 114) // 左段界上方：向上
    small-arrow(x, 240, 253) // 左段界下方：向下
  }
  for x in (468, 478) {
    small-arrow(x, 114, 127) // 右段界上方：向下
    small-arrow(x, 253, 240) // 右段界下方：向上
  }
}

// 塔角的小型回流/循环示意弯箭头（原图四角各一枚）
#let corner-swirl(cx, cy, flip: 1) = {
  // 以 (cx, cy) 为原点画一段约 200° 的圆弧，末端带小箭头
  let r = 7.5
  let a0 = 200deg
  let a1 = 330deg
  let pts = ()
  for i in range(0, 14) {
    let a = a0 + (a1 - a0) * i / 13
    pts.push(P(cx + flip * r * calc.cos(a), cy + r * calc.sin(a)))
  }
  draw.line(..pts, stroke: stroke(paint: c-ink, thickness: 1.15pt))
  // 末端箭头（切线方向）
  let ae = a1
  let ex = cx + flip * r * calc.cos(ae)
  let ey = cy + r * calc.sin(ae)
  let tx = -flip * calc.sin(ae)
  let ty = calc.cos(ae)
  draw.line(
    P(ex + tx * 2, ey + ty * 2),
    P(ex - tx * 5 + ty * 5, ey - ty * 5 - tx * 5),
    P(ex - tx * 5 - ty * 5, ey - ty * 5 + tx * 5),
    close: true,
    fill: c-ink,
    stroke: none,
  )
}

// ---------------------------------------------------------------------
// 2. 管线系统
// ---------------------------------------------------------------------

// 进料：自左侧 (13,190) 水平射入塔内，箭头落在塔左壁 (154,190)
#let draw-feed() = {
  arrow(P(13, 190), P(155, 190))
  lbl(8, 181, "进料")
}

// 主循环管线：
//   (a) 外部循环：分离罐顶 (891,146) → 上 → 左 (43,94) → 下 → 落到进料线 (43,181)
//   (b) 内部循环：分离罐顶 (722,146) → 上 → 左 (68,105) → 下 (68,293)
//                 → 右 (722,293) → 上接分离罐底 (722,221)
#let draw-recycles() = {
  // 外循环：自溶剂-醛分离罐顶 (867,146) 上行至 y=89，再左行到 x=42.5
  poly(((867, 146), (867, 89), (42.5, 89), (42.5, 184)))
  arrow(P(42.5, 181), P(42.5, 190)) // 落到进料线上的向下箭头
  // 内循环：气相分离罐顶 x=720，底部 x=700（原图上下竖管并不共线）
  poly(((720, 146), (720, 107), (68, 107), (68, 293), (700, 293), (700, 221)))
  // 内循环竖管与进料线交叉处：上下各一枚指向进料线的箭头（与原图一致）
  arrow(P(68, 176), P(68, 189))
  arrow(P(68, 204), P(68, 191))
}

// 塔底两条双线管道（syngas / alkene）及向上接入塔底集液管的支管
// 管道用双线表示，支管用成对竖线表示；位置取自原图测量值。
#let draw-bottom-pipes() = {
  // syngas 管：上壁 y=253，下壁 y=258，右端封口 x=543，左端与塔壁 x=158 对齐
  poly(((158, 253), (543, 253), (543, 259), (158, 259)))
  // alkene 管：上壁 y=270，下壁 y=276，右端封口 x=452，左端与塔壁 x=158 对齐
  poly(((158, 270), (452, 270), (452, 276), (158, 276)))
  // 5 组向上支管（成对竖线，自塔底集液管底 y=226 至 syngas 管）
  for (xa, xb) in ((215, 221), (286, 292), (365, 371), (446, 452), (536, 543)) {
    draw.line(P(xa, 226), P(xa, 253), stroke: line-stroke)
    draw.line(P(xb, 226), P(xb, 253), stroke: line-stroke)
  }
  // 其中第 2、4 组支管继续向下接 alkene 管（x=286/292 与 446/452）
  for (xa, xb) in ((286, 292), (446, 452)) {
    draw.line(P(xa, 258), P(xa, 270), stroke: line-stroke)
    draw.line(P(xb, 258), P(xb, 270), stroke: line-stroke)
  }
}

// 左侧管名标注
#let draw-pipe-labels() = {
  lbl(90, 246, "合成气")
  lbl(90, 266, "烯烃")
}

// ---------------------------------------------------------------------
// 3. 分离罐与产品出口
// ---------------------------------------------------------------------

// 气 / 有机相 / 离子液体分离罐（原图 x 655–755，y 146–221）
#let draw-separator() = {
  box(655, 146, 755, 221, r: 8, fill: white)
  // 底部离子液体（IL）区域：y 197–221（先填灰，再描边与隔线）
  draw.rect(P(656, 197), P(754, 220), fill: c-gray, stroke: none)
  // 两条水平隔线（气 | 有机相 | IL）
  draw.line(P(655, 168.5), P(755, 168.5), stroke: line-stroke)
  draw.line(P(655, 197), P(755, 197), stroke: line-stroke)
  // 重新描一遍罐体轮廓，使灰色不盖住边线
  box(655, 146, 755, 221, r: 8, fill: none)
  // 罐内文字（原图左对齐于罐体左侧）
  lbl(683, 152, "气体", size: 9.5pt)
  lbl(673, 173, "有机", size: 9.5pt)
  lbl(696, 203, "IL", size: 9.5pt)
}

// 溶剂-醛分离罐（x 831–952，y 146–221）
#let draw-solvent-box() = {
  box(831, 146, 952, 221, r: 8, fill: white)
  lbl(857, 154, "溶剂-", size: 9.5pt)
  lbl(853, 178, "醛", size: 9.5pt)
  lbl(849, 198, "分离", size: 9.5pt)
}

// 罐间与产品管线、以及各处文字标注
#let draw-connections() = {
  // 塔体 → 气/有机相/IL 分离罐（原图遗漏的关键出口箭头）
  arrow(P(624, 190), P(655, 190))
  // 分离罐 → 溶剂-醛分离罐
  arrow(P(755, 193), P(830, 193))
  // 产品出口：自溶剂-醛分离罐底部 (867,221) 向下至 y=261
  arrow(P(867, 221), P(867, 261))
  // 文字：塔顶循环、塔底循环、产品
  lbl(687, 68, "烯烃和溶剂回收")
  lbl(706, 276, "离子液体循环")
  lbl(849, 268, "醛")
  lbl(849, 290, "+ 醇类")
}

// ---------------------------------------------------------------------
// 4. 顶部塔段标注：名称 + 向上指的花括号
// ---------------------------------------------------------------------
#let draw-segment-brackets() = {
  // 三个花括号：端点 (x0,x1)，峰顶 x 与 y 均按原图
  let braces = ((156, 262, 209), (267, 466, 370), (471, 616, 538))
  for (x0, x1, xm) in braces {
    // 花括号：两端竖腿（下探到 y=87）→ 圆角肩部 y=62 → 中央尖峰 y=43
    draw.line(
      P(x0, 87),
      P(x0, 70),
      P(x0 + 2, 66),
      P(x0 + 6, 63),
      P(x0 + 11, 62),
      P(xm - 19, 62),
      P(xm - 1, 44),
      P(xm, 43),
      P(xm + 1, 44),
      P(xm + 19, 62),
      P(x1 - 11, 62),
      P(x1 - 6, 63),
      P(x1 - 2, 66),
      P(x1, 70),
      P(x1, 87),
      stroke: stroke(paint: c-ink, thickness: 0.9pt, join: "round", cap: "round"),
    )
  }
  // 塔段文字（居中于各花括号峰顶上方）
  lbl(173, 11, "区段 1", size: 9.5pt)
  lbl(331, 11, "区段 2", size: 9.5pt)
  lbl(502, 11, "区段 3", size: 9.5pt)
}

// ---------------------------------------------------------------------
// 5. 绘制入口
// ---------------------------------------------------------------------
#canvas({
  // 白色底：固定画布边界为整页
  draw.rect((0cm, 0cm), (16cm, -323 * u * 1cm), fill: white, stroke: none)

  draw-channels()
  draw-beds()
  draw-stub-arrows()
  // 四角小弯箭头（左上、左下、右上、右下，方向镜像）
  corner-swirl(150, 138, flip: -1)
  corner-swirl(150, 229, flip: 1)
  corner-swirl(626, 138, flip: 1)
  corner-swirl(626, 229, flip: -1)

  draw-feed()
  draw-recycles()
  draw-bottom-pipes()
  draw-pipe-labels()

  draw-separator()
  draw-solvent-box()
  draw-connections()
  draw-segment-brackets()
})
