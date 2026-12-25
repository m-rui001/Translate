// =====================================================================
// 图 4.16 —— 连续流加氢/氢甲酰化中试流程示意图（P&ID 风格，CeTZ 重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_16.png（1062×478 px）
//
// 流程要素（自左向右）：
//   进料标签：溶剂A、惰性气体、CO/H2、基材、溶剂B/产品；
//   泵（圆形 T 符号）、阀门（蝶形 + 手柄）；
//   带搅拌与夹套的反应釜（21巴，90°C）、回路标记；
//   换热器（圆形内折线）；
//   醒酒器 B2（21巴，5°C）→ 蒸馏列 C1（10毫巴，58°C，塔底 140°C）；
//   醒酒器 B4（10毫巴，20°C）、B5（1巴，20°C）、B3（1巴，20°C）；
//   压缩机/泵、循环 II 标记；产品、废物、尾气出口标签。
// 所有元素坐标均由原图像素量取，P(x, y) 将像素换算为 cm（y 向上）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：16 cm 宽，按原图比例 1062 : 478
#let W = 16
#let u = W / 1062
#set page(width: W * 1cm, height: 478 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn", cjk-latin-spacing: none)

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板：原图为黑白线条图，灰色面板为浅灰底
#let c-ink = rgb("#1A1A1A")
#let c-grey = rgb("#DCDCDC")

// 线宽
#let thin = stroke(paint: c-ink, thickness: 0.75pt)
#let pipe = stroke(paint: c-ink, thickness: 0.8pt)
#let bold = stroke(paint: c-ink, thickness: 1.6pt)

// 文字样式
#let tag-text(body) = text(size: 10.5pt, weight: "bold", fill: c-ink, body)
#let eq-text(body) = text(size: 10pt, fill: c-ink, body)
#let small-text(body) = text(size: 9.5pt, fill: c-ink, body)

// ---------------------------------------------------------------------
// 绘图辅助函数
// ---------------------------------------------------------------------
// 流向标签（右侧尖出的五边形框）
#let tag(x0, y0, x1, y1, body) = {
  let ym = (y0 + y1) / 2
  draw.line(
    P(x0, y0), P(x1 - 13, y0), P(x1, ym), P(x1 - 13, y1), P(x0, y1),
    close: true, fill: white, stroke: thin,
  )
  draw.content(P((x0 + x1 - 10) / 2, ym), body, anchor: "center")
}

// 离心泵（圆 + “T”形内部符号）
#let pump(x, y, r: 17) = {
  draw.circle(P(x, y), radius: r * u, fill: white, stroke: thin)
  // 原图为离心泵：圆内左侧竖杆 + 半横杆，右侧两条斜线汇于出口（楔形）
  draw.line(P(x - 8, y - r + 4), P(x - 8, y + r - 4), stroke: thin)
  draw.line(P(x - 8, y), P(x, y), stroke: thin)
  draw.line(P(x - r * 0.45, y - r * 0.85), P(x + r * 0.95, y), P(x - r * 0.45, y + r * 0.85), stroke: thin)
}

// 压缩机/鼓风机（圆 + 双圆“8”形内部符号）
#let blower(x, y, r: 17) = {
  draw.circle(P(x, y), radius: r * u, fill: white, stroke: thin)
  // 原图为罗茨/双叶压缩机：两个相切圆 + 指向出口（左侧）的楔形斜线
  draw.circle(P(x, y - r * 0.42), radius: r * 0.36 * u, stroke: thin)
  draw.circle(P(x, y + r * 0.42), radius: r * 0.36 * u, stroke: thin)
  draw.line(P(x + r * 0.45, y - r * 0.85), P(x - r * 0.95, y), P(x + r * 0.45, y + r * 0.85), stroke: thin)
}

// 阀门：两个相对三角形 + 竖直阀杆 + 顶部小方框
#let valve(x, y, s: 10) = {
  draw.line(P(x - s, y - s * 0.7), P(x - s, y + s * 0.7), P(x, y), close: true,
    fill: white, stroke: thin)
  draw.line(P(x + s, y - s * 0.7), P(x + s, y + s * 0.7), P(x, y), close: true,
    fill: white, stroke: thin)
  draw.line(P(x, y), P(x, y - s * 1.6), stroke: thin)
  draw.rect(P(x - s * 0.45, y - s * 2.3), P(x + s * 0.45, y - s * 1.6),
    fill: white, stroke: thin)
}

