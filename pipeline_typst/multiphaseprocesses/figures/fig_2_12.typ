// =====================================================================
// 图 2.12 —— 分离系统设置（上排容器）与搅拌系统设置（下排试管）的演化示意
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_2_12.png（946×745 px）
//
// 布局：四列（2/3 系统渐变过渡 → 初始 3-系统 → 结尾 3-系统 → 3/2 系统渐变过渡），
// 上排为分离系统设置（油相 / ME 微乳相 / aq 水相），下排为对应的搅拌系统设置（试管）。
// 坐标一律沿用原图像素（左上原点、y 向下），由 P(x,y) 换算到厘米画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 946
#let H = 745
#let u = 19 / W // 19 cm 宽
#set page(width: 19cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-oil  = rgb("#FDBE2E") // 油相（黄色）
#let c-me   = rgb("#C6C6C6") // ME 微乳相（灰色）
#let c-aq   = rgb("#1BB3E6") // aq 水相（蓝色）
#let c-ink  = rgb("#1A1A1A") // 轮廓与文字
#let c-dot  = rgb("#9A9A9A") // 表面活性剂小点灰
#let c-dot2 = rgb("#B5B5B5") // 小点填充

// 线宽
#let s-thin = 0.7pt
#let s-mid  = 1.0pt
#let s-thick = 1.3pt

// 列几何常量（原图像素）
#let col-x = ((224, 346), (400, 522), (575, 697), (755, 878))
#let rect-y0 = 135
#let rect-y1 = 485

// 下排试管几何常量
#let tube-x = (285, 458, 635, 816) // 四支试管的中心 x
#let tube-hw = 35                   // 管半宽
#let tube-y0 = 510                  // 管口
#let tube-ys = 686                  // 直壁下端（以下为半圆弧底）
#let tube-yb = 721                  // 管底顶点

// ---------------------------------------------------------------------
// 基础图形 helper
// ---------------------------------------------------------------------

// 实心圆液滴（可选外加表面活性剂小点环）
#let drop(x, y, r, fill, dots: false, n: 7, dcol: c-dot) = {
  // 先画周围小点（白色描边的小灰点，像表面活性剂分子）
  if dots {
    for i in range(n) {
      let th = (360deg / n) * i + 15deg
      let dx = x + (r + 5.5) * calc.cos(th)
      let dy = y + (r + 5.5) * calc.sin(th)
      draw.circle(P(dx, dy), radius: 3.2 * u, fill: rgb("#B8B8B8"), stroke: stroke(paint: c-ink, thickness: 0.5pt))
    }
  }
  draw.circle(P(x, y), radius: r * u, fill: fill, stroke: stroke(paint: c-ink, thickness: 0.8pt))
}

// 带壳液滴：外圈白色/浅灰圆 + 内部彩色核（原图中带包覆层的油/水液滴）
#let core-drop(x, y, r, core, cr) = {
  draw.circle(P(x, y), radius: r * u, fill: c-me, stroke: stroke(paint: c-ink, thickness: 0.8pt))
  draw.circle(P(x, y), radius: cr * u, fill: core, stroke: stroke(paint: c-ink, thickness: 0.7pt))
}

// 表面活性剂胶束：黄色油核 + 放射状尾巴小点（用于下排试管中的油滴）
#let micelle(x, y, r, core, n: 10) = {
  for i in range(n) {
    let th = (360deg / n) * i
    let x1 = x + (r + 1) * calc.cos(th)
    let y1 = y + (r + 1) * calc.sin(th)
    let x2 = x + (r + 4) * calc.cos(th)
    let y2 = y + (r + 4) * calc.sin(th)
    draw.line(P(x1, y1), P(x2, y2), stroke: stroke(paint: c-ink, thickness: 0.6pt))
    draw.circle(P(x2, y2), radius: 1.3 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 0.4pt))
  }
  draw.circle(P(x, y), radius: r * u, fill: core, stroke: stroke(paint: c-ink, thickness: 0.8pt))
}

// 竖直箭头：从 y0 指向 y1（y1 < y0 为向上，反之为向下）
#let varrow(x, y0, y1, len: 9, spread: 5) = {
  let dir = if y1 < y0 { -1 } else { 1 }
  draw.line(P(x, y0), P(x, y1), stroke: stroke(paint: c-ink, thickness: 1.0pt))
  draw.line(P(x, y1), P(x - spread, y1 - dir * len), stroke: stroke(paint: c-ink, thickness: 1.0pt))
  draw.line(P(x, y1), P(x + spread, y1 - dir * len), stroke: stroke(paint: c-ink, thickness: 1.0pt))
}

