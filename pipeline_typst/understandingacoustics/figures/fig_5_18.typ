// =====================================================================
// 图 5.18 —— 温度-频率三维网格曲面（左：频率 10^7～10^8；右：共振频率 500k～4500k）
// 原图：pipeline_typst/understandingacoustics/figures/fig_5_18.png（1111×535 px）
// 左图显示单一共振脊随温度降低而升高的曲面；右图显示四条脊线。
// 三维坐标为定性重建（网格面 + 墙面框）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1111
#let Hp = 535
#let Wc = 15
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

#let ink = luma(15)
#let st = 1.1pt + ink
#let thin = 0.7pt + luma(45%)
#let grid = 0.6pt + luma(60%)

// 三维投影：O 为左前角，U 频率方向、V 温度方向、W 竖直方向
#let make-proj(ox, oy, ux, uy, vx, vy, wz) = {
  ((a, b, h)) => (ox + a * ux + b * vx, oy + a * uy + b * vy - h * wz)
}

// 绘制四边框格墙（左后墙、右后墙、底面）
#let walls(proj, u0, u1, v0, v1, h0, h1, nu: 8, nv: 8) = {
  // 底面网格
  for i in range(0, nu + 1) {
    draw.line(P(..proj((u0 + (u1 - u0) * i / nu, v0, h0))), P(..proj((u0 + (u1 - u0) * i / nu, v1, h0))), stroke: grid)
  }
  for j in range(0, nv + 1) {
    draw.line(P(..proj((u0, v0 + (v1 - v0) * j / nv, h0))), P(..proj((u1, v0 + (v1 - v0) * j / nv, h0))), stroke: grid)
  }
  // 左墙（u=u0 平面）竖直网格
  for j in range(0, nv + 1) {
    let vv = v0 + (v1 - v0) * j / nv
    draw.line(P(..proj((u0, vv, h0))), P(..proj((u0, vv, h1))), stroke: grid)
  }
  for k in range(0, 6) {
    let hh = h0 + (h1 - h0) * k / 5
    draw.line(P(..proj((u0, v0, hh))), P(..proj((u0, v1, hh))), stroke: grid)
  }
  // 右墙（v=v1 平面）
  for i in range(0, nu + 1) {
    let uu = u0 + (u1 - u0) * i / nu
    draw.line(P(..proj((uu, v1, h0))), P(..proj((uu, v1, h1))), stroke: grid)
  }
  for k in range(0, 6) {
    let hh = h0 + (h1 - h0) * k / 5
    draw.line(P(..proj((u0, v1, hh))), P(..proj((u1, v1, hh))), stroke: grid)
  }
  // 外框加粗
  draw.line(P(..proj((u0, v0, h0))), P(..proj((u1, v0, h0))), P(..proj((u1, v1, h0))), P(..proj((u0, v1, h0))), close: true, stroke: st)
  draw.line(P(..proj((u0, v0, h0))), P(..proj((u0, v0, h1))), stroke: st)
  draw.line(P(..proj((u0, v1, h0))), P(..proj((u0, v1, h1))), stroke: st)
  draw.line(P(..proj((u0, v0, h1))), P(..proj((u0, v1, h1))), P(..proj((u1, v1, h1))), stroke: st)
  draw.line(P(..proj((u1, v0, h0))), P(..proj((u1, v0, h1))), stroke: st)
  draw.line(P(..proj((u1, v0, h1))), P(..proj((u1, v1, h1))), stroke: st)
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ================= 左图：频率 100～370 Hz，温度 270～370 K，Z 10^7～10^8 =================
  // 投影：O=(70,300)，频率方向 U=(185,135)，温度方向 V=(265,-80)，竖直 W=(0,-255)
  let pj1 = make-proj(70, 300, 185, 135, 265, -80, 255)
  let hmin = 10000000; let hmax = 100000000
  let z1(uu, vv) = hmin + (hmax - hmin) * calc.pow(vv, 1.6) * (0.92 + 0.08 * uu)
  walls(pj1, 0, 1, 0, 1, 0, 1, nu: 5, nv: 5)
  // 曲面（v 从前向后绘制以正确遮挡）
  let n = 14
  for iv in range(0, n) {
    let v0 = iv / n; let v1 = (iv + 1) / n
    for iu in range(0, n) {
      let u0 = iu / n; let u1 = (iu + 1) / n
      let pts = (
        P(..pj1((u0, v0, z1(u0, v0) / hmax))),
        P(..pj1((u1, v0, z1(u1, v0) / hmax))),
        P(..pj1((u1, v1, z1(u1, v1) / hmax))),
        P(..pj1((u0, v1, z1(u0, v1) / hmax))),
      )
      draw.line(..pts, close: true, fill: white, stroke: 0.8pt + luma(35%))
    }
  }
  // 侧面阴影（右端 u=1 处填充深灰）
  for iv in range(0, n) {
    let v0 = iv / n; let v1 = (iv + 1) / n
    let pts = (
      P(..pj1((1, v0, 0))),
      P(..pj1((1, v0, z1(1, v0) / hmax))),
      P(..pj1((1, v1, z1(1, v1) / hmax))),
      P(..pj1((1, v1, 0))),
    )
    draw.line(..pts, close: true, fill: luma(40%), stroke: 0.6pt + ink)
  }

  // Z 轴刻度（左右两侧，10^7 步进至 10^8）
  for k in range(1, 11) {
    let h = (k * 10000000 - hmin) / (hmax - hmin)
    let lp = pj1((0, 0, h))
    let rp = pj1((1, 1, h))
    draw.content(P(lp.at(0) - 10, lp.at(1)), anchor: "east", text(size: 6.8pt)[#(k * 10000000)])
    if k > 1 { draw.content(P(rp.at(0) + 8, rp.at(1)), anchor: "west", text(size: 6.8pt)[#(k * 10000000)]) }
  }
  // 频率轴刻度（100～370）
  for (i, lbl) in ((0, "100"), (1, "150"), (2, "200"), (3, "250"), (4, "300"), (5, "350"), (6, "370")) {
    let pt = pj1((i / 6, 0, 0))
    draw.content(P(pt.at(0) - 6, pt.at(1) + 8), anchor: "north-east", text(size: 7.5pt)[#lbl])
  }
  draw.content(P(176, 495), anchor: "center", text(size: 9pt)[频率 [Hz]])
  // 温度轴刻度（370→270 从右向左沿 V 方向）
  for k in range(0, 11) {
    let vv = k / 10
    let lbl = str(370 - k * 10)
    let pt = pj1((1, vv, 0))
    draw.content(P(pt.at(0) + 6, pt.at(1) + 8), anchor: "north-west", text(size: 7.5pt)[#lbl])
  }
  draw.content(P(395, 472), anchor: "center", text(size: 9pt)[温度 [K]])

  // ================= 右图：共振频率 500～3500 Hz，温度 270～370 K，Z 500k～4500k =================
  let pj2 = make-proj(650, 305, 185, 135, 250, -78, 250)
  let hmin2 = 500000; let hmax2 = 4500000
  let z2(uu, vv) = {
    // 四条共振脊，随温度升高（vv 减小）峰值下降、位置左移
    let s = 0
    for k in range(0, 4) {
      let pk = 0.14 + 0.24 * k + 0.04 * vv
      let wid = 0.035 + 0.01 * k
      let amp = 0.55 + 0.12 * k
      s = s + amp * calc.exp(-((uu - pk) / wid) * ((uu - pk) / wid))
    }
    let base = 0.05 + 0.10 * vv
    hmin2 + (s * (0.35 + 0.65 * vv) + base) / 1.3 * (hmax2 - hmin2)
  }
  walls(pj2, 0, 1, 0, 1, 0, 1, nu: 7, nv: 5)
  // 曲面：以 x 方向脊线幕帘方式绘制（v 从后往前）
  let m = 16
  for iv in range(0, m) {
    let v0 = iv / m; let v1 = (iv + 1) / m
    for iu in range(0, 24) {
      let u0 = iu / 24; let u1 = (iu + 1) / 24
      let pts = (
        P(..pj2((u0, v0, z2(u0, v0) / hmax2))),
        P(..pj2((u1, v0, z2(u1, v0) / hmax2))),
        P(..pj2((u1, v1, z2(u1, v1) / hmax2))),
        P(..pj2((u0, v1, z2(u0, v1) / hmax2))),
      )
      draw.line(..pts, close: true, fill: white, stroke: 0.6pt + luma(30%))
    }
  }
  // 右侧端面阴影
  for iv in range(0, m) {
    let v0 = iv / m; let v1 = (iv + 1) / m
    let pts = (
      P(..pj2((1, v0, 0))),
      P(..pj2((1, v0, z2(1, v0) / hmax2))),
      P(..pj2((1, v1, z2(1, v1) / hmax2))),
      P(..pj2((1, v1, 0))),
    )
    draw.line(..pts, close: true, fill: luma(55%), stroke: 0.6pt + ink)
  }

  // Z 轴刻度 500k～4500k
  for k in range(1, 10) {
    let val = k * 500000
    let h = (val - hmin2) / (hmax2 - hmin2)
    let lp = pj2((0, 0, h))
    let rp = pj2((1, 1, h))
    if k > 1 { draw.content(P(lp.at(0) - 10, lp.at(1)), anchor: "east", text(size: 6.8pt)[#val]) }
    draw.content(P(rp.at(0) + 8, rp.at(1)), anchor: "west", text(size: 6.8pt)[#val])
  }
  // 共振频率轴刻度 500～3500
  for k in range(0, 7) {
    let pt = pj2((k / 6, 0, 0))
    draw.content(P(pt.at(0) - 6, pt.at(1) + 8), anchor: "north-east", text(size: 7.5pt)[#(500 + k * 500)])
  }
  draw.content(P(760, 500), anchor: "center", text(size: 9pt)[共振频率 [Hz]])
  // 温度轴刻度
  for k in range(0, 11) {
    let vv = k / 10
    let pt = pj2((1, vv, 0))
    draw.content(P(pt.at(0) + 6, pt.at(1) + 8), anchor: "north-west", text(size: 7.5pt)[#(370 - k * 10)])
  }
  draw.content(P(960, 472), anchor: "center", text(size: 9pt)[温度（K）])
})
