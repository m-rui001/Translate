// ── 图 7.8 密度效应与性状介导效应（Density vs Trait-mediated effects）────
// 上方中央为寄生虫 P，两条箭头分别指向左右两个"宿主—猎物"子系统（中间竖线分隔）。
// 左：DE on host traits —— 一条鱼的剖视（蓝绿体、白尾鳍，体内见粉色组织块、橙色五角
//     星、红色花状体与带橙环的圆球，由红线相连）表示对宿主性状的直接效应；
//     向下空心箭头指向端足类循环（2 左 1 右，空心↑/空心↓表示性状介导的营养级效应
//     TMIE on prey）。
// 右：DE on host population density —— 鱼群（3 左 1 右）循环（白↑/黑↓、白↓/黑↑），
//     向下空心箭头指向端足类循环（白↓/黑↑），标注 DMIE on prey。
// 原图 1250×1184，坐标沿用原图像素（左上原点）。
#set page(width: 14.6cm, height: 13.861cm, margin: 0.3cm)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1184
#let u = 14.0cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 8pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.0cm, -13.261cm), fill: white, stroke: none)

  // ── 通用工具 ──────────────────────────────────────────────────────────
  let C(c) = if type(c) == str { rgb(c) } else { c }
  let cr(pts, closed: true, n: 8) = {
    let m = pts.len(); let out = ()
    let at(i) = if closed { pts.at(calc.rem(i, m)) } else { pts.at(calc.max(0, calc.min(m - 1, i))) }
    let segs = if closed { m } else { m - 1 }
    for i in range(segs) {
      let p0 = at(i - 1); let p1 = at(i); let p2 = at(i + 1); let p3 = at(i + 2)
      for k in range(n) {
        let t = k / n; let t2 = t * t; let t3 = t2 * t
        let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
        let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
        out.push(P(x, y))
      }
    }
    out
  }
  let blob(pts, fill, sc, th, n: 8) = draw.line(close: true, fill: fill, stroke: if sc == none { none } else { (paint: C(sc), thickness: th) }, ..cr(pts, n: n))
  let curve(pts, th: 1pt, col: black, n: 8) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: C(col), thickness: th))
  let sline(x1, y1, x2, y2, th: 1pt, col: black) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: C(col), thickness: th))
  let tri(pts, col, th: 1.8pt, fill: white) = draw.line(close: true, fill: fill, stroke: (paint: C(col), thickness: th), ..pts.map(p => P(p.at(0), p.at(1))))
  let dott(x, y, r, col) = draw.circle(P(x, y), radius: r * u, fill: C(col), stroke: none)

  let ink = rgb("#141414")
  let teal = rgb("#3da8a0")
  let teal-l = rgb("#cfeef0")

  // ── 标题 ──────────────────────────────────────────────────────────────
  T(624, 21, [密度介导与性状介导效应], size: 10.8pt, weight: "bold")

  // ── 中央竖线（分隔两种效应）────────────────────────────────────────────
  sline(633, 284, 633, 1178, th: 5.5pt, col: ink)

  // ── 顶部寄生虫 P 圆与两条分叉箭头 ────────────────────────────────────
  draw.circle(P(647, 153), radius: 94 * u, fill: rgb("#151515"), stroke: none)
  T(647, 155, [P], size: 32pt, fill: white, weight: "bold")
  // 左分叉箭头（指向左侧子系统）
  sline(585, 272, 500, 332, th: 2.6pt, col: ink)
  tri(((464, 336), (500, 318), (486, 356)), ink, th: 2.6pt)
  // 右分叉箭头（指向右侧子系统）
  sline(692, 282, 780, 344, th: 2.6pt, col: ink)
  tri(((790, 376), (760, 352), (796, 334)), ink, th: 2.6pt)

  // ── 循环弧箭头：carrow（样条杆 + 白底空心三角头）─────────────────────
  let carrow(pts, col: "#141414", th: 2.8pt, head: 22, hw: 13) = {
    let d = cr(pts, closed: false, n: 12)
    let n = d.len()
    let tip = d.at(n - 1); let prev = d.at(n - 5)
    let dx = (tip.at(0) - prev.at(0)) / u; let dy = (tip.at(1) - prev.at(1)) / u
    let L = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / L; let uy = dy / L
    let hl = head * u; let hwl = hw * u; let px = -uy; let py = ux
    let b = (tip.at(0) - ux * hl, tip.at(1) - uy * hl)
    draw.line(..d.slice(0, n - 4), stroke: (paint: C(col), thickness: th))
    let p1 = (b.at(0) + px * hwl, b.at(1) + py * hwl); let p2 = (b.at(0) - px * hwl, b.at(1) - py * hwl)
    draw.line(close: true, fill: white, stroke: (paint: C(col), thickness: th), tip, p1, p2)
  }
  // 空心块状箭头：dir = "up" | "down"
  let block-hollow(x, y1, y2, dir: "up", w: 34, hw: 26, hl: 26, th: 2.6pt) = {
    if dir == "up" {
      let yb = y2 - hl
      draw.line(close: true, fill: white, stroke: (paint: ink, thickness: th),
        P(x - w / 2, y2), P(x - w / 2, yb), P(x - hw, yb), P(x, y1), P(x + hw, yb), P(x + w / 2, yb), P(x + w / 2, y2))
    } else {
      let yb = y1 + hl
      draw.line(close: true, fill: white, stroke: (paint: ink, thickness: th),
        P(x - w / 2, y1), P(x - w / 2, yb), P(x - hw, yb), P(x, y2), P(x + hw, yb), P(x + w / 2, yb), P(x + w / 2, y1))
    }
  }
  // 实心块状箭头
  let block-solid(x, y1, y2, dir: "up", w: 32, hw: 27, hl: 28) = {
    if dir == "up" {
      let yb = y2 - hl
      draw.line(close: true, fill: ink, stroke: none, P(x - w / 2, y2), P(x - w / 2, yb), P(x - hw, yb), P(x, y1), P(x + hw, yb), P(x + w / 2, yb), P(x + w / 2, y2))
    } else {
      let yb = y1 + hl
      draw.line(close: true, fill: ink, stroke: none, P(x - w / 2, y1), P(x - w / 2, yb), P(x - hw, yb), P(x, y2), P(x + hw, yb), P(x + w / 2, yb), P(x + w / 2, y1))
    }
  }
  // 粗黑下行箭头（杆 + 白底空心三角头）
  let down-arrow(x, y1, y2, tri-y: 0) = {
    let yb = y2 - 50
    sline(x, y1, x, yb + 2, th: 3.2pt, col: ink)
    tri(((x - 22, yb), (x + 22, yb), (x, y2)), ink, th: 2.8pt)
  }

  // ══════════════ 左半部分：DE on host traits / TMIE on prey ════════════
  T(240, 341, [对宿主性状的直接效应], size: 8.8pt, weight: "bold")

  // ── 大鱼（剖视：蓝绿体、白尾鳍、淡青头部；体内寄生虫结构）──────────────
  {
    // 尾鳍（白色新月形，先画于体后）
    blob(((88, 508), (62, 480), (30, 440), (10, 418), (6, 440), (16, 476), (20, 512), (14, 548), (8, 578), (34, 560), (64, 532), (88, 512)), white, ink, 2.8pt, n: 8)
    // 背鳍 2 个、腹鳍 2 个（白色，黑描边）
    blob(((238, 434), (252, 404), (320, 402), (338, 430)), white, ink, 2.6pt, n: 6)
    blob(((143, 462), (156, 440), (196, 444), (210, 460)), white, ink, 2.6pt, n: 6)
    blob(((176, 566), (190, 590), (214, 592), (222, 578)), white, ink, 2.6pt, n: 6)
    blob(((300, 588), (318, 610), (348, 614), (360, 596)), white, ink, 2.6pt, n: 6)
    // 鱼体（白底）
    let bodyp = ((89, 490), (110, 460), (160, 438), (240, 426), (330, 424), (420, 434), (480, 454), (520, 486), (548, 520), (558, 550), (544, 566), (510, 572), (440, 580), (350, 588), (250, 588), (170, 572), (120, 546), (92, 516))
    blob(bodyp, white, ink, 2.8pt, n: 10)
    // 蓝绿色躯干（中部至尾部上方）
    blob(((92, 490), (112, 462), (162, 440), (240, 428), (330, 426), (420, 436), (474, 456), (500, 484), (498, 524), (474, 552), (430, 568), (360, 566), (280, 556), (200, 540), (140, 520), (100, 506)), teal, none, 0pt, n: 10)
    // 淡青头部（吻端至眼后）
    blob(((478, 460), (520, 484), (548, 520), (558, 550), (544, 566), (510, 572), (472, 570), (460, 540), (462, 494)), teal-l, none, 0pt, n: 8)
    // 白色腹带（自尾柄沿腹缘）
    curve(((96, 510), (150, 538), (230, 562), (330, 570), (430, 566), (470, 556)), th: 12 * u, col: white, n: 12)
    // 剖视窗（深青色椭圆）
    blob(((232, 440), (270, 432), (370, 438), (440, 470), (462, 520), (448, 566), (400, 582), (330, 580), (262, 562), (234, 520), (228, 472)), rgb("#2f8f88"), ink, 2.2pt, n: 10)
    // 体内：粉色组织块、橙色五角星、红色花状体、带橙环的圆球、连接红线
    blob(((240, 490), (258, 478), (286, 480), (304, 498), (308, 524), (298, 546), (272, 554), (246, 546), (234, 520)), rgb("#f4b8b0"), ink, 2.2pt, n: 8)
    // 橙色五角星（海星状）
    let star(cx, cy, r1, r2, rot) = {
      let pts = ()
      for k in range(0, 10) {
        let ang = rot + k * 36deg
        let rr = if calc.rem(k, 2) == 0 { r1 } else { r2 }
        pts.push((cx + rr * calc.cos(ang), cy + rr * calc.sin(ang)))
      }
      pts
    }
    draw.line(close: true, fill: rgb("#f2a93c"), stroke: (paint: ink, thickness: 2.0pt), ..star(318, 496, 40, 18, -80deg).map(p => P(p.at(0), p.at(1))))
    dott(318, 496, 7, rgb("#e8883a"))
    // 红色花状体（三叶）
    blob(((404, 468), (418, 462), (430, 470), (428, 484), (438, 494), (426, 500), (412, 492), (400, 498), (394, 484)), rgb("#e4665e"), ink, 1.9pt, n: 6)
    // 带橙环的奶油色圆球
    draw.circle(P(455, 506), radius: 15 * u, fill: rgb("#f4e2c4"), stroke: (paint: rgb("#e8883a"), thickness: 7 * u))
    draw.circle(P(455, 506), radius: 15 * u, fill: none, stroke: (paint: ink, thickness: 1.9pt))
    // 红色连线：五角星 → 花 → 圆球
    curve(((330, 482), (360, 468), (392, 464), (416, 476), (436, 498), (447, 510)), th: 2.2pt, col: rgb("#e4665e"), n: 12)
    // 鳃盖弧线
    curve(((488, 470), (500, 510), (496, 552)), th: 2.4pt, col: ink, n: 8)
    // 口裂
    curve(((552, 556), (540, 562), (528, 564)), th: 2.4pt, col: ink, n: 5)
  }

  // 向下粗黑箭头（大鱼 → 端足类循环）
  down-arrow(258, 665, 784)

  // 端足类循环（左）：上弧向右、下弧向左，中心为空心↑+空心↓
  carrow(((238, 932), (280, 886), (350, 864), (412, 882), (450, 930), (462, 962)), col: ink, th: 2.8pt, head: 22, hw: 13)
  carrow(((462, 1052), (420, 1100), (350, 1118), (286, 1104), (246, 1068), (232, 1036)), col: ink, th: 2.8pt, head: 22, hw: 13)
  block-hollow(238, 932, 992, dir: "up", w: 32, hw: 24, hl: 26, th: 2.6pt)
  block-hollow(292, 932, 992, dir: "down", w: 32, hw: 24, hl: 26, th: 2.6pt)

  // 端足类（白色分节、青绿内脏、多足、长触角）；以头部位置与缩放为参数
  let amphipod(hx, hy, s: 1, flip: false) = {
    let mx(dx) = if flip { hx - dx * s } else { hx + dx * s }
    let my(dy) = hy + dy * s
    let rr(pts) = pts.map(p => (mx(p.at(0)), my(p.at(1))))
    // 尾扇（3 根尖突）
    for t in (((-150, 18), (-176, 12), (-186, 22)), ((-150, 24), (-180, 30), (-184, 44)), ((-146, 30), (-172, 44), (-168, 56))) {
      curve(rr((t.at(0), t.at(1), t.at(2))), th: 3.6 * s * u, col: ink, n: 6)
    }
    // 躯体（拱起的白色分节带）
    blob(rr(((-158, 16), (-138, -18), (-104, -40), (-62, -48), (-22, -40), (4, -20), (8, -2), (-16, -8), (-52, -14), (-98, -16), (-136, -2), (-156, 22))), white, ink, 2.8 * s * u, n: 8)
    // 体节线
    for k in range(0, 7) {
      let bx = -136 + k * 21
      curve(rr(((bx, -20 + k * 2), (bx - 5, -2 + k * 2), (bx - 10, 16 - k * 1))), th: 2.4 * s * u, col: ink, n: 5)
    }
    // 青绿内脏斑块（腹侧）
    for k in range(0, 4) {
      let gx = -104 + k * 25
      blob(rr(((gx, -14), (gx + 15, -16), (gx + 18, -4), (gx + 6, 2), (gx - 2, -4))), rgb("#46c4bc"), none, 0pt, n: 6)
    }
    // 步足（6 对，向下弯钩带分叉）
    for k in range(0, 6) {
      let lx = -120 + k * 20
      let ly = -6 + k * 1.4
      curve(rr(((lx, ly), (lx - 4, ly + 22), (lx + 4, ly + 42), (lx + 18, ly + 46))), th: 3.2 * s * u, col: ink, n: 6)
      curve(rr(((lx + 5, ly + 2), (lx + 3, ly + 22), (lx + 12, ly + 38), (lx + 24, ly + 36))), th: 2.6 * s * u, col: ink, n: 6)
    }
    // 腹部游泳足（腹缘中段的小羽足）
    for k in range(0, 3) {
      let lx = -70 + k * 16
      curve(rr(((lx, -12), (lx + 8, 2), (lx + 22, 8))), th: 2.6 * s * u, col: ink, n: 5)
      curve(rr(((lx + 14, 8), (lx + 20, 14))), th: 2.2 * s * u, col: ink, n: 3)
    }
    // 头部（白色圆 + 眼 + 长触角）
    draw.circle(P(mx(0), my(-16)), radius: 15 * s * u, fill: white, stroke: (paint: ink, thickness: 2.8 * s * u))
    dott(mx(2), my(-20), 4.5 * s, ink)
    curve(rr(((8, -24), (36, -42), (66, -44), (92, -32))), th: 2.6 * s * u, col: ink, n: 10)
    curve(rr(((10, -16), (42, -26), (74, -20), (96, -4))), th: 2.4 * s * u, col: ink, n: 10)
    curve(rr(((8, -8), (34, -4), (52, 10), (60, 26))), th: 2.2 * s * u, col: ink, n: 8)
  }
  // 左侧两只端足类（朝右）
  amphipod(152, 918, s: 0.8)
  amphipod(162, 998, s: 0.8)
  // 右侧一只（同样朝右，与左侧个体相对）
  amphipod(452, 972, s: 0.8)

  T(221, 1162, [对猎物的性状介导间接效应], size: 8.8pt, weight: "bold")

  // ══════════════ 右半部分：DE on host population density / DMIE ════════
  T(968, 276, [对宿主种群的], size: 8.8pt, weight: "bold")
  T(968, 314, [直接效应], size: 8.8pt, weight: "bold")

  // 小鱼（蓝绿体、白腹、叉尾、黑描边、白眼）
  let fish(nx, ny, L: 1, flip: false) = {
    let fx(d) = if flip { nx - d * L } else { nx + d * L }
    let fy(d) = ny + d * L
    // 尾鳍
    blob(((fx(-96), fy(0)), (fx(-120), fy(-16)), (fx(-138), fy(-20)), (fx(-130), fy(0)), (fx(-138), fy(20)), (fx(-120), fy(16)), (fx(-96), fy(0))), white, ink, 2.4 * L * u, n: 4)
    // 体
    blob(((fx(0), fy(0)), (fx(-18), fy(-12)), (fx(-52), fy(-20)), (fx(-84), fy(-16)), (fx(-98), fy(-4)), (fx(-98), fy(4)), (fx(-84), fy(16)), (fx(-50), fy(20)), (fx(-18), fy(12)), (fx(-6), fy(5))), rgb("#46b8b0"), ink, 2.4 * L * u, n: 10)
    // 白腹
    curve(((fx(-10), fy(8)), (fx(-40), fy(14)), (fx(-80), fy(12)), (fx(-94), fy(4))), th: 7 * L * u, col: white, n: 8)
    // 背鳍
    blob(((fx(-46), fy(-18)), (fx(-62), fy(-28)), (fx(-80), fy(-26)), (fx(-84), fy(-16))), rgb("#46b8b0"), ink, 2.2 * L * u, n: 4)
    // 眼
    draw.circle(P(fx(-16), fy(-4)), radius: 5 * L * u, fill: white, stroke: (paint: ink, thickness: 1.8pt))
    dott(fx(-15), fy(-4), 2.6 * L, ink)
  }
  // 右上方鱼群循环：上弧向右、下弧向左（空心三角头）
  carrow(((862, 446), (900, 408), (962, 386), (1024, 404), (1060, 448), (1070, 472)), col: ink, th: 2.8pt, head: 22, hw: 13)
  carrow(((1082, 580), (1040, 622), (972, 640), (906, 624), (866, 588), (854, 560)), col: ink, th: 2.8pt, head: 22, hw: 13)
  // 左侧 3 条小鱼 + 右侧 1 条
  fish(820, 498, L: 1.0)
  fish(904, 462, L: 1.0)
  fish(925, 534, L: 1.0)
  fish(1186, 500, L: 1.0)
  // 中间块箭头：空心↑ + 实心↓
  block-hollow(958, 462, 520, dir: "up", w: 32, hw: 25, hl: 26, th: 2.6pt)
  block-solid(1010, 460, 518, dir: "down", w: 32, hw: 26, hl: 28)

  // 向下粗黑箭头（鱼群 → 端足类循环）
  down-arrow(988, 668, 782)
  // 右下方端足类循环：上弧向右、下弧向左；块箭头为空心↓ + 实心↑
  carrow(((968, 930), (1010, 884), (1080, 862), (1144, 880), (1182, 928), (1194, 960)), col: ink, th: 2.8pt, head: 22, hw: 13)
  carrow(((1208, 1046), (1166, 1094), (1096, 1112), (1032, 1098), (992, 1062), (978, 1030)), col: ink, th: 2.8pt, head: 22, hw: 13)
  block-hollow(960, 946, 1000, dir: "down", w: 32, hw: 24, hl: 26, th: 2.6pt)
  block-solid(1012, 942, 1000, dir: "up", w: 32, hw: 26, hl: 28)
  // 右侧端足类：两只朝左 + 一只朝右
  amphipod(800, 956, s: 0.78, flip: true)
  amphipod(804, 1026, s: 0.78, flip: true)
  amphipod(1052, 980, s: 0.78)

  T(952, 1165, [对猎物的密度介导间接效应], size: 8.8pt, weight: "bold")
})
