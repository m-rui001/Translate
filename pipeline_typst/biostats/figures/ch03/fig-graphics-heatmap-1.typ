// 图 3.41 —— 相对表达量的聚类热图（原图 1120×1120，ggplot 风格）
// 顶部/左侧为层次聚类树；顶部 4 行样本注释条（基因型、ScanDate、Embryonic.day、样本组）；
// 主体矩阵按行（基因）与列（样本）排列，蓝–白–红发散配色（-4..4）；右侧为各注释图例。
#import "/figures/_vec_common.typ": *
#let W = 1120
#let H = 1120
#let u = 11 / W

// 确定性伪随机
#let rnd(i, k) = {
  let x = calc.sin(i * 12.9898 + k * 78.233) * 43758.5453
  x - calc.floor(x)
}

// 发散色带：-4 蓝、0 白、4 红
#let divcol(v) = {
  let t = calc.max(-1.0, calc.min(1.0, v / 4.0))
  let r = if t >= 0 { 247 + (192 - 247) * t } else { 247 + (43 - 247) * (-t) }
  let g = if t >= 0 { 247 + (57 - 247) * t } else { 247 + (91 - 247) * (-t) }
  let b = if t >= 0 { 247 + (43 - 247) * t } else { 247 + (158 - 247) * (-t) }
  rgb(int(calc.round(r)), int(calc.round(g)), int(calc.round(b)))
}

