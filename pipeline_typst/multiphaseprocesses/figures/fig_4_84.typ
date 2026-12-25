// =====================================================================
// 图 4.84 —— 油相体积分数 Φ_Oil 关于温度、表面活性剂浓度的三维相图（CeTZ 重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_84.png（945×510 px）
//
// 内容：在 α = 0.5、γ、χ = 0 条件下，Φ_Oil（Vol. Fraction of Phase [%]）随
//   T（Temperature [°C]，95→65）与表面活性剂浓度（Surfactant Conc. [g g^-1]，
//   0.10→0.06）变化的三维曲面：低温侧为 0 的平面，在 T_upper 与 T_lower 之间
//   陡升至约 55% 的平台（黄橙色），随后回落。
//   曲面上两条粗黑线为分相边界 T_Upper = f(α, γ, χ=0) 与 T_lower；
//   两个圆角框给出 Φ_Oil 的两种函数表示。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算为 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 945
#let H = 510
#let u = 16 / W // 画布宽 16 cm
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.16pt, lang: "zh", region: "cn")

// 原图像素 → 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// ------------------------- 调色板 -------------------------
#let c-ink  = rgb("#221F20") // 文字、坐标轴、黑色边界曲线
#let c-grid = rgb("#9AA6C8") // 低值面网格线
#let c-axis = rgb("#666666") // 坐标轴与刻度（灰黑）

// ------------------------- 三维投影几何 -------------------------
// 底面（Φ=0）参数域四角，按原图低值蓝紫面的投影实测：
//   A=(T=95, S=0.1) 左角；B=(T=65, S=0.1) 前角；
//   C=(T=65, S=0.06) 右角；D=(T=95, S=0.06) 后角。
#let A = (160, 356)
#let B = (590, 399)
#let C = (843, 312)
#let D = (428, 288)

// 立方贝塞尔曲线（宣传/拟合用）
#let bez(p0, p1, p2, p3, tt) = {
  let s = 1 - tt
  (
    s * s * s * p0.at(0) + 3 * s * s * tt * p1.at(0) + 3 * s * tt * tt * p2.at(0) + tt * tt * tt * p3.at(0),
    s * s * s * p0.at(1) + 3 * s * s * tt * p1.at(1) + 3 * s * tt * tt * p2.at(1) + tt * tt * tt * p3.at(1),
  )
}

// 上层高值相分离区（黄橙色平台）的前后两条黑色边界：
// 左边界 T_Upper、右边界 T_lower；参数 vv=0 为 S=0.1（前），vv=1 为 S=0.06（后）。
// 控制点由原图两条粗黑曲线的像素坐标拟合（前缘 (449,295)-(488,295)，后缘 (428,88)-(530,88)）。
#let Ltop(vv) = bez((449, 295), (482, 220), (475, 120), (428, 88), vv)
#let Rtop(vv) = bez((488, 295), (565, 235), (590, 135), (530, 88), vv)

// 平滑阶跃函数（0..1，端点导数为零）
#let ss(x) = {
  let t = calc.clamp(x, 0, 1)
  t * t * (3 - 2 * t)
}

// 某一 (vv) 高度处平台在温度参数 uu 上的左右边界
#let bounds(vv) = {
  let x0 = A.at(0) + vv * (D.at(0) - A.at(0))
  let x1 = B.at(0) + vv * (C.at(0) - B.at(0))
  let L = Ltop(vv)
  let R = Rtop(vv)
  let ua = if x1 == x0 { 0 } else { (L.at(0) - x0) / (x1 - x0) }
  let ub = if x1 == x0 { 1 } else { (R.at(0) - x0) / (x1 - x0) }
  (ua, ub)
}

// 相分数（0=单相低值面，1=高值平台）；上升/下降段用 smoothstep 平滑过渡
#let phase(uu, vv) = {
  let (ua, ub) = bounds(vv)
  if uu <= ua {
    // 左侧低值平面先保持平坦，仅在靠近 T_Upper 的窄带内陡升（原图斜坡较窄）
    if ua <= 0 { 1 } else {
      let t = (uu - 0.80 * ua) / (0.20 * ua)
      ss(t)
    }
  } else if uu >= ub {
    // 右侧自 T_lower 迅速回落，随后保持低值平面
    let t = if ub >= 1 { 1 } else { (uu - ub) / (0.42 * (1 - ub)) }
    1 - ss(t)
  } else {
    1
  }
}

// 曲面上一点：x 与底面相同（正交投影、z 竖直），
// y 在底面 y 与上层平台边界 y 之间按相分数插值。
#let surf(uu, vv) = {
  let x0 = A.at(0) + vv * (D.at(0) - A.at(0))
  let x1 = B.at(0) + vv * (C.at(0) - B.at(0))
  let y0 = A.at(1) + vv * (D.at(1) - A.at(1))
  let y1 = B.at(1) + vv * (C.at(1) - B.at(1))
  let x = x0 + uu * (x1 - x0)
  let yb = y0 + uu * (y1 - y0)
  let (ua, ub) = bounds(vv)
  let L = Ltop(vv)
  let R = Rtop(vv)
  let yt = if uu <= ua {
    L.at(1)
  } else if uu >= ub {
    R.at(1)
  } else {
    L.at(1) + (R.at(1) - L.at(1)) * ((uu - ua) / (ub - ua))
  }
  let p = phase(uu, vv)
  (x, yb + p * (yt - yb))
}