// 界面半圆穹顶：`up` 为真时圆顶朝上（位于界面之上），否则朝下（悬垂于界面之下）
#let dome(x, y, r, fill, up: true) = {
  let (a0, a1) = if up { (0deg, 180deg) } else { (180deg, 360deg) }
  draw.arc(P(x - r, y), start: a0, stop: a1, radius: (r * u, r * u), fill: fill, stroke: none)
  // 只描圆弧，不描底边（底边即界面）
  draw.arc(P(x - r, y), start: a0, stop: a1, radius: (r * u, r * u), stroke: stroke(paint: c-ink, thickness: 0.8pt))
}

// 上排容器：给定各相边界 y 与颜色层，绘制矩形填充 + 黑色轮廓
//   layers: ((颜色, y起, y止), ...) 自上而下
#let container(i, layers) = {
  let (x0, x1) = col-x.at(i)
  for (col, y0, y1) in layers {
    draw.rect(P(x0, y0), P(x1, y1), fill: col, stroke: none)
  }
  draw.rect(P(x0, rect-y0), P(x1, rect-y1), fill: none, stroke: stroke(paint: c-ink, thickness: s-mid))
}

// 界面“齿状”边缘：把上层/下层交错成小方齿。
//   y：界面基准 y；dir = -1 表示齿从下方相向上凸入上方相（齿顶 y-h），
//   dir = +1 表示齿从上方相向下凸（齿底 y+h）。
#let comb(x0, x1, y, col, dir: -1, tooth-w: 7, tooth-h: 6, gap: 7) = {
  let x = x0 + 4
  while x + tooth-w <= x1 - 2 {
    draw.rect(
      P(x, if dir < 0 { y - tooth-h } else { y }),
      P(x + tooth-w, if dir < 0 { y } else { y + tooth-h }),
      fill: col, stroke: none,
    )
    x += tooth-w + gap
  }
}

