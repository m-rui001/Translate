// =====================================================================
// p30_f2 —— 旅游前/中/后的 10 种游戏化应用（CeTZ 手绘线描图标）
// 原图：pipeline_typst/tourismict/figures/p30_f2.png（1072×658 px）
// 两行 × 五列：每格上方为线描图标、下方为英文标签；
// 顶部标题与底部来源说明照录。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1072×658，宽 16 cm
#let u = 16 / 1072
#set page(width: 16cm, height: 658 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#262626")
#let st = 1.35pt + ink
#let st-thin = 0.9pt + ink

// 折线/多边形路径（像素点列）
#let path(pts, closed: false, stroke: st, fill: none) = {
  let ps = ()
  for (x, y) in pts { ps.push(P(x, y)) }
  if closed { draw.line(..ps, close: true, fill: fill, stroke: stroke) }
  else { draw.line(..ps, stroke: stroke) }
}
// 曲线（起点、终点、两控制点）
#let curve(p0, p1, c0, c1, stroke: st) = draw.bezier(P(..p0), P(..p1), P(..c0), P(..c1), stroke: stroke)

// 多行居中标签
#let label(cx, y, lines) = draw.content(P(cx, y), anchor: "north",
  text(size: 8.0pt, fill: rgb("#333333"), lines.join([#linebreak()])))

// 显示器外框（第 9、10 个图标复用）
#let monitor(x1, y1, x2, y2) = {
  let r = (x2 - x1) * 0.08 * u * 1cm
  draw.rect(P(x1, y1), P(x2, y2), radius: r, stroke: st, fill: white)
  draw.rect(P(x1 + 7, y1 + 9), P(x2 - 7, y2 - 14), stroke: st-thin, fill: none)
  // 屏幕下方按钮
  let cx = (x1 + x2) / 2
  draw.circle(P(cx, y2 - 11), radius: 3.2 * u, stroke: st-thin, fill: white)
  // 支架
  draw.line(P(cx - 14, y2), P(cx - 22, y2 + 22), stroke: st)
  draw.line(P(cx + 14, y2), P(cx + 22, y2 + 22), stroke: st)
  draw.line(P(cx - 26, y2 + 22), P(cx + 26, y2 + 22), stroke: st)
}

#context canvas({
  draw.rect(P(0, 0), P(1072, 658), fill: white, stroke: none)

  // 顶部标题
  draw.content(P(536, 77), anchor: "center",
    text(size: 11.2pt, fill: rgb("#202020"), "10 applications of gamification for pre, during and after traveling"))

  // ============ 第 1 个：指南针 / 位置增强现实游戏 ============
  {
    let (cx, cy) = (130, 190)
    draw.circle(P(cx, cy), radius: 50 * u, stroke: st-thin, fill: none)
    draw.circle(P(cx, cy), radius: 40 * u, stroke: st, fill: none)
    draw.circle(P(cx, cy), radius: 30 * u, stroke: st-thin, fill: none)
    // 八芒星：长四向 + 短四向
    for i in range(8) {
      let a = i * 45deg
      let r1 = if calc.even(i) { 46 } else { 24 }
      let r2 = if calc.even(i) { 12 } else { 10 }
      let px = cx + r1 * calc.cos(a)
      let py = cy - r1 * calc.sin(a)
      let dx = cx + r2 * calc.cos(a + 90deg)
      let dy = cy - r2 * calc.sin(a + 90deg)
      draw.line(P(cx, cy), P(px, py), stroke: 1.1pt + ink)
      draw.line(P(px, py), P(dx, dy), stroke: 0.8pt + ink)
    }
    draw.circle(P(cx, cy), radius: 4 * u, fill: ink, stroke: none)
    // 方位字母
    draw.content(P(cx, cy - 58), anchor: "center", text(size: 6.8pt, fill: ink, "N"))
    draw.content(P(cx, cy + 64), anchor: "center", text(size: 6.8pt, fill: ink, "S"))
    draw.content(P(cx - 66, cy), anchor: "center", text(size: 6.8pt, fill: ink, "W"))
    draw.content(P(cx + 66, cy), anchor: "center", text(size: 6.8pt, fill: ink, "E"))
  }
  label(130, 266, ("Location-based", "augmented reality", "games"))

  // ============ 第 2 个：农场 / 城乡旅游导览 ============
  {
    // 谷仓主体与屋顶
    draw.rect(P(300, 196), P(396, 250), stroke: st, fill: white)
    path(((292, 196), (348, 150), (404, 196)), closed: true, fill: white)
    // 谷仓大门与交叉线
    draw.rect(P(330, 208), P(368, 250), stroke: st-thin, fill: white)
    draw.line(P(330, 208), P(368, 250), stroke: st-thin)
    draw.line(P(368, 208), P(330, 250), stroke: st-thin)
    // 阁楼窗
    draw.rect(P(338, 176), P(358, 194), stroke: st-thin, fill: white)
    draw.line(P(348, 176), P(348, 194), stroke: st-thin)
    // 筒仓
    draw.rect(P(270, 158), P(300, 250), stroke: st, fill: white)
    draw.circle(P(285, 158), radius: (15 * u, 9 * u), stroke: st, fill: white)
    for xx in (277, 285, 293) { draw.line(P(xx, 166), P(xx, 248), stroke: st-thin) }
    // 风车塔与叶片
    draw.line(P(322, 132), P(322, 196), stroke: st)
    draw.line(P(322, 148), P(348, 162), stroke: st-thin)
    for a in (20deg, 110deg, 200deg, 290deg) {
      let ex = 322 + 24 * calc.cos(a)
      let ey = 148 - 24 * calc.sin(a)
      draw.line(P(322, 148), P(ex, ey), stroke: st)
    }
    draw.circle(P(322, 148), radius: 2.4 * u, fill: ink, stroke: none)
  }
  label(315, 266, ("Gamified travel tours", "for urban and rural", "environments"))

  // ============ 第 3 个：主题公园过山车 ============
  {
    let ybase = 247
    draw.line(P(452, ybase), P(650, ybase), stroke: st)
    // 轨道轮廓
    let track = ((452, ybase), (478, 222), (500, 212), (522, ybase), (540, 228),
      (562, 172), (588, 124), (614, 106), (638, 142), (650, ybase))
    path(track)
    // 支撑立柱与交叉斜撑
    for i in range(10) {
      let xx = 470 + i * 18
      let top = if xx < 530 { 226 } else if xx < 560 { 196 } else if xx < 590 { 150 } else if xx < 640 { 112 } else { 145 }
      draw.line(P(xx, ybase), P(xx, top), stroke: st-thin)
    }
    for yy in (150, 185, 220) {
      draw.line(P(452, yy), P(650, yy), stroke: 0.7pt + ink)
    }
    // 过山车小车（位于左侧坡道）
    draw.rect(P(498, 198), P(514, 210), stroke: st-thin, fill: white)
    draw.rect(P(515, 201), P(531, 212), stroke: st-thin, fill: white)
    draw.circle(P(503, 213), radius: 3 * u, fill: ink, stroke: none)
    draw.circle(P(510, 213), radius: 3 * u, fill: ink, stroke: none)
    draw.circle(P(521, 214), radius: 3 * u, fill: ink, stroke: none)
    draw.circle(P(528, 214), radius: 3 * u, fill: ink, stroke: none)
  }
  label(535, 266, ("Gaming in theme", "parks"))

  // ============ 第 4 个：文化遗产沉浸体验（陶罐 + 卷轴） ============
  {
    // 陶罐
    let (cx, cy) = (730, 200)
    curve((cx - 13, cy - 40), (cx + 13, cy - 40), (cx - 13, cy - 42), (cx + 13, cy - 42))
    draw.line(P(cx - 15, cy - 42), P(cx + 15, cy - 42), stroke: st)
    draw.line(P(cx - 12, cy - 40), P(cx - 14, cy - 28), stroke: st)
    draw.line(P(cx + 12, cy - 40), P(cx + 14, cy - 28), stroke: st)
    curve((cx - 14, cy - 28), (cx - 22, cy + 16), (cx - 34, cy - 12), (cx - 28, cy + 10))
    curve((cx + 14, cy - 28), (cx + 22, cy + 16), (cx + 34, cy - 12), (cx + 28, cy + 10))
    curve((cx - 14, cy + 16), (cx + 14, cy + 16), (cx - 12, cy + 28), (cx + 12, cy + 28))
    // 双耳
    curve((cx - 15, cy - 30), (cx - 28, cy - 20), (cx - 26, cy - 34), (cx - 34, cy - 24))
    curve((cx + 15, cy - 30), (cx + 28, cy - 20), (cx + 26, cy - 34), (cx + 34, cy - 24))
    // 罐身纹饰带
    draw.line(P(cx - 22, cy - 4), P(cx + 22, cy - 4), stroke: st-thin)
    draw.line(P(cx - 20, cy + 4), P(cx + 20, cy + 4), stroke: st-thin)
    for k in range(-2, 3) {
      draw.line(P(cx + k * 8, cy - 2), P(cx + k * 8 + 4, cy + 0), stroke: st-thin)
    }
    // 卷轴
    draw.line(P(765, 170), P(790, 188), stroke: st)
    draw.line(P(775, 160), P(802, 180), stroke: st)
    draw.rect(P(760, 170), P(778, 192), stroke: st-thin, fill: white)
    draw.circle(P(786, 193), radius: 10 * u, stroke: st, fill: white)
    draw.circle(P(786, 193), radius: 4 * u, stroke: st-thin, fill: none)
  }
  label(750, 266, ("Gamified immersive", "experiences in", "cultural heritage"))

  // ============ 第 5 个：翻开的书与星光 ============
  {
    // 左页与右页
    path(((905, 168), (952, 176), (952, 226), (905, 214)), closed: true, fill: white)
    path(((1008, 168), (962, 176), (962, 226), (1008, 214)), closed: true, fill: white)
    draw.line(P(955, 176), P(955, 226), stroke: st)
    // 页内文字线
    for k in range(5) {
      let y = 182 + k * 8
      draw.line(P(912, y - 2), P(946, y + 3), stroke: st-thin)
      draw.line(P(968, y + 3), P(1002, y - 3), stroke: st-thin)
    }
    // 星光
    for (sx, sy, r) in ((897, 142, 7), (1000, 152, 5), (1026, 236, 4)) {
      for a in (0deg, 60deg, 120deg) {
        draw.line(P(sx - r * calc.cos(a), sy - r * calc.sin(a)), P(sx + r * calc.cos(a), sy + r * calc.sin(a)), stroke: st-thin)
      }
    }
  }
  label(960, 266, ("Gamification and", "transmedia", "storytelling"))

  // ============ 第 6 个：餐饮体验（餐盘、蒸汽、酒杯） ============
  {
    // 餐盘
    draw.circle(P(120, 437), radius: (62 * u, 14 * u), stroke: st, fill: white)
    draw.circle(P(120, 434), radius: (38 * u, 8 * u), stroke: st-thin, fill: none)
    // 盘中食物拱形
    curve((88, 430), (152, 430), (100, 400), (140, 400))
    // 蒸汽（三条波浪）
    for dx in (-14, 4, 22) {
      curve((118 + dx, 384), (114 + dx, 360), (126 + dx, 374), (104 + dx, 366), stroke: st-thin)
    }
    // 高脚杯
    curve((160, 386), (182, 386), (160, 414), (182, 414))
    draw.line(P(171, 414), P(171, 434), stroke: st-thin)
    draw.line(P(160, 435), P(182, 435), stroke: st-thin)
    // 左侧叶片
    curve((70, 415), (95, 405), (74, 400), (92, 410), stroke: st)
  }
  label(130, 542, ("Gamified restaurant", "experience"))

  // ============ 第 7 个：酒店建筑与三星 ============
  {
    // 酒店主体
    draw.rect(P(258, 398), P(372, 505), stroke: st, fill: white)
    // 招牌与三星
    draw.rect(P(252, 371), P(378, 394), stroke: st, fill: white)
    for k in range(3) {
      let sx = 290 + k * 25
      let sy = 382
      // 五角星简化：实心小星形用交叉线
      let pts = ()
      for j in range(10) {
        let a = 90deg + j * 36deg
        let r = if calc.even(j) { 7 } else { 3 }
        pts.push((sx + r * calc.cos(a), sy - r * calc.sin(a)))
      }
      path(pts, closed: true, stroke: st-thin, fill: white)
    }
    // 窗户网格 3 列 × 4 行
    for row in range(4) {
      for col in range(3) {
        let wx = 272 + col * 30
        let wy = 408 + row * 18
        draw.rect(P(wx, wy), P(wx + 16, wy + 11), stroke: st-thin, fill: white)
      }
    }
    // 入口
    draw.rect(P(300, 470), P(330, 505), stroke: st-thin, fill: white)
    draw.rect(P(307, 478), P(323, 505), stroke: st-thin, fill: white)
  }
  label(315, 542, ("Gamification in", "hospitality"))

  // ============ 第 8 个：飞机 ============
  {
    // 机身
    path(((492, 456), (540, 438), (586, 416), (598, 412), (594, 424), (560, 448), (530, 466), (500, 468)), closed: true, fill: white)
    // 机翼
    path(((548, 436), (575, 452), (560, 462), (535, 448)), closed: true, fill: white)
    path(((560, 428), (540, 410), (552, 404), (572, 420)), closed: true, fill: white)
    // 尾翼
    path(((492, 456), (476, 448), (482, 464), (500, 468)), closed: true, fill: white)
    // 速度线
    for k in range(3) {
      draw.line(P(470 + k * 4, 486 + k * 3), P(505 + k * 5, 472 + k * 3), stroke: st-thin)
    }
  }
  label(535, 542, ("Gamified flying", "experience"))

  // ============ 第 9 个：虚拟文化遗产（显示器中的城堡） ============
  {
    monitor(690, 370, 822, 475)
    // 城堡主体
    draw.rect(P(722, 404), P(792, 448), stroke: st, fill: white)
    // 城垛
    for k in range(6) {
      let x = 722 + k * 12
      draw.rect(P(x, 399), P(x + 7, 404), stroke: st-thin, fill: white)
    }
    // 两侧塔楼
    draw.rect(P(700, 392), P(722, 448), stroke: st-thin, fill: white)
    draw.rect(P(792, 392), P(814, 448), stroke: st-thin, fill: white)
    for k in range(2) {
      let x = 700 + k * 12
      draw.rect(P(x, 386), P(x + 8, 392), stroke: st-thin, fill: white)
      let x2 = 792 + k * 12
      draw.rect(P(x2, 386), P(x2 + 8, 392), stroke: st-thin, fill: white)
    }
    // 拱门
    curve((745, 448), (769, 448), (745, 424), (769, 424))
    draw.line(P(745, 425), P(745, 448), stroke: st-thin)
    draw.line(P(769, 425), P(769, 448), stroke: st-thin)
  }
  label(750, 542, ("Experiencing virtual", "cultural heritage"))

  // ============ 第 10 个：虚拟旅行（显示器中的山水） ============
  {
    monitor(890, 370, 1022, 475)
    // 太阳（半圆）
    draw.circle(P(956, 410), radius: 18 * u, stroke: st, fill: white)
    // 远山与近山
    path(((898, 442), (925, 412), (946, 434), (966, 405), (990, 440), (1014, 442)), closed: false)
    // 前景水波
    for k in range(3) {
      let y = 444 + k * 5
      draw.line(P(900, y), P(1012, y), stroke: st-thin)
      for i in range(4) {
        let xx = 910 + i * 24
        curve((xx, y), (xx + 12, y), (xx + 4, y - 3), (xx + 8, y + 3), stroke: st-thin)
      }
    }
    // 飞鸟
    curve((918, 392), (928, 392), (920, 398), (924, 388), stroke: st-thin)
    curve((934, 398), (944, 398), (936, 404), (940, 394), stroke: st-thin)
  }
  label(960, 542, ("Gamified virtual travel", "experience"))

  // 底部来源说明
  draw.content(P(536, 637), anchor: "center",
    text(size: 6.2pt, fill: rgb("#333333"),
      "Adapted from: Weber, J. (2014). Gaming and Gamification in Tourism – Best Practice Report. Digital Tourism Think Tank: 1-14."))
})
