// =====================================================================
// 图 1.9 —— 回路 I（灰底）与回路 II 组成的连续多相工艺流程图
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_1_9.png（1062×478 px）
//
// 流程要点：
//   * 溶剂A、惰性气体、CO/H2、基材、溶剂B 产品 五股物流进入搅拌釜（21 巴、90°C）；
//   * 釜底出料经换热器 HX 进入醒酒器 B2（21 巴、5°C），再经小型视镜/阀件
//     送入反应釜 B3（1 巴、20°C）；
//   * B3 出料经泵 8 送至精馏塔 C1（10 毫巴、58°C）中部；C1 塔顶经 HX 与 B4
//     （醒酒器，10 毫巴、20°C）相连，塔底再沸器标 140°C；
//   * 溶剂A 经 B5（1 巴、20°C）及泵 8 在回路 II 内循环，顶部排出尾气；
//   * 回路 II 产出废物与产品两股物流。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 1062 : 478，宽 22 cm
#let u = 22 / 1062
#set page(width: 22cm, height: 478 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板（取自原图）
#let c-ink  = rgb("#1A1A1A") // 轮廓 / 文字
#let c-gray = rgb("#C6C8CA") // 回路 I 灰底
#let c-line = rgb("#3A3A3A") // 工艺管线

// 线型
#let ln   = stroke(paint: c-ink, thickness: 1.1pt, join: "round")
#let thin = stroke(paint: c-ink, thickness: 0.85pt, join: "round")
#let pipe = stroke(paint: c-line, thickness: 0.95pt, join: "round")

// 文字
#let T(x, y, body, sz: 9pt, bold: true) = {
  draw.content(P(x, y), text(size: sz, weight: if bold { "bold" } else { "regular" }, fill: c-ink, body), anchor: "center")
}

// 折线（管道）
#let pline(pts, st: pipe) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)

// 实心箭头（用于管线流向）：tip 为箭头尖，dir 单位向量
#let arr(tip, dx, dy, sz: 6) = {
  let len = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / len, dy / len)
  let (px, py) = (-uy, ux)
  let bx = tip.at(0) - ux * sz * 1.1
  let by = tip.at(1) - uy * sz * 1.1
  draw.line(
    ..((bx + px * sz, by + py * sz), tip, (bx - px * sz, by - py * sz)).map(p => P(p.at(0), p.at(1))),
    stroke: stroke(paint: c-ink, thickness: 0.95pt, join: "round", cap: "round"),
  )
}

// 物流标签（左侧带 V 形缺口、右端尖角）
#let tag(x0, y0, x1, cy, tip, body, sz: 9pt) = {
  let ym = (y0 + y0) // 占位（y1 由 cy 对称给出）
  let h = cy - y0
  let pts = ((x0, cy - h), (x1, cy - h), (tip, cy), (x1, cy + h), (x0, cy + h), (x0 + 13, cy))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  T((x0 + 13 + x1) / 2, cy, body, sz: sz)
}

// 离心泵：圆 + 内部“T”形切线 + 出口斜线
#let pump(cx, cy, r: 21) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: ln)
  draw.line(P(cx - 11, cy), P(cx + 17, cy), stroke: thin)
  draw.line(P(cx - 11, cy - 8), P(cx - 11, cy + 8), stroke: thin)
  draw.line(P(cx + 2, cy - 19), P(cx + 19, cy - 3), stroke: thin)
}

// 泵（内部为数字 8 的版本）
#let pump8(cx, cy, r: 21) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: ln)
  T(cx, cy, sz: 15pt)[8]
}

// 阀门：两个对顶三角 + 阀杆 + 手轮方框
#let valve(cx, cy) = {
  draw.line(P(cx - 12, cy - 7), P(cx - 12, cy + 7), P(cx, cy), close: true, fill: white, stroke: thin)
  draw.line(P(cx + 12, cy - 7), P(cx + 12, cy + 7), P(cx, cy), close: true, fill: white, stroke: thin)
  draw.line(P(cx, cy), P(cx, cy - 14), stroke: thin)
  draw.rect(P(cx - 5, cy - 22), P(cx + 5, cy - 14), fill: white, stroke: thin)
}

