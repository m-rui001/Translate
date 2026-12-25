// =====================================================================
// 图 4.77 —— 相体积分数 Φ 随温度与时间变化的三维曲面（两层曲面 + 色标）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_77.png（798×627 px）
//
// 内容：
//   * 三维坐标盒：横轴 Temperature [°C]（74–82，步长 2），
//     纵深轴 Time [min]（0–20，步长 10），竖轴 Rel. phase volume fraction Φ [%]（0–100）；
//   * 上层曲面：沿时间方向延伸的“沟槽”形曲面——温度轴两端（74、82°C 附近）
//     在 Φ≈100 的高位，中部（约 77–80°C）下凹到 Φ≈63；靠右后角回升到 100；
//   * 下层曲面：位于右后方的平顶“台地”（Φ≈23），左、前、右三侧斜坡降到 0；
//     前缘（Time=0）高度为 0；
//   * 右侧色标：0–40，刻度 0,5,…,40（自下而上）。
// 盒角点由原图线框实测；曲面为按原图轮廓/颜色反演后的解析近似（非描摹）；
// 网格以彩色小四边形填充模拟原图的高密度网格线外观。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 798
#set page(width: W * 1cm, height: 627 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.68pt, lang: "en")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#1A1A1A")

// ---------------------------------------------------------------------
// 透视近似：8 个盒角点在屏幕上的位置（左上原点，y 向下）
//   下标 (u, v, w)：u = 温度 0..1（74→82°C），v = 时间 0..1（0→20min），
//                    w = 高度 0..1（Φ 0→100%）
//   前/后、左/右角点均按原图线框实测（含透视缩进）。
// ---------------------------------------------------------------------
#let C000 = (116, 477) // 温度74, 时间0,  Φ0
#let C100 = (486, 534) // 温度82, 时间0,  Φ0
#let C110 = (630, 399) // 温度82, 时间20, Φ0
#let C010 = (267, 344) // 温度74, 时间20, Φ0
#let C001 = (116, 153)
#let C101 = (478, 210)
#let C111 = (630, 75)
#let C011 = (267, 19)

// 双线性插值（四点，按 u、v 权重）
#let bilin(p00, p10, p11, p01, uu, vv) = {
  let ax = p00.at(0) * (1 - uu) + p10.at(0) * uu
  let ay = p00.at(1) * (1 - uu) + p10.at(1) * uu
  let bx = p01.at(0) * (1 - uu) + p11.at(0) * uu
  let by = p01.at(1) * (1 - uu) + p11.at(1) * uu
  (ax * (1 - vv) + bx * vv, ay * (1 - vv) + by * vv)
}

// 三维 → 屏幕（三线性插值：底/顶双线性再按高度 w 混合）
#let proj(uu, vv, ww) = {
  let p0 = bilin(C000, C100, C110, C010, uu, vv)
  let p1 = bilin(C001, C101, C111, C011, uu, vv)
  let t = ww / 100
  (p0.at(0) * (1 - t) + p1.at(0) * t, p0.at(1) * (1 - t) + p1.at(1) * t)
}

// ---------------------------------------------------------------------
// 颜色映射（按原图色标逐点取色：0→深蓝，16→青，22→青绿，30→黄绿，36→黄）
// ---------------------------------------------------------------------
#let stops = (
  (0, (56, 70, 154)), (4, (62, 87, 168)), (8, (64, 103, 177)),
  (12, (68, 128, 194)), (14, (52, 152, 212)), (16, (0, 170, 224)),
  (18, (6, 185, 206)), (20, (37, 189, 184)), (22, (69, 191, 161)),
  (24, (84, 190, 138)), (26, (113, 192, 109)), (28, (144, 200, 84)),
  (30, (190, 190, 58)), (32, (231, 184, 61)), (34, (255, 192, 67)),
  (36, (247, 212, 58)), (38, (238, 232, 66)), (40, (234, 231, 56)),
)
#let cmap(c) = {
  let v = calc.clamp(c, 0, 40)
  let lo = stops.at(0)
  let hi = stops.at(stops.len() - 1)
  for i in range(stops.len() - 1) {
    let a = stops.at(i)
    let b = stops.at(i + 1)
    if v >= a.at(0) and v <= b.at(0) {
      lo = a
      hi = b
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

// 平滑阶跃：0..1
#let ss(x) = {
  let t = calc.clamp(x, 0, 1)
  t * t * (3 - 2 * t)
}

// 上层曲面高度（0..100）：沿 u（温度）的沟槽；左侧陡降、右侧缓升，
// 右侧靠后（v 大）处回升到 100（对应原图右后角贴顶）。
#let z-up(uu, vv) = {
  let left = ss((uu - 0.16) / 0.18)
  let ramp = 1 - 0.9 * ss((uu - 0.53) / 0.52)
  let vsh = 1 - ss((vv - 0.20) / 0.55) * ss((uu - 0.55) / 0.40)
  100 - 37 * left * ramp * vsh
}
// 上层颜色：高位平台（Φ=100）取色标 5 左右（原图深蓝），下凹到 Φ≈63 时饱和为黄（40）
#let c-up(uu, vv) = 5 + 1.08 * (100 - z-up(uu, vv))

