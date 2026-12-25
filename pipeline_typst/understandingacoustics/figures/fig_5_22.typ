// =====================================================================
// 图 5.22 —— 石英谐振器 6×4 模态族：静止态与 23 个振动模态（网格畸变示意）
// 原图：pipeline_typst/understandingacoustics/figures/fig_5_22.png（1120×1567 px）
// 每格为一个立方体表面网格在相应模态下的变形轮廓，下方标注模态名与频率。
// 变形场按模态类型（E/O、V/X/Y/Z、阶次 1～5）定性构造为三角函数位移。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1120
#let Hp = 1567
#let Wc = 14
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(15)
#let st = 0.8pt + ink

// 24 个格子的标注（行优先，6 行 × 4 列）
#let labels = (
  ("at rest", "EV-1 (3.296 MHz)", "ET-1 (4.213 MHz)", "EV-2 (4.005 MHz)"),
  ("OX-1 (5.234 MHz)", "OD-1 (5.389 MHz)", "OZ-1 (5.677 MHz)", "OZ-2 (6.146 MHz)"),
  ("EZ-1 (6.270 MHz)", "OD-2 (6.332 MHz)", "EX-2 (6.381 MHz)", "OZ-3 (6.450 MHz)"),
  ("OD-3 (6.898 MHz)", "OX-2 (6.918 MHz)", "EZ-2 (7.120 MHz)", "OD-4 (7.225 MHz)"),
  ("EV-3 (7.662 MHz)", "OD-5 (7.761 MHz)", "EZ-3 (7.861 MHz)", "EX-3 (7.896 MHz)"),
  ("EX-4 (8.162 MHz)", "EZ-4 (8.359 MHz)", "OY-3 (8.389 MHz)", "EZ-5 (8.494 MHz)"),
)

// 解码模态：返回 (even, axis, order)
#let decode(lbl) = {
  if lbl == "at rest" { (true, "R", 0) }
  else {
    let even = lbl.at(0) == "E"
    let axis = lbl.slice(1, 2)
    let order = int(lbl.at(3))
    (even, axis, order)
  }
}

// 位移场：对立方体坐标 (x,y,z)∈[-1,1]³ 施加模态位移
#let displace(pt, mode) = {
  let (x, y, z) = pt
  let (even, axis, k) = mode
  if axis == "R" { return (x, y, z) }
  let A = 0.42
  let trig(t) = if even { calc.sin(t) } else { calc.cos(t) }
  let px = calc.pi * (x + 1) / 2
  let py = calc.pi * (y + 1) / 2
  let pz = calc.pi * (z + 1) / 2
  if axis == "V" or axis == "Z" {
    let d = A * trig(k * px) * trig(k * py)
    let dz = A * trig(k * pz) * (0.4 + 0.6 * calc.sin(px))
    (x + 0.15 * d, y - 0.15 * d, z + 0.8 * d + 0.35 * dz)
  } else if axis == "X" {
    let dx = A * trig(k * pz) * calc.sin(py) + 0.25 * A * trig(k * px)
    (x + dx, y, z)
  } else if axis == "Y" {
    let dy = A * trig(k * pz) * calc.sin(px) + 0.25 * A * trig(k * py)
    (x, y + dy, z)
  } else if axis == "D" {
    // 对角/扭转类模态：绕体对角线的剪切变形
    let d = A * trig(k * px) * trig(k * py) * trig(k * pz)
    (x + 0.5 * d, y - 0.5 * d, z + 0.4 * d)
  } else {
    (x, y, z)
  }
}

// 绘制一个立方体表面网格（在模态位移后的变形网格）
#let panel(cx, cy, mode, s: 54) = {
  // 投影到屏幕像素：等轴测
  let proj(pt) = {
    let (x, y, z) = displace(pt, mode)
    (cx + (x - y) * 0.60 * s, cy - ((x + y) * 0.30 - z * 0.62) * s)
  }
  let nseg = 12
  let nline = 5
  // 六个面：固定某一坐标 ±1，沿另两个坐标画网格线
  for face in range(0, 6) {
    let fixaxis = calc.quo(face, 2)
    let fixval = if calc.rem(face, 2) == 0 { -1.0 } else { 1.0 }
    for dir in range(0, 2) {
      for li in range(0, nline + 1) {
        let lv = -1 + 2 * li / nline
        let pts = ()
        for i in range(0, nseg + 1) {
          let t = -1 + 2 * i / nseg
          let (a, b) = if dir == 0 { (lv, t) } else { (t, lv) }
          let p3 = if fixaxis == 0 {
            (fixval, a, b)
          } else if fixaxis == 1 {
            (a, fixval, b)
          } else {
            (a, b, fixval)
          }
          let q = proj(p3)
          pts.push(P(q.at(0), q.at(1)))
        }
        draw.line(..pts, stroke: st, smooth: true)
      }
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  for row in range(0, 6) {
    for col in range(0, 4) {
      let lbl = labels.at(row).at(col)
      let cx = 135 + col * 280
      let cy = 92 + row * 261
      let mode = decode(lbl)
      panel(cx, cy, mode)
      draw.content(P(cx, cy + 102), anchor: "center", text(size: 9.5pt)[#lbl])
    }
  }
})