// 换热器（圆 + 内部折线管束）
#let hx(cx, cy, r: 21, col: c-ink) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: stroke(paint: col, thickness: 1.1pt))
  let pts = ((cx + 10, cy - 11), (cx - 10, cy - 11), (cx + 2, cy), (cx - 10, cy + 11), (cx + 10, cy + 11))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke(paint: col, thickness: 0.9pt, join: "round"))
}

// 立式小罐（B3/B4/B5）：胶囊形，内含液位符号
#let capsule(x0, y0, x1, y1, mark: true, col: c-ink) = {
  let st = stroke(paint: col, thickness: 1.1pt, join: "round")
  // 外轮廓：上下半圆 + 两侧直壁
  let ry = 10
  draw.line(P(x0, y0 + ry), P(x0, y1 - ry), stroke: st)
  draw.line(P(x1, y0 + ry), P(x1, y1 - ry), stroke: st)
  // 注：cetz 的 arc 以起点为 position，故圆心在 (mid, y) 时起点分别取 (x1, y) 与 (x0, y)
  draw.arc(P(x1, y0 + ry), start: 0deg, stop: 180deg, radius: ((x1 - x0) / 2 * u, ry * u), stroke: st)
  draw.arc(P(x0, y1 - ry), start: 180deg, stop: 360deg, radius: ((x1 - x0) / 2 * u, ry * u), stroke: st)
  if mark {
    let lx = x0 + 9
    for (dy, w) in ((y0 + 20, 9), (y0 + 26, 7), (y0 + 32, 5)) {
      draw.line(P(lx, dy), P(lx + w, dy), stroke: stroke(paint: col, thickness: 0.8pt))
    }
  }
}

