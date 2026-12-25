// =====================================================================
// 图 4.1 —— 四个森林生态系统 C/N/阳离子 库与通量比较
//   (a) DOUGLAS FIR SITE (PACIFIC NORTHWEST)
//   (b) SOUTHERN HARDWOOD SITE (COWEETA, NC)
//   (c) NORTHERN NEW ENGLAND RED SPRUCE SITE (BEAR BROOK, ME)
//   (d) SOUTHERN LOBLOLLY PINE SITE (DUKE, NC)
// 原图：figures/fig_4_1.png（1514×1743 px）
// 每个分图：降水输入、地上生物量、凋落物（LITTERFALL）、T-FALL+S-FLOW、
//   枯死木（DEAD WOOD）、O 层土壤溶液/总库、矿质层总库、地下生物量、
//   下层矿质土溶液；数值为 (C/N/阳离子) 三组分。灰色=FLUX，深蓝=POOLS。
// 注：树木/根系/凋落物盒/雨滴为简化矢量示意，文字与数据全部保留。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1514
#let H = 1743
#let u = 16.0 / W
#set page(width: 16.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let ell(x, y, rx, ry, fill) = draw.circle(P(x, y), radius: ((rx + ry) / 2) * u, fill: fill, stroke: none)

#let poly(..pts, fill: none, stroke: none) = draw.line(..pts, close: true, fill: fill, stroke: stroke)
#let ink = rgb("#1a1a1a")
#let gray = rgb("#8a8a8a")
#let navy = rgb("#1a3a5a")
#let grn = rgb("#3a6a4a")
#let brn = rgb("#6a5a4a")

