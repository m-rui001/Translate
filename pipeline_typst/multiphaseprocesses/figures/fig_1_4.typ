// 图 1.4 —— 表面活性剂–油–水体系的相行为示意图（CeTZ 重绘，无有机结构式）
// 说明：本图为胶束/界面吸附的卡通示意（黑点头基 + 波浪尾链），不含具体有机
// 化合物结构式，故无以 SMILES 描述的分子；全部图形用 CeTZ 0.5.3 绘制。
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_1_4.png（792×604 px）
//
// 画面内容：
//   * 外框为相图：纵轴温度 T，横轴表面活性剂质量分数；
//   * 左侧虚线标记约～CMC（临界胶束浓度）；
//   * 中间鱼形两相区：内含双连续微乳液示意（油/水/表面活性剂网络）及
//     3 层（油–微乳–水）、2 层（油–水）、单相（乳液）的试管示意与照片；
//   * 上方、下方各有一幅胶束/反胶束结构示意（标号 2̄）。
// 坐标沿用原图像素值（左上原点，y 向下），经 P(x,y) 换算为画布坐标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：按原图 792:604 比例，宽 20 cm
#let u = 20 / 792
#set page(width: 20cm, height: 604 * u * 1cm, margin: 0pt, background: rect(width: 100%, height: 100%, fill: white))
#set text(font: ("Noto Sans SC", "Noto Sans SC"), size: 6.52pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// 调色板（取自原图）
#let c-yellow = rgb("#F8B828") // 油相（黄色）
#let c-blue   = rgb("#08A8E0") // 水相 / 表面活性剂亲水头（蓝色）
#let c-orange = rgb("#F8A828") // 微乳液中的油相（橙黄色）
#let c-ink    = rgb("#141414") // 轮廓与文字（近黑）
#let c-gray1  = rgb("#C8CCD0") // 照片中玻璃/液体的浅灰
#let c-gray2  = rgb("#9AA0A6") // 照片中的中灰
#let c-gray3  = rgb("#5A6068") // 照片中的深灰（管壁/背景）

// 椭圆弧采样（原图像素坐标；角度 y 向上为正）
#let arc-pts(cx, cy, rx, ry, a0, a1, n: 32) = {
  range(n + 1).map(i => {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    (cx + rx * calc.cos(a), cy - ry * calc.sin(a))
  })
}
#let to-pts(pts) = pts.map(p => P(p.at(0), p.at(1)))

// 三次贝塞尔曲线采样（原图像素坐标）
#let bez(p0, p1, p2, p3, n: 48) = {
  range(n + 1).map(i => {
    let t = i / n
    let m = 1 - t
    (
      m * m * m * p0.at(0) + 3 * m * m * t * p1.at(0) + 3 * m * t * t * p2.at(0) + t * t * t * p3.at(0),
      m * m * m * p0.at(1) + 3 * m * m * t * p1.at(1) + 3 * m * t * t * p2.at(1) + t * t * t * p3.at(1),
    )
  })
}

// 波浪线采样（从 (x0,y0) 到 (x1,y1)，振幅与波数可调）
#let wavy(x0, y0, x1, y1, amp: 2.2, waves: 3, n: 24) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / len
  let ny = dx / len
  range(n + 1).map(i => {
    let t = i / n
    let off = amp * calc.sin(t * waves * 2 * calc.pi) * calc.sin(t * calc.pi)
    (x0 + dx * t + nx * off, y0 + dy * t + ny * off)
  })
}

