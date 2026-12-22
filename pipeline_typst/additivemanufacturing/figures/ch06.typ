// ============================================================
// 第 6 章插图(CeTZ 重绘部分)
// ============================================================
#import "common.typ": *

// ---------- 图 6.4 预计可生产零件数量与模具类型及材料类别的关系 ----------
#let fig-6-4() = canvas(length: 1.12cm, {
  // 坐标区:x: A-D -> 0..4; y: log10(parts) 10..10000 -> 0..6
  let xp(k) = k * 1.0 + 0.75
  let yp(v) = 0.55 + (calc.log(v / 10, base: 10)) * 1.05
  // 网格与 y 轴刻度
  for (v, lab) in ((10, "10"), (100, "100"), (1000, "1 000"), (10000, "10 000")) {
    lin((0.75, yp(v)), (4.7, yp(v)), stroke: 0.35pt + luma(190), dashed: true)
    lbl(0.62, yp(v), lab, size: 6.4pt, anchor: "east")
  }
  arr((0.75, 0.4), (0.75, yp(10000) + 0.1), stroke: 0.7pt + ink)
  arr((0.75, 0.4), (4.85, 0.4), stroke: 0.7pt + ink)
  draw.content((0.02, yp(10000) / 2), rotate(-90deg, reflow: false, text(size: 7pt, fill: ink, [预计零件数量])), anchor: "center")
  for (i, k) in ("A", "B", "C", "D").enumerate() {
    lbl(xp(i), 0.18, k, size: 7pt)
  }
  lbl(2.7, -0.12, [材料类别], size: 7pt)
  // 各区域的上下边界(按 A,B,C,D 四点)
  let base = (10, 10, 10, 10)
  let cPoly = (35, 14, 10, 10)
  let cCast = (280, 420, 110, 40)
  let cDmls = (2200, 2800, 800, 250)
  let cSteel = (10000, 10000, 6500, 4000)
  let area(lo, hi, fill) = {
    let top = ()
    let bot = ()
    for i in range(4) {
      top.push((xp(i), yp(hi.at(i))))
      bot.push((xp(i), yp(lo.at(i))))
    }
    bot = bot.rev()
    draw.line(..top, ..bot, close: true, fill: fill, stroke: 0.3pt + white)
  }
  area(base, cPoly, rgb("#4a4a4a"))
  area(cPoly, cCast, rgb("#c0392b"))
  area(cCast, cDmls, rgb("#a8c62a"))
  area(cDmls, cSteel, rgb("#f08a00"))
  // 标签
  lbl(xp(0) + 0.42, (yp(10) + yp(30)) / 2, [PolyJet], size: 6.2pt, fill: white)
  lbl(xp(0) + 0.42, (yp(40) + yp(250)) / 2, [铸造树脂], size: 6.2pt, fill: white)
  lbl(xp(0) + 0.42, (yp(450) + yp(1700)) / 2, [DMLS], size: 6.2pt, fill: white)
  lbl(xp(0) + 0.42, (yp(3000) + yp(8500)) / 2, [钢/铝], size: 6.2pt, fill: white)
})

// 饼图:扇区
#let sector(cx, cy, r, a0, a1, fill, stroke: 0.5pt + white) = {
  let pts = ((cx, cy),)
  let n = calc.max(6, int((a1 - a0) / 4))
  for i in range(n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * PI / 180
    pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

#let pie-chart(slices) = canvas(length: 1.1cm, {
  let cx = 1.35
  let cy = 1.35
  let r = 1.1
  let a = 90
  let cols = (rgb("#7b3f99"), rgb("#3a78c2"), rgb("#3fa34d"), rgb("#e8a33d"), rgb("#c0392b"), rgb("#7f8c8d"))
  for (i, s) in slices.enumerate() {
    let span = s.at(0) * 360 / 100
    sector(cx, cy, r, a, a + span, cols.at(i))
    if s.at(0) >= 8 {
      let mid = (a + span / 2) * PI / 180
      lbl(cx + r * 0.62 * calc.cos(mid), cy + r * 0.62 * calc.sin(mid), s.at(1), size: 7pt, fill: white)
    }
    a += span
  }
  let y = 0.28
  for (i, s) in slices.enumerate() {
    draw.rect((2.85, y), (3.05, y + 0.2), fill: cols.at(i), stroke: none)
    lbl(3.16, y + 0.1, [#s.at(1): #s.at(2)], size: 7pt, anchor: "west")
    y += 0.42
  }
})

// ---------- 图 6.25 注塑循环时间分析 ----------
#let fig-6-25() = pie-chart(
  ((70, "70%", [模制品冷却时间]), (10, "10%", [合模]), (5, "5%", [喷嘴前移]), (5, "5%", [模具充填与保压]), (10, "10%", [开模/顶出模制品])),
)

// ---------- 图 6.26 影响注塑件质量的因素 ----------
#let fig-6-26() = pie-chart(
  ((60, "60%", [模具温度控制]), (25, "25%", [浇道系统类型]), (10, "10%", [工艺参数稳定性]), (5, "5%", [维护])),
)

// ---------- 图 6.41 AM 在医疗领域的应用 ----------
#let fig-6-41() = pie-chart(
  ((56, "56%", [工程与材料]), (21, "21%", [基础科学与计算机科学]), (17, "17%", [医学、牙科与生物技术]), (6, "6%", [其他领域])),
)