#fig(W, H, u, P => {
  // ---------- 热图矩阵区域 ----------
  let mx0 = 150
  let mx1 = 955
  let my0 = 285
  let my1 = 1090
  let nr = 70
  let nc = 80
  let cw = (mx1 - mx0) / nc
  let ch = (my1 - my0) / nr
  for r in range(nr) {
    for c in range(nc) {
      // 构造块状结构 + 噪声：右上与左下偏红，其余偏蓝/白
      let base = (
        1.6 * calc.exp(-((r - 18) * (r - 18) / 180.0 + (c - 68) * (c - 68) / 150.0))
        + 1.5 * calc.exp(-((r - 62) * (r - 62) / 160.0 + (c - 10) * (c - 10) / 140.0))
        - 1.3 * calc.exp(-((r - 30) * (r - 30) / 500.0 + (c - 30) * (c - 30) / 500.0))
        - 1.2 * calc.exp(-((r - 60) * (r - 60) / 400.0 + (c - 65) * (c - 65) / 400.0))
      )
      let v = 2.2 * base + 2.8 * (rnd(r * 131 + c, 3) - 0.5)
      box(P, mx0 + c * cw, my0 + r * ch, mx0 + (c + 1) * cw + 0.25, my0 + (r + 1) * ch + 0.25, fill: divcol(calc.max(-4, calc.min(4, v))), paint: none)
    }
  }
  // ---------- 顶部列聚类树 ----------
  let ty = 172
  // 主干与分支
  seg(P, mx0, ty, mx1, ty, paint: black, sw: 1.2pt)
  for k in range(40) {
    let xx = mx0 + (k + 0.5) * (mx1 - mx0) / 40
    let depth = 18 + 48 * rnd(k, 9)
    seg(P, xx, ty, xx, ty - depth, paint: black, sw: 0.8pt)
    seg(P, xx - (mx1 - mx0) / 80, ty - depth, xx + (mx1 - mx0) / 80, ty - depth, paint: black, sw: 0.8pt)
    if calc.rem(k, 4) == 0 {
      seg(P, xx, ty - depth, xx, ty - depth - 16, paint: black, sw: 0.8pt)
    }
  }
  // ---------- 左侧行聚类树 ----------
  let tx = 128
  seg(P, tx, my0, tx, my1, paint: black, sw: 1.2pt)
  for k in range(50) {
    let yy = my0 + (k + 0.5) * (my1 - my0) / 50
    let depth = 12 + 44 * rnd(k, 17)
    seg(P, tx, yy, tx - depth, yy, paint: black, sw: 0.8pt)
    seg(P, tx - depth, yy - (my1 - my0) / 100, tx - depth, yy + (my1 - my0) / 100, paint: black, sw: 0.8pt)
  }
  // ---------- 顶部 4 行注释条 ----------
  let anns = (
    ("基因型", ((rgb("#2B8CBE"), 40), (rgb("#3FA34D"), 40))),
    ("ScanDate", ((rgb("#005A32"), 20), (rgb("#238B45"), 20), (rgb("#74C476"), 20), (rgb("#C7E9C0"), 20))),
    ("Embryonic.day", ((rgb("#08306B"), 26), (rgb("#2171B5"), 27), (rgb("#6BAED6"), 27))),
    ("样本组", ((rgb("#C4A5DE"), 10), (rgb("#F5B86A"), 10), (rgb("#A9C7E8"), 10), (rgb("#F0942B"), 10), (rgb("#B5D99C"), 10), (rgb("#4B8FC7"), 10), (rgb("#D73027"), 10), (rgb("#3FA34D"), 10))),
  )
  for (ai, (name, segs)) in anns.enumerate() {
    let yy = 188 + ai * 22
    let xx = mx0
    for (col, n) in segs {
      let w = (mx1 - mx0) * n / 80
      box(P, xx, yy, xx + w, yy + 18, fill: col, paint: none)
      xx += w
    }
    t(P, mx1 + 6, yy + 12, name, size: 8pt, anchor: "start")
  }
  // ---------- 右侧图例 ----------
  let lx = 1020
  let ly = 300
  // 基因型
  t(P, lx, ly, "基因型", size: 11pt, anchor: "start")
  box(P, lx, ly + 12, lx + 18, ly + 30, fill: rgb("#2B8CBE"))
  t(P, lx + 24, ly + 26, "WT", size: 8pt, anchor: "start")
  box(P, lx, ly + 40, lx + 18, ly + 58, fill: rgb("#3FA34D"))
  t(P, lx + 24, ly + 54, "FGF4-KO", size: 8pt, anchor: "start")
  // ScanDate
  let sy = ly + 95
  t(P, lx, sy, "ScanDate", size: 11pt, anchor: "start")
  for (i, (lab, col)) in (("2010-06-30", rgb("#A6DBA0")), ("2010-07-01", rgb("#5AAE61")), ("2010-07-02", rgb("#1B7837")), ("2010-09-16", rgb("#00441B")), ("2011-03-15", rgb("#C7EAE5")), ("2012-03-16", rgb("#7FCDBB")), ("2012-08-16", rgb("#41B6C4")), ("2013-03-05", rgb("#225EA8"))).enumerate() {
    let yy = sy + 14 + i * 21
    box(P, lx, yy, lx + 26, yy + 16, fill: col, paint: none)
    t(P, lx + 32, yy + 12, lab, size: 7.4pt, anchor: "start")
  }
  // Embryonic.day
  let ey = sy + 200
  t(P, lx, ey, "Embryonic.day", size: 11pt, anchor: "start")
  for (i, (lab, col)) in (("E3.25", rgb("#08306B")), ("E3.5", rgb("#2171B5")), ("E4.5", rgb("#6BAED6"))).enumerate() {
    let yy = ey + 14 + i * 21
    box(P, lx, yy, lx + 26, yy + 16, fill: col, paint: none)
    t(P, lx + 32, yy + 12, lab, size: 7.4pt, anchor: "start")
  }
  // 样本组
  let gy = ey + 100
  t(P, lx, gy, "样本组", size: 11pt, anchor: "start")
  for (i, (lab, col)) in (("E3.25", rgb("#C4A5DE")), ("E3.25 (FGF4-KO)", rgb("#F5B86A")), ("E3.5 (EPI)", rgb("#A9C7E8")), ("E3.5 (FGF4-KO)", rgb("#F0942B")), ("E3.5 (PE)", rgb("#B5D99C")), ("E4.5 (EPI)", rgb("#4B8FC7")), ("E4.5 (FGF4-KO)", rgb("#D73027")), ("E4.5 (PE)", rgb("#3FA34D"))).enumerate() {
    let yy = gy + 14 + i * 21
    box(P, lx, yy, lx + 26, yy + 16, fill: col, paint: none)
    t(P, lx + 32, yy + 12, lab, size: 7.2pt, anchor: "start")
  }
}, size: 8pt)
