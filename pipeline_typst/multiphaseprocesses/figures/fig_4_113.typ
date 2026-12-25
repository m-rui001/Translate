// =====================================================================
// 图 4.113 —— 三相 Pickering 乳液催化性能与示意图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_113.png（1019×332 px）
//
// 三个并排面板：
//   左：时空收率柱状图（HNT(UT) / HNT-NH₃(UT) / HNT(US)，标注 n:iso 比）
//   中：转化率–反应时间折线（绿色虚线 + 空心三角，0→5 h）
//   右：油相/乳液的显微示意（蓝色连续相、黄色油滴、灰色表面活性剂胶囊）
//
// 坐标沿用原图像素（左上为原点，y 向下），由 P(x, y) 换算到画布坐标（cm）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例：1019 : 332，宽 20 cm
#let u = 20 / 1019
#set page(width: 20cm, height: 332 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
// 原图像素长度 → Typst 长度
#let L(px) = px * u * 1cm
// 原图像素尺寸 → 画布坐标差（数字，单位 cm）
#let S(w, h) = (w * u, h * u)

// 调色板（逐项取自原图）
#let c-ink = rgb("#221F20")     // 文字/轴线
#let c-blue = rgb("#0EAEE5")    // 油相连续相蓝
#let c-yellow = rgb("#FDBD29")  // 油滴黄
#let c-gray = rgb("#939597")    // 柱状图灰
#let c-cap = rgb("#BBBDC0")     // 表面活性剂胶囊灰
#let c-cap2 = rgb("#D6D7D9")    // 胶囊端面浅灰
#let c-green = rgb("#89C763")   // 转化率曲线绿

// 基本线型
#let sw-box = stroke(paint: c-ink, thickness: L(2))
#let sw-tick = stroke(paint: c-ink, thickness: L(1.8))

// 居中文字（像素坐标与字号）
#let txt(x, y, px, body, weight: "regular", fill: c-ink) = {
  draw.content(P(x, y), anchor: "center",
    text(size: L(px), fill: fill, weight: weight, body))
}

// 轴刻度短线（轴内/轴外通用）
#let tick(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y1), stroke: sw-tick)

// 局部坐标绕 (cx,cy) 旋转到屏幕坐标（ang 为屏幕逆时针角，y 向下）
#let rotpt(cx, cy, dx, dy, ang) = {
  let a = ang
  (cx + dx * calc.cos(a) + dy * calc.sin(a),
   cy - dx * calc.sin(a) + dy * calc.cos(a))
}

// 圆角胶囊（表面活性剂聚集体）：cx,cy 中心；w,h 长宽；ang 旋转角；
// 由左右两个半圆 + 两条直边构成体育场形多边形
#let roundrect-pts(cx, cy, w, h, ang, n: 8) = {
  let hw = w / 2
  let hh = h / 2
  let r = calc.min(hh, hw)
  let pts = ()
  // 左端半圆
  for k in range(0, n + 1) {
    let a = 90 + 180 * k / n
    let dx = -(hw - r) + r * calc.cos(a * 1deg)
    let dy = r * calc.sin(a * 1deg)
    pts.push(rotpt(cx, cy, dx, dy, ang))
  }
  // 右端半圆
  for k in range(0, n + 1) {
    let a = -90 + 180 * k / n
    let dx = (hw - r) + r * calc.cos(a * 1deg)
    let dy = r * calc.sin(a * 1deg)
    pts.push(rotpt(cx, cy, dx, dy, ang))
  }
  pts
}

#let capsule(cx, cy, w, h, ang) = {
  // 胶囊主体（灰色体育场形）
  let body = roundrect-pts(cx, cy, w, h, ang)
  draw.line(..body.map(p => P(p.at(0), p.at(1))), closed: true, fill: c-cap, stroke: none)
  // 端面浅色椭圆（位于胶囊长轴一端）
  let pts = ()
  for k in range(0, 14) {
    let a = 360 * k / 14
    let dx = (w / 2 - 1.2) + h * 0.24 * calc.cos(a * 1deg)
    let dy = h * 0.36 * calc.sin(a * 1deg)
    let q = rotpt(cx, cy, dx, dy, ang)
    pts.push(P(q.at(0), q.at(1)))
  }
  draw.line(..pts, closed: true, fill: c-cap2, stroke: none)
}