// 折线箭头：沿路径点画线并在终点加箭头
#let arrow-to(pts, size: 7) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: pipe)
  let n = pts.len()
  let (x1, y1) = pts.at(n - 2)
  let (x2, y2) = pts.at(n - 1)
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let bx = x2 - ux * size
  let by = y2 - uy * size
  let nx = -uy * size * 0.55
  let ny = ux * size * 0.55
  draw.line(P(bx + nx, by + ny), P(x2, y2), P(bx - nx, by - ny), stroke: pipe)
}

// 圆角立式容器（带内部小横线液位标记）
#let vessel(x0, y0, x1, y1, marks: true, cap: 11) = {
  let rx = (x1 - x0) / 2
  // 直筒段 + 半椭圆顶/底（原图为带拱顶与拱底的立式小罐，不是小圆角矩形）
  draw.rect(P(x0, y0 + cap), P(x1, y1 - cap), fill: white, stroke: none)
  draw.line(P(x0, y0 + cap), P(x0, y1 - cap), stroke: thin)
  draw.line(P(x1, y0 + cap), P(x1, y1 - cap), stroke: thin)
  draw.arc(P(x1, y0 + cap), start: 0deg, stop: 180deg, radius: (rx * u, cap * u), fill: white, stroke: thin)
  draw.arc(P(x0, y1 - cap), start: 180deg, stop: 360deg, radius: (rx * u, cap * u), fill: white, stroke: thin)
  // 液位线及三条液位短横线
  draw.line(P(x0 + 2, y0 + cap + 2), P(x1 - 2, y0 + cap + 2), stroke: thin)
  if marks {
    for k in range(0, 3) {
      let y = y0 + cap + 6 + k * 4
      let w = (x1 - x0) * (0.42 - k * 0.12)
      draw.line(P(x0 + 6, y), P(x0 + 6 + w, y), stroke: stroke(paint: c-ink, thickness: 0.5pt))
    }
  }
}

