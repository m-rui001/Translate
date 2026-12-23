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
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

// 原图像素 → 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// ------------------------- 调色板 -------------------------
#let c-ink  = rgb("#221F20") // 文字、坐标轴、黑色边界曲线
#let c-grid = rgb("#9AA6C8") // 底面网格线
#let c-axis = rgb("#666666") // 坐标轴与刻度（灰黑）

// ------------------------- 三维投影几何 -------------------------
// 底面（z=0）平行四边形四角：
//   A: T=95, s=最大（前左）  B: T=65（前中）  C: s=最小（右后）  D: 后左
#let A = (72, 398)
#let B = (470, 452)
#let C = (880, 350)
#let D = (482, 296)
// 参数域 (uu, vv) ∈ [0,1]² 映射到底面上一点（底面网格用）
#let base(uu, vv) = (
  A.at(0) + uu * (B.at(0) - A.at(0)) + vv * (C.at(0) - B.at(0)),
  A.at(1) + uu * (B.at(1) - A.at(1)) + vv * (C.at(1) - B.at(1)),
)
// 曲面的局部投影基底（贴合底面、位于其中央）：原点 + T 方向 + 浓度方向
#let O = (300, 400)
#let eT = (320, 40)   // 沿温度方向（T 升高 → 向右下）
#let eS = (130, -95) // 沿浓度方向（向后 → 向右上）
// 曲面的参数范围：T 方向 uu ∈ [0.30, 0.95]，s 方向 vv ∈ [0.0, 1.0]
#let u0 = 0.15
#let u1 = 0.98
#let v0 = 0.0
#let v1 = 1.0
// 最大高度（原图像素，对应 Φ ≈ 58%）
#let HMAX = 300

// 高度剖面：S(uu) —— 在 T_upper（uu≈0.58）处陡升，平台后在 T_lower（uu≈0.78）处陡降
#let profile(uu) = {
  let up = 0.55 // T_upper 对应参数
  let lo = 0.80 // T_lower 对应参数
  if uu < 0.15 {
    0.0
  } else if uu < up {
    let t = (uu - 0.15) / (up - 0.15)
    0.5 * (1 - calc.cos(calc.pi * t))
  } else if uu < lo {
    0.94 + 0.06 * calc.sin(calc.pi * (uu - up) / (lo - up))
  } else if uu < 0.98 {
    let t = (uu - lo) / (0.98 - lo)
    0.97 * 0.5 * (1 + calc.cos(calc.pi * t))
  } else {
    0.0
  }
}
// 曲面上一点：局部底面投影 - 高度（同时沿浓度方向线性下降，形成向右后方倾斜的曲面）
#let surf(uu, vv) = {
  let bx = O.at(0) + uu * eT.at(0) + vv * eS.at(0)
  let by = O.at(1) + uu * eT.at(1) + vv * eS.at(1)
  let h = HMAX * profile(uu) * (0.50 + 0.40 * vv)
  (bx, by - h)
}
// 高度对应的填充色（由低到高：蓝 → 青 → 绿 → 黄 → 橙）
#let hcol(t) = {
  if t < 0.06 { rgb("#6C8FD6") }
  else if t < 0.28 { rgb("#5BB8E0") }
  else if t < 0.55 { rgb("#8FD08A") }
  else if t < 0.80 { rgb("#F5D46B") }
  else { rgb("#F2B33D") }
}

// ------------------------- 坐标轴刻度 -------------------------
// 温度刻度：T=95 → A，T=65 → B
#let tpos(T) = {
  let uu = (95 - T) / 32
  (A.at(0) + uu * (B.at(0) - A.at(0)), A.at(1) + uu * (B.at(1) - A.at(1)))
}
// 表面活性剂刻度：s=0.10 → B，s=0.05 → C（底边延伸至 0.05 处）
#let spos(s) = {
  let vv = 0.21 + (0.10 - s) / 0.04 * 0.74
  (B.at(0) + vv * (C.at(0) - B.at(0)), B.at(1) + vv * (C.at(1) - B.at(1)))
}
// 左轴（Vol. Fraction of Phase [%]）：0 → y=330，每 10 % 对应 34 px
#let zpos(z) = 330 - z * 3.4