// 下层曲面高度（0..100）：右后方平顶台地（Φ≈23），左/前/右三侧斜坡降到 0
#let z-low(uu, vv) = {
  let a1 = ss((uu - 0.02) / 0.28)
  let a2 = 1 - ss((uu - 0.72) / 0.20)
  let bv = ss(vv / 0.12)
  23 * a1 * a2 * bv
}
// 下层颜色：地面（Φ=0）深蓝，台地顶（Φ≈23）青绿
#let c-low(uu, vv) = 2 + 0.85 * z-low(uu, vv)

// 绘制曲面：逐小四边形填色（模拟原图高密度彩色网格），再叠细网格线
#let surface(zfun, cfun, nu: 26, nv: 20) = {
  for i in range(nu) {
    let u0 = i / nu
    let u1 = (i + 1) / nu
    for j in range(nv) {
      let v0 = j / nv
      let v1 = (j + 1) / nv
      let p00 = proj(u0, v0, zfun(u0, v0))
      let p10 = proj(u1, v0, zfun(u1, v0))
      let p11 = proj(u1, v1, zfun(u1, v1))
      let p01 = proj(u0, v1, zfun(u0, v1))
      let col = cmap(cfun((u0 + u1) / 2, (v0 + v1) / 2))
      draw.line(P(p00.at(0), p00.at(1)), P(p10.at(0), p10.at(1)), P(p11.at(0), p11.at(1)), P(p01.at(0), p01.at(1)), close: true, fill: col, stroke: (paint: col, thickness: 0.35pt))
    }
  }
  // 细白网格线：模拟原图高密度网格线的浅色缝隙质感
  let grid-paint = rgb("#FFFFFF").transparentize(55%)
  for i in range(nu + 1) {
    let uu = i / nu
    for j in range(nv) {
      let v0 = j / nv
      let v1 = (j + 1) / nv
      draw.line(P(..proj(uu, v0, zfun(uu, v0))), P(..proj(uu, v1, zfun(uu, v1))), stroke: (paint: grid-paint, thickness: 0.35pt))
    }
  }
  for j in range(nv + 1) {
    let vv = j / nv
    for i in range(nu) {
      let u0 = i / nu
      let u1 = (i + 1) / nu
      draw.line(P(..proj(u0, vv, zfun(u0, vv))), P(..proj(u1, vv, zfun(u1, vv))), stroke: (paint: grid-paint, thickness: 0.35pt))
    }
  }
}