#canvas({
  // 满幅白色底板：固定画布边界为 (0,0)~(1062,478)。
  // （原稿缺此底板时，CeTZ 按内容包围盒把整幅图向左上平移约 13 px，导致顶部被裁）
  draw.rect(P(0, 0), P(1062, 478), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 一、回路 I 灰底与两个回路标识
  // -------------------------------------------------------------------
  // 原图灰底范围：x 12..607、y 97..465
  draw.rect(P(12, 97), P(607, 465), radius: 10 * u, fill: c-gray, stroke: none)

  // 粗边框圆角框：loop I（灰底内左侧）与 环路 II（右上）
  draw.rect(P(121, 316), P(203, 364), radius: 9 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 2.2pt))
  T(162, 343, sz: 12pt)[环路 I]
  draw.rect(P(885, 88), P(967, 136), radius: 10 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 2.4pt))
  T(919, 116, sz: 11pt)[环路 II]

  // -------------------------------------------------------------------
  // 二、物流标签（入口五股 + 出口尾气 / 废物 / 产品）
  // -------------------------------------------------------------------
  tag(15, 60, 122, 74, 128, [溶剂A])
  tag(15, 109, 105, 123, 132, [惰性气体])
  tag(15, 158, 110, 172, 134, [CO/H#sub[2]])
  tag(15, 205, 105, 219, 132, [基材])
  tag(15, 253, 108, 273, 134, [溶剂B \ 产品])
  tag(925, 12, 1005, 26, 1040, [尾气])
  tag(905, 342, 1000, 356, 1048, [废物])
  tag(905, 414, 1000, 428, 1048, [产品])

  // -------------------------------------------------------------------
  // 三、左侧进料泵、阀门与搅拌釜（A）
  // -------------------------------------------------------------------
  // 溶剂A 泵（中心 (169,74)，r=21）与出口总管 y=74（右行入 B5 左侧）
  pump(169, 74)
  pline(((128, 74), (150, 74)))
  pline(((190, 74), (720, 74)))
  arr((720, 74), 1, 0)
  // 惰性气体：阀 (161,123) → 右行至 x=728 折向上，入 B5 底部
  pline(((132, 123), (149, 123)))
  valve(161, 123)
  pline(((173, 123), (728, 123), (728, 106)))
  arr((728, 106), 0, -1, sz: 5)
  // CO/H2：阀 (161,172) → 折向下，向右进釜顶左口
  pline(((134, 172), (149, 172)))
  valve(161, 172)
  pline(((173, 172), (227, 172), (227, 250), (245, 250)))
  arr((245, 250), 1, 0, sz: 5)

  // 基材泵（中心 (169,219)）
  pump(169, 219)
  pline(((132, 219), (148, 219)))
  pline(((190, 219), (201, 219), (201, 262), (245, 262)))
  arr((245, 262), 1, 0, sz: 5)

  // 溶剂B 产品泵（中心 (169,274)）
  pump(169, 273)
  pline(((134, 273), (148, 273)))
  pline(((190, 273), (245, 273)))
  arr((245, 273), 1, 0, sz: 5)

  // ---- 搅拌釜（夹套式，21 巴 / 90°C）----
  // 内筒：顶封头 (中心 (295,251)，rx=50，ry=25) + 直壁 x=245/345 至 y=318 + 底椭圆 (rx=50，ry=27)
  draw.rect(P(245, 251), P(345, 318), fill: white, stroke: none)
  // cetz arc 以起点为 position：顶封头起点 (345,251)、底椭圆起点 (245,318)
  draw.arc(P(345, 251), start: 0deg, stop: 180deg, radius: (50 * u, 25 * u), fill: white, stroke: none)
  draw.arc(P(245, 318), start: 180deg, stop: 360deg, radius: (50 * u, 27 * u), fill: white, stroke: none)
  draw.arc(P(345, 251), start: 0deg, stop: 180deg, radius: (50 * u, 25 * u), stroke: ln)
  draw.line(P(245, 251), P(245, 318), stroke: ln)
  draw.line(P(345, 251), P(345, 318), stroke: ln)
  draw.arc(P(245, 318), start: 180deg, stop: 360deg, radius: (50 * u, 27 * u), stroke: ln)
  // 夹套（外壁 x=232/358，y=290..318，底部半椭圆 rx=63，ry=34，中心 x=295，起点 (232,318)）
  draw.line(P(232, 290), P(232, 318), stroke: ln)
  draw.line(P(358, 290), P(358, 318), stroke: ln)
  draw.arc(P(232, 318), start: 180deg, stop: 360deg, radius: (63 * u, 34 * u), stroke: ln)
  // 内部：挡板线（y=251 水平）、斜置导流线、液位符号
  draw.line(P(245, 251), P(345, 251), stroke: thin)
  draw.line(P(295, 341), P(345, 277), stroke: thin)
  for (dy, w) in ((260, 10), (266, 8), (272, 6)) {
    draw.line(P(333, dy), P(333 + w, dy), stroke: thin)
  }
  // 搅拌轴（直通釜底出料口）与对顶双叶片桨
  draw.line(P(295, 216), P(295, 345), stroke: ln)
  draw.line(P(277, 304), P(295, 311), P(277, 319), close: true, fill: white, stroke: ln)
  draw.line(P(313, 304), P(295, 311), P(313, 319), close: true, fill: white, stroke: ln)
  // 电机
  draw.rect(P(272, 190), P(303, 216), fill: white, stroke: ln)
  draw.rect(P(278, 181), P(297, 190), fill: white, stroke: ln)
  draw.rect(P(266, 197), P(272, 205), fill: white, stroke: ln)
  draw.rect(P(303, 197), P(309, 205), fill: white, stroke: ln)

  // 釜旁工况标注
  T(370, 241)[21巴]
  T(378, 261)[90°C]

  // -------------------------------------------------------------------
  // 四、釜底出料 → HX → 醒酒器 B2 → B3
  // -------------------------------------------------------------------
  // 釜底 (295,345) → 下至 363 → 右入 HX (401,363)
  pline(((295, 345), (295, 363), (365, 363)))
  arr((376, 363), 1, 0, sz: 5)
  hx(401, 363)
  // HX 出口 → 上折 → 进 B2 顶部左侧
  pline(((426, 363), (448, 363), (448, 258), (488, 258), (488, 272)))
  arr((488, 276), 0, 1, sz: 5)

  // ---- 醒酒器 B2：箱体 (445,276)-(531,356) ----
  draw.rect(P(445, 276), P(531, 356), fill: white, stroke: ln)
  draw.rect(P(449, 280), P(527, 352), fill: none, stroke: thin)
  draw.line(P(475, 280), P(475, 352), stroke: thin)
  draw.line(P(502, 280), P(502, 352), stroke: thin)
  draw.line(P(475, 306), P(502, 306), stroke: thin)
  draw.line(P(502, 331), P(527, 331), stroke: thin)
  for (dy, w) in ((290, 8), (296, 6), (302, 4), (318, 8), (324, 6), (330, 4)) {
    draw.line(P(455, dy), P(455 + w, dy), stroke: thin)
  }
  T(535, 224)[醒酒器 (B2)]
  T(509, 243)[21巴]
  T(505, 262)[5°C]

  // 釜顶气相 → 泵 (626,171) → B5 底部出料；x=488 立管上通顶部尾气总管、下设下行箭头入 B2
  pline(((326, 238), (326,171), (605, 171)))
  arr((326, 238), 0, 1, sz: 5)
  pump(626, 171)
  pline(((647, 171), (745, 171), (745, 106)))
  arr((647, 171), -1, 0, sz: 5)
  pline(((488, 27), (488, 276)))
  arr((488, 29), 0, -1, sz: 5)

  // B2 底部出料：x=488 下行至 y=371，再经小型在线阀件 → B3 左侧（原图管线 y=371）
  pline(((488, 356), (488, 371), (547, 371)))
  // 原图小阀件为 23×11 px 的近矩形小框（上/下边水平、左边略斜），内有斜线与黑点
  draw.line(P(553, 366), P(574, 366), P(576, 376), P(551, 376), close: true, fill: white, stroke: ln)
  draw.line(P(556, 375), P(571, 367), stroke: thin)
  draw.circle(P(563, 371), radius: 2.2 * u, fill: c-ink, stroke: none)
  pline(((576, 371), (651, 371)))
  arr((659, 371), 1, 0, sz: 5)

  // 釜左下出料 → 泵 8 → B2 底部
  pline(((245, 285), (227, 285), (227, 427), (355, 427)))
  arr((363, 427), 1, 0, sz: 5)
  pump8(371, 427)
  pline(((392, 427), (445, 427), (445, 356)))

  // -------------------------------------------------------------------
  // 五、回路 II：B5、泵 8、B3、C1 精馏塔、B4、HX、尾气/废物/产品
  // -------------------------------------------------------------------
  // ---- B5 小罐 (720,44)-(754,108) ----
  capsule(720, 44, 754, 108)
  // B5 顶部 → 顶部尾气总管（箭头向上）
  pline(((737, 44), (737, 30)))
  arr((737, 28), 0, -1, sz: 5)
  // B5 右侧 ← x=1048 立管（箭头向左进 B5）
  pline(((1048, 74), (760, 74)))
  arr((754, 74), -1, 0, sz: 5)
  T(774, 88)[(B5)]
  T(770, 111)[1巴]
  T(777, 130)[20°C]

  // ---- 顶部尾气总管 y=27（x=274..938，带阀）与立管 x=676（下接 B3 顶）----
  pline(((274, 74), (274, 27)))
  pline(((274, 27), (938, 27)))
  draw.line(P(565, 20), P(565, 34), P(577, 27), close: true, fill: white, stroke: thin)
  draw.line(P(589, 20), P(589, 34), P(577, 27), close: true, fill: white, stroke: thin)
  draw.circle(P(577, 27), radius: 2.2 * u, fill: c-ink, stroke: none)
  pline(((676, 27), (676, 342)))

  // ---- B3 小罐 (659,342)-(693,410) ----
  capsule(659, 342, 693, 410)
  pline(((601, 350), (652, 350)))
  arr((659, 350), 1, 0, sz: 5)
  T(714, 342)[(B3)]
  T(710, 366)[1巴]
  T(715, 384)[20°C]
  // B3 底部 → 泵 8 (716,423) → 上行 → C1 中部
  pline(((676, 410), (676, 423), (695, 423)))
  arr((704, 423), 1, 0, sz: 5)
  pump(716, 423)
  pline(((737, 423), (763, 423), (763, 280), (796, 280)))
  arr((800, 280), 1, 0, sz: 5)

  // ---- 精馏塔 C1 (796..821, y 148..410) ----
  // 上下封头（半圆）与直壁
  draw.rect(P(796, 190), P(821, 390), fill: white, stroke: none)
  draw.arc(P(821, 190), start: 0deg, stop: 180deg, radius: (12.5 * u, 12.5 * u), fill: white, stroke: none)
  draw.arc(P(796, 390), start: 180deg, stop: 360deg, radius: (12.5 * u, 12.5 * u), fill: white, stroke: none)
  draw.arc(P(821, 190), start: 0deg, stop: 180deg, radius: (12.5 * u, 12.5 * u), stroke: ln)
  draw.line(P(796, 190), P(796, 390), stroke: ln)
  draw.line(P(821, 190), P(821, 390), stroke: ln)
  draw.arc(P(796, 390), start: 180deg, stop: 360deg, radius: (12.5 * u, 12.5 * u), stroke: ln)
  // 塔内件：上下段线 + 交叉线
  draw.line(P(800, 196), P(817, 196), stroke: thin)
  draw.line(P(800, 384), P(817, 384), stroke: thin)
  draw.line(P(800, 200), P(817, 380), stroke: thin)
  draw.line(P(817, 200), P(800, 380), stroke: thin)
  T(717, 201)[蒸馏]
  T(729, 223)[列 (C1)]
  T(723, 244)[10毫巴]
  T(721, 264)[58°C]

  // 塔顶管线：塔顶 (809,148) → 上至 140 → 右进 HX (852,140) 左侧
  pline(((809, 148), (809, 140), (828, 140)))
  arr((832, 140), 1, 0, sz: 5)
  // 塔顶换热器 HX (852,140)
  hx(852, 140)
  // HX 底部凝液 → y=171 → 左回流至塔顶侧壁（箭头向左），右经 900 下行入 B4
  pline(((852, 160), (852, 171)))
  pline(((852, 171), (825, 171)))
  arr((821, 171), -1, 0, sz: 5)
  pline(((852, 171), (900, 171), (900, 188)))
  arr((900, 188), 0, 1, sz: 5)
  // HX 右侧 → x=1048 立管（与 B5 右侧相连）
  pline(((872, 140), (1048, 140)))
  // 再沸器 HX (870,388)
  hx(870, 388)
  pline(((821, 388), (849, 388)))
  arr((821, 388), -1, 0, sz: 5)
  T(829, 444)[140°C]

  // ---- 醒酒器 B4 (883,191)-(918,261) ----
  capsule(883, 191, 918, 261)
  draw.line(P(883, 209), P(918, 209), stroke: thin)
  draw.line(P(883, 235), P(918, 235), stroke: thin)
  draw.line(P(908, 209), P(908, 275), stroke: thin)
  for (dy, w) in ((215, 8), (218, 6), (221, 4), (239, 8), (242, 6), (245, 4)) {
    draw.line(P(890, dy), P(890 + w, dy), stroke: thin)
  }
  T(968, 165)[醒酒器 (B4)]
  T(945, 186)[10毫巴]
  T(941, 206)[20°C]
  // B4 底部/内管 → 泵 8 (963,275) → 上行至 x=1048 总管
  pline(((908, 275), (942, 275)))
  arr((944, 275), 1, 0, sz: 5)
  pump8(963, 275)
  pline(((984, 275), (1048, 275), (1048, 74)))

  // B4 底部排液 → 废物
  pline(((892, 261), (892, 356), (918, 356)))
  // 产品：塔底/再沸器 → 产品
  pline(((809, 410), (809, 428), (912, 428)))
  pline(((870, 409), (870, 428)))
})