#let T(x, y, body, anchor: "west", fill: gray, size: 7pt, weight: "regular", angle: 0deg) = {
  let c = text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body)
  if angle != 0deg { c = rotate(angle, origin: center, reflow: true, c) }
  draw.content(P(x, y), anchor: anchor, c)
}
#let dots(x, y, n: 3, col: rgb("#2a5ab0")) = {
  for i in range(n) {
    draw.circle(P(x - i * 8, y - i * 5), radius: 3 * u, fill: col, stroke: none)
  }
}
// 简化针叶树（层叠三角形）
#let fir(cx, base, h, col: grn) = {
  let w = h * 0.42
  draw.line(P(cx, base), P(cx, base - h * 0.25), stroke: (paint: brn, thickness: 4pt))
  for i in range(4) {
    let yy = base - h * 0.18 - i * h * 0.19
    let ww = w * (1 - i * 0.16)
    poly(P(cx - ww, yy), P(cx, yy - h * 0.30), P(cx + ww, yy), fill: col, stroke: none)
  }
}
// 简化阔叶树（圆形树冠）
#let broad(cx, base, h, col: grn) = {
  draw.line(P(cx, base), P(cx, base - h * 0.45), stroke: (paint: brn, thickness: 4pt))
  draw.circle(P(cx, base - h * 0.68), radius: h * 0.27 * u, fill: col, stroke: none)
  draw.circle(P(cx - h * 0.18, base - h * 0.55), radius: h * 0.19 * u, fill: col, stroke: none)
  draw.circle(P(cx + h * 0.18, base - h * 0.55), radius: h * 0.19 * u, fill: col, stroke: none)
}
// 简化松树（高干 + 上部小簇）
#let pine(cx, base, h, col: grn) = {
  draw.line(P(cx, base), P(cx, base - h * 0.85), stroke: (paint: brn, thickness: 3.5pt))
  for i in range(4) {
    let yy = base - h * 0.55 - i * h * 0.11
    let ww = h * (0.22 - i * 0.03)
    ell(cx, yy, ww, h * 0.05, col)
  }
}
// 简化根系
#let roots(cx, top, span, depth, col: brn) = {
  for k in (-2, -1, 0, 1, 2) {
    let ex = cx + k * span * 0.42
    let ey = top + depth * (0.6 + 0.25 * calc.abs(k))
    draw.line(P(cx, top), P(ex, ey), stroke: (paint: col, thickness: 2.2pt))
    draw.line(P(cx + k * span * 0.2, top + depth * 0.45), P(ex - k * 12, ey + 24), stroke: (paint: col, thickness: 1.4pt))
  }
}
// 弃置枯木
#let deadwood(x, y) = {
  poly(P(x - 14, y + 5), P(x + 10, y - 4), P(x + 14, y + 2), P(x - 10, y + 11), fill: brn, stroke: (paint: ink, thickness: 0.6pt))
}
// 水滴输入符号
#let raindrops(x, y, n: 4) = {
  for i in range(n) {
    let px = x + i * 16
    draw.line(P(px, y - 10), P(px - 3, y + 2), stroke: (paint: rgb("#3a6ab0"), thickness: 1.6pt))
    draw.circle(P(px - 4, y + 5), radius: 2.6 * u, fill: rgb("#3a6ab0"), stroke: none)
  }
}
// 凋落物盒（内含简化叶/针）
#let litterbox(x, y, kind) = {
  draw.rect(P(x, y), P(x + 74, y + 66), stroke: (paint: ink, thickness: 1.6pt), fill: white)
  if kind == "needle" {
    for k in range(5) {
      draw.line(P(x + 14 + k * 11, y + 14), P(x + 6 + k * 11, y + 50), stroke: (paint: rgb("#4a6a2a"), thickness: 1.6pt))
    }
  } else if kind == "leaf" {
    poly(P(x + 18, y + 46), P(x + 34, y + 16), P(x + 56, y + 26), P(x + 40, y + 52), fill: rgb("#a05a2a"), stroke: none)
    draw.line(P(x + 22, y + 46), P(x + 52, y + 24), stroke: (paint: ink, thickness: 0.8pt))
  } else {
    for k in range(6) {
      draw.line(P(x + 10 + k * 9, y + 12), P(x + 34, y + 40 + k * 3), stroke: (paint: rgb("#3a5a2a"), thickness: 1.5pt))
    }
  }
}
// 竖直双向箭头（土壤溶液）
#let varrow(x, y1, y2, double: false, col: gray) = {
  let mk = if double { (start: "stealth", end: "stealth", scale: 0.5, fill: col) } else { (end: "stealth", scale: 0.6, fill: col) }
  draw.line(P(x, y1), P(x, y2), stroke: (paint: col, thickness: 1.4pt), mark: mk)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 通用分图绘制 =================
  // 参数：x0 左缘, y0 顶缘, tree 种类, lf 凋落物类型, 数据与文字位置偏移
  let panel(x0, y0, tree, lf, precip, above, lfval, tfall, dead, ohor, ohor_tot, min_tot, below, lower, site, loc) = {
    // 分图框与横向分隔线
    let xr = x0 + 698
    draw.rect(P(x0, y0), P(xr, y0 + 688), stroke: (paint: ink, thickness: 2.0pt))
    draw.line(P(x0, y0 + 415), P(xr, y0 + 415), stroke: (paint: ink, thickness: 1.8pt))
    draw.line(P(x0, y0 + 483), P(xr, y0 + 483), stroke: (paint: ink, thickness: 1.8pt))
    // 森林地面线
    draw.line(P(x0 + 10, y0 + 360), P(xr - 10, y0 + 360), stroke: (paint: ink, thickness: 1.2pt))
    // 树木与根系
    let tcx = x0 + 330
    if tree == "fir" { fir(tcx, y0 + 360, 300) }
    if tree == "broad" { broad(tcx, y0 + 360, 300) }
    if tree == "spruce" { fir(tcx - 20, y0 + 360, 270, col: rgb("#254a32")); fir(tcx + 70, y0 + 360, 220, col: rgb("#2f5a3a")) }
    if tree == "pine" { pine(tcx, y0 + 360, 290) }
    roots(tcx, y0 + 360, 210, 80, col: brn)
    // 文字与数据（全部位于左/右侧固定栏）
    T(x0 + 46, y0 + 22, [降水], size: 7pt)
    T(x0 + 46, y0 + 44, precip, size: 7pt)
    raindrops(x0 + 160, y0 + 55)
    T(x0 + 405, y0 + 20, [地上], size: 7pt)
    T(x0 + 405, y0 + 40, [生物量], size: 7pt)
    T(x0 + 405, y0 + 60, above, size: 7pt)
    draw.line(P(x0 + 385, y0 + 105), P(x0 + 345, y0 + 88), stroke: (paint: navy, thickness: 1.4pt), mark: (end: "stealth", scale: 0.6, fill: navy))
    litterbox(x0 + 28, y0 + 148, lf)
    T(x0 + 46, y0 + 118, [凋落物], size: 7pt)
    T(x0 + 46, y0 + 138, lfval, size: 7pt)
    T(x0 + 62, y0 + 258, [穿透雨 + 树干流], size: 7pt)
    T(x0 + 62, y0 + 280, tfall, size: 7pt)
    raindrops(x0 + 180, y0 + 290)
    deadwood(x0 + 360, y0 + 318)
    draw.circle(P(x0 + 360, y0 + 332), radius: 4 * u, fill: gray, stroke: none)
    T(x0 + 405, y0 + 270, [枯死木], size: 7pt)
    T(x0 + 405, y0 + 292, dead, size: 7pt)
    // O 层与矿质层
    draw.rect(P(x0 + 25, y0 + 383), P(x0 + 175, y0 + 462), stroke: (paint: ink, thickness: 1.4pt), fill: white)
    T(x0 + 40, y0 + 400, [O 层土壤溶液], size: 6.6pt)
    T(x0 + 40, y0 + 422, ohor, size: 6.8pt)
    varrow(x0 + 148, y0 + 455, y0 + 490)
    T(x0 + 405, y0 + 382, [O 层总量], size: 7pt)
    T(x0 + 405, y0 + 404, ohor_tot, size: 7pt)
    T(x0 + 405, y0 + 445, [矿质层总量], size: 7pt)
    T(x0 + 405, y0 + 468, min_tot, size: 7pt)
    // 地下
    draw.rect(P(x0 + 25, y0 + 548), P(x0 + 175, y0 + 648), stroke: (paint: ink, thickness: 1.4pt), fill: white)
    T(x0 + 38, y0 + 564, [下层矿质土], size: 6.6pt)
    T(x0 + 38, y0 + 584, [土壤溶液], size: 6.6pt)
    T(x0 + 52, y0 + 608, lower, size: 6.8pt)
    varrow(x0 + 150, y0 + 505, y0 + 675, double: true)
    T(x0 + 405, y0 + 548, [地下], size: 7pt)
    T(x0 + 405, y0 + 568, [生物量], size: 7pt)
    T(x0 + 405, y0 + 590, below, size: 7pt)
    draw.line(P(x0 + 370, y0 + 600), P(x0 + 332, y0 + 588), stroke: (paint: navy, thickness: 1.4pt), mark: (end: "stealth", scale: 0.6, fill: navy))
    // 图例
    draw.rect(P(x0 + 60, y0 + 720), P(x0 + 78, y0 + 738), fill: gray, stroke: none)
    T(x0 + 86, y0 + 735, [通量], size: 7.5pt, fill: ink)
    draw.rect(P(x0 + 400, y0 + 720), P(x0 + 418, y0 + 738), fill: navy, stroke: none)
    T(x0 + 426, y0 + 735, [库], size: 7.5pt, fill: ink)
    // 站点名
    T(x0 + 330, y0 + 775, site, anchor: "center", fill: ink, size: 8.4pt, weight: "bold")
    T(x0 + 330, y0 + 800, loc, anchor: "center", fill: gray, size: 8pt)
  }

  // ================= 分图 (a) =================
  panel(7, 5, "fir", "needle",
    [(3.3/-3.5)], [(339/43/249)], [(14.8/2.1/15.4)], [(0.9/0.2/4.7)], [(84/7/45)],
    [(0.1/0.3/35.7)], [(379/31/227)], [(1320/286/1609)], [(43/8/68)], [(0.1/0.3/35.7)],
    [花旗松林样地], [(太平洋西北部)])
  // ================= 分图 (b) =================
  panel(762, 5, "broad", "leaf",
    [(2.9/0.2/1.7)], [(591/34/881)], [(36.4/2.1/37.5)], [(1.6/0.4/9.0)], [(245/31/312)],
    [(1.0/0.6/28.4)], [(245/31/312)], [(1200/623/6000)], [(434/40/278)], [(0.0/0.1/0.6)],
    [南部硬木林样地], [(北卡罗来纳州库威塔)])
  // ================= 分图 (c) =================
  panel(7, 877, "spruce", "needle",
    [(4.8/-1.8)], [(466/66/460)], [(12.2/1.2/14.8)], [(1.2/-/3.0)], [(2/1/6)],
    [(-/-/-)], [(1123/88/374)], [(-/-/-)], [(95/22/27)], [(-/-/-)],
    [新英格兰北部红云杉林样地], [(缅因州贝尔布鲁克)])
  // ================= 分图 (d) =================
  panel(762, 877, "pine", "pine",
    [(8.3/0.03/6.9)], [(205.4/26.1/128.3)], [(18.7/6.2/15.3)], [(5.9/-/8.5)], [(0/0/0)],
    [(-/-/-)], [(450/71/145)], [(829/604/1178)], [(29/6/19)], [(-/-/-)],
    [南部火炬松林样地], [(北卡罗来纳州杜克)])
})