// 小液滴上的 "nm"/"μm" 标注 + 双向箭头（黑）
#let size-label(x, y, r, label) = {
  txt(x, y - r * 0.28, 17, label, weight: "bold")
  draw.line(P(x - r * 0.62, y + r * 0.34), P(x + r * 0.62, y + r * 0.34), stroke: stroke(paint: c-ink, thickness: L(2)))
  draw.line(P(x - r * 0.62, y + r * 0.34), P(x - r * 0.36, y + r * 0.34 - 4), stroke: stroke(paint: c-ink, thickness: L(2)))
  draw.line(P(x - r * 0.62, y + r * 0.34), P(x - r * 0.36, y + r * 0.34 + 4), stroke: stroke(paint: c-ink, thickness: L(2)))
  draw.line(P(x + r * 0.62, y + r * 0.34), P(x + r * 0.36, y + r * 0.34 - 4), stroke: stroke(paint: c-ink, thickness: L(2)))
  draw.line(P(x + r * 0.62, y + r * 0.34), P(x + r * 0.36, y + r * 0.34 + 4), stroke: stroke(paint: c-ink, thickness: L(2)))
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：铺满整张原图范围，固定画布边界
  draw.rect(P(0, 0), P(1019, 332), fill: white, stroke: none)

  // ===================================================================
  // 面板 1：时空收率柱状图（x 53..331，y 14..239）
  // ===================================================================
  draw.rect(P(53, 14), P(331, 239), fill: none, stroke: sw-box)
  // y 轴刻度：0..4，步长 1 对应 49.5 px，0 位于 y=239
  for v in range(0, 5) {
    let y = 239 - 49.5 * v
    tick(45, y, 53, y)
    draw.content(P(42, y), anchor: "east", text(size: L(18), fill: c-ink, str(v)))
  }
  // 三根柱：灰填充 + 细黑边
  let bars = (
    (83, 117, 207),  // HNT(UT)
    (176, 209, 169), // HNT-NH3(UT)
    (268, 302, 42),  // HNT(US)
  )
  for (x0, x1, yt) in bars {
    draw.rect(P(x0, yt), P(x1, 239), fill: c-gray, stroke: stroke(paint: c-ink, thickness: L(1.4)))
  }
  // 柱上 n:iso 比例标注
  txt(131, 190, 18, [n:iso = 99:1])
  txt(209, 154, 18, [n:iso = 99:1])
  txt(290, 31, 18, [n:iso = 70:30])
  // x 轴两行标签
  txt(100, 255, 17, [HNT])
  txt(100, 271, 17, [(UT)])
  txt(192.5, 255, 17, [HNT-NH#sub[3]])
  txt(192.5, 271, 17, [(UT)])
  txt(285, 255, 17, [HNT])
  txt(285, 271, 17, [(US)])
  // 旋转的 y 轴标题
  draw.content(P(16, 126), anchor: "center",
    rotate(-90deg, reflow: true, box(width: 5.3cm, height: 0.55cm, align(center, text(size: L(16.5), fill: c-ink)[Space Time Yield [kg·m#super[−3]·h#super[−1]]]))))

  // ===================================================================
  // 面板 2：转化率随反应时间变化（x 400..676，y 12..235）
  // ===================================================================
  draw.rect(P(400, 12), P(676, 235), fill: none, stroke: sw-box)
  // x 轴刻度与数字：0..5 h，每 1 h 约 54 px
  for k in range(0, 6) {
    let x = 401 + 54 * k
    tick(x, 227, x, 235)
    draw.content(P(x, 256), anchor: "center", text(size: L(18), fill: c-ink, str(k)))
  }
  // y 轴刻度与数字：0..20 wt%，每 2.5 wt% 一格（26.5 px），0 位于 y=225
  for k in range(0, 9) {
    let y = 225 - 26.5 * k
    tick(400, y, 408, y)
    if calc.rem(k, 2) == 0 {
      draw.content(P(387, y), anchor: "east", text(size: L(18), fill: c-ink, str(k * 5 / 2)))
    }
  }
  // 旋转的 y 轴标题与底部 x 轴标题
  draw.content(P(359, 123), anchor: "center",
    rotate(-90deg, reflow: true, box(width: 3.6cm, height: 0.55cm, align(center, text(size: L(14.5), fill: c-ink)[Conversion [重量%]]))))
  txt(538, 281, 19, [reaction time [h]])
  // 顶部断轴符号：两侧斜线与两支向上小箭头
  draw.line(P(400, 12), P(412, 0), stroke: sw-tick)
  draw.line(P(664, 12), P(676, 0), stroke: sw-tick)
  for ax in (443, 505) {
    draw.line(P(ax, 12), P(ax, 2), stroke: sw-tick)
    draw.line(P(ax, 0), P(ax - 5, 7), stroke: sw-tick)
    draw.line(P(ax, 0), P(ax + 5, 7), stroke: sw-tick)
  }
  // 转化率数据点与绿色虚线
  let pts = ((401, 198), (455, 190), (509, 115), (563, 94), (617, 93), (671, 92))
  // 虚线：逐段绘制（保留数据点处三角形）
  let sw-green = stroke(paint: c-green, thickness: L(2.6))
  for i in range(0, pts.len() - 1) {
    let (x0, y0) = pts.at(i)
    let (x1, y1) = pts.at(i + 1)
    let n = 8
    for j in range(0, n) {
      if calc.rem(j, 2) == 0 {
        let t0 = j / n
        let t1 = (j + 1) / n
        draw.line(P(x0 + (x1 - x0) * t0, y0 + (y1 - y0) * t0),
                  P(x0 + (x1 - x0) * t1, y0 + (y1 - y0) * t1), stroke: sw-green)
      }
    }
  }
  // 空心三角标记
  for (x, y) in pts {
    draw.line(P(x, y - 7), P(x - 6.5, y + 4), P(x + 6.5, y + 4), P(x, y - 7),
      stroke: stroke(paint: c-green, thickness: L(2.4)), fill: white)
  }

  // ===================================================================
  // 面板 3：油相与 Pickering 乳液示意（蓝底 x 720..1005，y 0..281）
  // ===================================================================
  draw.rect(P(720, 0), P(1005, 281), fill: c-blue, stroke: none)

  // --- 左侧油相：小油滴（含 nm 标注）、游离表面活性剂胶囊、“Oil”标签 ---
  let small-drops = ((745, 56), (808, 81), (758, 130), (805, 169), (759, 219), (808, 255))
  for (x, y) in small-drops {
    draw.circle(P(x, y), radius: L(13.5), fill: c-yellow, stroke: none)
  }
  txt(745, 57, 18, [油相], weight: "bold")
  size-label(808, 81, 13.5, [nm])
  // 游离胶囊（位于油相中；按原图位置与倾角）
  capsule(824, 62, 24, 13, -42deg)
  capsule(771.5, 100, 24, 13, -80deg)
  capsule(805, 135, 24, 13, -72deg)
  capsule(761, 177, 24, 13, -85deg)
  capsule(811, 217, 24, 13, -40deg)
  capsule(756, 264, 24, 13, -20deg)

  // --- 竖直虚线：油相 | 乳液区 分界（x=848） ---
  {
    let y = 2
    while y < 280 {
      draw.line(P(848, y), P(848, calc.min(y + 12, 280)), stroke: stroke(paint: c-ink, thickness: L(3)))
      y += 25
    }
  }
  // 顶部区域标签
  txt(932, 12, 20, [乳液（PEs）])

  // --- 右侧乳液区：三个大油滴（直径约 85 px，原图比例）与吸附其表面的胶囊 ---
  let big-drops = ((908, 80, 42), (958, 160, 43), (892, 235, 43))
  for (x, y, r) in big-drops {
    draw.circle(P(x, y), radius: L(r), fill: c-yellow, stroke: none)
  }
  // 顶部大油滴内的 "μm" 与水平双向箭头（原图箭头位于滴心附近、文字在其上方）
  txt(908, 67, 17, [μm], weight: "bold")
  draw.line(P(876, 82), P(940, 82), stroke: stroke(paint: c-ink, thickness: L(2)))
  draw.line(P(876, 82), P(884, 78), stroke: stroke(paint: c-ink, thickness: L(2)))
  draw.line(P(876, 82), P(884, 86), stroke: stroke(paint: c-ink, thickness: L(2)))
  draw.line(P(940, 82), P(932, 78), stroke: stroke(paint: c-ink, thickness: L(2)))
  draw.line(P(940, 82), P(932, 86), stroke: stroke(paint: c-ink, thickness: L(2)))

  // 顶部液滴周围的胶囊：沿界面切向排列（角度为屏幕角度，逆时针为正）
  capsule(910, 33, 24, 13, 0deg)       // 正上方，水平
  capsule(876, 54, 24, 13, 55deg)      // 左上，斜向
  capsule(945, 56, 24, 13, -55deg)     // 右上，斜向
  capsule(866, 84, 24, 13, 80deg)      // 左中，近竖直
  capsule(953, 86, 24, 13, -80deg)     // 右中，近竖直
  capsule(909, 124, 24, 13, 0deg)      // 正下方，水平

  // 右侧中部液滴周围的胶囊
  capsule(957, 116, 24, 13, 5deg)      // 正上方
  capsule(919, 137, 24, 13, 70deg)     // 左上
  capsule(997, 139, 24, 13, -70deg)    // 右上
  capsule(917, 180, 24, 13, 82deg)     // 左下
  capsule(999, 181, 24, 13, -82deg)    // 右下
  capsule(957, 204, 24, 13, 0deg)      // 正下方

  // 底部液滴周围的胶囊
  capsule(893, 189, 24, 13, 0deg)      // 正上方
  capsule(857, 214, 24, 13, 78deg)     // 左上
  capsule(935, 212, 24, 13, -78deg)    // 右上
  capsule(858, 256, 24, 13, 105deg)    // 左下
  capsule(929, 258, 24, 13, -105deg)   // 右下
  capsule(892, 278, 24, 13, 0deg)      // 正下方

  // --- 底部：反应时间向右箭头 ---
  draw.line(P(720, 297), P(998, 297), stroke: stroke(paint: c-ink, thickness: L(2.6)))
  draw.line(P(1005, 297), P(986, 288), stroke: stroke(paint: c-ink, thickness: L(2.6)))
  draw.line(P(1005, 297), P(986, 306), stroke: stroke(paint: c-ink, thickness: L(2.6)))
  txt(880, 310, 20, [反应时间])
})