// ---------------------------------------------------------------------
// 试管（示意）：x 左边界，ytop 上端，ybot 下端，w 宽度，ry 圆底半径
// layers 为 (y0, y1, 颜色, 是否点状纹理) 列表，自上而下
// ---------------------------------------------------------------------
#let tube(x, ytop, ybot, w, ry, layers) = {
  // 逐层填充（最底层延伸为圆底）
  for (k, layer) in layers.enumerate() {
    let (y0, y1, col, speck) = layer
    if k == layers.len() - 1 {
      let pts = ((x, y0), (x, ybot - ry)) + arc-pts(x + w / 2, ybot - ry, w / 2, ry, 180, 360) + ((x + w, y0),)
      draw.line(..to-pts(pts), close: true, fill: col, stroke: none)
    } else {
      draw.rect(P(x, y0), P(x + w, y1), fill: col, stroke: none)
    }
    // 点状纹理：按固定伪随机序列撒点，模拟分散相液滴
    if speck {
      for i in range(26) {
        let fx = calc.rem(i * 37 + 11, 100) / 100
        let fy = calc.rem(i * 53 + 7, 100) / 100
        let r = 1.2 + calc.rem(i * 7, 3) * 0.7
        draw.circle(
          P(x + 3 + fx * (w - 6), y0 + 2 + fy * (y1 - y0 - 4)),
          radius: r * u,
          fill: if col == c-yellow { c-blue } else { c-yellow },
          stroke: none,
        )
      }
    }
  }
  // 试管外轮廓（圆底）
  let outline = ((x, ytop), (x, ybot - ry)) + arc-pts(x + w / 2, ybot - ry, w / 2, ry, 180, 360) + ((x + w, ytop), (x, ytop))
  draw.line(..to-pts(outline), stroke: stroke(paint: c-ink, thickness: 2pt), fill: none)
}

// 试管照片的矢量简化：深灰背景 + 灰色玻璃管 + 液面弯月面
#let photo-tube(x, ytop, ybot, w) = {
  let h = ybot - ytop
  // 深灰底（照片背景/管架）
  draw.rect(P(x, ytop), P(x + w, ybot), fill: c-gray3, stroke: none)
  // 玻璃管外壁
  let gx = x + 6
  let gw = w - 12
  draw.rect(P(gx, ytop + 4), P(gx + gw, ybot - 4), fill: c-gray1, stroke: none)
  // 管内液体（中灰）+ 竖直高光
  draw.rect(P(gx + 3, ytop + 0.28 * h), P(gx + gw - 3, ybot - 8), fill: c-gray2, stroke: none)
  draw.rect(P(gx + 4, ytop + 0.30 * h), P(gx + 9, ybot - 14), fill: c-gray1, stroke: none)
  // 两处弯月面（液面亮线）
  draw.line(P(gx + 2, ytop + 0.28 * h), P(gx + gw - 2, ytop + 0.28 * h), stroke: stroke(paint: c-gray1, thickness: 1.2pt))
  draw.line(P(gx + 2, ytop + 0.62 * h), P(gx + gw - 2, ytop + 0.62 * h), stroke: stroke(paint: c-gray1, thickness: 1.2pt))
  // 管底圆弧
  draw.line(
    ..to-pts(arc-pts(gx + gw / 2, ybot - 18, gw / 2, 14, 180, 360)),
    stroke: stroke(paint: c-gray1, thickness: 1.4pt), fill: none,
  )
}

// 胶束示意：n 条波浪尾链 + 圆形/方形核心 + 亲水头小圆
#let micelle(cx, cy, r, core-col, head-col, n: 8, core-r: 11, tail-len: 20, square: false) = {
  for i in range(n) {
    let a = (i * 360deg / n) + 20deg
    let ca = calc.cos(a)
    let sa = calc.sin(a)
    // 尾链：自头基外侧向外延伸的黑色波浪线
    let x0 = cx + (r + tail-len + 4) * ca
    let y0 = cy - (r + tail-len + 4) * sa
    let x1 = cx + (r + 3) * ca
    let y1 = cy - (r + 3) * sa
    draw.line(..to-pts(wavy(x0, y0, x1, y1, amp: 2.6, waves: 3)), stroke: stroke(paint: c-ink, thickness: 0.9pt), fill: none)
    // 亲水头基：小圆
    draw.circle(P(cx + r * ca, cy - r * sa), radius: 3.4 * u, fill: head-col, stroke: stroke(paint: c-ink, thickness: 1pt))
  }
  // 核心
  if square {
    draw.rect(P(cx - core-r, cy - core-r), P(cx + core-r, cy + core-r), fill: core-col, stroke: none)
  } else {
    draw.circle(P(cx, cy), radius: core-r * u, fill: core-col, stroke: stroke(paint: c-ink, thickness: 1pt))
  }
}