// =====================================================================
#canvas({
  // 白色底板固定整页边界
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 底面（z = 0）网格平面 =================
  // 底面填白并画边界
  draw.line(P(..A), P(..B), P(..C), P(..D), close: true,
    fill: rgb("#FBFBFE"), stroke: stroke(paint: c-grid, thickness: 0.9pt))
  // 网格线：沿温度方向 15 条（uu = 0..1），沿浓度方向 10 条（vv = 0..1）
  for k in range(1, 15) {
    let uu = k / 14
    draw.line(P(..base(uu, 0)), P(..base(uu, 1)),
      stroke: stroke(paint: c-grid, thickness: 0.6pt))
  }
  for k in range(1, 10) {
    let vv = k / 10
    draw.line(P(..base(0, vv)), P(..base(1, vv)),
      stroke: stroke(paint: c-grid, thickness: 0.6pt))
  }

  // ================= 三维曲面（四边形网格着色 + 细线框） =================
  let nu = 36
  let nv = 12
  // 先填充每个小四边形的颜色（按高度分色）
  for i in range(0, nu) {
    for j in range(0, nv) {
      let ua = u0 + (u1 - u0) * i / nu
      let ub = u0 + (u1 - u0) * (i + 1) / nu
      let va = v0 + (v1 - v0) * j / nv
      let vb = v0 + (v1 - v0) * (j + 1) / nv
      let p1 = surf(ua, va)
      let p2 = surf(ub, va)
      let p3 = surf(ub, vb)
      let p4 = surf(ua, vb)
      let hh = profile((ua + ub) / 2) * (0.50 + 0.40 * (va + vb) / 2)
      // 高度为零处不填色（透出底面网格）
      if profile((ua + ub) / 2) > 0.01 {
        draw.line(P(..p1), P(..p2), P(..p3), P(..p4), close: true,
          fill: hcol(hh), stroke: none)
      }
    }
  }
  // 再画线框：沿温度方向（每 1 格）+ 沿浓度方向（每 2 格）
  for i in range(0, nu + 1) {
    let uu = u0 + (u1 - u0) * i / nu
    let pts = ()
    for j in range(0, nv + 1) {
      let vv = v0 + (v1 - v0) * j / nv
      pts.push(P(..surf(uu, vv)))
    }
    draw.line(..pts, stroke: stroke(paint: rgb("#4C6FA8"), thickness: 0.45pt))
  }
  for j in range(0, nv + 1, step: 2) {
    let vv = v0 + (v1 - v0) * j / nv
    let pts = ()
    for i in range(0, nu + 1) {
      let uu = u0 + (u1 - u0) * i / nu
      pts.push(P(..surf(uu, vv)))
    }
    draw.line(..pts, stroke: stroke(paint: rgb("#4C6FA8"), thickness: 0.45pt))
  }

  // ================= 两条分相边界（粗黑线） =================
  // T_Upper：uu = 0.55 处沿 vv 的曲线（从前面到后面）
  {
    let pts = ()
    for j in range(0, nv + 1) {
      let vv = v0 + (v1 - v0) * j / nv
      pts.push(P(..surf(0.55, vv)))
    }
    draw.line(..pts, stroke: stroke(paint: c-ink, thickness: 2.6pt, join: "round"))
  }
  // T_lower：uu = 0.80 处沿 vv 的曲线（从前面到后面）
  {
    let pts = ()
    for j in range(0, nv + 1) {
      let vv = v0 + (v1 - v0) * j / nv
      pts.push(P(..surf(0.80, vv)))
    }
    draw.line(..pts, stroke: stroke(paint: c-ink, thickness: 2.6pt, join: "round"))
  }

  // ================= 前沿垂线（虚线）与 T_upper / T_lower 标注 =================
  // T_Upper 前沿（uu=0.58, vv=0）处向下的虚线
  {
    let p = surf(0.55, 0)
    draw.line(P(p.at(0), p.at(1)), P(p.at(0), p.at(1) + 175),
      stroke: stroke(paint: c-ink, thickness: 1.2pt, dash: (5pt, 3pt)))
  }
  // T_lower 前沿（uu=0.78, vv=0）处向下的虚线
  {
    let p = surf(0.80, 0)
    draw.line(P(p.at(0), p.at(1)), P(p.at(0), p.at(1) + 175),
      stroke: stroke(paint: c-ink, thickness: 1.2pt, dash: (5pt, 3pt)))
  }
  draw.content(P(396, 394), text(size: 12pt, fill: c-ink)[T#sub[upper]], anchor: "center")
  draw.content(P(555, 419), text(size: 12pt, fill: c-ink)[T#sub[lower]], anchor: "center")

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
  // 温度轴（A → B）：轴线 + 每 5 °C 刻度
  draw.line(P(..A), P(..B), stroke: stroke(paint: c-axis, thickness: 1.2pt))
  for T in (95, 90, 85, 80, 75, 70, 65) {
    let p = tpos(T)
    draw.line(P(p.at(0), p.at(1)), P(p.at(0) - 5, p.at(1) + 13),
      stroke: stroke(paint: c-axis, thickness: 1pt))
    draw.content(P(p.at(0) + 1, p.at(1) + 22), text(size: 12pt, fill: c-ink)[#T],
      anchor: "center")
  }
  // 表面活性剂轴（B → C 延伸线）：轴线 + 刻度 0.1 ~ 0.06
  let Cext = (C.at(0) + 35, C.at(1) - 9)
  draw.line(P(..B), P(..Cext), stroke: stroke(paint: c-axis, thickness: 1.2pt))
  for (s, lab) in ((0.1, "0.1"), (0.09, "0.09"), (0.08, "0.08"), (0.07, "0.07"), (0.06, "0.06")) {
    let p = spos(s)
    draw.line(P(p.at(0), p.at(1)), P(p.at(0) + 6, p.at(1) + 15),
      stroke: stroke(paint: c-axis, thickness: 1pt))
    draw.content(P(p.at(0) + 12, p.at(1) - 6), text(size: 12pt, fill: c-ink)[#lab],
      anchor: "west")
  }

  // 纵轴（Vol. Fraction of Phase [%]）：竖轴 + 刻度 + 数字
  draw.line(P(70, 405), P(70, 118), stroke: stroke(paint: c-axis, thickness: 1.2pt))
  for z in range(-10, 61, step: 10) {
    let py = zpos(z)
    draw.line(P(70, py), P(82, py), stroke: stroke(paint: c-axis, thickness: 1pt))
    draw.content(P(86, py), text(size: 12pt, fill: c-ink)[#z], anchor: "west")
  }
  // 纵轴标题（逆时针旋转 90°）
  draw.content(P(24, 232), angle: 90deg,
    text(size: 12pt, fill: c-ink)[Vol. fraction oil phase [%]])

  // 横轴标题
  // Temperature [°C]：沿温度轴方向（约 +8°）
  draw.content(P(232, 482), angle: -7deg,
    text(size: 13pt, fill: c-ink)[Temperature [°C]], anchor: "center")
  // Surfactant Conc. [g g^-1]：沿浓度轴方向（约 -14°）
  draw.content(P(780, 472), angle: -14deg,
    text(size: 13pt, fill: c-ink)[
      Surfactant Conc. [g g#super[−1]]
    ], anchor: "center")

  // ================= 顶部标题 =================
  draw.content(P(448, 27),
    text(size: 14pt, fill: c-ink)[
      ϕ#sub[Oil] = f (T, α = 0,5, γ, X = 0)
    ], anchor: "center")

  // ================= 两个圆角注释框与指向曲面的箭头 =================
  // 左框：T_Upper = f(α, γ, χ = 0)（位于左上方）
  draw.rect(P(173, 147), P(379, 188), radius: 8 * u, fill: white,
    stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.content(P(276, 168),
    text(size: 12pt, fill: c-ink)[T#sub[Upper] = f (α,γ,Y)], anchor: "center")
  // 箭头：从框右侧指向曲面左边界顶部
  draw.line(P(379, 167), P(440, 120), stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.line(P(440, 120), P(430, 125), P(440, 120), P(435, 131),
    stroke: stroke(paint: c-ink, thickness: 1pt))

  // 右框：Φ_Oil = f(α, γ, T)
  draw.rect(P(591, 145), P(809, 186), radius: 8 * u, fill: white,
    stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.content(P(700, 166),
    text(size: 12pt, fill: c-ink)[Φ#sub[Oil] = f (α,γ,Y,T)], anchor: "center")
  // 箭头：从框左侧指向曲面右边界
  draw.line(P(591, 167), P(560, 200), stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.line(P(560, 200), P(570, 198), P(560, 200), P(564, 190),
    stroke: stroke(paint: c-ink, thickness: 1pt))
})