// 下排试管（圆底）：内部填充色 + 黑色轮廓 + 底部搅拌子符号
//   col：试管内颜色；stir-y：搅拌子中心 y
#let tube(cx, col, stir-y: 703) = {
  // 内部填充：直壁矩形 + 底部半圆
  draw.rect(P(cx - tube-hw, tube-y0), P(cx + tube-hw, tube-ys), fill: col, stroke: none)
  draw.arc(
    P(cx - tube-hw, tube-ys),
    start: 180deg,
    stop: 360deg,
    radius: (tube-hw * u, (tube-yb - tube-ys) * u),
    fill: col,
    stroke: none,
  )
  // 轮廓
  draw.line(P(cx - tube-hw, tube-y0), P(cx + tube-hw, tube-y0), stroke: stroke(paint: c-ink, thickness: s-mid))
  draw.line(P(cx - tube-hw, tube-y0), P(cx - tube-hw, tube-ys), stroke: stroke(paint: c-ink, thickness: s-mid))
  draw.line(P(cx + tube-hw, tube-y0), P(cx + tube-hw, tube-ys), stroke: stroke(paint: c-ink, thickness: s-mid))
  draw.arc(
    P(cx - tube-hw, tube-ys),
    start: 180deg,
    stop: 360deg,
    radius: (tube-hw * u, (tube-yb - tube-ys) * u),
    stroke: stroke(paint: c-ink, thickness: s-mid),
  )
  // 底部搅拌子：左右两个三角对顶的“蝴蝶结”形
  let sx = cx
  let sy = stir-y
  draw.line(
    P(sx - 17, sy - 7), P(sx - 17, sy + 7), P(sx, sy), close: true,
    fill: white, stroke: stroke(paint: c-ink, thickness: 0.9pt),
  )
  draw.line(
    P(sx + 17, sy - 7), P(sx + 17, sy + 7), P(sx, sy), close: true,
    fill: white, stroke: stroke(paint: c-ink, thickness: 0.9pt),
  )
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板，固定画布范围 (0,0)~(946,745)
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // --- 顶部温度/演化方向箭头：从左到右，“T”标注 ---
  draw.line(P(412, 36), P(616, 36), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(630, 36), P(612, 29), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(630, 36), P(612, 43), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.content(P(523, 20), text(size: 11pt)[T], anchor: "center")

  // --- 表头分隔线与左侧竖线 ---
  draw.line(P(14, 124), P(934, 124), stroke: stroke(paint: c-ink, thickness: s-mid))
  draw.line(P(200, 72), P(200, 736), stroke: stroke(paint: c-ink, thickness: s-thin))
  // 三条竖直虚线（列间分隔）
  let dash(x) = {
    let y = 74
    while y < 732 {
      draw.line(P(x, y), P(x, calc.min(y + 12, 732)), stroke: stroke(paint: c-ink, thickness: s-thin))
      y += 21
    }
  }
  dash(362)
  dash(545)
  dash(735)

  // --- 列标题 ---
  let htxt(x, y, body) = draw.content(P(x, y), text(size: 9.5pt)[#body], anchor: "center")
  htxt(270, 88, [2/3系统])
  htxt(270, 109, [渐变过渡])
  htxt(450, 88, [初始])
  htxt(450, 110, [3 - 系统])
  htxt(622, 88, [结尾])
  htxt(622, 110, [3-系统])
  htxt(813, 88, [3/2系统])
  htxt(813, 109, [渐变过渡])

  // --- 左侧行标题 ---
  draw.content(P(44, 296), text(size: 11.5pt)[分离], anchor: "center")
  draw.content(P(85, 334), text(size: 11.5pt)[系统设置], anchor: "center")
  draw.content(P(44, 563), text(size: 11.5pt)[搅拌], anchor: "center")
  draw.content(P(85, 601), text(size: 11.5pt)[系统设置], anchor: "center")

  // ================= 上排：分离系统设置 =================
  // 各列“油相 / ME / aq”相区标注（位于各列左上角）
  let ph(x, y, body) = draw.content(P(x, y), text(size: 9pt)[#body], anchor: "west")

  // ---------- 第 1 列：2/3 系统渐变过渡 ----------
  {
    let (x0, x1) = col-x.at(0)
    // 三层：油相 135–259，ME 259–342，aq 342–485（aq 顶部有向上小方齿）
    container(0, ((c-oil, 135, 259), (c-me, 259, 342), (c-aq, 342, 485)))
    comb(x0, x1, 342, c-aq, dir: -1)
    ph(x0 + 7, 155, [油相])
    ph(x0 + 7, 291, [ME])
    ph(x0 + 7, 375, [aq])
    // ME 层上部：灰色小油滴（带小白点）与油/ME 界面附近的黄色小油滴
    drop(264, 253, 4.5, rgb("#C6C6C6"))
    drop(278, 256, 4.5, rgb("#C6C6C6"))
    drop(291, 252, 4.5, rgb("#C6C6C6"))
    drop(317, 253, 4.5, rgb("#C6C6C6"))
    drop(330, 256, 4.5, rgb("#C6C6C6"))
    drop(342, 268, 9, c-oil)
    // ME 层中部：黄色油滴上升（向上箭头）
    varrow(284, 306, 274)
    drop(286, 321, 10, c-oil, dots: true, n: 6)
    // aq 层：带表面活性剂冠的黄色油滴上升
    varrow(250, 425, 389)
    drop(258, 440, 11, c-oil, dots: true, n: 6)
  }

  // ---------- 第 2 列：初始 3-系统 ----------
  {
    let (x0, x1) = col-x.at(1)
    // 三层：油相 135–245，ME 245–350，aq 350–485
    container(1, ((c-oil, 135, 245), (c-me, 245, 350), (c-aq, 350, 485)))
    ph(x0 + 7, 155, [油相])
    ph(x0 + 7, 266, [ME])
    ph(x0 + 7, 375, [aq])
    // 油/ME 界面处的黄色小油滴
    // 油/ME 界面：黄色小油滴附在界面下侧（向下悬垂的半圆）
    dome(497, 245, 8, c-oil, up: false)
    // ME 层：黄色油滴 + 向上箭头（油滴向上迁移）
    varrow(460, 318, 280)
    drop(470, 344, 8, c-oil)
    // ME/aq 界面：灰色 ME 滴向下悬垂入水相（半圆）
    dome(468, 350, 14, c-me, up: false)
    // aq 层：带灰壳的黄色油滴 + 向上箭头
    varrow(462, 418, 388)
    core-drop(470, 436, 14, c-oil, 9)
  }

  // ---------- 第 3 列：结尾 3-系统 ----------
  {
    let (x0, x1) = col-x.at(2)
    container(2, ((c-oil, 135, 245), (c-me, 245, 350), (c-aq, 350, 485)))
    ph(x0 + 7, 155, [油相])
    ph(x0 + 7, 266, [ME])
    ph(x0 + 7, 375, [aq])
    // 油相中：带壳蓝水核的油滴（水包油滴下沉）+ 向下箭头
    core-drop(598, 182, 13, c-aq, 8)
    varrow(598, 200, 232)
    // 油/ME 界面：灰色 ME 大滴向上鼓入油相（半圆穹顶）
    dome(640, 245, 15, c-me, up: true)
    // ME 层：蓝色小水滴 + 向下箭头（水滴下沉）
    drop(637, 262, 9, c-aq)
    varrow(636, 285, 320)
    // ME/aq 界面处：蓝色水滴向上鼓入 ME（半圆穹顶）
    dome(645, 350, 9, c-aq, up: true)
  }

  // ---------- 第 4 列：3/2 系统渐变过渡 ----------
  {
    let (x0, x1) = col-x.at(3)
    // 油相 135–247，ME 247–342（顶部有向上灰色小方齿），aq 342–485
    container(3, ((c-oil, 135, 247), (c-me, 247, 342), (c-aq, 342, 485)))
    comb(x0, x1, 247, c-me, dir: -1)
    ph(x0 + 7, 155, [油相])
    ph(x0 + 7, 291, [ME])
    ph(x0 + 7, 375, [aq])
    // 油相：蓝水核带黄壳油滴下沉 + 向下箭头
    drop(790, 184, 11, c-aq, dots: true, n: 6)
    varrow(786, 205, 237)
    // ME 层：蓝水核油滴（表面活性剂稳定）+ 向下箭头
    drop(820, 282, 10, c-aq, dots: true, n: 6)
    varrow(820, 300, 334)
    // ME 层底部：成簇的小油滴（灰色小圆）与附着界面的蓝色水滴
    drop(795, 336, 4.5, c-oil)
    drop(809, 333, 4.5, c-oil)
    drop(822, 337, 4.5, c-oil)
    drop(852, 337, 4.5, c-oil)
    drop(864, 334, 4.5, c-oil)
    dome(862, 342, 9, c-aq, up: true)
  }

  // ================= 下排：搅拌系统设置 =================

  // ---------- 第 1 列试管（蓝色 aq 连续相，内含 ME/oil 滴与胶束） ----------
  {
    let cx = tube-x.at(0)
    tube(cx, c-aq)
    // 上部：黄色油核胶束
    micelle(272, 542, 8, c-oil)
    // ME 灰滴
    drop(286, 574, 14, rgb("#DCDCDC"))
    draw.content(P(286, 574), text(size: 8.5pt)[ME], anchor: "center")
    // 黄色 oil 滴
    drop(265, 600, 12, c-oil)
    draw.content(P(265, 600), text(size: 7.5pt)[oil], anchor: "center")
    // 胶束
    micelle(300, 612, 9, c-oil)
    micelle(271, 644, 9, c-oil)
    draw.content(P(285, 679), text(size: 8.5pt)[aq], anchor: "center")
  }

  // ---------- 第 2 列试管（蓝色 aq 连续相，ME 大滴包油滴） ----------
  {
    let cx = tube-x.at(1)
    tube(cx, c-aq)
    // ME 灰滴（大）内部包一个 yellow oil 小滴
    draw.circle(P(470, 548), radius: 23 * u, fill: rgb("#DCDCDC"), stroke: stroke(paint: c-ink, thickness: 0.8pt))
    draw.circle(P(462, 542), radius: 10 * u, fill: c-oil, stroke: stroke(paint: c-ink, thickness: 0.7pt))
    draw.content(P(462, 542), text(size: 7.5pt)[oil], anchor: "center")
    draw.content(P(474, 563), text(size: 8.5pt)[ME], anchor: "center")
    draw.content(P(462, 677), text(size: 8.5pt)[aq], anchor: "center")
  }

  // ---------- 第 3 列试管（黄色 oil 连续相，ME 大滴包水滴） ----------
  {
    let cx = tube-x.at(2)
    tube(cx, c-oil)
    draw.circle(P(632, 550), radius: 22 * u, fill: rgb("#DCDCDC"), stroke: stroke(paint: c-ink, thickness: 0.8pt))
    draw.circle(P(632, 545), radius: 10 * u, fill: c-aq, stroke: stroke(paint: c-ink, thickness: 0.7pt))
    draw.content(P(632, 545), text(size: 7.5pt)[aq], anchor: "center")
    draw.content(P(633, 565), text(size: 8.5pt)[ME], anchor: "center")
    draw.content(P(632, 677), text(size: 8.5pt)[油相], anchor: "center")
  }

  // ---------- 第 4 列试管（黄色 oil 连续相，含 ME 滴、蓝 aq 滴与胶束） ----------
  {
    let cx = tube-x.at(3)
    tube(cx, c-oil)
    // 三个蓝色水滴胶束（蓝核 + 放射尾巴）
    micelle(827, 536, 9, c-aq)
    micelle(791, 572, 9, c-aq)
    micelle(816, 678, 9, c-aq)
    // 灰色 ME 滴
    drop(810, 611, 14, rgb("#DCDCDC"))
    draw.content(P(810, 611), text(size: 8.5pt)[ME], anchor: "center")
    // 蓝色 aq 滴
    drop(837, 641, 11, c-aq)
    draw.content(P(837, 641), text(size: 7.5pt)[aq], anchor: "center")
    draw.content(P(816, 691), text(size: 8pt)[油相], anchor: "center")
  }
})