#context canvas({
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(798, 627), fill: white, stroke: none)

  // ------------------- 背后参考线（虚线，会被曲面遮挡） -------------------
  // 底面后两条棱
  draw.line(P(116, 477), P(267, 344), stroke: (paint: c-ink, thickness: 0.8pt, dash: "dotted"))
  draw.line(P(267, 344), P(630, 399), stroke: (paint: c-ink, thickness: 0.8pt, dash: "dotted"))
  // Φ=50 的水平与竖参考虚线（左面 / 背面）
  draw.line(P(116, 315), P(267, 181.5), stroke: (paint: c-ink, thickness: 0.7pt, dash: "dotted"))
  draw.line(P(267, 181.5), P(630, 237), stroke: (paint: c-ink, thickness: 0.7pt, dash: "dotted"))
  draw.line(P(267, 181.5), P(267, 344), stroke: (paint: c-ink, thickness: 0.7pt, dash: "dotted"))
  // 背面竖向网格虚线（u = 0.25, 0.5, 0.75）
  for uu in (0.25, 0.5, 0.75) {
    let xt = 267 + (630 - 267) * uu
    let yt = 19 + (75 - 19) * uu
    let yb = 344 + (399 - 344) * uu
    draw.line(P(xt, yt), P(xt, yb), stroke: (paint: c-ink, thickness: 0.7pt, dash: "dotted"))
  }
  // 左面竖向网格虚线（v ≈ 0.4）
  draw.line(P(116 + 151 * 0.4, 153 - 134 * 0.4), P(116 + 151 * 0.4, 477 - 133 * 0.4), stroke: (paint: c-ink, thickness: 0.7pt, dash: "dotted"))

  // ------------------- 两层曲面 -------------------
  surface(z-low, c-low)
  surface(z-up, c-up)

  // ------------------- 坐标盒线框（画在曲面上方，与原图一致） -------------------
  // 顶面四条边
  draw.line(P(116, 153), P(267, 19), P(630, 75), P(478, 210), close: true, stroke: 0.9pt + c-ink)
  // 四条竖棱
  draw.line(P(116, 153), P(116, 477), stroke: 1.1pt + c-ink)
  draw.line(P(267, 19), P(267, 344), stroke: 0.9pt + c-ink)
  draw.line(P(630, 75), P(630, 399), stroke: 0.9pt + c-ink)
  draw.line(P(478, 210), P(486, 534), stroke: 0.9pt + c-ink)
  // 底面前棱（坐标轴）
  draw.line(P(116, 477), P(486, 534), P(630, 399), stroke: 1.1pt + c-ink)

  // ------------------- 刻度短线 -------------------
  // 温度轴：74..82（每 2°C）
  for k in range(5) {
    let uu = k / 4
    let px = 116 + 370 * uu
    let py = 477 + 57 * uu
    draw.line(P(px, py), P(px - 5, py + 9), stroke: 0.9pt + c-ink)
  }
  // 时间轴：0,10,20
  for k in range(3) {
    let vv = k / 2
    let px = 486 + 144 * vv
    let py = 534 - 135 * vv
    draw.line(P(px, py), P(px + 8, py + 7), stroke: 0.9pt + c-ink)
  }
  // Φ 轴刻度：0,50,100
  for yy in (153, 315, 477) {
    draw.line(P(116, yy), P(104, yy), stroke: 0.9pt + c-ink)
  }

  // ------------------- 轴刻度数字 -------------------
  // Φ 轴（原图位置略有错落，取实测中心）
  for (lab, xx, yy) in (("100", 65.5, 154), ("50", 75.5, 316), ("0", 85.5, 477)) {
    draw.content(P(xx, yy), anchor: "center", text(size: 8.35pt, fill: c-ink, lab))
  }
  // 温度轴
  for (lab, xx, yy) in (("74", 80, 513), ("76", 171.5, 527), ("78", 262.5, 541), ("80", 354, 555), ("82", 444, 569)) {
    draw.content(P(xx, yy), anchor: "center", text(size: 8.35pt, fill: c-ink, lab))
  }
  // 时间轴
  for (lab, xx, yy) in (("0", 506.5, 558), ("10", 587.5, 491), ("20", 665, 423)) {
    draw.content(P(xx, yy), anchor: "center", text(size: 8.35pt, fill: c-ink, lab))
  }

  // ------------------- 轴标题 -------------------
  draw.content(P(24, 282), anchor: "center", text(size: 8.35pt, fill: c-ink, rotate(-90deg, reflow: true)[Rel. phase volume fraction Φ [%]]))
  draw.content(P(332, 604), anchor: "center", text(size: 8.35pt, fill: c-ink)[Temperature [°C]])
  draw.content(P(606, 576), anchor: "center", text(size: 8.35pt, fill: c-ink)[Time [min]])

  // ------------------- 右侧色标（x 704–747，y 18–532） -------------------
  let cb = gradient.linear(
    rgb("#38469A"), rgb("#3E57A8"), rgb("#406FB6"), rgb("#1AA1DA"),
    rgb("#25BDB8"), rgb("#62BF7C"), rgb("#BEBE3A"), rgb("#FBCA3E"), rgb("#EAE738"),
    angle: -90deg,
  )
  draw.rect(P(704, 18), P(747, 532), fill: cb, stroke: none)
  // 色标数字（右侧，自下而上 0..40，间隔 64 px）
  for i in range(9) {
    let val = i * 5
    let yy = 536 - i * 64
    draw.content(P(758, yy), anchor: "west", text(size: 8.35pt, fill: c-ink, str(val)))
  }
})