// 相分数对应的填充色（与原图蓝紫 → 青 → 绿 → 黄 → 橙黄一致）
#let pstops = (
  (0.00, (140, 150, 208)), (0.18, (85, 178, 228)), (0.42, (105, 202, 165)),
  (0.65, (203, 207, 92)), (0.85, (245, 200, 70)), (1.00, (243, 185, 61)),
)
#let pcol(p) = {
  let v = calc.clamp(p, 0, 1)
  let lo = pstops.at(0)
  let hi = pstops.at(pstops.len() - 1)
  for i in range(pstops.len() - 1) {
    let aa = pstops.at(i)
    let bb = pstops.at(i + 1)
    if v >= aa.at(0) and v <= bb.at(0) {
      lo = aa
      hi = bb
    }
  }
  let f = if hi.at(0) == lo.at(0) { 0 } else { (v - lo.at(0)) / (hi.at(0) - lo.at(0)) }
  let ca = lo.at(1)
  let cb = hi.at(1)
  rgb(
    int(ca.at(0) + (cb.at(0) - ca.at(0)) * f),
    int(ca.at(1) + (cb.at(1) - ca.at(1)) * f),
    int(ca.at(2) + (cb.at(2) - ca.at(2)) * f),
  )
}

// 纵轴（Vol. Fraction of Phase [%]）：-10 % → y=396（与温度轴起点重合），0 % → y=362
#let zpos(z) = 362 - z * 3.4

// ------------------------- 坐标轴刻度 -------------------------
// 温度轴 / 表面活性剂轴（原图轴线位于 z=-10 的框底，与 z=0 面错开一段距离）
#let tpos(T) = {
  let f = (95 - T) / 30
  (70 + f * (565 - 70), 396 + f * (463 - 396))
}
#let spos(s) = {
  let f = (0.10 - s) / 0.05
  (600 + f * (930 - 600), 452 + f * (352 - 452))
}