#canvas({
  // 白色背景，固定画布边界
  draw.rect(P(0, 0), P(1062, 478), fill: white, stroke: none)

  // =================================================================
  // 0. 浅灰色工艺区域底板（左侧大块）
  // =================================================================
  draw.rect(P(12, 94), P(607, 445), radius: 10 * u, fill: c-grey, stroke: none)

  // =================================================================
  // 1. 进料标签（左侧 5 个流向框）
  // =================================================================
  tag(18, 62, 132, 92, tag-text[溶剂A])
  tag(18, 112, 132, 142, tag-text[惰性气体])
  tag(18, 161, 132, 191, tag-text[CO/H#sub[2]])
  tag(18, 208, 132, 238, tag-text[基材])
  // 最后一个标签含两行文字（溶剂B / 产品）
  {
    let ym = 276
    draw.line(P(18, 252), P(119, 252), P(132, ym), P(119, 300), P(18, 300),
      close: true, fill: white, stroke: thin)
    draw.content(P(66, 266), tag-text[溶剂B], anchor: "center")
    draw.content(P(66, 286), tag-text[产品], anchor: "center")
  }

  // 出口标签（右侧 3 个）
  tag(925, 12, 1045, 40, tag-text[尾气])
  tag(925, 340, 1045, 365, tag-text[废物])
  tag(925, 417, 1045, 442, tag-text[产品])

  // =================================================================
  // 2. 泵与阀门
  // =================================================================
  pump(170, 74) // 溶剂A 泵
  pump(170, 223) // 基材 泵
  pump(170, 273) // 溶剂B 泵
  pump(628, 171) // 反应釜顶循环泵（灰色区域右侧）
  pump(728, 427) // 塔底/再沸泵
  blower(960, 273) // B4 出口压缩机
  blower(386, 427) // 底部循环压缩机（接 B2 底 → 反应釜夹套）
  valve(165, 123) // 惰性气体 阀
  valve(165, 173) // CO/H2 阀
  valve(576, 27) // 尾气管线阀
  valve(563, 371, s: 8) // B2 底部管线阀

  // =================================================================
  // 3. 管线连接
  // =================================================================
  // 溶剂A：泵出口 → 右行直达 B5 左侧
  arrow-to(((187, 74), (719, 74)))
  // 惰性气体：阀后右行 → 折上进入 B5 底部
  arrow-to(((175, 123), (730, 123), (730, 114)))
  // CO/H2：阀后右行、下行、再进入反应釜左侧
  arrow-to(((175, 173), (227, 173), (227, 252), (245, 252)))
  // 基材：泵后右行、下行、再进入反应釜左侧
  arrow-to(((187, 223), (200, 223), (200, 262), (245, 262)))
  // 溶剂B：泵后进入反应釜左侧
  arrow-to(((187, 273), (245, 273)))
  // 反应釜顶气相 / 电机
  draw.line(P(293, 228), P(293, 206), stroke: pipe)
  // 反应釜顶排气 → 顶部尾气总管（经 尾气阀 至 尾气标签）
  draw.line(P(274, 229), P(274, 27), stroke: pipe)
  arrow-to(((274, 27), (925, 27)))
  // 顶部气相循环：主管 x=676（自 B3 顶至顶部总管）+ 泵送到反应釜顶
  draw.line(P(676, 27), P(676, 353), stroke: pipe)
  arrow-to(((676, 171), (645, 171)))
  arrow-to(((611, 171), (326, 171), (326, 236)))

  // 反应釜底 → 换热器 HX1 → B2 顶部
  arrow-to(((290, 350), (290, 371), (367, 371)))
  // HX1 圆形换热器（原图旋转 90°：两条竖管 + 中间 W 形折线）
  draw.circle(P(386, 365), radius: 16 * u, fill: white, stroke: thin)
  draw.line(P(376, 349), P(376, 378), stroke: thin)
  draw.line(P(397, 349), P(397, 378), stroke: thin)
  draw.line(P(376, 378), P(386.5, 365), P(397, 378), stroke: thin)
  arrow-to(((403, 371), (424, 371), (424, 260), (463, 260), (463, 273)))
  // 反应釜右侧 → B2 上部
  arrow-to(((336, 291), (448, 291)))
  // 反应釜夹套底部 → 底部压缩机 → B2 底部（与 B2 底循环）
  draw.line(P(245, 284), P(227, 284), P(227, 427), P(369, 427), stroke: pipe)
  arrow-to(((488, 427), (405, 427)))

  // B2 顶部排气管 → 顶部总管
  draw.line(P(488, 275), P(488, 27), stroke: pipe)

  // B2 底部 → 阀 → B3 左侧
  arrow-to(((516, 351), (516, 371), (553, 371)))
  arrow-to(((573, 371), (659, 371)))
  // B3 底部 → 泵 → 蒸馏列下部
  arrow-to(((676, 413), (676, 427), (711, 427)))
  arrow-to(((745, 427), (763, 427), (763, 283), (796, 283)))

  // B5 底部 → 换热器（HX2）
  draw.line(P(744, 112), P(744, 140), P(841, 140), stroke: pipe)
  // HX2 圆形换热器
  draw.circle(P(858, 140), radius: 17 * u, fill: white, stroke: thin)
  draw.line(P(844, 130), P(873, 130), P(845, 150), P(873, 150), stroke: thin)
  // 蒸馏列顶部 → HX2（箭头指向换热器）
  arrow-to(((808, 165), (808, 140), (841, 140)))
  // HX2 底部 → 蒸馏列上部（向左）与 B4 顶部（向右）
  arrow-to(((858, 157), (858, 179), (821, 179)))
  arrow-to(((858, 179), (900, 179), (900, 199)))

  // 蒸馏列：立式塔器（内部 X 形填料）
  draw.rect(P(796, 165), P(821, 396), radius: 10 * u, fill: white, stroke: thin)
  draw.line(P(798, 185), P(819, 375), stroke: stroke(paint: c-ink, thickness: 0.6pt))
  draw.line(P(819, 185), P(798, 375), stroke: stroke(paint: c-ink, thickness: 0.6pt))
  draw.line(P(796, 185), P(821, 185), stroke: stroke(paint: c-ink, thickness: 0.6pt))
  draw.line(P(796, 375), P(821, 375), stroke: stroke(paint: c-ink, thickness: 0.6pt))
  // 蒸馏列底部 → 产品出口
  arrow-to(((808, 396), (808, 430), (925, 430)))
  // 蒸馏列底部 → HX3 → 产品线
  draw.line(P(821, 385), P(855, 385), stroke: pipe)
  draw.circle(P(872, 385), radius: 17 * u, fill: white, stroke: thin)
  draw.line(P(858, 377), P(887, 377), P(859, 396), P(887, 396), stroke: thin)
  arrow-to(((889, 385), (900, 385), (900, 430)))
  // 塔底温度标注
  draw.content(P(807, 452), small-text[140°C], anchor: "center")

  // B4（醒酒器）→ 压缩机 → 环路 II → B5 右侧
  vessel(883, 200, 917, 257)
  // B4 内部堰板/分隔（原图有竖直隔板与中部横线）
  draw.line(P(907, 213), P(907, 252), stroke: thin)
  draw.line(P(884, 233), P(917, 233), stroke: thin)
  arrow-to(((908, 257), (908, 275), (943, 275))) // B4 → 压缩机
  // 压缩机出口 → 右侧上升 → 顶部左行进入 B5 右侧（环路 II）
  arrow-to(((977, 273), (1048, 273), (1048, 74), (760, 74)))
  // B4 底部 → 废物
  arrow-to(((892, 257), (892, 355), (925, 355)))
  // B4 顶部进料（HX2 方向）
  arrow-to(((900, 179), (900, 199)))

  // B5（顶部小罐）
  vessel(722, 50, 757, 112)
  // B5 顶部 → 尾气总管（向上箭头并入顶部总管）
  arrow-to(((740, 50), (740, 29)))

  // B3（塔底小罐）
  vessel(659, 353, 693, 406)

  // =================================================================
  // 4. 反应釜（带搅拌、夹套；几何按原图像素重新量取）
  // =================================================================
  // 夹套外轮廓（U 形）：外径 x=238..343，直段至 y=322，底部椭圆半高 33
  draw.line(P(238, 294), P(238, 322), stroke: thin)
  draw.arc(P(238, 322), start: 180deg, stop: 360deg, radius: (52.5 * u, 33 * u), stroke: thin)
  draw.line(P(343, 294), P(343, 322), stroke: thin)
  // 釜体：x=245..336，直段 y=252..321，顶拱半高 26、底拱半高 29
  draw.rect(P(245, 252), P(336, 321), fill: white, stroke: none)
  draw.line(P(245, 252), P(245, 321), stroke: thin)
  draw.line(P(336, 252), P(336, 321), stroke: thin)
  draw.arc(P(336, 252), start: 0deg, stop: 180deg, radius: (45.5 * u, 26 * u), fill: white, stroke: thin)
  draw.arc(P(245, 321), start: 180deg, stop: 360deg, radius: (45.5 * u, 29 * u), fill: white, stroke: thin)
  // 右侧插底管：竖直段 x=331，由 y=252 至 y=316，再斜向釜底出口 (288,343)
  draw.line(P(331, 252), P(331, 316), P(288, 343), stroke: stroke(paint: c-ink, thickness: 0.55pt))
  // 全宽度液位线（原图 y=267）与右侧液位短横线
  draw.line(P(245, 267), P(336, 267), stroke: thin)
  for k in range(0, 3) {
    draw.line(P(321 + k * 2, 271 + k * 4), P(333, 271 + k * 4), stroke: stroke(paint: c-ink, thickness: 0.5pt))
  }
  // 搅拌电机（小矩形 + 两条穿出箱体的横档）
  draw.rect(P(282, 182), P(300, 213), fill: white, stroke: thin)
  draw.line(P(276, 190), P(306, 190), stroke: thin)
  draw.line(P(276, 203), P(306, 203), stroke: thin)
  // 搅拌轴与桨叶（原图桨叶中心约 y=311）
  draw.line(P(290, 213), P(290, 311), stroke: thin)
  draw.line(P(290, 311), P(272, 301), P(272, 322), close: true, fill: white, stroke: thin)
  draw.line(P(290, 311), P(308, 301), P(308, 322), close: true, fill: white, stroke: thin)

  // =================================================================
  // 5. B2 醒酒器（带内部隔室网格，坐标与原图一致：448..532 × 275..351）
  // =================================================================
  draw.rect(P(448, 275), P(528, 351), radius: 6 * u, fill: white, stroke: thin)
  // 竖向隔板与中部竖向出料管
  draw.line(P(474, 283), P(474, 346), stroke: thin)
  draw.line(P(501, 283), P(501, 346), stroke: thin)
  draw.line(P(488, 313), P(488, 427), stroke: thin)
  // 水平隔板
  draw.line(P(448, 301), P(474, 301), stroke: thin)
  draw.line(P(501, 301), P(532, 301), stroke: thin)
  draw.line(P(474, 313), P(501, 313), stroke: thin)
  draw.line(P(448, 326), P(474, 326), stroke: thin)
  draw.line(P(501, 326), P(532, 326), stroke: thin)
  // 左侧两个隔室内的液位短线
  for k in range(0, 3) {
    draw.line(P(460, 308 + k * 4), P(470, 308 + k * 4), stroke: stroke(paint: c-ink, thickness: 0.45pt))
    draw.line(P(460, 333 + k * 4), P(470, 333 + k * 4), stroke: stroke(paint: c-ink, thickness: 0.45pt))
  }
  // 夹套/外壳边
  draw.line(P(444, 289), P(444, 355), stroke: thin)
  draw.line(P(528, 289), P(528, 355), stroke: thin)
  draw.line(P(532, 289), P(532, 355), stroke: thin)
  draw.line(P(444, 355), P(532, 355), stroke: thin)

  // =================================================================
  // 6. 标注文字
  // =================================================================
  // 回路标记（粗边圆角框）
  draw.rect(P(122, 317), P(205, 362), radius: 8 * u, fill: white, stroke: bold)
  draw.content(P(163, 340), text(size: 11pt, fill: c-ink)[回路], anchor: "center")
  // 反应釜状态
  draw.content(P(350, 245), small-text[21巴], anchor: "west")
  draw.content(P(355, 262), small-text[90°C], anchor: "west")
  // B2 醒酒器
  draw.content(P(490, 224), small-text[醒酒器（B2）], anchor: "west")
  draw.content(P(490, 243), small-text[21巴], anchor: "west")
  draw.content(P(490, 261), small-text[5°C], anchor: "west")
  // B5
  draw.content(P(762, 78), small-text[（B5）], anchor: "west")
  draw.content(P(760, 99), small-text[1巴], anchor: "west")
  draw.content(P(760, 120), small-text[20°C], anchor: "west")
  // 环路 II 标记
  draw.rect(P(887, 92), P(970, 132), radius: 8 * u, fill: white, stroke: bold)
  draw.content(P(928, 112), text(size: 11pt, fill: c-ink)[环路 II], anchor: "center")
  // 蒸馏列标注
  draw.content(P(688, 196), small-text[蒸馏], anchor: "west")
  draw.content(P(688, 214), small-text[列（C1）], anchor: "west")
  draw.content(P(688, 232), small-text[10毫巴], anchor: "west")
  draw.content(P(688, 250), small-text[58°C], anchor: "west")
  // 醒酒器 B4
  draw.content(P(918, 166), small-text[醒酒器（B4）], anchor: "west")
  draw.content(P(918, 188), small-text[10毫巴], anchor: "west")
  draw.content(P(918, 210), small-text[20°C], anchor: "west")
  // B3
  draw.content(P(697, 340), small-text[（B3）], anchor: "west")
  draw.content(P(697, 360), small-text[1巴], anchor: "west")
  draw.content(P(697, 380), small-text[20°C], anchor: "west")
})