// ---------- 图 6.30 随形冷却策略类型 ----------
#let fig-6-30() = canvas(length: 1.0cm, {
  let box(x, y, w, h) = {
    draw.rect((x, y), (x + w, y + h), fill: rgb("#d7e9f0"), stroke: 0.6pt + rgb("#2b6a86"), radius: 0.06)
  }
  let w = 3.6
  let h = 2.3
  let gap = 0.45
  let ch = 0.85pt + rgb("#c0392b")
  // (a) 折线型
  let x0 = 0.1
  box(x0, 0.55, w, h)
  let pts = ()
  for j in range(5) {
    let yy = 0.85 + j * 0.35
    if calc.rem(j, 2) == 0 {
      pts.push((x0 + 0.25, yy))
      pts.push((x0 + w - 0.25, yy))
    } else {
      pts.push((x0 + w - 0.25, yy))
      pts.push((x0 + 0.25, yy))
    }
  }
  draw.line(..pts, stroke: ch)
  lbl(x0 + w / 2, 0.22, [(a) 折线型], size: 7pt)
  // (b) 并联型
  let x1 = x0 + w + gap
  box(x1, 0.55, w, h)
  let mid = (x1 + w / 2, 0.55 + h / 2)
  lin((x1 + 0.25, mid.at(1)), (x1 + 0.55, mid.at(1)), stroke: ch)
  lin((x1 + 0.75, mid.at(1)), (x1 + w - 0.7, mid.at(1)), stroke: 1.1pt + rgb("#c0392b"))
  for j in range(3) {
    let yy = 0.9 + j * 0.6
    lin((x1 + 0.55, mid.at(1)), (x1 + 0.75, yy), stroke: ch)
    lin((x1 + 0.75, yy), (x1 + w - 0.7, yy), stroke: ch)
    lin((x1 + w - 0.7, yy), (x1 + w - 0.45, mid.at(1)), stroke: ch)
  }
  lin((x1 + w - 0.7, mid.at(1)), (x1 + w - 0.25, mid.at(1)), stroke: ch)
  lbl(x1 + w / 2, 0.22, [(b) 并联型], size: 7pt)
  // (c) 螺旋型
  let x2 = x1 + w + gap
  box(x2, 0.55, w, h)
  let cx = x2 + w / 2
  let cy = 0.55 + h / 2
  let pts = ()
  for i in range(80) {
    let t = i / 79
    let a = t * 4.2 * 2 * PI
    let rr = 0.15 + t * 0.85
    pts.push((cx + rr * calc.cos(a) * 1.05, cy + rr * calc.sin(a) * 0.78))
  }
  draw.line(..pts, stroke: ch)
  lbl(x2 + w / 2, 0.22, [(c) 螺旋型], size: 7pt)
})

// ---------- 图 6.62 医疗应用中的工艺链开发 ----------
#let fig-6-62() = canvas(length: 0.9cm, {
  let steps = (
    [诊断],
    [成像与扫描],
    [数据转换],
    [设计与定制],
    [生物力学仿真],
    [法规批准],
    [增材制造],
    [后处理、灭菌与手术],
  )
  let w = 3.4
  let h = 0.72
  let gap = 0.3
  for (i, s) in steps.enumerate() {
    let y = 0.1 + (7 - i) * (h + gap)
    draw.rect((0.75, y), (0.75 + w, y + h), fill: white, stroke: 0.65pt + rgb("#2b6a86"), radius: 0.12)
    lbl(0.75 + w / 2, y + h / 2, s, size: 7.4pt)
    if i < 7 {
      arr((0.75 + w / 2, y), (0.75 + w / 2, y - gap), stroke: 0.65pt + rgb("#2b6a86"))
    }
  }
})

// ---------- 图 6.71 AM 各行业应用占比 ----------
#let fig-6-71() = canvas(length: 0.9cm, {
  let data = (
    ([汽车], 16.0),
    ([消费品/电子], 12.7),
    ([航空航天], 15.9),
    ([医疗/牙科], 13.9),
    ([学术机构], 14.4),
    ([电力/能源], 10.9),
    ([政府/军事], 6.8),
    ([建筑/施工], 6.0),
    ([其他], 3.4),
  )
  let x0 = 3.05
  let maxv = 18
  let wmax = 3.8
  let rh = 0.42
  let g = 0.16
  for (i, d) in data.enumerate() {
    let y = 0.12 + (8 - i) * (rh + g)
    let bw = wmax * d.at(1) / maxv
    draw.rect((x0, y), (x0 + bw, y + rh), fill: rgb("#d9d9d9"), stroke: none)
    lbl(x0 - 0.08, y + rh / 2, d.at(0), size: 6.8pt, anchor: "east")
    lbl(x0 + bw - 0.05, y + rh / 2, [#d.at(1)%], size: 6.4pt, anchor: "east")
  }
  for v in (0, 5, 10, 15) {
    let xx = x0 + wmax * v / maxv
    lin((xx, 0.1), (xx, 0.12 + 9 * (rh + g)), stroke: 0.3pt + luma(200))
    lbl(xx, 0.12 + 9 * (rh + g) + 0.02, [#v%], size: 6pt)
  }
})