// =====================================================================
#canvas({
  // 白色底板固定整页边界
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 三维曲面（低值蓝紫面 + 高值黄橙平台，整体一个连续曲面） =================
  // 原图为单一连续曲面：左侧高温区/右侧低温区为 Φ=0 低值面，
  // 在 T_upper(S) 与 T_lower(S) 之间升起形成黄橙色相分离平台；
  // 平台随表面活性剂浓度增大而向高温侧倾斜（故前缘偏右、后缘偏左）。
  let nu = 56
  let nv = 30
  // 由后向前逐行绘制（后行先画），保证前方隆起与平台覆盖关系自然
  for jr in range(nv) {
    let j = nv - 1 - jr
    let va = j / nv
    let vb = (j + 1) / nv
    for i in range(nu) {
      let ua = i / nu
      let ub = (i + 1) / nu
      let p1 = surf(ua, va)
      let p2 = surf(ub, va)
      let p3 = surf(ub, vb)
      let p4 = surf(ua, vb)
      let pm = phase((ua + ub) / 2, (va + vb) / 2)
      let col = pcol(pm)
      // 以稍深的同色描边模拟原图密集的曲面网格线
      draw.line(P(..p1), P(..p2), P(..p3), P(..p4), close: true,
        fill: col, stroke: stroke(paint: col.darken(14%), thickness: 0.22pt))
    }
  }

  // ================= 两条分相边界（粗黑线） =================
  // T_Upper（左边界）与 T_lower（右边界）：沿 vv 连接前后缘
  {
    let ptsL = ()
    let ptsR = ()
    for j in range(0, 61) {
      let vv = j / 60
      ptsL.push(P(..Ltop(vv)))
      ptsR.push(P(..Rtop(vv)))
    }
    draw.line(..ptsL, stroke: stroke(paint: c-ink, thickness: 2.8pt, join: "round"))
    draw.line(..ptsR, stroke: stroke(paint: c-ink, thickness: 2.8pt, join: "round"))
  }

  // ================= 前沿垂线（虚线）与 T_upper / T_lower 标注 =================
  // T_Upper / T_lower 前缘向下引至框底（z=-10 轴线处）的竖直虚线
  {
    let pl = Ltop(0)
    let pr = Rtop(0)
    draw.line(P(pl.at(0), pl.at(1)), P(pl.at(0), 405),
      stroke: stroke(paint: c-ink, thickness: 1.2pt, dash: (5pt, 3pt)))
    draw.line(P(pr.at(0), pr.at(1)), P(pr.at(0), 405),
      stroke: stroke(paint: c-ink, thickness: 1.2pt, dash: (5pt, 3pt)))
  }
  draw.content(P(400, 410), text(size: 7.16pt, fill: c-ink)[T#sub[上限]], anchor: "center")
  draw.content(P(558, 430), text(size: 7.16pt, fill: c-ink)[T#sub[较低]], anchor: "center")

  // 曲面上的空心圆数据点（浅蓝灰圆环）
  let circ-ring = stroke(paint: rgb("#8FA3C8"), thickness: 1.2pt)
  for (cx, cy) in (
    (391, 85), (443, 80), (478, 84), (512, 89), (550, 126), (583, 126),
    (569, 183), (556, 209), (532, 248), (498, 279), (468, 293),
    (467, 112), (505, 108), (540, 118), (520, 150), (558, 152),
  ) {
    draw.circle(P(cx, cy), radius: 6 * u, fill: none, stroke: circ-ring)
  }

  // ================= 坐标轴本体与刻度 =================
  // 温度轴（z=-10 的框底线，原图位于 x=70→565、y=396→463，与 z 轴底端相接）
  draw.line(P(70, 396), P(565, 463), stroke: stroke(paint: c-axis, thickness: 1.2pt))
  for T in (95, 90, 85, 80, 75, 70, 65) {
    let p = tpos(T)
    draw.line(P(p.at(0), p.at(1)), P(p.at(0) - 5, p.at(1) + 13),
      stroke: stroke(paint: c-axis, thickness: 1pt))
    draw.content(P(p.at(0) + 1, p.at(1) + 22), text(size: 7.16pt, fill: c-ink)[#T],
      anchor: "center")
  }
  // 表面活性剂轴（0.1 → 0.06，向右上方延伸；止于 0.06 刻度之后，避免被页边裁切）
  draw.line(P(600, 452), P(930, 352), stroke: stroke(paint: c-axis, thickness: 1.2pt))
  for (s, lab) in ((0.1, "0.1"), (0.09, "0.09"), (0.08, "0.08"), (0.07, "0.07"), (0.06, "0.06")) {
    let p = spos(s)
    draw.line(P(p.at(0), p.at(1)), P(p.at(0) + 6, p.at(1) + 15),
      stroke: stroke(paint: c-axis, thickness: 1pt))
    draw.content(P(p.at(0) + 12, p.at(1) - 6), text(size: 7.16pt, fill: c-ink)[#lab],
      anchor: "west")
  }

  // 纵轴（Vol. Fraction of Phase [%]）：竖轴在 x=90，刻度与数字均位于轴左侧（原图）
  draw.line(P(90, 396), P(90, 158), stroke: stroke(paint: c-axis, thickness: 1.2pt))
  for z in range(-10, 61, step: 10) {
    let py = zpos(z)
    draw.line(P(90, py), P(77, py), stroke: stroke(paint: c-axis, thickness: 1pt))
    draw.content(P(70, py), text(size: 7.16pt, fill: c-ink)[#z], anchor: "east")
  }
  // 纵轴标题（逆时针旋转 90°）
  draw.content(P(24, 250), angle: 90deg,
    text(size: 7.16pt, fill: c-ink)[Vol. fraction oil phase [%]])

  // 横轴标题
  // Temperature [°C]：沿温度轴方向（约 +8°）
  draw.content(P(300, 487), angle: -7deg,
    text(size: 7.81pt, fill: c-ink)[Temperature [°C]], anchor: "center")
  // Surfactant Conc. [g g^-1]：沿浓度轴方向（约 -14°）
  draw.content(P(770, 459), angle: -14deg,
    text(size: 7.81pt, fill: c-ink)[
      Surfactant Conc. [g g#super[−1]]
    ], anchor: "center")

  // ================= 顶部标题 =================
  draw.content(P(448, 27),
    text(size: 9.11pt, fill: c-ink)[
      φ#sub[油相] = f (T, α = 0,5, γ, X = 0)
    ], anchor: "center")

  // ================= 两个圆角注释框与指向曲面的箭头 =================
  // 左框：T_Upper = f(α, γ, χ = 0)（位于左上方）
  draw.rect(P(173, 147), P(379, 188), radius: 8 * u, fill: white,
    stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.content(P(276, 168),
    text(size: 7.16pt, fill: c-ink)[T#sub[上] = f (α,γ,Y)], anchor: "center")
  // 箭头：从框右侧指向曲面左边界顶部
  draw.line(P(379, 167), P(440, 120), stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.line(P(440, 120), P(430, 125), P(440, 120), P(435, 131),
    stroke: stroke(paint: c-ink, thickness: 1pt))

  // 右框：Φ_Oil = f(α, γ, T)
  draw.rect(P(591, 145), P(809, 186), radius: 8 * u, fill: white,
    stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.content(P(700, 166),
    text(size: 7.16pt, fill: c-ink)[φ#sub[油相] = f (α,γ,Y,T)], anchor: "center")
  // 箭头：从框左侧指向曲面右边界
  draw.line(P(591, 167), P(560, 200), stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.line(P(560, 200), P(570, 198), P(560, 200), P(564, 190),
    stroke: stroke(paint: c-ink, thickness: 1pt))
})
