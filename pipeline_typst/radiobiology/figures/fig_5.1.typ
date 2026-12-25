// =====================================================================
// 图 5.1 —— 放射治疗的疗效与正常组织毒性之间的平衡
// 原图：pipeline_typst/radiobiology/figures/fig_5.1.png（933×617 px）
// 上方天平：左盘为肿瘤控制（Tumor control），右盘为正常组织毒性
// （Normal tissue toxicity：肺、肠、皮肤等）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 933
#set page(width: W * 1cm, height: 617 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh")
#let P(x, y) = (x * 933 / 1248 * u, -y * 617 / 464 * u)

#let c-purp = rgb(140, 75, 150)
#let c-dpurp = rgb(120, 55, 130)
#let c-pink = rgb(235, 180, 175)
#let c-red = rgb(195, 60, 55)

#context canvas({
  draw.rect(P(0, 0), P(1248, 464), fill: white, stroke: none)

  // ================= 标题 =================
  draw.content(P(500, 35), text(size: 17pt)[放射治疗], anchor: "center")

  // ================= 天平 =================
  // 立柱与底座
  draw.rect(P(493, 92), P(512, 300), fill: c-purp, stroke: none)
  draw.rect(P(448, 300), P(558, 316), fill: c-dpurp, stroke: none, radius: 4pt)
  // 横梁
  draw.rect(P(362, 104), P(648, 119), fill: c-dpurp, stroke: none, radius: 4pt)
  // 中心支点圆
  draw.circle(P(502, 100), radius: 22 * u, fill: white, stroke: c-dpurp + 5pt)
  draw.circle(P(502, 100), radius: 8 * u, fill: c-dpurp, stroke: none)
  // 两吊盘（五边形吊架 + 底托）
  let pan(x0, x1) = {
    let mid = (x0 + x1) / 2
    // 梯形吊架
    draw.line(P(x0 + 6, 178), P(mid - 12, 125), P(mid + 12, 125), P(x1 - 6, 178), stroke: 3pt + c-purp)
    // 底托
    draw.rect(P(x0 - 6, 170), P(x1 + 6, 182), fill: c-dpurp, stroke: none, radius: 2pt)
    // 吊顶横梁
    draw.line(P(mid, 120), P(mid, 150), stroke: 3pt + c-dpurp)
  }
  pan(370, 462)
  pan(538, 630)
  // 连接横梁的吊杆
  draw.line(P(382, 112), P(382, 125), stroke: 3pt + c-dpurp)
  draw.line(P(628, 112), P(628, 125), stroke: 3pt + c-dpurp)

  // 横梁两端的水平与竖向下引线（紫色细线）
  draw.line(P(360, 112), P(100, 112), P(100, 165), P(108, 178), P(100, 190), P(100, 270), stroke: 2pt + c-purp)
  draw.line(P(640, 112), P(730, 112), P(730, 165), P(738, 178), P(730, 190), P(730, 270), stroke: 2pt + c-purp)

  // ================= 左下：肿瘤（Tumor control） =================
  // 外层粉色细胞团（不规则圆）
  for (dx, dy, r, col) in (
    (0, 0, 95, rgb(235, 195, 190)), (-60, -35, 45, rgb(238, 205, 198)), (55, -45, 45, rgb(232, 195, 188)),
    (-70, 30, 48, rgb(232, 190, 185)), (65, 35, 50, rgb(238, 200, 195)), (0, -75, 42, rgb(232, 198, 192)),
    (0, 70, 45, rgb(230, 190, 185)), (-15, 0, 55, rgb(205, 150, 150)),
  ) {
    draw.circle(P(140 + dx, 355 + dy), radius: r * u, fill: col, stroke: none)
  }
  // 灰色核心（坏死区）
  draw.circle(P(140, 355), radius: 42 * u, fill: rgb(170, 140, 145), stroke: none)
  draw.circle(P(128, 345), radius: 25 * u, fill: rgb(150, 120, 128), stroke: none)
  // 红色血管网（多条弯曲分支）
  let vessel(x0, y0, ang, len, depth) = {
    let px = x0
    let py = y0
    let a = ang
    for i in range(6) {
      let nx = px + len * calc.cos(a)
      let ny = py + len * calc.sin(a)
      draw.line(P(px, py), P(nx, ny), stroke: 2.2pt + c-red, line-cap: "round")
      if depth > 0 {
        vessel(nx, ny, a + 40deg, len * 0.6, depth - 1)
        vessel(nx, ny, a - 46deg, len * 0.55, depth - 1)
      }
      px = nx
      py = ny
      a = a + 11deg * calc.sin(i * 1.7)
    }
  }
  for k in range(6) {
    let a = k * 60deg
    let sx = 140 + 88 * calc.cos(a)
    let sy = 355 + 88 * calc.sin(a)
    draw.line(P(140 + 40 * calc.cos(a), 355 + 40 * calc.sin(a)), P(sx, sy), stroke: 2.2pt + c-red)
    vessel(sx, sy, a + 17deg, 26, 1)
  }
  draw.content(P(115, 446), text(size: 16pt)[肿瘤控制], anchor: "center")

  // ================= 右下：正常组织器官 =================
  // 1) 肺（气管 + 左右肺 + 绿色支气管树）
  // 气管
  draw.rect(P(540, 232), P(552, 292), fill: rgb(180, 190, 200), stroke: none, radius: 4pt)
  for i in range(5) {
    draw.line(P(541, 242 + i * 10), P(551, 242 + i * 10), stroke: 1pt + rgb(150, 160, 170))
  }
  // 左右肺（粉色）
  for side in (-1, 1) {
    let cx = 546 + side * 46
    for (dx, dy, rx, ry, ang) in ((0, 30, 36, 58, side * 12deg), (side * -16, 60, 28, 40, side * 20deg),
      (side * 10, 90, 24, 34, side * -8deg)) {
      draw.circle(P(cx + dx, 340 + dy), radius: (rx * u, ry * u), fill: rgb(225, 170, 175, 80%), stroke: rgb(190, 120, 130) + 1.2pt, angle: ang)
    }
  }
  // 绿色支气管树
  for side in (-1, 1) {
    draw.line(P(546, 292), P(546 + side * 22, 330), stroke: 2.4pt + rgb(80, 150, 90))
    for k in range(4) {
      let bx = 546 + side * 22
      let by = 330 + k * 18
      draw.line(P(546 + side * 8, 305 + k * 16), P(bx + side * 20, by + 8), stroke: 1.6pt + rgb(80, 150, 90))
      draw.line(P(bx + side * 20, by + 8), P(bx + side * 32, by + 26), stroke: 1.4pt + rgb(80, 150, 90))
      draw.line(P(bx + side * 20, by + 8), P(bx + side * 8, by + 30), stroke: 1.4pt + rgb(80, 150, 90))
    }
  }

  // 2) 肠（粉色盘曲肠管）
  for i in range(7) {
    let y = 300 + i * 17
    let pts = ()
    for k in range(21) {
      let t = k / 20
      pts.push(P(680 + t * 78 + 12 * calc.sin(t * 3 * calc.pi + i * 0.6), y + 8 * calc.sin(t * 4 * calc.pi + i)))
    }
    draw.line(..pts, stroke: 12pt + rgb(228, 170, 165), line-cap: "round")
    draw.line(..pts, stroke: 8pt + rgb(240, 190, 185), line-cap: "round")
  }

  // 3) 皮肤（立方体分层 + 毛囊与毛发）
  // 皮肤块
  draw.line(P(845, 290), P(960, 290), P(960, 360), P(845, 360), stroke: rgb(190, 150, 120) + 1.2pt, close: true)
  // 分层
  draw.rect(P(845, 290), P(960, 306), fill: rgb(240, 215, 190), stroke: none)
  draw.rect(P(845, 306), P(960, 334), fill: rgb(240, 190, 170), stroke: none)
  draw.rect(P(845, 334), P(960, 360), fill: rgb(235, 205, 150), stroke: none)
  draw.line(P(845, 290), P(860, 275), P(975, 275), P(960, 290), stroke: rgb(190, 150, 120) + 1pt)
  draw.line(P(960, 290), P(975, 275), P(975, 345), P(960, 360), stroke: rgb(190, 150, 120) + 1pt)
  // 毛发
  for i in range(5) {
    let x = 858 + i * 22
    draw.line(P(x, 292), P(x + 6, 262), P(x + 2, 240), stroke: 2.4pt + rgb(120, 80, 50), line-cap: "round")
    draw.circle(P(x + 3, 282), radius: 5 * u, fill: rgb(180, 130, 80), stroke: none)
  }
  // 血管（红蓝细线）
  draw.line(P(846, 342), P(960, 340), stroke: 1.4pt + rgb(200, 80, 80))
  draw.line(P(846, 350), P(960, 348), stroke: 1.4pt + rgb(80, 110, 190))
  // 毛囊小体（黄色椭圆）
  for i in range(3) {
    draw.circle(P(870 + i * 30, 325), radius: (10 * u, 6 * u), fill: rgb(230, 180, 70), stroke: none)
  }

  // 标签
  draw.content(P(760, 415), text(size: 16pt)[正常组织], anchor: "center")
  draw.content(P(760, 442), text(size: 16pt)[毒性], anchor: "center")
})