#canvas({
  // 铺满整页的白色矩形，固定画布边界
  draw.rect(P(0, 0), P(792, 604), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 1. 相图外框与坐标标注
  // -------------------------------------------------------------------
  draw.rect(P(53, 12), P(778, 519), stroke: stroke(paint: c-ink, thickness: 1.5pt), fill: none)
  // 约～CMC 竖直虚线（自鱼形两相区左端尖点 (89,270) 向下延伸到横轴）
  draw.line(
    P(89, 270), P(89, 519),
    stroke: (paint: c-ink, thickness: 1.6pt, dash: (4pt, 4pt)),
  )
  // 纵轴标题“温度 T”（原图为水平小字）
  draw.content(P(27, 268), box(inset: 0pt, text(size: 4.24pt, fill: c-ink, [温度 T])))
  // 微乳液示意图左侧的“水”标注
  draw.content(P(114, 279), box(inset: 0pt, text(size: 4.57pt, fill: c-ink, [水])))
  // 横轴左端标注“哟~ CMC”
  draw.content(P(48, 548), box(inset: 0pt, text(size: 11.74pt, fill: c-ink, [哟\~ CMC])), anchor: "west")
  // 横轴标题“表面活性剂质量分数”
  draw.content(P(372, 582), box(inset: 0pt, text(size: 11.74pt, fill: c-ink, [表面活性剂质量分数])))

  // -------------------------------------------------------------------
  // 2. 鱼形两相区边界（两段透镜形曲线 + 尾部两条分叉曲线）
  // -------------------------------------------------------------------
  let upper = bez((92, 270), (115, 225), (195, 178), (300, 186), n: 60) + bez((300, 186), (410, 192), (505, 215), (575, 268), n: 60)
  let lower = bez((92, 270), (115, 320), (215, 372), (345, 368), n: 60) + bez((345, 368), (445, 362), (520, 320), (575, 268), n: 60)
  draw.line(..to-pts(upper), stroke: stroke(paint: c-ink, thickness: 1.6pt), fill: none)
  draw.line(..to-pts(lower), stroke: stroke(paint: c-ink, thickness: 1.6pt), fill: none)
  // 尾部上、下分叉（伸向右侧高表面活性剂浓度区）
  draw.line(
    ..to-pts(bez((572, 270), (615, 215), (650, 160), (700, 152), n: 40)),
    stroke: stroke(paint: c-ink, thickness: 1.6pt), fill: none,
  )
  draw.line(
    ..to-pts(bez((575, 268), (610, 345), (640, 410), (668, 424), n: 40)),
    stroke: stroke(paint: c-ink, thickness: 1.6pt), fill: none,
  )

  // -------------------------------------------------------------------
  // 3. 双连续微乳液示意（左侧鱼身内）
  // -------------------------------------------------------------------
  // 橙色油相基底（不规则椭圆）
  draw.line(
    ..to-pts(arc-pts(196, 277, 52, 40, 0, 360, n: 36)),
    close: true, fill: c-orange, stroke: none,
  )
  // 蓝色表面活性剂双连续网络：数条粗波浪带交错穿过油相
  let band(a, b, c, d, amp, waves) = {
    draw.line(
      ..to-pts(wavy(a, b, c, d, amp: amp, waves: waves, n: 40)),
      stroke: stroke(paint: c-blue, thickness: 6pt, cap: "round"), fill: none,
    )
  }
  band(150, 268, 236, 250, 7, 2.5)
  band(156, 300, 246, 292, 6, 2.5)
  band(172, 240, 206, 320, 6, 2.5)
  band(212, 236, 236, 314, 5, 2.5)
  band(186, 248, 252, 276, 5, 2.5)
  // 网络末端的小白圈（亲水头）与边缘短尾
  for (px, py) in ((150, 268), (156, 300), (236, 250), (246, 292)) {
    draw.circle(P(px, py), radius: 4.5 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.2pt))
  }
  // 油相标签“oil”
  draw.content(P(200, 282), box(inset: 0pt, text(fill: c-ink, size: 7.83pt, weight: "regular", [油])))
  // 右下角的一小簇表面活性剂尾巴（示意微乳液与连续相之间的界面）
  for k in range(7) {
    let ox = 224 + k * 4
    let oy = 316 + calc.rem(k, 2) * 3
    draw.line(..to-pts(wavy(ox, oy, ox + 3, oy + 10, amp: 1.2, waves: 2, n: 10)), stroke: stroke(paint: c-ink, thickness: 0.7pt), fill: none)
  }

  // -------------------------------------------------------------------
  // 4. 胶束示意（上方反胶束 / 下方正胶束）
  // -------------------------------------------------------------------
  // 上方：蓝色水核，白色亲水头 + 黑色尾链朝外
  micelle(369, 94, 19, c-blue, white, n: 8, core-r: 13, tail-len: 18)
  // 下方：橙色油核（圆形），蓝色亲水头 + 黑色尾链朝外
  micelle(381, 459, 19, c-orange, c-blue, n: 8, core-r: 14, tail-len: 18)

  // -------------------------------------------------------------------
  // 5. 四支试管示意 + 对应照片
  // -------------------------------------------------------------------
  // 5.1 上方试管 2̄：黄色（含蓝色液滴）在上，蓝色水相在下
  tube(417, 40, 203, 55, 15, (
    (40, 180, c-yellow, true),
    (180, 203, c-blue, false),
  ))
  photo-tube(483, 36, 219, 53)

  // 5.2 中左试管 3：油相–微乳液–水相三层
  // 微乳液带原图为“黄底 + 密排蓝色液滴点阵”（平均呈橄榄绿），故底色调回黄色
  tube(262, 192, 357, 52, 16, (
    (192, 266, c-yellow, false),
    (266, 302, c-yellow, true),
    (302, 357, c-blue, false),
  ))
  photo-tube(323, 195, 352, 46)

  // 5.3 中右试管 1：单相乳液（蓝黄点状）
  tube(637, 190, 352, 55, 16, (
    (190, 352, c-blue, true),
  ))
  photo-tube(699, 175, 361, 57)

  // 5.4 下方试管 2：上层黄色、下层蓝色（含黄色液滴）
  tube(445, 336, 505, 55, 17, (
    (336, 434, c-yellow, false),
    (434, 505, c-blue, true),
  ))
  photo-tube(510, 327, 508, 57)

  // -------------------------------------------------------------------
  // 6. 编号标注（3、1、上 2̄、下 2̲）
  // -------------------------------------------------------------------
  draw.content(P(247, 230), box(inset: 0pt, text(size: 11.09pt, fill: c-ink, weight: "regular", [3])))
  draw.content(P(623, 263), box(inset: 0pt, text(size: 10.44pt, fill: c-ink, weight: "regular", [1])))
  // 上方的“2̄”：数字 2 + 上划线
  draw.content(P(399, 159), box(inset: 0pt, text(size: 10.44pt, fill: c-ink, [2])))
  draw.line(P(393, 146), P(405, 146), stroke: stroke(paint: c-ink, thickness: 1.5pt))
  // 下方的“2̲”：数字 2 + 下划线（原图如此）
  draw.content(P(426, 400), box(inset: 0pt, text(size: 10.44pt, fill: c-ink, [2])))
  draw.line(P(420, 412), P(432, 412), stroke: stroke(paint: c-ink, thickness: 1.5pt))
})
