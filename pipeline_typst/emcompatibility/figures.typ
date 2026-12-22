// 全书插图：CeTZ 重绘与紧裁剪位图
#import "template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#2b2b2b")
#let bblue = rgb("#1e4d7b")
#let bred = rgb("#a8322a")
#let bgreen = rgb("#1e7a46")
#let borange = rgb("#b9770e")
#let bgray = luma(110)
#let gfill = rgb("#5a5a5a")
#let bbluefill = rgb("#2f6fa8")

// ---------- CeTZ 绘图助手 ----------
#let bx(x, y, w, h, body, fill: white, stroke-col: ink, size: 7pt, text-fill: ink, stroke-w: 0.65pt, radius: 0) = {
  draw.rect(
    (x - w / 2, y - h / 2), (x + w / 2, y + h / 2),
    fill: fill,
    stroke: (paint: stroke-col, thickness: stroke-w),
    radius: radius,
  )
  draw.content((x, y), text(size: size, fill: text-fill, body), anchor: "center")
}

#let lbl(x, y, body, size: 6.8pt, fill-ink: ink, anchor: "center", weight: "regular") = {
  draw.content((x, y), text(size: size, fill: fill-ink, weight: weight, body), anchor: anchor)
}

#let arw(a, b, stroke: 0.7pt + ink, dashed: false, scale: 0.38, arrow: true) = {
  let st = if dashed { (paint: stroke.paint, thickness: stroke.thickness, dash: "dashed") } else { stroke }
  if arrow {
    draw.line(a, b, stroke: st, mark: (end: "stealth", scale: scale))
  } else {
    draw.line(a, b, stroke: st)
  }
}

#let pl(pts, stroke: 0.7pt + ink, arrow: false, dashed: false, fill: rgb(0, 0, 0, 0), close: false, scale: 0.38) = {
  let st = if dashed { (paint: stroke.paint, thickness: stroke.thickness, dash: "dashed") } else { stroke }
  let marks = if arrow { (end: "stealth", scale: scale) } else { none }
  draw.line(..pts, close: close, fill: fill, stroke: st, mark: marks)
}

#let dot(x, y, r: 0.045) = draw.circle((x, y), radius: r, fill: ink, stroke: 0.1pt + rgb(0, 0, 0, 0))

// 波浪辐射示意（3 道同心弧，direction: up/down/right/left）
#let radiate(x, y, dir: "up", r0: 0.16, color: bblue) = {
  if dir == "up" {
    for k in range(3) {
      let r = r0 + k * 0.14
      draw.arc((x, y), start: 35deg, stop: 145deg, radius: r, stroke: 1.1pt + color)
    }
  } else if dir == "down" {
    for k in range(3) {
      let r = r0 + k * 0.14
      draw.arc((x, y), start: 215deg, stop: 325deg, radius: r, stroke: 1.1pt + color)
    }
  } else if dir == "left" {
    for k in range(3) {
      let r = r0 + k * 0.14
      draw.arc((x, y), start: 125deg, stop: 235deg, radius: r, stroke: 1.1pt + color)
    }
  } else {
    for k in range(3) {
      let r = r0 + k * 0.14
      draw.arc((x, y), start: -55deg, stop: 55deg, radius: r, stroke: 1.1pt + color)
    }
  }
}

// =====================================================================
// 第 1 章
// =====================================================================
#let fig-1-1() = canvas(length: 0.95cm, {
  // 受试产品（立体盒）
  pl(((-1.45, 0.82), (1.45, 0.82), (1.78, 1.1), (-1.12, 1.1)), close: true, fill: rgb("#6b6b6b"), stroke: 0.5pt + ink)
  pl(((1.45, 0.82), (1.78, 1.1), (1.78, -0.58), (1.45, -0.86)), close: true, fill: rgb("#4a4a4a"), stroke: 0.5pt + ink)
  bx(0, -0.02, 2.9, 1.68, [
    #set par(leading: 0.55em)
    #text(size: 8.2pt, fill: white)[产品] \
    #v(0.15em)
    #text(size: 6.6pt, fill: white)[受试设备（EUT）]
  ], fill: rgb("#5f5f5f"), stroke-col: ink)
  // 左侧：人、手机
  draw.circle((-5.25, 1.55), radius: 0.23, fill: white, stroke: 0.8pt + ink)
  pl(((-5.25, 1.32), (-5.25, 0.45)), stroke: 0.8pt + ink)
  pl(((-5.25, 1.05), (-5.75, 0.65)), stroke: 0.8pt + ink)
  pl(((-5.25, 1.05), (-4.72, 1.0)), stroke: 0.8pt + ink)
  pl(((-5.25, 0.45), (-5.55, -0.25)), stroke: 0.8pt + ink)
  pl(((-5.25, 0.45), (-4.95, -0.25)), stroke: 0.8pt + ink)
  bx(-4.62, 1.05, 0.26, 0.46, [], fill: ink, stroke-col: ink, radius: 0.02)
  radiate(-4.86, 1.55, dir: "left", r0: 0.1)
  lbl(-4.45, -0.06, [
    #set par(leading: 0.6em)
    #align(center)[辐射抗扰度] \
    #align(center)[（针对手机等）]
  ], size: 6.3pt, fill-ink: bblue)
  // ESD 闪电箭头
  pl(((-4.3, 1.72), (-4.0, 1.32), (-4.34, 1.16), (-3.96, 0.74), (-4.34, 0.58), (-3.94, 0.1)), stroke: 1.25pt + bblue, arrow: true)
  lbl(-3.2, 1.52, [ESD], size: 6.4pt, fill-ink: bblue)
  // 上方：辐射发射
  radiate(-0.55, 1.55, dir: "up")
  lbl(-0.55, 2.42, [辐射发射], size: 6.6pt, fill-ink: bblue)
  // 右侧：电源插头
  pl(((1.45, -0.32), (3.55, -0.32)), stroke: 0.95pt + ink)
  bx(3.72, -0.32, 0.34, 0.62, [], fill: luma(225), stroke-col: ink, radius: 0.02)
  pl(((3.89, -0.08), (4.14, -0.08)), stroke: 0.8pt + ink)
  pl(((3.89, -0.34), (4.14, -0.34)), stroke: 0.8pt + ink)
  pl(((3.89, -0.60), (4.14, -0.60)), stroke: 0.8pt + ink)
  // 传导抗扰度波形（上）
  pl(((1.92, 0.5), (1.92, 1.25)), stroke: 0.5pt + ink, arrow: true, scale: 0.3)
  pl(((1.92, 0.62), (2.2, 0.62), (2.2, 1.08), (2.6, 1.08), (2.6, 0.62), (2.78, 0.62), (2.78, 0.95), (2.98, 0.95), (2.98, 0.62), (3.55, 0.62)), stroke: 0.6pt + bblue)
  lbl(2.75, 1.55, [传导抗扰度], size: 6.3pt, fill-ink: bblue)
  lbl(2.75, 1.3, [（抵御其他设备的发射）], size: 5.4pt, fill-ink: bblue)
  // 传导发射波形（下）
  pl(((1.92, -1.15), (1.92, -1.95)), stroke: 0.5pt + ink, arrow: true, scale: 0.3)
  pl(((1.92, -1.28), (2.25, -1.28), (2.25, -1.68), (2.4, -1.28), (2.62, -1.28), (2.62, -1.55), (2.76, -1.28), (3.05, -1.28), (3.05, -1.78), (3.2, -1.28), (3.55, -1.28)), stroke: 0.6pt + bblue)
  lbl(2.8, -1.72, [传导发射], size: 6.3pt, fill-ink: bblue)
})

#let fig-1-2() = canvas(length: 0.95cm, {
  bx(0, 1.78, 4.6, 0.64, [电磁兼容（EMC）], fill: gfill, stroke-col: ink, size: 8.4pt, text-fill: white)
  pl(((0, 1.14), (0, 0.84)), stroke: 0.75pt + ink)
  pl(((-3.5, 0.84), (3.5, 0.84)), stroke: 0.75pt + ink)
  arw((-3.5, 0.84), (-3.5, 0.54))
  arw((0, 0.84), (0, 0.54))
  arw((3.5, 0.84), (3.5, 0.54))
  bx(-3.5, 0.2, 2.5, 0.64, [发射], fill: bbluefill, stroke-col: ink, size: 8pt, text-fill: white)
  bx(0, 0.2, 2.5, 0.64, [抗扰度], fill: bbluefill, stroke-col: ink, size: 8pt, text-fill: white)
  bx(3.5, 0.2, 2.5, 0.64, [现象], fill: gfill, stroke-col: ink, size: 8pt, text-fill: white)
  // 发射子项
  pl(((-3.5, -0.14), (-3.5, -0.38)), stroke: 0.75pt + ink)
  pl(((-4.55, -0.38), (-2.55, -0.38)), stroke: 0.75pt + ink)
  arw((-4.55, -0.38), (-4.55, -0.6))
  arw((-2.55, -0.38), (-2.55, -0.6))
  bx(-4.55, -1.02, 2.15, 0.8, [
    #set par(leading: 0.6em)
    #align(center)[传导发射] \
    #align(center)[（CE）]
  ], fill: white, stroke-col: bblue, size: 6.0pt, text-fill: bblue)
  bx(-2.55, -1.02, 2.15, 0.8, [
    #set par(leading: 0.6em)
    #align(center)[辐射发射] \
    #align(center)[（RE）]
  ], fill: white, stroke-col: bblue, size: 6.0pt, text-fill: bblue)
  // 抗扰度子项
  pl(((0, -0.14), (0, -0.38)), stroke: 0.75pt + ink)
  pl(((-1.05, -0.38), (1.05, -0.38)), stroke: 0.75pt + ink)
  arw((-1.05, -0.38), (-1.05, -0.6))
  arw((1.05, -0.38), (1.05, -0.6))
  bx(-1.05, -1.02, 2.3, 0.8, [
    #set par(leading: 0.58em)
    #align(center)[传导抗扰度] \
    #align(center)[敏感度（CI、CS）]
  ], fill: white, stroke-col: bblue, size: 5.9pt, text-fill: bblue)
  bx(1.05, -1.02, 2.3, 0.8, [
    #set par(leading: 0.58em)
    #align(center)[辐射抗扰度] \
    #align(center)[敏感度（RI、RS）]
  ], fill: white, stroke-col: bblue, size: 5.9pt, text-fill: bblue)
  // 现象子项
  pl(((3.5, -0.14), (3.5, -0.38)), stroke: 0.75pt + ink)
  pl(((2.75, -0.38), (4.55, -0.38)), stroke: 0.75pt + ink)
  arw((2.75, -0.38), (2.75, -0.6))
  arw((4.55, -0.38), (4.55, -0.6))
  bx(2.75, -1.02, 2.0, 0.8, [
    #set par(leading: 0.6em)
    #align(center)[静电放电] \
    #align(center)[（ESD）]
  ], fill: white, stroke-col: bblue, size: 6.0pt, text-fill: bblue)
  bx(4.75, -1.02, 2.0, 0.8, [
    #set par(leading: 0.6em)
    #align(center)[电磁脉冲] \
    #align(center)[（EMP）]
  ], fill: white, stroke-col: bblue, size: 6.0pt, text-fill: bblue)
})

#let fig-1-3() = canvas(length: 0.82cm, {
  // 坐标轴
  draw.line((-4.5, -2.35), (4.35, -2.35), stroke: 0.75pt + ink, mark: (end: "stealth", scale: 0.35))
  draw.line((-4.5, -2.35), (-4.5, 2.65), stroke: 0.75pt + ink, mark: (end: "stealth", scale: 0.35))
  // y 轴刻度
  for k in range(11) {
    let y = -2.15 + k * 0.42
    draw.line((-4.5, y), (-4.42, y), stroke: 0.5pt + ink)
    lbl(-4.68, y, [#(k * 10)%], size: 5.4pt, anchor: "east")
  }
  lbl(-5.82, 0.15, [累计全生命周期成本（相对最终成本）], size: 5.9pt, fill-ink: ink)
  lbl(4.45, -2.62, [时间], size: 6.2pt)
  // 柱形
  let bars = (
    (-3.35, 0.33, "8%", [概念阶段]),
    (-1.85, 0.62, "15%", [设计阶段]),
    (-0.35, 0.83, "20%", [开发阶段]),
    (1.15, 2.06, "50%", [生产与测试]),
    (2.65, 4.18, "100%", [运行至报废]),
  )
  for (cx, h, pct, lab) in bars {
    draw.rect((cx - 0.58, -2.35), (cx + 0.58, -2.35 + h), fill: rgb("#7f7f7f"), stroke: 0.5pt + ink)
    lbl(cx, -2.35 + h / 2, pct, size: 6.2pt, fill-ink: white)
    lbl(cx, -2.58, lab, size: 5.9pt)
  }
  // 已承诺成本虚线
  pl(((-3.35, -1.65), (-2.85, 0.62), (-1.9, 1.72), (-0.4, 1.72)), stroke: 0.65pt + luma(90), dashed: true, arrow: true, scale: 0.3)
  pl(((-0.4, 1.72), (1.15, 1.72)), stroke: 0.65pt + luma(90), dashed: true, arrow: true, scale: 0.3)
  pl(((1.1, 1.55), (2.65, 1.62), (3.55, 1.78)), stroke: 0.65pt + luma(90), dashed: true, arrow: true, scale: 0.3)
  lbl(-3.95, 1.15, [70%], size: 5.7pt)
  lbl(-1.05, 1.1, [85%], size: 5.7pt)
  lbl(0.55, 2.22, [95%], size: 5.7pt)
  lbl(-1.45, 2.18, [已承诺成本], size: 6.2pt)
  // 排除缺陷的成本斜线
  pl(((-3.0, -1.7), (2.9, 1.62)), stroke: 0.85pt + bblue, arrow: true, scale: 0.38)
  lbl(-0.25, -0.02, [排除缺陷的成本], size: 6.2pt, fill-ink: bblue)
  lbl(-2.75, -1.35, [3–6×], size: 5.8pt, fill-ink: bblue)
  lbl(-0.25, -0.95, [20–100×], size: 5.8pt, fill-ink: bblue)
  lbl(1.65, 0.25, [500–1000×], size: 5.8pt, fill-ink: bblue)
  lbl(3.25, 1.72, [图注：数据取自文献 [4]], size: 5.2pt, fill-ink: bgray)
})

// =====================================================================
// 第 2 章
// =====================================================================
#let fig-2-1() = canvas(length: 0.9cm, {
  // 上方 EMC 标准
  draw.rect((-5.0, 1.0), (5.0, 3.55), fill: rgb("#8c8c8c"), stroke: 0.1pt + rgb(0, 0, 0, 0))
  lbl(-4.85, 3.26, [EMC 标准], size: 7.6pt, fill-ink: white, anchor: "west")
  bx(-3.55, 2.05, 2.55, 1.75, [
    #set par(leading: 0.62em)
    #align(center)[由国际组织制定] \
    #align(center)[（IEC、CISPR……）]
  ], fill: bbluefill, stroke-col: white, size: 6.3pt, text-fill: white)
  bx(0, 2.05, 2.55, 1.75, [
    #set par(leading: 0.62em)
    #align(center)[由国家组织、] \
    #align(center)[主管机构制定] \
    #align(center)[（FCC……）]
  ], fill: bbluefill, stroke-col: white, size: 6.3pt, text-fill: white)
  bx(3.55, 2.05, 2.55, 1.75, [
    #set par(leading: 0.62em)
    #align(center)[国家标准] \
    #align(center)[引用国际标准]
  ], fill: bbluefill, stroke-col: white, size: 6.3pt, text-fill: white)
  // 中间箭头与说明
  draw.rect((-5.0, -0.55), (5.0, 0.92), fill: white, stroke: 0.1pt + rgb(0, 0, 0, 0))
  arw((0.0, 0.12), (0.0, 0.88), stroke: 0.85pt + ink, scale: 0.4)
  lbl(0.18, 0.52, [
    #set par(leading: 0.62em)
    #align(left)[法律确定应适用哪些]
  ], size: 5.6pt, anchor: "west")
  lbl(0.18, 0.28, [EMC 标准，以获得合规推定], size: 5.6pt, anchor: "west")
  // 下方 EMC 法规
  draw.rect((-5.0, -3.3), (5.0, -0.62), fill: rgb("#8c8c8c"), stroke: 0.1pt + rgb(0, 0, 0, 0))
  lbl(-4.85, -0.9, [EMC 指令 / EMC 法规 / EMC 法律], size: 7.4pt, fill-ink: white, anchor: "west")
  bx(-3.55, -2.05, 2.55, 1.75, [
    #set par(leading: 0.62em)
    #align(center)[由关税同盟发布] \
    #align(center)[（EU、EAEU……）]
  ], fill: bbluefill, stroke-col: white, size: 6.3pt, text-fill: white)
  bx(0, -2.05, 2.55, 1.75, [
    #set par(leading: 0.62em)
    #align(center)[由国家委员会、] \
    #align(center)[主管机构发布] \
    #align(center)[（FCC、SAMR……）]
  ], fill: bbluefill, stroke-col: white, size: 6.3pt, text-fill: white)
  bx(3.55, -2.05, 2.55, 1.75, [
    #set par(leading: 0.62em)
    #align(center)[国家法律实施] \
    #align(center)[国际指令、法律] \
    #align(center)[与法规]
  ], fill: bbluefill, stroke-col: white, size: 6.3pt, text-fill: white)
})

#let fig-2-2() = canvas(length: 0.9cm, {
  // 产品盒
  pl(((-1.5, 0.8), (1.5, 0.8), (1.85, 1.08), (-1.15, 1.08)), close: true, fill: rgb("#6b6b6b"), stroke: 0.5pt + ink)
  pl(((1.5, 0.8), (1.85, 1.08), (1.85, -0.72), (1.5, -1.0)), close: true, fill: rgb("#4a4a4a"), stroke: 0.5pt + ink)
  bx(0, 0, 3.0, 1.8, [
    #set par(leading: 0.6em)
    #align(center)[#text(size: 7.8pt, fill: white)[产品]] \
    #v(0.25em)
    #align(center)[#text(size: 6.4pt, fill: white)[受试设备（EUT）]]
  ], fill: rgb("#5f5f5f"), stroke-col: ink)
  // 左侧 IO 端口
  draw.line((-7.3, 0.0), (-1.5, 0.0), stroke: 1.0pt + ink)
  lbl(-7.7, 0.38, [IO 端口], size: 6.2pt)
  lbl(-7.7, 0.1, [（电信）], size: 6.0pt)
  // 左侧传导抗扰度（上箭头）
  arw((-5.05, 0.52), (-1.5, 0.52), stroke: 0.85pt + bblue)
  lbl(-4.55, 0.86, [传导抗扰度], size: 6.2pt, fill-ink: bblue)
  lbl(-4.55, 1.08, [（RF、脉冲群 (EFT)，若电缆 > 3 m）], size: 5.0pt, fill-ink: bblue)
  arw((-4.35, 1.92), (-4.35, 1.2), stroke: 0.6pt + ink, dashed: true, scale: 0.28)
  lbl(-4.35, 2.32, [61000-4-6 RF], size: 5.4pt)
  lbl(-4.35, 2.1, [61000-4-4 脉冲群（EFT）], size: 5.4pt)
  // 左侧传导发射（下箭头）
  arw((-1.5, -0.52), (-5.05, -0.52), stroke: 0.85pt + bblue)
  lbl(-4.55, -0.84, [传导发射（RF）], size: 6.2pt, fill-ink: bblue)
  arw((-4.35, -1.75), (-4.35, -1.04), stroke: 0.6pt + ink, dashed: true, scale: 0.28)
  lbl(-4.35, -2.02, [CISPR 11/32（EU）], size: 5.4pt)
  lbl(-4.35, -2.24, [FCC 15/18（US）], size: 5.4pt)
  // 上方：辐射抗扰度
  radiate(-0.2, 1.45, dir: "up", color: bblue)
  lbl(-0.2, 2.08, [辐射抗扰度], size: 6.2pt, fill-ink: bblue)
  arw((-0.2, 3.18), (-0.2, 2.42), stroke: 0.6pt + ink, dashed: true, scale: 0.28)
  lbl(-0.2, 3.58, [61000-4-3 EM 远场], size: 5.4pt)
  lbl(-0.2, 3.36, [61000-4-39 RF 近场], size: 5.4pt)
  lbl(-0.2, 3.14, [61000-4-8 磁场], size: 5.4pt)
  // ESD
  lbl(1.78, 3.42, [61000-4-2], size: 5.4pt)
  arw((1.78, 3.14), (1.78, 2.45), stroke: 0.6pt + ink, dashed: true, scale: 0.28)
  lbl(1.78, 2.18, [ESD], size: 6.2pt, fill-ink: bblue)
  pl(((1.78, 1.95), (1.58, 1.68), (1.9, 1.56), (1.55, 1.2), (1.78, 1.06)), stroke: 1.15pt + bblue, arrow: true)
  // 下方：辐射发射
  radiate(-0.2, -1.42, dir: "down", color: bblue)
  lbl(-0.2, -1.98, [辐射发射], size: 6.2pt, fill-ink: bblue)
  arw((-0.2, -2.98), (-0.2, -2.28), stroke: 0.6pt + ink, dashed: true, scale: 0.28)
  lbl(-0.2, -3.3, [CISPR 11/32（EU）], size: 5.4pt)
  lbl(-0.2, -3.52, [FCC 15/18（US）], size: 5.4pt)
  // 右侧：AC 市电端口
  draw.line((1.5, 0.0), (5.7, 0.0), stroke: 1.0pt + ink)
  draw.line((5.7, -0.18), (6.6, -0.18), stroke: 0.8pt + ink)
  pl(((6.2, -0.03), (6.6, -0.03), (6.6, -0.33), (6.2, -0.33)), close: true, fill: luma(220), stroke: 0.6pt + ink)
  draw.line((6.4, -0.18), (6.8, -0.18), stroke: 0.9pt + ink)
  lbl(6.85, 0.35, [AC 市电端口], size: 6.2pt)
  // 右侧传导抗扰度（上）
  arw((5.15, 0.52), (1.85, 0.52), stroke: 0.85pt + bblue)
  lbl(3.35, 0.86, [传导抗扰度（RF、脉冲群 (EFT)、浪涌）], size: 5.6pt, fill-ink: bblue)
  arw((3.35, 2.12), (3.35, 1.1), stroke: 0.6pt + ink, dashed: true, scale: 0.28)
  lbl(3.35, 2.54, [61000-4-6 RF], size: 5.4pt)
  lbl(3.35, 2.32, [61000-4-4 脉冲群（EFT）], size: 5.4pt)
  lbl(3.35, 2.1, [61000-4-5 浪涌], size: 5.4pt)
  // 右侧传导发射（下）
  arw((1.85, -0.52), (4.85, -0.52), stroke: 0.85pt + bblue)
  lbl(3.35, -0.84, [传导发射（RF）], size: 6.2pt, fill-ink: bblue)
  arw((3.35, -1.76), (3.35, -1.06), stroke: 0.6pt + ink, dashed: true, scale: 0.28)
  lbl(3.35, -2.02, [CISPR 11/32（EU）], size: 5.4pt)
  lbl(3.35, -2.24, [FCC 15/18（US）], size: 5.4pt)
  // 电压跌落、中断
  arw((5.7, 2.25), (5.7, 0.86), stroke: 0.6pt + ink, dashed: true, scale: 0.28)
  lbl(5.7, 2.66, [61000-4-11 AC 电压跌落], size: 5.4pt)
  lbl(5.7, 1.62, [AC 电压跌落、], size: 5.8pt, fill-ink: bblue)
  lbl(5.7, 1.38, [暂降、中断], size: 5.8pt, fill-ink: bblue)
  // 谐波、闪烁
  arw((5.7, -1.95), (5.7, -0.72), stroke: 0.6pt + ink, dashed: true, scale: 0.28)
  lbl(5.7, -1.22, [谐波、闪烁], size: 6.0pt, fill-ink: bblue)
  lbl(5.7, -2.2, [61000-3-2 谐波], size: 5.4pt)
  lbl(5.7, -2.42, [61000-3-3 闪烁], size: 5.4pt)
})

#let fig-2-3() = canvas(length: 0.85cm, {
  lbl(-5.9, 4.15, [EMC 标准], size: 7.8pt, anchor: "west")
  bx(-3.9, 3.05, 3.3, 1.55, [
    #set par(leading: 0.58em)
    #align(center)[#text(weight: "bold")[EMC 产品标准]] \
    #align(center)[某一特定产品的限值与最低测试电平] \
    #align(center)[IEC 62104、IEC 62599-2、IEC 60974-10、IEC 62135-2……]
  ], fill: bbluefill, stroke-col: ink, size: 5.4pt, text-fill: white)
  bx(0.1, 3.05, 3.5, 1.55, [
    #set par(leading: 0.58em)
    #align(center)[#text(weight: "bold")[EMC 产品族标准]] \
    #align(center)[某类产品族/家族的限值与最低测试电平] \
    #align(center)[CISPR 11、CISPR 32、CISPR 35、IEC 61326……]
  ], fill: bbluefill, stroke-col: ink, size: 5.4pt, text-fill: white)
  bx(4.15, 3.05, 3.5, 1.55, [
    #set par(leading: 0.58em)
    #align(center)[#text(weight: "bold")[通用 EMC 标准]] \
    #align(center)[在尚无特定 EMC 产品（族）标准的特定电磁环境中运行产品的限值与最低测试电平] \
    #align(center)[IEC 61000-6-\*]
  ], fill: bbluefill, stroke-col: ink, size: 5.4pt, text-fill: white)
  // 中间 Basic 出版物
  bx(0.35, 0.75, 3.7, 1.6, [
    #set par(leading: 0.58em)
    #align(center)[#text(weight: "bold")[基础 EMC 出版物]] \
    #align(center)[测试方法] \
    #align(center)[IEC 61000-4-\*、CISPR 16\*……]
  ], fill: bbluefill, stroke-col: ink, size: 5.4pt, text-fill: white)
  // 箭头：产品标准 -> 基础
  pl(((-3.3, 2.28), (-3.3, 1.58), (-1.5, 1.58)), stroke: 0.65pt + white, arrow: true, scale: 0.32)
  lbl(-2.65, 1.9, [引用], size: 5.4pt)
  // 产品族 -> 基础
  pl(((0.1, 2.28), (0.1, 1.58)), stroke: 0.65pt + white, arrow: true, scale: 0.32)
  lbl(0.38, 1.9, [引用], size: 5.4pt)
  pl(((-1.3, 2.28), (-1.3, 2.02), (0.1, 2.02)), stroke: 0.65pt + white, arrow: true, scale: 0.32)
  lbl(-0.8, 2.13, [引用], size: 5.2pt)
  // 通用 -> 基础
  pl(((3.7, 2.28), (3.7, 1.58), (2.2, 1.58)), stroke: 0.65pt + white, arrow: true, scale: 0.32)
  lbl(2.95, 1.9, [引用], size: 5.4pt)
  // 下方大框
  draw.rect((-5.2, -2.35), (5.2, -0.38), fill: bbluefill, stroke: 0.6pt + ink)
  lbl(0, -0.72, [基础 EMC 出版物], size: 7.2pt, fill-ink: white, weight: "bold")
  lbl(0, -1.12, [关于发射与抗扰度测试以及总体上实现 EMC 的一般考虑、定义、术语、规则与指南。], size: 5.3pt, fill-ink: white)
  lbl(0, -1.48, [IEC Guide 107、IEC 61000-1-\*、IEC 61000-2-\*、IEC 61000-3-\*、IEC 61000-5-\*], size: 5.3pt, fill-ink: white)
  // 向下箭头到下方大框
  pl(((-3.3, 0.3), (-3.3, -0.38)), stroke: 0.65pt + white, arrow: true, scale: 0.32)
  lbl(-3.0, -0.02, [引用], size: 5.2pt)
  pl(((-1.5, -0.1), (-1.5, -0.38)), stroke: 0.65pt + white, arrow: true, scale: 0.32)
  lbl(-1.2, -0.25, [引用], size: 5.2pt)
  pl(((0.35, 0.0), (0.35, -0.38)), stroke: 0.65pt + white, arrow: true, scale: 0.32)
  lbl(0.65, -0.18, [引用], size: 5.2pt)
  pl(((2.2, 1.0), (2.2, -0.38)), stroke: 0.65pt + white, arrow: true, scale: 0.32)
  lbl(2.5, 0.4, [引用], size: 5.2pt)
  pl(((4.15, 1.0), (4.15, -0.38)), stroke: 0.65pt + white, arrow: true, scale: 0.32)
  lbl(4.45, 0.4, [引用], size: 5.2pt)
})

// 图 2.4 流程图
#let fig-2-4() = canvas(length: 0.82cm, {
  let b(x, y, w, h, body, size: 5.5pt) = bx(x, y, w, h, body, fill: rgb("#eef2f5"), stroke-col: bblue, size: size, text-fill: ink)
  b(0, 4.55, 5.2, 0.62, [确定适用的 EMC 指令 / 法规], size: 6pt)
  arw((0, 4.24), (0, 3.75), scale: 0.32)
  // 决策菱形
  let diamond(cx, cy, w, h, body, size: 5.2pt) = {
    pl(((cx, cy + h / 2), (cx + w / 2, cy), (cx, cy - h / 2), (cx - w / 2, cy)), close: true, fill: rgb("#fdf3d8"), stroke: 0.65pt + bblue)
    lbl(cx, cy, body, size: 5.2pt)
  }
  diamond(0, 3.05, 4.5, 1.15, [有适用的 EMC 指令/法规吗？])
  // 是 -> 向下
  lbl(0.25, 2.35, [是], size: 5pt)
  arw((0, 2.45), (0, 1.92), scale: 0.32)
  b(0, 1.55, 4.6, 0.7, [确定产品是否在 EMC 指令范围内], size: 5.7pt)
  arw((0, 1.18), (0, 0.72), scale: 0.32)
  diamond(0, 0.12, 4.5, 1.15, [产品在 EMC 指令范围内吗？])
  lbl(0.25, -0.58, [是], size: 5pt)
  arw((0, -0.5), (0, -1.05), scale: 0.32)
  b(0, -1.45, 4.6, 0.72, [确定适用的 EMC 标准（见 EMC 标准指南）], size: 5.4pt)
  arw((0, -1.83), (0, -2.35), scale: 0.32)
  // 底部分支
  diamond(0, -3.05, 4.4, 1.15, [存在产品专用的 EMC 标准吗？], size: 5.0pt)
  arw((-1.1, -3.6), (-1.1, -4.18), scale: 0.32)
  lbl(-0.88, -3.88, [是], size: 5pt)
  b(-1.1, -4.55, 3.0, 0.6, [应用产品专用 EMC 标准], size: 5.4pt)
  arw((1.1, -3.6), (1.1, -4.12), scale: 0.32)
  lbl(1.33, -3.86, [否], size: 5pt)
  b(1.65, -4.55, 3.2, 0.6, [应用通用 EMC 标准], size: 5.4pt)
  // 右侧分支：无指令/不在范围/产品族标准
  arw((2.25, 3.05), (3.75, 3.05), scale: 0.32)
  lbl(2.85, 3.28, [否], size: 5pt)
  b(4.85, 3.05, 1.9, 0.72, [无 EMC 合规义务], size: 5.4pt)
  arw((2.25, 0.12), (3.75, 0.12), scale: 0.32)
  lbl(2.85, 0.35, [否], size: 5pt)
  b(4.85, 0.12, 1.9, 0.72, [无 EMC 合规义务], size: 5.4pt)
  // 右侧从产品族判断的补充：应用产品族 EMC 标准
  diamond(3.6, -3.05, 3.0, 1.2, [存在产品族 EMC 标准吗？], size: 5.0pt)
  arw((2.2, -3.05), (2.1, -3.05), scale: 0.3)
  arw((3.6, -2.45), (3.6, -3.05), stroke: 0.55pt + ink, dashed: true, scale: 0.28)
  // 从产品族判断向上/下的分支
  arw((3.6, -3.65), (3.6, -4.18), scale: 0.32)
  lbl(3.85, -3.92, [是], size: 5pt)
  b(3.9, -4.55, 3.0, 0.6, [应用产品族 EMC 标准], size: 5.4pt)
  // 右侧竖线连接
  pl(((3.6, -2.45), (5.35, -2.45), (5.35, 0.12)), stroke: 0.55pt + ink, arrow: true, scale: 0.28)
  lbl(5.55, -1.2, [否], size: 5pt)
  // 连接产品族判断：是 -> 产品族标准；否 -> 通用标准
  arw((2.1, -4.55), (1.75, -4.55), scale: 0.28)
})

// 图 2.5 机构层级
#let fig-2-5() = canvas(length: 0.88cm, {
  draw.rect((-5.2, 1.55), (5.2, 3.4), fill: gfill, stroke: 0.1pt + rgb(0, 0, 0, 0))
  lbl(0, 2.98, [成员机构（MB）], size: 7.4pt, fill-ink: white, weight: "bold")
  lbl(0, 2.48, [
    #set par(leading: 0.6em)
    #align(center)[MB 是国家电工技术界的代表。每个国家只有一个 MB。]
  ], size: 5.7pt, fill-ink: white)
  arw((0, 1.38), (0, 0.76), stroke: 0.8pt + ink, scale: 0.38)
  draw.rect((-5.2, -1.35), (5.2, 0.58), fill: gfill, stroke: 0.1pt + rgb(0, 0, 0, 0))
  lbl(0, 0.18, [国家认证机构（NCB）], size: 7.4pt, fill-ink: white, weight: "bold")
  lbl(0, -0.52, [
    #set par(leading: 0.6em)
    #align(center)[NCB 在有 IECEE 成员机构的国家运行电工设备与元器件的国家认证或批准计划。] \
    #align(center)[NCB 签发 CB 测试证书。]
  ], size: 5.7pt, fill-ink: white)
  arw((0, -1.55), (0, -2.18), stroke: 0.8pt + ink, scale: 0.38)
  draw.rect((-5.2, -4.3), (5.2, -2.38), fill: gfill, stroke: 0.1pt + rgb(0, 0, 0, 0))
  lbl(0, -2.78, [CB 测试实验室（CBTL）], size: 7.4pt, fill-ink: white, weight: "bold")
  lbl(0, -3.48, [
    #set par(leading: 0.6em)
    #align(center)[CBTL 按 IEC 国际标准执行测试计划并签发 CB 测试报告。CB 测试证书以 CB 测试报告为基础。]
  ], size: 5.7pt, fill-ink: white)
})


// =====================================================================
// 第 3 章
// =====================================================================
#let fig-3-1() = canvas(length: 0.88cm, {
  // 输入/输出端口虚线框
  draw.rect((-4.55, -1.45), (-2.15, 1.45), fill: rgb(0, 0, 0, 0), stroke: (paint: ink, thickness: 0.6pt, dash: "dashed"), radius: 0.04)
  draw.rect((2.15, -1.45), (4.55, 1.45), fill: rgb(0, 0, 0, 0), stroke: (paint: ink, thickness: 0.6pt, dash: "dashed"), radius: 0.04)
  // 网络盒
  bx(0, 0, 3.4, 2.1, [
    #set par(leading: 0.62em)
    #align(center)[放大器或] \\
    #align(center)[衰减网络]
  ], fill: luma(235), stroke-col: ink, size: 7.2pt)
  // 输入阻抗 Rin 与连接线
  draw.rect((-4.2, -0.48), (-3.85, 0.48), fill: white, stroke: 0.65pt + ink)
  draw.line((-4.02, 0.48), (-4.02, 0.72), stroke: 0.65pt + ink)
  draw.line((-4.02, -0.48), (-4.02, -0.72), stroke: 0.65pt + ink)
  draw.line((-4.02, 0.72), (-1.7, 0.72), stroke: 0.65pt + ink)
  draw.line((-4.02, 0.72), (-4.02, 0.72), stroke: 0.65pt + ink)
  draw.line((-1.7, 0.72), (-1.7, 0.72), stroke: 0.65pt + ink)
  // 端口导线
  draw.line((-2.15, 0.72), (-1.7, 0.72), stroke: 0.65pt + ink)
  draw.line((-4.55, 0.72), (-4.2, 0.72), stroke: 0.65pt + ink)
  lbl(-3.45, 0.32, [$R_"in"$], size: 7pt)
  // 输出阻抗 Rload
  draw.rect((3.85, -0.48), (4.2, 0.48), fill: white, stroke: 0.65pt + ink)
  draw.line((4.02, 0.48), (4.02, 0.72), stroke: 0.65pt + ink)
  draw.line((4.02, -0.48), (4.02, -0.72), stroke: 0.65pt + ink)
  draw.line((1.7, 0.72), (4.02, 0.72), stroke: 0.65pt + ink)
  draw.line((4.02, 0.72), (4.55, 0.72), stroke: 0.65pt + ink)
  lbl(3.3, 0.32, [$R_"load"$], size: 7pt)
  // 电流箭头（上，蓝色）
  arw((-5.35, 1.15), (-4.65, 1.15), stroke: 0.9pt + bblue, scale: 0.38)
  lbl(-5.0, 1.48, [$I_"in"$], size: 7pt, fill-ink: bblue)
  arw((2.35, 1.15), (3.05, 1.15), stroke: 0.9pt + bblue, scale: 0.38)
  lbl(2.7, 1.48, [$I_"out"$], size: 7pt, fill-ink: bblue)
  // 电压与功率标注
  lbl(-4.0, -1.12, [$V_"in"$], size: 7pt)
  lbl(-4.0, -1.82, [$P_"in"$], size: 7pt)
  lbl(4.0, -1.12, [$V_"out"$], size: 7pt)
  lbl(4.0, -1.82, [$P_"out"$], size: 7pt)
  // 参考地线
  draw.line((-5.1, -0.72), (-2.15, -0.72), stroke: 0.65pt + ink)
  draw.line((2.15, -0.72), (5.1, -0.72), stroke: 0.65pt + ink)
})

#let fig-3-2() = {
  datatable(
    ([单位], [类型], [参考值], [典型用途]),
    (
      ([dBm], [功率绝对电平], [$1 "mW"$], [发射机输出功率、接收机灵敏度]),
      ([dBW], [功率绝对电平], [$1 "W"$], [高功率发射机功率、天线输入功率]),
      ([dBµV], [电压绝对电平], [$1 mu "V"$], [接收机输入电压、EMC 电压限值]),
      ([dBµA], [电流绝对电平], [$1 mu "A"$], [传导发射限值、电流探头测量]),
      ([dBµV/m], [电场强度绝对电平], [$1 mu "V/m"$], [辐射发射限值与辐射抗扰度测试电平]),
      ([dBµA/m], [磁场强度绝对电平], [$1 mu "A/m"$], [磁场发射限值与磁场抗扰度测试电平]),
    ),
    widths: (auto, auto, auto, 1fr),
    size: 8.2pt,
  )
}

// =====================================================================
// 第 4 章
// =====================================================================
#let fig-4-1() = canvas(length: 0.9cm, {
  let pi = calc.pi
  // 坐标轴
  draw.line((-0.35, 0), (10.3, 0), stroke: 0.75pt + ink, mark: (end: "stealth", scale: 0.35))
  draw.line((0, -1.55), (0, 1.6), stroke: 0.75pt + ink, mark: (end: "stealth", scale: 0.35))
  // 正弦波
  let pts = range(0, 181).map(k => {
    let x = 0.58 + k * 0.05
    let th = (x - 0.58) / 1.4 * pi
    (x, 1.05 * calc.sin(th))
  })
  draw.line(..pts, stroke: 1.05pt + bblue)
  // 刻度与虚线
  let x0 = 0.58
  let per = 2.8
  for (k, a) in ((0, [0]), (1, [$pi$]), (2, [$2 pi$]), (3, [$3 pi$])) {
    let x = x0 + k * per
    draw.line((x, 0), (x, -0.14), stroke: 0.6pt + ink)
    lbl(x, -0.42, a, size: 6.6pt)
  }
  draw.line((x0 + per / 2, 1.05), (x0 + per / 2, -0.12), stroke: 0.5pt + luma(150), dashed: true)
  lbl(x0 + per / 2, 1.22, [最大值], size: 5.8pt, fill-ink: bgray)
  // 波长标注
  draw.line((x0, -1.08), (x0, -1.42), stroke: 0.65pt + bred)
  draw.line((x0 + per, -1.08), (x0 + per, -1.42), stroke: 0.65pt + bred)
  draw.line((x0, -1.28), (x0 + per, -1.28), stroke: 0.7pt + bred, mark: (start: "stealth", end: "stealth", scale: 0.32))
  lbl(x0 + per / 2, -1.62, [波长 $lambda$], size: 6.8pt, fill-ink: bred)
  // 轴标注
  lbl(-0.38, 1.45, [$E$], size: 7.2pt)
  lbl(10.45, -0.35, [$omega t$ [rad]], size: 6.8pt)
  lbl(-0.45, 1.05, [幅度], size: 6.2pt, fill-ink: bgray)
})

#let fig-4-2() = canvas(length: 0.86cm, {
  let lab(x, y, s) = lbl(x, y, s, size: 5.5pt)
  // ---------- (a) 微带线 ----------
  lbl(-4.35, 2.75, [(a) 微带线], size: 6.2pt, weight: "bold")
  draw.rect((-6.0, -0.35), (-2.75, 0.85), fill: rgb("#6f6f6f"), stroke: 0.55pt + ink)
  draw.rect((-5.65, 0.85), (-3.15, 1.05), fill: rgb("#c98a45"), stroke: 0.55pt + ink)
  // 电场线
  for (x0, x1) in ((-5.6, -5.35), (-5.25, -4.85), (-4.5, -4.5), (-3.75, -4.15), (-3.3, -3.45)) {
    draw.arc(((x0 + x1) / 2, 0.95), start: 0deg, stop: 180deg, radius: calc.abs(x1 - x0) / 2 + 0.18, stroke: 0.55pt + bblue)
  }
  lab(-4.45, 1.72, [空气 $epsilon_(r,"air") approx 1$])
  lab(-4.45, 0.25, [介质基板 $epsilon_r$])
  lab(-3.05, 0.52, [微带线])
  draw.line((-5.9, -0.55), (-3.0, -0.55), stroke: 0.55pt + ink)
  lab(-4.45, -0.72, [参考地平面])
  // ---------- (b) 双绞线 ----------
  lbl(-0.4, 2.75, [(b) 双绞线], size: 6.2pt, weight: "bold")
  draw.circle((-1.15, 0.85), radius: 0.9, fill: rgb("#d9d9d9"), stroke: 0.65pt + ink)
  draw.circle((-1.15, 0.85), radius: 0.38, fill: rgb("#b9b9b9"), stroke: 0.55pt + ink)
  draw.circle((-0.15, 0.02), radius: 0.9, fill: rgb("#d9d9d9"), stroke: 0.65pt + ink)
  draw.circle((-0.15, 0.02), radius: 0.38, fill: rgb("#b9b9b9"), stroke: 0.55pt + ink)
  draw.line((-1.15, 0.85), (-1.15, 1.85), stroke: 0.45pt + ink)
  draw.line((-1.15, 1.15), (-0.45, 1.15), stroke: 0.45pt + ink)
  lab(-0.78, 1.28, [$d$])
  draw.line((-0.15, 0.02), (0.88, 0.42), stroke: 0.45pt + ink)
  lab(0.35, 0.42, [$D$])
  lab(1.15, 1.1, [$epsilon_(r 1)$])
  lab(1.15, 0.65, [$epsilon_(r 2)$])
  lab(-0.65, -1.12, [导线 $d$、绝缘层 $D$])
  // ---------- (c) 带状线 ----------
  lbl(3.35, 2.75, [(c) 带状线], size: 6.2pt, weight: "bold")
  draw.rect((1.65, -0.75), (5.0, 1.05), fill: rgb("#6f6f6f"), stroke: 0.55pt + ink)
  draw.rect((1.65, 1.05), (5.0, 1.22), fill: rgb("#c98a45"), stroke: 0.55pt + ink)
  draw.rect((1.65, -0.92), (5.0, -0.75), fill: rgb("#c98a45"), stroke: 0.55pt + ink)
  draw.rect((2.95, 0.42), (3.75, 0.58), fill: rgb("#d6a15a"), stroke: 0.55pt + ink)
  lab(3.35, 0.15, [介质 $epsilon_r$])
  lab(3.35, -0.45, [中心导体 $w$])
  lab(2.25, 0.9, [$h$])
  lab(4.7, -1.12, [上下参考地平面])
  // ---------- (d) 共面波导 ----------
  lbl(7.45, 2.75, [(d) 带参考面的共面波导], size: 6.0pt, weight: "bold")
  draw.rect((5.55, -0.75), (9.35, 1.05), fill: rgb("#6f6f6f"), stroke: 0.55pt + ink)
  // 中心导体与两侧地
  draw.rect((5.55, 0.92), (7.0, 1.12), fill: rgb("#d6a15a"), stroke: 0.55pt + ink)
  draw.rect((7.45, 0.92), (9.35, 1.12), fill: rgb("#d6a15a"), stroke: 0.55pt + ink)
  draw.rect((7.0, 0.92), (7.45, 1.04), fill: rgb("#6f6f6f"), stroke: 0.45pt + ink)
  draw.rect((7.05, 0.86), (7.4, 1.12), fill: rgb("#d6a15a"), stroke: 0.55pt + ink)
  draw.rect((5.55, -0.92), (9.35, -0.75), fill: rgb("#c98a45"), stroke: 0.55pt + ink)
  lab(7.45, 0.28, [介质 $epsilon_r$])
  lab(6.95, 1.35, [$s$])
  lab(7.55, 1.35, [$s$])
  lab(8.25, 1.35, [$w$])
  lab(6.2, 1.35, [地])
  lab(8.8, 1.35, [地])
  lab(7.45, -1.12, [底部参考地平面 $h$])
})

// =====================================================================
// 第 5 章
// =====================================================================
#let fig-5-3() = canvas(length: 0.86cm, {
  let mini-axes(x0, y0, w, h) = {
    draw.line((x0, y0), (x0 + w, y0), stroke: 0.5pt + ink, mark: (end: "stealth", scale: 0.25))
    draw.line((x0, y0 - h), (x0, y0 + h), stroke: 0.5pt + ink, mark: (end: "stealth", scale: 0.25))
  }
  let arrows(x, y) = {
    draw.line((x - 0.5, y), (x + 0.5, y), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.32))
  }
  lbl(-4.1, 4.25, [时域], size: 6.4pt, fill-ink: bblue, weight: "bold")
  lbl(4.1, 4.25, [频域], size: 6.4pt, fill-ink: bblue, weight: "bold")
  // 行 1：傅里叶级数
  mini-axes(-5.3, 2.55, 2.4, 0.7)
  draw.line(..range(0, 61).map(k => {
    let x = -5.3 + k * 2.25 / 60
    (x, 2.55 + 0.55 * calc.sin((x + 5.3) * 2 * calc.pi / 1.1))
  }), stroke: 0.75pt + bblue)
  lbl(-5.45, 3.05, [$x(t)$], size: 6.2pt)
  lbl(-4.05, 1.78, [傅里叶级数], size: 6.2pt)
  arrows(-1.4, 2.55)
  mini-axes(2.6, 2.55, 2.4, 0.7)
  for k in range(1, 7) {
    let x = 2.6 + k * 0.33
    draw.line((x, 2.55), (x, 2.55 + 0.55 / k), stroke: 0.85pt + bblue)
    draw.circle((x, 2.55 + 0.55 / k), radius: 0.055, fill: bblue, stroke: 0.1pt + bblue)
  }
  lbl(2.45, 3.05, [$X[k]$], size: 6.2pt)
  // 行 2：傅里叶变换
  mini-axes(-5.3, 0.85, 2.4, 0.7)
  let pts2 = range(0, 61).map(k => {
    let x = -5.3 + k * 2.25 / 60
    let t = (x + 5.3)
    (x, 0.85 + 0.65 * calc.exp(-t * 1.2) * calc.cos(t * 6.5))
  })
  draw.line(..pts2, stroke: 0.75pt + bblue)
  lbl(-4.05, 0.1, [傅里叶变换], size: 6.2pt)
  arrows(-1.4, 0.85)
  mini-axes(2.6, 0.85, 2.4, 0.7)
  draw.line(..range(0, 41).map(k => {
    let x = 2.6 + k * 2.25 / 40
    (x, 0.85 + 0.7 / (1 + ((x - 3.55) / 0.38) * ((x - 3.55) / 0.38)))
  }), stroke: 0.8pt + bblue)
  lbl(2.45, 1.35, [$X(omega)$], size: 6.2pt)
  // 行 3：DFT
  mini-axes(-5.3, -0.95, 2.4, 0.7)
  for k in range(0, 9) {
    let x = -5.25 + k * 0.27
    let v = 0.55 * calc.sin(k * 0.8 + 0.4)
    draw.line((x, -0.95), (x, -0.95 + v), stroke: 0.75pt + bblue)
    draw.circle((x, -0.95 + v), radius: 0.05, fill: bblue, stroke: 0.1pt + bblue)
  }
  lbl(-4.05, -1.7, [离散傅里叶变换（DFT）], size: 6.0pt)
  arrows(-1.4, -0.95)
  mini-axes(2.6, -0.95, 2.4, 0.7)
  for k in range(0, 9) {
    let x = 2.65 + k * 0.27
    let v = 0.5 * (0.5 + 0.5 * calc.cos(k * 0.75)) / (1 + k * 0.3)
    draw.line((x, -0.95), (x, -0.95 + v), stroke: 0.75pt + bblue)
    draw.circle((x, -0.95 + v), radius: 0.05, fill: bblue, stroke: 0.1pt + bblue)
  }
  lbl(2.45, -0.45, [$X[k]$], size: 6.2pt)
  // 行 4：DTFT
  mini-axes(-5.3, -2.7, 2.4, 0.7)
  for k in range(0, 9) {
    let x = -5.25 + k * 0.27
    let v = 0.55 * calc.exp(-k * 0.25) * calc.sin(k * 1.3)
    draw.line((x, -2.7), (x, -2.7 + v), stroke: 0.75pt + bblue)
    draw.circle((x, -2.7 + v), radius: 0.05, fill: bblue, stroke: 0.1pt + bblue)
  }
  lbl(-4.05, -3.48, [离散时间傅里叶变换（DTFT）], size: 5.8pt)
  arrows(-1.4, -2.7)
  mini-axes(2.6, -2.7, 2.4, 0.7)
  draw.line(..range(0, 61).map(k => {
    let x = 2.6 + k * 2.25 / 60
    let v = 0.55 * (0.5 + 0.5 * calc.cos((x - 3.8) * 4.2)) * calc.exp(-0.5 * (x - 3.8) * (x - 3.8))
    (x, -2.7 + v)
  }), stroke: 0.8pt + bblue)
  lbl(2.45, -2.2, [$X(omega)$], size: 6.2pt)
})

// =====================================================================
// 第 6 章
// =====================================================================
#let fig-6-1() = canvas(length: 0.86cm, {
  // 源与负载虚线框
  draw.rect((-5.2, -1.6), (-0.2, 2.1), fill: rgb(0, 0, 0, 0), stroke: (paint: ink, thickness: 0.6pt, dash: "dashed"), radius: 0.04)
  draw.rect((0.2, -1.6), (5.2, 2.1), fill: rgb(0, 0, 0, 0), stroke: (paint: ink, thickness: 0.6pt, dash: "dashed"), radius: 0.04)
  lbl(-4.9, 1.75, [源], size: 6.8pt, anchor: "west")
  lbl(0.55, 1.75, [负载], size: 6.8pt, anchor: "west")
  // 源：交流源圆圈与 Zsource
  draw.circle((-4.45, 0.35), radius: 0.45, fill: white, stroke: 0.8pt + ink)
  let pts = range(0, 31).map(k => {
    let x = -4.45 + (k / 30 - 0.5) * 0.62
    (x, 0.35 + 0.2 * calc.sin((k / 30) * 2 * calc.pi))
  })
  draw.line(..pts, stroke: 0.75pt + ink)
  draw.rect((-3.9, 0.05), (-2.75, 0.65), fill: white, stroke: 0.8pt + ink)
  lbl(-3.32, 0.35, [$Z_"source"$], size: 6.6pt)
  draw.line((-2.75, 0.35), (5.0, 0.35), stroke: 0.85pt + bblue)
  draw.line((-4.45, -0.1), (-4.45, -1.2), stroke: 0.85pt + bblue)
  draw.line((-4.45, -1.2), (4.55, -1.2), stroke: 0.85pt + bblue)
  draw.line((4.55, -1.2), (4.55, 0.35), stroke: 0.85pt + bblue)
  // 负载阻抗
  draw.rect((4.15, -0.95), (4.95, 0.35), fill: white, stroke: 0.8pt + ink)
  lbl(4.55, -0.3, [$Z_"load"$], size: 6.4pt)
  // 反射系数箭头
  draw.rect((-1.35, -0.62), (1.55, 0.18), fill: white, stroke: 0.6pt + ink, radius: 0.02)
  lbl(0.1, -0.22, [反射系数 $Gamma$（$s_11$）], size: 6.4pt)
  arw((1.62, -0.22), (4.05, -0.22), stroke: 0.85pt + bblue, scale: 0.34)
  lbl(2.2, 0.75, [$V_"forward"$], size: 6.4pt, fill-ink: bblue)
  arw((2.9, 0.75), (1.8, 0.75), stroke: 0.75pt + bblue, scale: 0.3)
})

#let fig-6-3() = canvas(length: 0.86cm, {
  draw.rect((-5.2, -1.5), (-1.0, 1.9), fill: rgb(0, 0, 0, 0), stroke: (paint: ink, thickness: 0.6pt, dash: "dashed"), radius: 0.04)
  draw.rect((1.0, -1.5), (5.2, 1.9), fill: rgb(0, 0, 0, 0), stroke: (paint: ink, thickness: 0.6pt, dash: "dashed"), radius: 0.04)
  lbl(-4.9, 1.55, [源], size: 6.8pt, anchor: "west")
  lbl(1.35, 1.55, [单端口网络], size: 6.8pt, anchor: "west")
  draw.circle((-4.45, 0.2), radius: 0.44, fill: white, stroke: 0.8pt + ink)
  let pts = range(0, 31).map(k => {
    let x = -4.45 + (k / 30 - 0.5) * 0.6
    (x, 0.2 + 0.19 * calc.sin((k / 30) * 2 * calc.pi))
  })
  draw.line(..pts, stroke: 0.75pt + ink)
  draw.rect((-3.9, -0.1), (-2.75, 0.5), fill: white, stroke: 0.8pt + ink)
  lbl(-3.32, 0.2, [$Z_"source"$], size: 6.5pt)
  draw.line((-2.75, 0.2), (-1.0, 0.2), stroke: 0.85pt + bblue)
  draw.line((-4.45, -0.25), (-4.45, -1.15), stroke: 0.85pt + bblue)
  draw.line((-4.45, -1.15), (-1.0, -1.15), stroke: 0.85pt + bblue)
  // 单端口负载
  draw.line((1.0, 0.2), (4.25, 0.2), stroke: 0.85pt + bblue)
  draw.line((1.0, -1.15), (4.25, -1.15), stroke: 0.85pt + bblue)
  draw.rect((4.25, -1.15), (4.75, 0.2), fill: white, stroke: 0.8pt + ink)
  lbl(4.5, -0.48, [$Z_"load"$], size: 6.2pt)
  // 正向与反射功率箭头
  arw((-0.8, 0.65), (0.85, 0.65), stroke: 0.9pt + bblue, scale: 0.34)
  lbl(0.05, 0.95, [$P_"forward"$], size: 6.4pt, fill-ink: bblue)
  arw((0.85, -0.35), (-0.8, -0.35), stroke: 0.9pt + bblue, scale: 0.34)
  lbl(0.05, -0.62, [$P_"reflected"$], size: 6.4pt, fill-ink: bblue)
})

#let fig-6-4() = canvas(length: 0.85cm, {
  let portbox(x0, x1, y0, y1, top-label) = {
    draw.rect((x0, y0), (x1, y1), fill: rgb(0, 0, 0, 0), stroke: (paint: luma(150), thickness: 0.5pt, dash: "dashed"))
    lbl((x0 + x1) / 2, y1 + 0.24, top-label, size: 5.4pt, fill-ink: bgray)
  }
  // 上图：直接连接
  portbox(-5.4, -2.5, 0.6, 2.4, [源端])
  portbox(2.5, 5.4, 0.6, 2.4, [负载端])
  draw.circle((-4.55, 1.2), radius: 0.4, fill: white, stroke: 0.8pt + ink)
  let pts = range(0, 31).map(k => {
    let x = -4.55 + (k / 30 - 0.5) * 0.55
    (x, 1.2 + 0.18 * calc.sin((k / 30) * 2 * calc.pi))
  })
  draw.line(..pts, stroke: 0.7pt + ink)
  draw.rect((-3.75, 0.95), (-2.75, 1.45), fill: white, stroke: 0.7pt + ink)
  lbl(-3.25, 1.2, [$Z_"source"$], size: 5.8pt)
  draw.line((-2.75, 1.2), (4.45, 1.2), stroke: 0.85pt + bblue)
  draw.line((-4.55, 0.75), (-4.55, -0.1), stroke: 0.85pt + bblue)
  draw.line((-4.55, -0.1), (4.45, -0.1), stroke: 0.85pt + bblue)
  draw.line((4.45, -0.1), (4.45, 1.2), stroke: 0.85pt + bblue)
  draw.rect((4.1, 0.2), (4.8, 1.2), fill: white, stroke: 0.7pt + ink)
  lbl(4.45, 0.7, [$Z_"load"$], size: 5.8pt)
  arw((-3.4, 1.75), (-2.55, 1.75), stroke: 0.7pt + bblue, scale: 0.28)
  lbl(-3.9, 1.75, [$I_0$], size: 5.8pt, fill-ink: bblue)
  arw((2.7, 0.55), (3.55, 0.55), stroke: 0.7pt + bblue, scale: 0.28)
  lbl(3.15, 0.82, [$I_1$], size: 5.8pt, fill-ink: bblue)
  lbl(-4.3, 0.3, [$V_0$], size: 5.8pt, fill-ink: bblue)
  lbl(4.15, 0.0, [$V_1$], size: 5.8pt, fill-ink: bblue)
  lbl(-5.1, 0.1, [$P_0$], size: 5.8pt)
  lbl(2.65, 0.1, [$P_1$], size: 5.8pt)
  // 中间插入损耗箭头
  arw((-1.4, 2.92), (1.35, 2.92), stroke: 0.85pt + bblue, scale: 0.32)
  lbl(0, 3.22, [插入损耗（IL）], size: 6.0pt, fill-ink: bblue)
  // 下图：插入无源双端口网络
  portbox(-5.4, -2.5, -3.0, -1.2, [])
  portbox(2.5, 5.4, -3.0, -1.2, [])
  bx(0, -2.1, 4.6, 2.0, [
    #set par(leading: 0.62em)
    #align(center)[无源] \\
    #align(center)[双端口网络]
  ], fill: rgb("#ececec"), stroke-col: ink, size: 6.4pt)
  draw.circle((-4.55, -2.35), radius: 0.36, fill: white, stroke: 0.8pt + ink)
  let pts2 = range(0, 31).map(k => {
    let x = -4.55 + (k / 30 - 0.5) * 0.5
    (x, -2.35 + 0.16 * calc.sin((k / 30) * 2 * calc.pi))
  })
  draw.line(..pts2, stroke: 0.7pt + ink)
  draw.rect((-3.75, -2.6), (-2.75, -2.1), fill: white, stroke: 0.7pt + ink)
  lbl(-3.25, -2.35, [$Z_"source"$], size: 5.6pt)
  draw.line((-2.75, -2.35), (-2.3, -2.35), stroke: 0.85pt + bblue)
  draw.line((-2.3, -2.35), (-2.3, -1.65), stroke: 0.85pt + bblue)
  draw.line((-4.55, -2.75), (-4.55, -3.0), stroke: 0.85pt + bblue)
  draw.line((-2.3, -3.0), (-4.55, -3.0), stroke: 0.85pt + bblue)
  draw.line((2.3, -1.65), (2.3, -2.35), stroke: 0.85pt + bblue)
  draw.line((2.3, -2.35), (4.1, -2.35), stroke: 0.85pt + bblue)
  draw.line((2.3, -3.0), (4.45, -3.0), stroke: 0.85pt + bblue)
  draw.line((4.45, -3.0), (4.45, -2.35), stroke: 0.85pt + bblue)
  draw.rect((4.1, -2.35), (4.8, -1.35), fill: white, stroke: 0.7pt + ink)
  lbl(4.45, -1.85, [$Z_"load"$], size: 5.8pt)
  arw((-3.4, -1.85), (-2.55, -1.85), stroke: 0.7pt + bblue, scale: 0.28)
  lbl(-3.9, -1.85, [$I_0$], size: 5.8pt, fill-ink: bblue)
  arw((2.7, -2.95), (3.55, -2.95), stroke: 0.7pt + bblue, scale: 0.28)
  lbl(3.15, -2.68, [$I_2$], size: 5.8pt, fill-ink: bblue)
  lbl(-4.3, -2.82, [$V_0$], size: 5.8pt, fill-ink: bblue)
  lbl(4.15, -2.55, [$V_2$], size: 5.8pt, fill-ink: bblue)
  lbl(-5.1, -2.85, [$P_0$], size: 5.8pt)
  lbl(2.65, -2.85, [$P_2$], size: 5.8pt)
})

#let fig-6-5() = canvas(length: 0.86cm, {
  // 上图：端口电压电流
  draw.rect((-1.3, 0.65), (1.3, 2.5), fill: white, stroke: 0.85pt + ink)
  lbl(0, 2.08, [双端口], size: 6.6pt)
  lbl(-0.85, 1.42, [1], size: 6.4pt)
  lbl(0.85, 1.42, [2], size: 6.4pt)
  draw.line((-3.3, 1.85), (-1.3, 1.85), stroke: 0.75pt + ink)
  draw.circle((-3.35, 1.85), radius: 0.07, fill: white, stroke: 0.75pt + ink)
  draw.line((-3.3, 0.95), (-1.3, 0.95), stroke: 0.75pt + ink)
  draw.circle((-3.35, 0.95), radius: 0.07, fill: white, stroke: 0.75pt + ink)
  draw.line((1.3, 1.85), (3.3, 1.85), stroke: 0.75pt + ink)
  draw.circle((3.35, 1.85), radius: 0.07, fill: white, stroke: 0.75pt + ink)
  draw.line((1.3, 0.95), (3.3, 0.95), stroke: 0.75pt + ink)
  draw.circle((3.35, 0.95), radius: 0.07, fill: white, stroke: 0.75pt + ink)
  arw((-2.2, 2.1), (-1.4, 2.1), stroke: 0.8pt + bblue, scale: 0.3)
  lbl(-2.25, 2.36, [$I_1$], size: 6.2pt, fill-ink: bblue)
  arw((2.2, 2.1), (1.4, 2.1), stroke: 0.8pt + bblue, scale: 0.3)
  lbl(2.25, 2.36, [$I_2$], size: 6.2pt, fill-ink: bblue)
  arw((-2.85, 1.68), (-2.85, 1.0), stroke: 0.8pt + bblue, scale: 0.3)
  lbl(-3.15, 1.35, [$V_1$], size: 6.2pt, fill-ink: bblue)
  arw((2.85, 1.68), (2.85, 1.0), stroke: 0.8pt + bblue, scale: 0.3)
  lbl(3.15, 1.35, [$V_2$], size: 6.2pt, fill-ink: bblue)
  // 下图：功率波
  draw.rect((-1.3, -2.5), (1.3, -0.65), fill: white, stroke: 0.85pt + ink)
  lbl(0, -1.08, [双端口], size: 6.6pt)
  lbl(0, -1.75, [[#text(size: 8pt, fill: bblue)[$[S]$]]], size: 7pt)
  lbl(-0.85, -1.25, [1], size: 6.4pt)
  lbl(0.85, -1.25, [2], size: 6.4pt)
  draw.line((-3.3, -0.8), (-1.3, -0.8), stroke: 0.75pt + ink)
  draw.circle((-3.35, -0.8), radius: 0.07, fill: white, stroke: 0.75pt + ink)
  draw.line((-3.3, -2.1), (-1.3, -2.1), stroke: 0.75pt + ink)
  draw.circle((-3.35, -2.1), radius: 0.07, fill: white, stroke: 0.75pt + ink)
  draw.line((1.3, -0.8), (3.3, -0.8), stroke: 0.75pt + ink)
  draw.circle((3.35, -0.8), radius: 0.07, fill: white, stroke: 0.75pt + ink)
  draw.line((1.3, -2.1), (3.3, -2.1), stroke: 0.75pt + ink)
  draw.circle((3.35, -2.1), radius: 0.07, fill: white, stroke: 0.75pt + ink)
  arw((-2.85, -1.55), (-1.4, -1.55), stroke: 0.85pt + bblue, scale: 0.3)
  lbl(-2.7, -1.2, [$a_1$], size: 6.2pt, fill-ink: bblue)
  arw((-1.4, -2.02), (-2.85, -2.02), stroke: 0.85pt + bblue, scale: 0.3)
  lbl(-2.7, -2.36, [$b_1$], size: 6.2pt, fill-ink: bblue)
  arw((2.85, -1.55), (1.4, -1.55), stroke: 0.85pt + bblue, scale: 0.3)
  lbl(2.7, -1.2, [$a_2$], size: 6.2pt, fill-ink: bblue)
  arw((1.4, -2.02), (2.85, -2.02), stroke: 0.85pt + bblue, scale: 0.3)
  lbl(2.7, -2.36, [$b_2$], size: 6.2pt, fill-ink: bblue)
})

#let fig-6-7() = canvas(length: 0.86cm, {
  // 系统盒
  let sysbox(cx, label, fg) = {
    draw.rect((cx - 1.15, -1.15), (cx + 1.15, 1.15), fill: white, stroke: 0.8pt + ink)
    lbl(cx, 0.72, label, size: 6.2pt)
    lbl(cx, -0.22, fg, size: 6.4pt, fill-ink: bblue)
  }
  sysbox(-3.85, [系统 1], [$F_1, G_1$])
  sysbox(0, [系统 2], [$F_2, G_2$])
  sysbox(3.85, [系统 n], [$F_n, G_n$])
  // 连线
  for y in (0.75, -0.75) {
    draw.line((-6.0, y), (-5.0, y), stroke: 0.7pt + ink)
    draw.line((-2.7, y), (-1.15, y), stroke: 0.7pt + ink)
    draw.line((1.15, y), (2.7, y), stroke: 0.7pt + ink)
    draw.line((5.0, y), (6.0, y), stroke: 0.7pt + ink)
  }
  for x in (-5.0, -1.15, 1.15, 2.7, 5.0) {
    draw.circle((x, 0.75), radius: 0.07, fill: white, stroke: 0.7pt + ink)
    draw.circle((x, -0.75), radius: 0.07, fill: white, stroke: 0.7pt + ink)
  }
  lbl(-5.9, 0.25, [信号流], size: 5.8pt)
  arw((-6.0, 0.0), (-5.0, 0.0), stroke: 0.65pt + ink, scale: 0.28)
  arw((-2.0, 0.0), (-1.4, 0.0), stroke: 0.65pt + ink, scale: 0.28)
  arw((1.85, 0.0), (2.45, 0.0), stroke: 0.65pt + ink, scale: 0.28)
  lbl(1.45, 0.1, [……], size: 6.4pt)
  arw((5.4, 0.0), (5.95, 0.0), stroke: 0.65pt + ink, scale: 0.28)
})

#let fig-6-9() = canvas(length: 0.82cm, {
  let bb(x, y, w, h, body) = bx(x, y, w, h, body, fill: white, stroke-col: ink, size: 5.4pt)
  // (a) 超外差
  lbl(-5.9, 3.35, [(a) 超外差原理], size: 6.0pt, weight: "bold", anchor: "west")
  bb(-5.55, 2.55, 1.1, 0.72, [射频输入 \ 衰减器])
  bb(-3.75, 2.55, 1.45, 0.72, [预选低通 \ 滤波器])
  draw.circle((-1.85, 2.55), radius: 0.34, fill: white, stroke: 0.7pt + ink)
  draw.line((-2.08, 2.32), (-1.62, 2.78), stroke: 0.65pt + ink)
  draw.line((-2.08, 2.78), (-1.62, 2.32), stroke: 0.65pt + ink)
  lbl(-1.85, 1.95, [混频器], size: 5.2pt)
  bb(0.1, 2.55, 1.3, 0.72, [中频滤波/ \ RBW 滤波器])
  bb(2.05, 2.55, 1.1, 0.72, [包络检波器])
  bb(3.95, 2.55, 1.35, 0.72, [视频带宽 \ 滤波器])
  bb(5.55, 1.35, 0.95, 0.75, [显示器])
  arw((-6.55, 2.55), (-6.1, 2.55), stroke: 0.65pt + ink, scale: 0.28)
  lbl(-6.7, 2.95, [输入 \ 信号], size: 5.2pt)
  arw((-5.0, 2.55), (-4.48, 2.55), scale: 0.28)
  arw((-3.02, 2.55), (-2.18, 2.55), scale: 0.28)
  arw((-1.52, 2.55), (-0.55, 2.55), scale: 0.28)
  lbl(-1.05, 2.82, [中频], size: 5.0pt)
  arw((0.75, 2.55), (1.5, 2.55), scale: 0.28)
  arw((2.6, 2.55), (3.28, 2.55), scale: 0.28)
  arw((4.62, 2.55), (5.1, 2.55), scale: 0.28)
  arw((5.1, 2.55), (5.55, 2.55), scale: 0.28)
  pl(((5.55, 2.55), (5.55, 2.55)), stroke: 0.6pt + ink)
  arw((5.55, 2.55), (5.55, 1.75), scale: 0.28)
  // 扫频发生器与本振
  bb(-3.75, 0.95, 1.45, 0.75, [扫频 \ 发生器])
  draw.circle((-1.85, 0.95), radius: 0.33, fill: white, stroke: 0.7pt + ink)
  let pts = range(0, 31).map(k => {
    let x = -1.85 + (k / 30 - 0.5) * 0.45
    (x, 0.95 + 0.14 * calc.sin((k / 30) * 2 * calc.pi))
  })
  draw.line(..pts, stroke: 0.65pt + ink)
  lbl(-1.85, 0.35, [本振], size: 5.2pt)
  arw((-3.0, 0.95), (-2.2, 0.95), scale: 0.28)
  arw((-1.85, 1.3), (-1.85, 2.18), scale: 0.28)
  // (b) FFT
  lbl(-5.9, -0.25, [(b) FFT 原理], size: 6.0pt, weight: "bold", anchor: "west")
  bb(-5.55, -1.05, 1.1, 0.72, [输入 \ 信号])
  bb(-3.75, -1.05, 1.3, 0.72, [低通 \ 滤波器])
  bb(-1.55, -1.05, 1.35, 0.72, [模数转换器 \ A/D])
  bb(0.75, -1.05, 1.15, 0.72, [存储器 \ RAM])
  bb(2.95, -1.05, 1.25, 0.72, [傅里叶变换 \ FFT])
  bb(5.35, -1.05, 1.15, 0.72, [显示])
  arw((-6.55, -1.05), (-6.1, -1.05), scale: 0.28)
  arw((-5.0, -1.05), (-4.4, -1.05), scale: 0.28)
  arw((-3.1, -1.05), (-2.22, -1.05), scale: 0.28)
  arw((-0.87, -1.05), (0.17, -1.05), scale: 0.28)
  arw((1.32, -1.05), (2.32, -1.05), scale: 0.28)
  arw((3.57, -1.05), (4.77, -1.05), scale: 0.28)
})

// =====================================================================
// 第 7 章
// =====================================================================
#let gndline(x0, x1, y, col: rgb("#2f6fa8")) = {
  draw.line((x0, y), (x1, y), stroke: 1.6pt + col)
  draw.line((x0 + 0.05, y - 0.07), (x1 - 0.05, y - 0.07), stroke: 0.55pt + col)
  draw.line((x0 + 0.12, y - 0.14), (x1 - 0.12, y - 0.14), stroke: 0.45pt + col)
}

#let fig-7-1() = canvas(length: 0.86cm, {
  // 同轴
  draw.circle((-4.65, 0.2), radius: 0.72, fill: white, stroke: 1.3pt + ink)
  draw.circle((-4.65, 0.2), radius: 0.1, fill: ink, stroke: 0.1pt + ink)
  lbl(-4.65, -0.95, [同轴电缆], size: 6.2pt)
  // 微带
  draw.line((-3.25, 0.25), (-2.05, 0.25), stroke: 0.9pt + ink)
  draw.line((-3.25, -0.35), (-2.05, -0.35), stroke: 1.9pt + ink)
  lbl(-2.65, -0.95, [微带线], size: 6.2pt)
  // 带状线
  draw.line((-1.45, 0.32), (-0.15, 0.32), stroke: 1.3pt + ink)
  draw.line((-1.45, 0.02), (-0.15, 0.02), stroke: 0.8pt + ink)
  draw.line((-1.45, -0.28), (-0.15, -0.28), stroke: 1.3pt + ink)
  lbl(-0.8, -0.95, [带状线], size: 6.2pt)
  // 平衡线
  draw.circle((0.85, 0.2), radius: 0.11, fill: ink, stroke: 0.1pt + ink)
  draw.circle((1.55, 0.2), radius: 0.11, fill: ink, stroke: 0.1pt + ink)
  lbl(1.2, -0.95, [平衡线], size: 6.2pt)
  // 波导
  draw.rect((2.75, -0.32), (4.35, 0.72), fill: white, stroke: 1.5pt + ink)
  lbl(3.55, -0.95, [波导], size: 6.2pt)
})

#let fig-7-2() = canvas(length: 0.8cm, {
  // 三个级联段，每段上、下串联支路与并联支路
  let seg(x0) = {
    // 上下导线
    draw.line((x0, 0.85), (x0 + 0.35, 0.85), stroke: 0.65pt + ink)
    draw.line((x0 + 1.05, 0.85), (x0 + 1.4, 0.85), stroke: 0.65pt + ink)
    draw.rect((x0 + 0.35, 0.72), (x0 + 0.7, 0.98), fill: white, stroke: 0.65pt + ink)
    lbl(x0 + 0.525, 1.22, [$R'/2 · d z$], size: 5.2pt)
    draw.rect((x0 + 0.7, 0.72), (x0 + 1.05, 0.98), fill: ink, stroke: 0.65pt + ink)
    lbl(x0 + 0.875, 1.22, [$L'/2 · d z$], size: 5.2pt)
    draw.line((x0, -0.35), (x0 + 0.35, -0.35), stroke: 0.65pt + ink)
    draw.line((x0 + 1.05, -0.35), (x0 + 1.4, -0.35), stroke: 0.65pt + ink)
    draw.rect((x0 + 0.35, -0.48), (x0 + 0.7, -0.22), fill: white, stroke: 0.65pt + ink)
    lbl(x0 + 0.525, -0.78, [$R'/2 · d z$], size: 5.2pt)
    draw.rect((x0 + 0.7, -0.48), (x0 + 1.05, -0.22), fill: ink, stroke: 0.65pt + ink)
    lbl(x0 + 0.875, -0.78, [$L'/2 · d z$], size: 5.2pt)
    // 并联支路：C' dz 与 G' dz
    draw.line((x0 + 1.4, 0.85), (x0 + 1.4, 0.48), stroke: 0.65pt + ink)
    draw.rect((x0 + 1.25, 0.34), (x0 + 1.55, 0.48), fill: white, stroke: 0.65pt + ink)
    draw.line((x0 + 1.4, 0.34), (x0 + 1.4, 0.12), stroke: 0.65pt + ink)
    draw.rect((x0 + 1.25, -0.02), (x0 + 1.55, 0.12), fill: white, stroke: 0.65pt + ink)
    draw.line((x0 + 1.4, -0.02), (x0 + 1.4, -0.35), stroke: 0.65pt + ink)
    lbl(x0 + 1.82, 0.4, [$C' · d z$], size: 5.2pt)
    lbl(x0 + 1.82, 0.05, [$G' · d z$], size: 5.2pt)
    // 节点
    for y in (0.85, -0.35) {
      draw.circle((x0, y), radius: 0.055, fill: ink, stroke: 0.1pt + ink)
      draw.circle((x0 + 1.4, y), radius: 0.055, fill: ink, stroke: 0.1pt + ink)
    }
    // 段括号
    draw.line((x0 + 0.05, -1.18), (x0 + 0.05, -1.32), stroke: 0.5pt + bblue)
    draw.line((x0 + 0.05, -1.32), (x0 + 1.36, -1.32), stroke: 0.5pt + bblue)
    draw.line((x0 + 1.36, -1.32), (x0 + 1.36, -1.18), stroke: 0.5pt + bblue)
  }
  seg(-4.95)
  lbl(-4.25, -1.62, [段 1（长度 $d z$）], size: 5.2pt, fill-ink: bblue)
  seg(-1.95)
  lbl(-1.25, -1.62, [段 2（长度 $d z$）], size: 5.2pt, fill-ink: bblue)
  lbl(0.95, 0.15, [……], size: 6.4pt)
  seg(1.75)
  lbl(2.45, -1.62, [段 $n$（长度 $d z$）], size: 5.2pt, fill-ink: bblue)
})

#let fig-7-3() = canvas(length: 0.82cm, {
  let seg(x0, last: false) = {
    for y in (0.7, -0.55) {
      draw.line((x0, y), (x0 + 0.38, y), stroke: 0.65pt + ink)
      draw.line((x0 + 1.02, y), (x0 + 1.4, y), stroke: 0.65pt + ink)
      draw.rect((x0 + 0.38, y - 0.12), (x0 + 1.02, y + 0.12), fill: ink, stroke: 0.65pt + ink)
      draw.circle((x0, y), radius: 0.055, fill: ink, stroke: 0.1pt + ink)
      draw.circle((x0 + 1.4, y), radius: 0.055, fill: ink, stroke: 0.1pt + ink)
    }
    lbl(x0 + 0.7, 1.05, [$L'/2 · d z$], size: 5.4pt)
    // 并联电容
    draw.line((x0 + 1.4, 0.7), (x0 + 1.4, 0.25), stroke: 0.65pt + ink)
    draw.line((x0 + 1.15, 0.25), (x0 + 1.65, 0.25), stroke: 0.8pt + ink)
    draw.line((x0 + 1.15, 0.12), (x0 + 1.65, 0.12), stroke: 0.8pt + ink)
    draw.line((x0 + 1.4, 0.12), (x0 + 1.4, -0.55), stroke: 0.65pt + ink)
    lbl(x0 + 1.85, 0.18, [$C' · d z$], size: 5.4pt)
  }
  seg(-4.6)
  seg(-2.35)
  lbl(0.25, 0.15, [……], size: 6.4pt)
  seg(1.1)
})

#let fig-7-4() = canvas(length: 0.85cm, {
  // 左侧双线截面
  draw.circle((-3.3, 1.45), radius: 1.05, fill: white, stroke: 0.55pt + luma(160))
  draw.circle((-3.3, 1.45), radius: 0.42, fill: white, stroke: 1.6pt + rgb("#2f6fa8"))
  draw.circle((-1.35, 1.45), radius: 0.42, fill: white, stroke: 1.6pt + rgb("#2f6fa8"))
  draw.circle((-3.3, 1.45), radius: 0.07, fill: white, stroke: 0.8pt + ink)
  draw.line((-3.37, 1.45), (-3.23, 1.45), stroke: 0.6pt + ink)
  draw.line((-3.3, 1.38), (-3.3, 1.52), stroke: 0.6pt + ink)
  draw.circle((-1.35, 1.45), radius: 0.07, fill: rgb("#2f6fa8"), stroke: 0.1pt + rgb("#2f6fa8"))
  // 尺寸标注
  draw.line((-3.72, 1.45), (-3.72, 2.78), stroke: 0.45pt + ink)
  draw.line((-2.88, 1.45), (-2.88, 2.78), stroke: 0.45pt + ink)
  draw.line((-3.72, 2.62), (-2.88, 2.62), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
  lbl(-3.3, 2.86, [$D$], size: 6.4pt)
  draw.line((-3.3, 1.45), (-3.3, 0.05), stroke: 0.45pt + ink)
  draw.line((-1.35, 1.45), (-1.35, 0.05), stroke: 0.45pt + ink)
  draw.line((-3.3, 0.18), (-1.35, 0.18), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
  lbl(-2.33, -0.05, [$d$], size: 6.4pt)
  lbl(-0.6, 1.95, [$epsilon'_(r 2)$], size: 6.2pt)
  lbl(-4.55, 1.95, [$epsilon'_(r 1)$], size: 6.2pt)
  draw.line((-4.5, 1.72), (-3.9, 1.55), stroke: 0.45pt + ink)
  lbl(-3.3, -0.85, [⊕ 电流流入纸面], size: 5.6pt)
  lbl(-3.3, -1.15, [⊙ 电流流出纸面], size: 5.6pt)
  lbl(-3.3, -1.55, [（或双绞线截面）], size: 5.4pt)
})

#let fig-7-5() = canvas(length: 0.85cm, {
  draw.circle((0, 0.35), radius: 1.55, fill: white, stroke: 1.5pt + rgb("#2f6fa8"))
  draw.circle((0, 0.35), radius: 0.58, fill: rgb("#2f6fa8"), stroke: 0.6pt + ink)
  draw.line((-1.25, 0.35), (-1.55, 2.28), stroke: 0.45pt + ink)
  draw.line((-1.25, 0.35), (-0.65, 0.35), stroke: 0.45pt + ink)
  draw.line((-1.55, 2.12), (-0.65, 0.35), stroke: 0.4pt + ink, dashed: true)
  draw.line((-1.55, 2.12), (1.55, 2.12), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
  lbl(0, 2.36, [$D_"coax"$], size: 6.4pt)
  draw.line((-0.58, 1.0), (-0.58, 0.35), stroke: 0.45pt + ink)
  draw.line((0.58, 1.0), (0.58, 0.35), stroke: 0.45pt + ink)
  draw.line((-0.58, 0.88), (0.58, 0.88), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
  lbl(0, 1.12, [$D_"core"$], size: 6.2pt)
  lbl(0, -0.78, [$epsilon_r$], size: 6.2pt)
  lbl(0, -1.0, [介质], size: 5.8pt)
  lbl(2.0, 0.35, [外屏蔽层], size: 5.8pt)
  lbl(0.95, 0.35, [内芯线], size: 5.6pt)
})

#let fig-7-6() = canvas(length: 0.86cm, {
  // 基板
  draw.rect((-4.2, -1.1), (4.2, 1.0), fill: rgb("#d9d9d9"), stroke: 0.6pt + ink)
  gndline(-4.2, 4.2, -1.1)
  // 走线
  draw.rect((-0.7, 1.0), (0.7, 1.28), fill: rgb("#2f6fa8"), stroke: 0.6pt + ink)
  // 尺寸
  draw.line((-0.7, 1.45), (-0.7, 2.25), stroke: 0.45pt + ink)
  draw.line((0.7, 1.45), (0.7, 2.25), stroke: 0.45pt + ink)
  draw.line((-0.7, 2.12), (0.7, 2.12), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
  lbl(0, 2.38, [$w$], size: 6.6pt)
  draw.line((0.92, 1.0), (0.92, 1.28), stroke: 0.45pt + ink)
  draw.line((0.92, 1.0), (0.92, 1.28), stroke: 0.45pt + ink)
  lbl(1.32, 1.14, [$t$], size: 6.4pt)
  draw.line((1.55, 1.0), (1.55, -1.1), stroke: 0.45pt + ink)
  draw.line((1.4, 1.0), (1.7, 1.0), stroke: 0.45pt + ink)
  draw.line((1.4, -1.1), (1.7, -1.1), stroke: 0.45pt + ink)
  draw.line((1.55, 0.86), (1.55, -0.96), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
  lbl(1.92, -0.05, [$h$], size: 6.6pt)
  lbl(2.85, 0.25, [$epsilon_r$], size: 6.4pt)
  lbl(2.85, 0.0, [基板], size: 5.8pt)
  lbl(0, -1.48, [参考（接地）平面], size: 5.8pt)
  lbl(0, 1.62, [信号走线], size: 5.6pt)
})

#let fig-7-7() = canvas(length: 0.86cm, {
  draw.rect((-4.2, -1.1), (4.2, 1.0), fill: rgb("#d9d9d9"), stroke: 0.6pt + ink)
  gndline(-4.2, 4.2, -1.1)
  // 中心走线与两侧共面地
  draw.rect((-4.2, 0.88), (4.2, 1.08), fill: rgb("#2f6fa8"), stroke: 0.6pt + ink)
  draw.rect((-0.45, 0.88), (0.45, 1.18), fill: rgb("#2f6fa8"), stroke: 0.6pt + ink)
  // 缝隙覆盖回介质背景
  draw.rect((-0.95, 0.88), (-0.45, 1.08), fill: rgb("#d9d9d9"), stroke: 0.45pt + ink)
  draw.rect((0.45, 0.88), (0.95, 1.08), fill: rgb("#d9d9d9"), stroke: 0.45pt + ink)
  // 尺寸
  draw.line((-0.45, 1.32), (-0.45, 2.15), stroke: 0.45pt + ink)
  draw.line((0.45, 1.32), (0.45, 2.15), stroke: 0.45pt + ink)
  draw.line((-0.45, 2.02), (0.45, 2.02), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
  lbl(0, 2.28, [$w$], size: 6.4pt)
  draw.line((-0.95, 1.28), (-0.95, 1.78), stroke: 0.45pt + ink)
  draw.line((-0.45, 1.28), (-0.45, 1.78), stroke: 0.45pt + ink)
  draw.line((-0.95, 1.66), (-0.45, 1.66), stroke: 0.45pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.22))
  lbl(-0.7, 1.88, [$s$], size: 6.0pt)
  draw.line((0.45, 1.28), (0.45, 1.78), stroke: 0.45pt + ink)
  draw.line((0.95, 1.28), (0.95, 1.78), stroke: 0.45pt + ink)
  draw.line((0.45, 1.66), (0.95, 1.66), stroke: 0.45pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.22))
  lbl(0.7, 1.88, [$s$], size: 6.0pt)
  draw.line((1.55, 1.18), (1.55, -1.1), stroke: 0.45pt + ink)
  draw.line((1.4, 1.18), (1.7, 1.18), stroke: 0.45pt + ink)
  draw.line((1.4, -1.1), (1.7, -1.1), stroke: 0.45pt + ink)
  lbl(1.95, -0.1, [$h$], size: 6.4pt)
  lbl(2.85, 0.15, [$epsilon_r$], size: 6.4pt)
  lbl(-2.6, 1.38, [共面参考地], size: 5.6pt)
  lbl(0, 1.45, [信号线], size: 5.4pt)
  lbl(0, -1.48, [底部参考（接地）平面], size: 5.6pt)
})

#let fig-7-8() = canvas(length: 0.86cm, {
  draw.rect((-4.2, -1.1), (4.2, 1.0), fill: rgb("#d9d9d9"), stroke: 0.6pt + ink)
  gndline(-4.2, 4.2, 1.0)
  gndline(-4.2, 4.2, -1.1)
  draw.rect((-0.65, 0.0), (0.65, 0.22), fill: rgb("#2f6fa8"), stroke: 0.6pt + ink)
  draw.line((-0.65, 0.42), (-0.65, 1.45), stroke: 0.45pt + ink)
  draw.line((0.65, 0.42), (0.65, 1.45), stroke: 0.45pt + ink)
  draw.line((-0.65, 1.3), (0.65, 1.3), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
  lbl(0, 1.56, [$w$], size: 6.4pt)
  draw.line((1.15, 1.0), (1.15, -1.1), stroke: 0.45pt + ink)
  draw.line((1.0, 1.0), (1.3, 1.0), stroke: 0.45pt + ink)
  draw.line((1.0, -1.1), (1.3, -1.1), stroke: 0.45pt + ink)
  draw.line((1.15, 0.25), (1.15, 0.0), stroke: 0.45pt + ink)
  lbl(1.55, -0.05, [$t$], size: 6.2pt)
  lbl(0.92, 0.35, [$h$], size: 6.2pt)
  lbl(2.9, 0.2, [$epsilon_r$], size: 6.4pt)
  lbl(0, 1.72, [中心导体], size: 5.6pt)
  lbl(0, -1.48, [上下参考（接地）平面], size: 5.6pt)
})

#let fig-7-9() = canvas(length: 0.8cm, {
  // (a) 集总 π 模型
  lbl(-4.9, 2.25, [(a) 集总 π 模型], size: 6.0pt, weight: "bold")
  // 上下串联支路 R/2 + L_loop/2
  for y in (1.35, -0.35) {
    draw.line((-4.9, y), (-4.3, y), stroke: 0.65pt + ink)
    draw.rect((-4.3, y - 0.13), (-3.65, y + 0.13), fill: white, stroke: 0.65pt + ink)
    draw.rect((-3.65, y - 0.13), (-3.0, y + 0.13), fill: ink, stroke: 0.65pt + ink)
    draw.line((-3.0, y), (-1.85, y), stroke: 0.65pt + ink)
    draw.circle((-4.9, y), radius: 0.055, fill: ink, stroke: 0.1pt + ink)
    draw.circle((-1.85, y), radius: 0.055, fill: ink, stroke: 0.1pt + ink)
  }
  lbl(-3.98, 1.65, [$R/2$], size: 5.2pt)
  lbl(-3.32, 1.65, [$L_"loop"/2$], size: 5.2pt)
  lbl(-3.98, -0.65, [$R/2$], size: 5.2pt)
  lbl(-3.32, -0.65, [$L_"loop"/2$], size: 5.2pt)
  // 并联支路 C/2 C C/2
  for (x, cap) in ((-4.35, "C/2"), (-2.95, "C"), (-1.85, "C/2")) {
    draw.line((x, 1.35), (x, 0.72), stroke: 0.65pt + ink)
    draw.line((x - 0.22, 0.72), (x + 0.22, 0.72), stroke: 0.75pt + ink)
    draw.line((x - 0.22, 0.55), (x + 0.22, 0.55), stroke: 0.75pt + ink)
    draw.line((x, 0.55), (x, -0.35), stroke: 0.65pt + ink)
    lbl(x + 0.38, 0.62, [$#cap$], size: 5.2pt)
  }
  // (b) 集总 T 模型
  lbl(1.75, 2.25, [(b) 集总 T 模型], size: 6.0pt, weight: "bold")
  // 左右串联支路 R/4 L_loop/4 R/4 L_loop/4
  for y in (1.35, -0.35) {
    for x0 in ((0.15, 0.8, 1.45, 2.1)) {
      draw.line((x0, y), (x0 + 0.25, y), stroke: 0.65pt + ink)
    }
    draw.rect((0.15, y - 0.13), (0.55, y + 0.13), fill: white, stroke: 0.65pt + ink)
    draw.rect((0.55, y - 0.13), (0.95, y + 0.13), fill: ink, stroke: 0.65pt + ink)
    draw.line((0.95, y), (1.25, y), stroke: 0.65pt + ink)
    draw.rect((1.25, y - 0.13), (1.65, y + 0.13), fill: white, stroke: 0.65pt + ink)
    draw.rect((1.65, y - 0.13), (2.05, y + 0.13), fill: ink, stroke: 0.65pt + ink)
    draw.line((2.05, y), (2.6, y), stroke: 0.65pt + ink)
    draw.circle((0.15, y), radius: 0.055, fill: ink, stroke: 0.1pt + ink)
    draw.circle((2.6, y), radius: 0.055, fill: ink, stroke: 0.1pt + ink)
  }
  lbl(0.35, 1.65, [$R/4$], size: 5.0pt)
  lbl(0.75, 1.65, [$L_"loop"/4$], size: 5.0pt)
  lbl(1.45, 1.65, [$R/4$], size: 5.0pt)
  lbl(1.85, 1.65, [$L_"loop"/4$], size: 5.0pt)
  lbl(0.35, -0.65, [$R/4$], size: 5.0pt)
  lbl(0.75, -0.65, [$L_"loop"/4$], size: 5.0pt)
  lbl(1.45, -0.65, [$R/4$], size: 5.0pt)
  lbl(1.85, -0.65, [$L_"loop"/4$], size: 5.0pt)
  // 中间电容 C
  draw.line((1.25, 1.35), (1.25, 0.62), stroke: 0.65pt + ink)
  draw.line((1.03, 0.62), (1.47, 0.62), stroke: 0.75pt + ink)
  draw.line((1.03, 0.45), (1.47, 0.45), stroke: 0.75pt + ink)
  draw.line((1.25, 0.45), (1.25, -0.35), stroke: 0.65pt + ink)
  lbl(1.65, 0.55, [$C$], size: 5.4pt)
})

#let fig-7-11() = canvas(length: 0.85cm, {
  // 地面
  draw.rect((-4.0, -1.55), (4.0, -1.25), fill: rgb("#d9d9d9"), stroke: 0.5pt + ink)
  gndline(-4.0, 4.0, -1.55)
  // 导线与绝缘层
  draw.circle((0, 0.65), radius: 0.72, fill: white, stroke: 1.5pt + rgb("#2f6fa8"))
  draw.circle((0, 0.65), radius: 0.32, fill: rgb("#2f6fa8"), stroke: 0.5pt + ink)
  // 尺寸 D、d
  draw.line((-0.32, 0.65), (-0.32, 1.75), stroke: 0.45pt + ink)
  draw.line((0.32, 0.65), (0.32, 1.75), stroke: 0.45pt + ink)
  draw.line((-0.32, 1.62), (0.32, 1.62), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.22))
  lbl(0, 1.9, [$D$], size: 6.2pt)
  draw.line((0, 0.65), (0, -1.25), stroke: 0.45pt + ink)
  lbl(0.35, -0.35, [$d$], size: 6.4pt)
  lbl(-1.55, 0.95, [$epsilon'_(r 1)$], size: 6.0pt)
  lbl(1.6, -0.8, [$epsilon'_(r 2)$], size: 6.0pt)
  lbl(0, -2.0, [无限大接地平面], size: 5.8pt)
  lbl(2.23, 0.65, [导线], size: 5.6pt)
})

#let fig-7-14() = canvas(length: 0.85cm, {
  // 传输线
  draw.line((-4.2, 1.18), (4.2, 1.18), stroke: 0.9pt + ink)
  draw.line((-4.2, -0.35), (4.2, -0.35), stroke: 0.9pt + ink)
  // 端口
  draw.circle((-4.35, 1.18), radius: 0.1, fill: white, stroke: 0.75pt + ink)
  draw.circle((-4.35, -0.35), radius: 0.1, fill: white, stroke: 0.75pt + ink)
  draw.circle((-3.9, 1.18), radius: 0.1, fill: white, stroke: 0.75pt + ink)
  draw.circle((-3.9, -0.35), radius: 0.1, fill: white, stroke: 0.75pt + ink)
  draw.line((-4.35, 0.8), (-4.35, 0.42), stroke: 0.6pt + ink)
  draw.line((-4.2, 0.6), (-4.2, 1.18), stroke: 0.6pt + ink)
  // 负载
  draw.rect((3.85, -0.35), (4.55, 1.18), fill: white, stroke: 0.75pt + ink)
  lbl(4.2, 0.42, [$Z_L$], size: 6.6pt)
  // 标注
  draw.line((-3.9, 1.55), (3.85, 1.55), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.28))
  lbl(-0.05, 1.82, [$l$ [m]], size: 6.4pt)
  lbl(-0.05, 0.42, [$Z_0$], size: 7pt)
  arw((-5.7, 0.42), (-4.85, 0.42), stroke: 0.85pt + bblue, scale: 0.34)
  lbl(-5.8, 0.8, [$Z_"in"$], size: 6.8pt, fill-ink: bblue)
})

#let fig-7-15() = canvas(length: 0.85cm, {
  // 坐标轴（虚线矩形）
  draw.line((0, 0), (3.6, 0), stroke: 0.65pt + ink, mark: (end: "stealth", scale: 0.3))
  draw.line((0, 0), (0, 3.4), stroke: 0.65pt + ink, mark: (end: "stealth", scale: 0.3))
  draw.line((0, 3.4), (3.6, 3.4), stroke: 0.45pt + luma(150), dashed: true)
  draw.line((3.6, 0), (3.6, 3.4), stroke: 0.45pt + luma(150), dashed: true)
  // I_charge 向量
  arw((0, 0), (0, 3.15), stroke: 1.0pt + bblue, scale: 0.36)
  lbl(-0.1, 3.55, [$I_"charge" = j omega epsilon' E$], size: 5.8pt)
  // I_loss 向量
  arw((0, 0), (3.3, 0), stroke: 1.0pt + bblue, scale: 0.36)
  lbl(2.85, -0.55, [$I_"loss" = j omega epsilon'' E$], size: 5.8pt)
  // 总电流向量与夹角
  arw((0, 0), (3.05, 2.72), stroke: 0.85pt + ink, scale: 0.34)
  draw.arc((0, 0), start: 0deg, stop: 90deg, radius: 2.2, stroke: 0.55pt + ink)
  draw.arc((0, 0), start: 0deg, stop: 42deg, radius: 1.2, stroke: 0.6pt + ink)
  lbl(1.5, 0.42, [$delta$], size: 6.6pt)
  lbl(0.38, 2.35, [$theta$], size: 6.6pt)
})

#let fig-7-16() = canvas(length: 0.82cm, {
  // 发送器与接收器
  pl(((-5.4, 1.45), (-5.4, 0.15), (-4.25, 0.8)), close: true, fill: white, stroke: 0.75pt + ink)
  lbl(-5.0, 1.05, [发送器], size: 5.2pt)
  pl(((5.4, 1.45), (5.4, 0.15), (4.25, 0.8)), close: true, fill: white, stroke: 0.75pt + ink)
  lbl(4.95, 1.05, [接收器], size: 5.2pt)
  // 平衡传输线
  draw.line((-4.25, 1.05), (4.25, 1.05), stroke: 0.75pt + ink)
  draw.line((-4.25, 0.55), (4.25, 0.55), stroke: 0.75pt + ink)
  lbl(0, 1.78, [平衡传输线], size: 5.8pt)
  // 差模信号（一对反相正弦）
  let sine(x0, y0, ph) = {
    draw.line(..range(0, 31).map(k => {
      let x = x0 + k * 0.055
      (x, y0 + 0.22 * calc.sin((k / 30) * 4 * calc.pi + ph))
    }), stroke: 0.75pt + bblue)
  }
  sine(-3.2, 1.05, 0)
  sine(-3.2, 0.55, calc.pi)
  lbl(-2.3, -0.25, [差模信号], size: 5.4pt, fill-ink: bblue)
  // 共模噪声（同相小波）
  for y in (1.05, 0.55) {
    draw.line(..range(0, 21).map(k => {
      let x = -0.4 + k * 0.045
      (x, y + 0.11 * calc.sin((k / 20) * 6 * calc.pi))
    }), stroke: 0.75pt + luma(110))
  }
  lbl(0.2, -0.25, [共模噪声], size: 5.4pt)
  // 接收端输出
  draw.line((4.25, 0.8), (5.45, 0.8), stroke: 0.75pt + bblue)
  // 接地
  draw.line((3.7, 0.55), (3.7, -0.5), stroke: 0.65pt + ink)
  draw.line((3.5, -0.5), (3.9, -0.5), stroke: 0.75pt + ink)
  draw.line((3.58, -0.64), (3.82, -0.64), stroke: 0.65pt + ink)
  draw.line((3.65, -0.78), (3.75, -0.78), stroke: 0.6pt + ink)
})

#let fig-7-17() = canvas(length: 0.82cm, {
  pl(((-5.4, 1.45), (-5.4, 0.15), (-4.25, 0.8)), close: true, fill: white, stroke: 0.75pt + ink)
  lbl(-5.0, 1.05, [发送器], size: 5.2pt)
  pl(((5.4, 1.45), (5.4, 0.15), (4.25, 0.8)), close: true, fill: white, stroke: 0.75pt + ink)
  lbl(4.95, 1.05, [接收器], size: 5.2pt)
  draw.line((-4.25, 0.8), (4.25, 0.8), stroke: 0.75pt + ink)
  lbl(0, 1.42, [非平衡传输线], size: 5.8pt)
  // 单端信号
  draw.line(..range(0, 31).map(k => {
    let x = -3.2 + k * 0.055
    (x, 0.8 + 0.22 * calc.sin((k / 30) * 4 * calc.pi))
  }), stroke: 0.8pt + bblue)
  lbl(-2.3, -0.25, [单端信号], size: 5.4pt, fill-ink: bblue)
  // 噪声
  draw.line(..range(0, 21).map(k => {
    let x = -0.4 + k * 0.045
    (x, 0.8 + 0.12 * calc.sin((k / 20) * 6 * calc.pi))
  }), stroke: 0.8pt + luma(110))
  lbl(0.2, -0.25, [噪声], size: 5.4pt)
  // 接地回路
  draw.line((-5.1, 0.5), (-5.1, -0.6), stroke: 0.75pt + ink)
  draw.line((-5.1, -0.6), (3.7, -0.6), stroke: 0.75pt + ink)
  draw.line((3.7, -0.6), (3.7, 0.5), stroke: 0.75pt + ink)
  draw.line((4.25, 0.8), (5.45, 0.8), stroke: 0.75pt + bblue)
  draw.line((3.5, -0.6), (3.9, -0.6), stroke: 0.75pt + ink)
  draw.line((3.58, -0.74), (3.82, -0.74), stroke: 0.65pt + ink)
  draw.line((3.65, -0.88), (3.75, -0.88), stroke: 0.6pt + ink)
})

// =====================================================================
// 第 8 章
// =====================================================================
#let fig-8-1() = canvas(length: 0.86cm, {
  // 坐标轴（透视）
  draw.line((0, -0.9), (0, 2.45), stroke: 0.65pt + ink, mark: (end: "stealth", scale: 0.3))
  draw.line((0, 0), (1.55, 1.05), stroke: 0.65pt + ink, mark: (end: "stealth", scale: 0.3))
  draw.line((-2.4, 1.15), (4.45, -0.92), stroke: 0.9pt + ink, mark: (end: "stealth", scale: 0.36))
  lbl(-0.28, 2.56, [$y$], size: 6.4pt)
  lbl(1.72, 1.1, [$x$], size: 6.4pt)
  lbl(4.6, -0.9, [$z$], size: 6.4pt)
  // 沿 z 方向的正弦波：E 垂直（蓝），H 水平（红）
  let zaxis(a, b) = ((a + b) / 2)
  for k in range(0, 81) {
    let t = k / 80
    let p = (-1.85 + 6.0 * t, 0.78 - 1.52 * t)
    let e = 0.95 * calc.sin(t * 4 * calc.pi)
    let h = 0.55 * calc.sin(t * 4 * calc.pi)
    if k > 0 and k < 80 {
      let t0 = (k - 1) / 80
      let p0 = (-1.85 + 6.0 * t0, 0.78 - 1.52 * t0)
      let e0 = 0.95 * calc.sin(t0 * 4 * calc.pi)
      let h0 = 0.55 * calc.sin(t0 * 4 * calc.pi)
      draw.line((p0.at(0), p0.at(1) + e0), (p.at(0), p.at(1) + e), stroke: 0.7pt + bblue)
      draw.line((p0.at(0) + 0.45 * h0, p0.at(1) + 0.78 * h0), (p.at(0) + 0.45 * h, p.at(1) + 0.78 * h), stroke: 0.7pt + rgb("#b03a2e"))
    }
  }
  // 填充竖直电场线（前半波）
  for j in range(0, 11) {
    let k = j * 2
    let t = k / 80
    let x = -1.85 + 6.0 * t
    let y = 0.78 - 1.52 * t
    let e = 0.95 * calc.sin(t * 4 * calc.pi)
    if e > 0.05 {
      draw.line((x, y), (x, y + e), stroke: 0.35pt + luma(170))
    }
  }
  lbl(-0.55, 1.62, [$arrow(E)$], size: 6.2pt, fill-ink: bblue)
  lbl(0.75, 0.18, [$arrow(H)$], size: 6.2pt, fill-ink: rgb("#b03a2e"))
  lbl(3.35, -1.42, [传播方向], size: 6.0pt)
})

#let fig-8-2() = canvas(length: 0.78cm, {
  let panel(cx, title, small: true) = {
    lbl(cx, 2.78, title, size: 5.8pt, weight: "bold")
  }
  // (a) 电小天线
  lbl(-4.5, 3.05, [(a) 电小天线 $D < lambda \/ (2 pi)$], size: 5.9pt, weight: "bold")
  draw.circle((-4.5, 0.55), radius: 1.65, fill: rgb("#f2f2f2"), stroke: 0.6pt + ink)
  draw.circle((-4.5, 0.55), radius: 0.42, fill: rgb("#e8f0f8"), stroke: 0.5pt + bblue)
  // 偶极子
  draw.line((-4.5, -0.25), (-4.5, 1.35), stroke: 1.1pt + bblue)
  draw.line((-4.85, -0.25), (-4.15, -0.25), stroke: 1.1pt + bblue)
  draw.line((-4.85, 1.35), (-4.15, 1.35), stroke: 1.1pt + bblue)
  lbl(-4.5, 0.05, [$D$], size: 5.6pt, fill-ink: bblue)
  // 距离箭头
  draw.line((-4.5, 0.55), (-2.85, 0.55), stroke: 0.55pt + bblue, mark: (end: "stealth", scale: 0.26))
  lbl(-3.55, 0.82, [$d = lambda/(2 pi)$], size: 5.2pt, fill-ink: bblue)
  lbl(-4.5, -0.78, [无功近场], size: 5.4pt, fill-ink: bblue)
  lbl(-4.5, 1.52, [电小天线], size: 5.2pt)
  lbl(-4.5, -1.42, [仅有显著的无功近场], size: 5.0pt, fill-ink: bgray)
  // (b) 电大天线
  lbl(1.65, 3.05, [(b) 电大天线 $D > lambda \/ (2 pi)$], size: 5.9pt, weight: "bold")
  draw.circle((1.65, 0.55), radius: 2.5, fill: rgb("#f4f4f4"), stroke: 0.55pt + luma(140))
  draw.circle((1.65, 0.55), radius: 1.62, fill: rgb("#eef3f8"), stroke: 0.55pt + bblue)
  draw.circle((1.65, 0.55), radius: 0.95, fill: white, stroke: 0.55pt + bblue)
  draw.line((1.65, -0.25), (1.65, 1.35), stroke: 1.1pt + bblue)
  draw.line((1.3, -0.25), (2.0, -0.25), stroke: 1.1pt + bblue)
  draw.line((1.3, 1.35), (2.0, 1.35), stroke: 1.1pt + bblue)
  lbl(1.65, 0.05, [$D$], size: 5.6pt, fill-ink: bblue)
  draw.line((1.65, 0.55), (2.45, 0.55), stroke: 0.5pt + bblue, mark: (end: "stealth", scale: 0.24))
  lbl(2.28, 0.82, [$d = 0.62 sqrt(D^3\/lambda)$], size: 4.8pt, fill-ink: bblue)
  draw.line((1.65, 0.55), (1.65, -0.38), stroke: 0.5pt + bblue, mark: (end: "stealth", scale: 0.24))
  lbl(0.25, -0.5, [$d = (2 D^2)/lambda$], size: 4.8pt, fill-ink: bblue)
  lbl(1.65, 0.15, [无功近场], size: 5.2pt, fill-ink: bblue)
  lbl(1.65, -0.98, [辐射近场], size: 5.2pt, fill-ink: bblue)
  lbl(1.65, -1.68, [远场], size: 5.2pt, fill-ink: bblue)
})

// =====================================================================
// 第 9 章
// =====================================================================
#let fig-9-4() = canvas(length: 0.86cm, {
  // 各向同性辐射器
  draw.circle((0, 0), radius: 1.55, fill: rgb(0, 0, 0, 0), stroke: 0.6pt + luma(130))
  // 有方向性的天线方向图（极坐标近似）
  let pts = range(0, 181).map(k => {
    let th = (k / 180) * 2 * calc.pi - calc.pi
    let c = calc.cos(th)
    let main = 1.55 * calc.pow(calc.max(c, 0), 5)
    let side = 0.48 * calc.exp(-(((calc.abs(th) - 1.05) / 0.17) * ((calc.abs(th) - 1.05) / 0.17)))
    let back = 0.50 * calc.exp(-(((calc.abs(th) - calc.pi) / 0.35) * ((calc.abs(th) - calc.pi) / 0.35)))
    let r = 0.16 + main + side + back
    (r * c, r * calc.sin(th))
  })
  draw.line(..pts, close: true, fill: rgb(47, 111, 168, 40), stroke: 0.85pt + bblue)
  lbl(0, 1.95, [各向同性辐射器], size: 5.8pt)
  lbl(0, 1.72, [增益 = 0 dBi], size: 5.4pt, fill-ink: bblue)
  lbl(3.3, 0.85, [有方向性的天线], size: 5.8pt, fill-ink: bblue)
  lbl(3.3, 0.62, [增益 > 0 dBi], size: 5.4pt, fill-ink: bblue)
  lbl(2.65, 0.12, [主瓣], size: 5.4pt)
  lbl(1.05, 0.95, [旁瓣], size: 5.4pt)
  lbl(-2.3, -0.15, [后瓣], size: 5.4pt)
})

#let fig-9-5() = canvas(length: 0.82cm, {
  // 发射机
  draw.rect((-5.35, -1.1), (-1.35, 1.1), fill: rgb(0, 0, 0, 0), stroke: (paint: luma(150), thickness: 0.5pt, dash: "dashed"))
  lbl(-3.35, 1.35, [带天线的发射机], size: 5.8pt)
  draw.circle((-4.7, 0.1), radius: 0.42, fill: white, stroke: 0.75pt + ink)
  let pts = range(0, 31).map(k => {
    let x = -4.7 + (k / 30 - 0.5) * 0.55
    (x, 0.1 + 0.18 * calc.sin((k / 30) * 2 * calc.pi))
  })
  draw.line(..pts, stroke: 0.65pt + ink)
  bx(-3.85, 0.55, 0.75, 0.45, [$50 thin Omega$], size: 5.2pt)
  draw.line((-4.28, 0.1), (-3.6, 0.1), stroke: 0.65pt + ink)
  draw.line((-3.6, 0.1), (-3.6, 0.33), stroke: 0.65pt + ink)
  draw.line((-3.6, 0.1), (-2.95, 0.1), stroke: 0.65pt + ink)
  bx(-2.55, 0.1, 0.85, 0.42, [电缆 \ 损耗], size: 4.8pt)
  arw((-2.1, 0.1), (-1.45, 0.1), stroke: 0.65pt + ink, scale: 0.26)
  lbl(-1.75, 0.38, [$P_t$], size: 5.6pt)
  lbl(-1.65, -0.75, [$G_"it"$], size: 5.6pt, fill-ink: bblue)
  // 接收机
  draw.rect((1.35, -1.1), (5.35, 1.1), fill: rgb(0, 0, 0, 0), stroke: (paint: luma(150), thickness: 0.5pt, dash: "dashed"))
  lbl(3.35, 1.35, [带天线的接收机], size: 5.8pt)
  lbl(1.65, -0.75, [$G_"ir"$], size: 5.6pt, fill-ink: bblue)
  arw((1.45, 0.1), (2.1, 0.1), stroke: 0.65pt + ink, scale: 0.26)
  lbl(1.78, 0.38, [$P_r$], size: 5.6pt)
  bx(2.55, 0.1, 0.85, 0.42, [电缆 \ 损耗], size: 4.8pt)
  bx(3.85, 0.1, 0.85, 0.42, [$V_"measure"$], size: 4.8pt)
  bx(4.85, 0.78, 0.7, 0.42, [$50 thin Omega$], size: 4.8pt)
  draw.line((2.95, 0.1), (3.4, 0.1), stroke: 0.65pt + ink)
  draw.line((4.28, 0.1), (4.5, 0.1), stroke: 0.65pt + ink)
  draw.line((4.5, 0.1), (4.5, 0.57), stroke: 0.65pt + ink)
  // 空间射线
  for k in range(0, 3) {
    draw.arc((-0.75 + k * 0.35, 0.1), start: -60deg, stop: 60deg, radius: 0.65, stroke: 0.55pt + bblue)
  }
  lbl(0, 1.05, [$S = "EIRP"/(4 pi d^2) = (P_t G_"it")/(4 pi d^2)$], size: 5.6pt, fill-ink: bblue)
})

#let fig-9-6() = canvas(length: 0.86cm, {
  // 回路
  draw.rect((-4.6, -1.4), (4.6, 1.4), fill: rgb(0, 0, 0, 0), stroke: 0pt + ink)
  draw.line((-4.2, 1.15), (4.2, 1.15), stroke: 0.75pt + ink)
  draw.line((-4.2, -1.15), (4.2, -1.15), stroke: 0.75pt + ink)
  draw.line((-4.2, 1.15), (-4.2, 0.62), stroke: 0.75pt + ink)
  draw.line((-4.2, -1.15), (-4.2, -0.62), stroke: 0.75pt + ink)
  // 源 V0
  draw.circle((-4.2, 0), radius: 0.62, fill: white, stroke: 0.75pt + ink)
  let pts = range(0, 31).map(k => {
    let x = -4.2 + (k / 30 - 0.5) * 0.75
    (x, 0.16 * calc.sin((k / 30) * 2 * calc.pi))
  })
  draw.line(..pts, stroke: 0.65pt + ink)
  lbl(-5.15, 0.0, [$V_0$], size: 6.6pt)
  // 天线阻抗 Za
  draw.rect((-2.25, 0.93), (-0.85, 1.38), fill: white, stroke: 0.75pt + ink)
  lbl(-1.55, 1.72, [$Z_a$], size: 6.6pt)
  // 接收机 Zr
  draw.rect((3.15, -0.82), (3.85, 0.82), fill: white, stroke: 0.75pt + ink)
  lbl(4.15, 0.0, [$Z_r$], size: 6.6pt)
  // 端电压 Vr
  draw.circle((2.55, 1.15), radius: 0.075, fill: white, stroke: 0.7pt + ink)
  draw.circle((2.55, -1.15), radius: 0.075, fill: white, stroke: 0.7pt + ink)
  arw((2.35, 1.0), (2.35, -1.0), stroke: 0.85pt + bblue, scale: 0.32)
  lbl(2.62, 0.32, [$V_r$], size: 6.6pt, fill-ink: bblue)
})

#let fig-9-7() = canvas(length: 0.82cm, {
  // 地面
  draw.rect((-5.2, -1.75), (5.2, -0.7), fill: rgb("#dcdcdc"), stroke: 0.55pt + ink)
  for k in range(0, 16) {
    let x = -5.1 + k * 0.67
    draw.line((x, -0.7), (x - 0.28, -1.75), stroke: 0.35pt + luma(150))
  }
  lbl(2.95, -1.28, [反射接地平面], size: 5.6pt)
  // 发射天线与接收天线
  draw.line((-4.1, -0.45), (-4.1, 0.62), stroke: 1.0pt + ink)
  draw.line((-4.45, 0.62), (-3.75, 0.62), stroke: 1.0pt + ink)
  lbl(-4.1, 0.95, [发射天线], size: 5.5pt)
  draw.line((3.75, -0.6), (3.75, 0.45), stroke: 1.0pt + ink)
  draw.line((3.4, 0.45), (4.1, 0.45), stroke: 1.0pt + ink)
  lbl(3.8, 0.8, [接收天线], size: 5.5pt)
  // 镜像天线
  draw.line((-4.1, -1.35), (-4.1, -0.7), stroke: 0.75pt + luma(120), dashed: true)
  draw.line((-4.45, -1.35), (-3.75, -1.35), stroke: 0.75pt + luma(120), dashed: true)
  lbl(-3.9, -1.95, [发射天线的镜像], size: 5.2pt, fill-ink: bgray)
  // 高度
  draw.line((-4.55, -0.7), (-4.55, 0.45), stroke: 0.45pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.22))
  lbl(-4.95, -0.15, [$h$], size: 5.8pt)
  draw.line((-3.65, 0.45), (-3.65, -0.7), stroke: 0.45pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.22))
  lbl(-3.4, -0.2, [$h$], size: 5.8pt)
  // 直达波与反射波
  draw.line((-3.75, 0.45), (3.4, 0.45), stroke: 0.75pt + bblue, mark: (end: "stealth", scale: 0.28))
  lbl(-0.4, 0.72, [$arrow(E)_d$], size: 5.8pt, fill-ink: bblue)
  lbl(-0.5, 0.22, [直达波], size: 5.4pt)
  pl(((-3.75, 0.45), (0.2, -0.7), (3.4, 0.45)), stroke: 0.75pt + rgb("#b03a2e"), arrow: true, scale: 0.28)
  lbl(0.2, -0.88, [反射波 $arrow(E)_r$], size: 5.4pt, fill-ink: rgb("#b03a2e"))
  // 距离 d
  draw.line((-4.1, 1.3), (3.75, 1.3), stroke: 0.45pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.24))
  lbl(0.0, 1.52, [$d$], size: 6.2pt)
})

#let fig-9-11() = canvas(length: 0.84cm, {
  // 电流环路
  draw.rect((-3.6, -0.65), (1.4, 0.65), fill: rgb("#d9d9d9"), stroke: 0.85pt + ink)
  for k in range(0, 16) {
    let x = -3.55 + k * 0.32
    draw.line((x, -0.65), (x - 0.3, 0.65), stroke: 0.3pt + luma(160))
  }
  lbl(-1.1, 0.0, [面积 $A$], size: 5.6pt)
  // 差模源与负载
  draw.circle((-4.2, 0.0), radius: 0.42, fill: white, stroke: 0.75pt + ink)
  let pts = range(0, 31).map(k => {
    let x = -4.2 + (k / 30 - 0.5) * 0.55
    (x, 0.15 * calc.sin((k / 30) * 2 * calc.pi))
  })
  draw.line(..pts, stroke: 0.65pt + ink)
  lbl(-4.95, 0.55, [差模信号源], size: 5.2pt)
  draw.line((-4.2, 0.42), (-4.2, 0.65), stroke: 0.65pt + ink)
  draw.line((-4.2, -0.42), (-4.2, -0.65), stroke: 0.65pt + ink)
  draw.rect((1.4, -0.6), (2.15, 0.6), fill: white, stroke: 0.75pt + ink)
  lbl(2.55, 0.0, [$Z_L$], size: 5.8pt)
  draw.line((-3.6, 0.65), (-4.2, 0.65), stroke: 0.65pt + ink)
  draw.line((-3.6, -0.65), (-4.2, -0.65), stroke: 0.65pt + ink)
  // 环路电流
  arw((-3.0, 0.85), (-1.4, 0.85), stroke: 0.85pt + bblue, scale: 0.3)
  lbl(-2.15, 1.12, [$I_"DM"$], size: 5.8pt, fill-ink: bblue)
  arw((1.4, -0.85), (-0.2, -0.85), stroke: 0.85pt + bblue, scale: 0.3)
  lbl(0.5, -1.12, [$I_"DM"$], size: 5.8pt, fill-ink: bblue)
  // 观测点与距离
  draw.line((0.1, 0.65), (0.1, 2.5), stroke: 0.5pt + ink, dashed: true)
  lbl(0.42, 1.55, [$d$], size: 6.0pt)
  arw((0.1, 2.65), (-2.0, 2.65), stroke: 0.85pt + bblue, scale: 0.3)
  lbl(-1.0, 2.95, [辐射电场 $arrow(E)_"DM"$], size: 5.6pt, fill-ink: bblue)
})

#let fig-9-12() = canvas(length: 0.84cm, {
  // 两根靠近的平行导体
  draw.rect((-4.6, -0.35), (4.5, 0.15), fill: rgb("#d9d9d9"), stroke: 0.75pt + ink)
  for k in range(0, 22) {
    let x = -4.55 + k * 0.42
    draw.line((x, -0.35), (x - 0.35, 0.15), stroke: 0.3pt + luma(160))
  }
  // 共模电流
  arw((-3.2, 0.48), (-1.4, 0.48), stroke: 0.85pt + bblue, scale: 0.3)
  lbl(-2.3, 0.76, [$I_"CM"/2$], size: 5.8pt, fill-ink: bblue)
  arw((-3.2, -0.68), (-1.4, -0.68), stroke: 0.85pt + bblue, scale: 0.3)
  lbl(-2.3, -0.96, [$I_"CM"/2$], size: 5.8pt, fill-ink: bblue)
  // 长度
  draw.line((-4.6, -1.35), (-4.6, -1.65), stroke: 0.45pt + ink)
  draw.line((4.5, -1.35), (4.5, -1.65), stroke: 0.45pt + ink)
  draw.line((-4.6, -1.52), (4.5, -1.52), stroke: 0.45pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.24))
  lbl(0.0, -1.85, [$l$ [m]], size: 6.0pt)
  // 距离与电场
  draw.line((0.2, 0.15), (0.2, 2.4), stroke: 0.5pt + ink, dashed: true)
  lbl(0.52, 1.3, [$d$], size: 6.0pt)
  arw((0.2, 2.6), (-1.9, 2.6), stroke: 0.85pt + bblue, scale: 0.3)
  lbl(-0.9, 2.9, [辐射电场 $arrow(E)_"CM"$], size: 5.6pt, fill-ink: bblue)
})

#let fig-9-13() = canvas(length: 0.84cm, {
  // 地面
  draw.rect((-4.5, -1.7), (4.5, -1.35), fill: rgb("#dcdcdc"), stroke: 0.55pt + ink)
  for k in range(0, 14) {
    let x = -4.4 + k * 0.65
    draw.line((x, -1.35), (x - 0.25, -1.7), stroke: 0.35pt + luma(150))
  }
  lbl(2.9, -1.55, [反射接地平面], size: 5.2pt)
  // PCB 与电缆
  draw.rect((-2.2, 1.1), (0.2, 1.35), fill: rgb("#e8f0f8"), stroke: 0.65pt + ink)
  lbl(-1.0, 1.62, [PCB], size: 5.6pt)
  draw.line((-1.0, 1.1), (-1.0, -1.35), stroke: 1.9pt + rgb("#2f6fa8"))
  lbl(-0.55, -0.15, [电缆], size: 5.4pt)
  lbl(-1.75, 0.35, [$l_"cable"$ [m]], size: 5.4pt)
  // 电流与电压
  arw((-1.0, 0.6), (-1.0, -0.55), stroke: 0.8pt + bblue, scale: 0.3)
  lbl(-0.45, 0.68, [$I_"AM"$], size: 5.6pt, fill-ink: bblue)
  lbl(-0.55, 1.85, [$V_"AM"$], size: 5.6pt, fill-ink: bblue)
  // 辐射电场与距离
  draw.line((-1.0, 1.35), (-3.3, 2.55), stroke: 0.55pt + ink, dashed: true)
  lbl(-2.55, 1.55, [$d$ [m]], size: 5.4pt)
  arw((-3.35, 2.6), (-3.35, 3.2), stroke: 0.85pt + bblue, scale: 0.28)
  lbl(-3.15, 3.45, [$arrow(E)_"AM"$], size: 5.8pt, fill-ink: bblue)
  // 板尺寸
  draw.line((0.2, 1.5), (1.2, 1.5), stroke: 0.45pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.22))
  lbl(1.55, 1.25, [$L$ [m]], size: 5.2pt)
  draw.line((1.9, 1.0), (1.9, 1.45), stroke: 0.45pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.22))
  lbl(2.25, 1.55, [$W$ [m]], size: 5.2pt)
  draw.rect((0.75, 0.72), (1.75, 1.2), fill: rgb(0, 0, 0, 0), stroke: (paint: luma(150), thickness: 0.45pt, dash: "dashed"))
})

// =====================================================================
// 第 10 章
// =====================================================================
#let fig-10-1() = canvas(length: 0.84cm, {
  // 圆导线
  draw.circle((-4.1, 0), radius: 1.45, fill: white, stroke: 1.1pt + rgb("#2f6fa8"))
  draw.circle((-4.1, 0), radius: 1.05, fill: none, stroke: (paint: rgb("#2f6fa8"), thickness: 0.75pt, dash: "dashed"))
  lbl(-4.1, 0.0, [圆导线], size: 6.0pt, fill-ink: rgb("#2f6fa8"))
  lbl(-4.1, 1.95, [趋肤深度 $delta$], size: 6.0pt)
  arw((-3.2, 1.55), (-3.55, 1.05), stroke: 0.55pt + ink, scale: 0.24)
  lbl(-4.1, -1.95, [趋肤深度 $delta$], size: 6.0pt)
  arw((-3.2, -1.55), (-3.55, -1.05), stroke: 0.55pt + ink, scale: 0.24)
  // PCB 走线
  draw.rect((0.2, -1.05), (4.3, 1.05), radius: 0.45, fill: white, stroke: 1.1pt + rgb("#2f6fa8"))
  draw.rect((0.55, -0.72), (3.95, 0.72), radius: 0.32, fill: none, stroke: (paint: rgb("#2f6fa8"), thickness: 0.75pt, dash: "dashed"))
  lbl(2.25, 0.0, [PCB 走线], size: 6.0pt, fill-ink: rgb("#2f6fa8"))
  lbl(2.25, 1.7, [趋肤深度 $delta$], size: 6.0pt)
  arw((2.25, 1.35), (2.25, 0.85), stroke: 0.55pt + ink, scale: 0.24)
  // 电流挤向边缘
  pl(((1.2, -1.55), (2.25, -2.0), (3.3, -1.55)), stroke: 0.55pt + ink, arrow: true, scale: 0.24)
  lbl(2.25, -2.45, [电流被挤向边缘], size: 6.0pt)
})

#let fig-10-2() = canvas(length: 0.86cm, {
  draw.rect((-4.3, -2.3), (4.6, 2.65), fill: none, stroke: 0pt + ink)
  // 坐标轴
  arw((-3.9, -1.85), (4.05, -1.85), stroke: 0.65pt + ink, scale: 0.26)
  arw((-3.9, -1.85), (-3.9, 2.35), stroke: 0.65pt + ink, scale: 0.26)
  // 曲线 exp(-x), x 0..3.2
  let pts = range(0, 65).map(k => {
    let x = 3.15 * k / 64
    let y = calc.exp(-x) * 0.9
    (-3.9 + x / 3.15 * 7.3, -1.85 + y * 3.6)
  })
  draw.line(..pts, stroke: 1.1pt + rgb("#1f4e79"))
  // 网格与刻度
  for k in range(1, 4) {
    let x = -3.9 + k / 3.15 * 7.3
    draw.line((x, -1.85), (x, 2.05), stroke: 0.3pt + luma(210))
    lbl(x, -2.22, [#(if k == 3 {"3"} else [#str(k)])], size: 5.6pt)
  }
  for k in range(0, 5) {
    let y = -1.85 + (k / 4) * 3.6
    draw.line((-3.9, y), (3.45, y), stroke: 0.3pt + luma(215))
    lbl(-4.28, y, [$(k/4)$], size: 5.2pt)
  }
  // 辅助虚线
  let x1 = -3.9 + 1.05 / 3.15 * 7.3
  let y1 = -1.85 + calc.exp(-1.05) * 3.6
  draw.line((x1, -1.85), (x1, y1), stroke: 0.65pt + ink, dashed: true)
  draw.line((-3.9, y1), (x1, y1), stroke: 0.65pt + ink, dashed: true)
  lbl(x1, -2.55, [趋肤深度 $delta$], size: 5.6pt)
  lbl(-2.3, y1 + 0.18, [$J_delta = J_0/e$, $E_delta = E_0/e$, $H_delta = H_0/e$], size: 5.2pt, fill-ink: bblue)
  lbl(0.1, 2.62, [电流密度 $J$ [A/m²]], size: 5.4pt)
  lbl(0.1, 2.38, [电场强度 $E$ [V/m] · 磁场强度 $H$ [A/m]], size: 5.1pt)
  // x 轴标题
  draw.rect((-1.9, -3.15), (1.9, -2.78), fill: white, stroke: 0pt + ink)
  lbl(0, -2.95, [距导体/屏蔽边缘的距离 $d$（以 $delta$ 为单位）], size: 5.4pt)
})

#let fig-10-4() = canvas(length: 0.84cm, {
  // 圆导线
  draw.circle((-3.9, 0), radius: 1.45, fill: white, stroke: 0.85pt + ink)
  draw.circle((-3.9, 0), radius: 1.45, fill: none, stroke: 1.05pt + rgb("#2f6fa8"))
  draw.circle((-3.9, 0), radius: 1.02, fill: none, stroke: (paint: rgb("#2f6fa8"), thickness: 0.65pt, dash: "dashed"))
  draw.line((-4.6, -1.02), (-3.2, 1.02), stroke: 0.45pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.22))
  lbl(-4.9, 0.55, [$D$], size: 6.0pt)
  lbl(-3.9, 1.85, [圆导线], size: 6.0pt)
  lbl(-3.9, -1.85, [趋肤深度 $delta$], size: 5.8pt)
  arw((-3.9, -1.5), (-3.9, -0.85), stroke: 0.5pt + ink, scale: 0.22)
  // PCB 走线
  draw.rect((0.25, -0.72), (4.35, 0.72), fill: white, stroke: 0.85pt + ink)
  draw.rect((0.25, -0.72), (4.35, 0.72), fill: none, stroke: 1.1pt + rgb("#2f6fa8"))
  draw.rect((0.6, -0.42), (4.0, 0.42), fill: none, stroke: (paint: rgb("#2f6fa8"), thickness: 0.65pt, dash: "dashed"))
  lbl(2.3, 1.15, [PCB 走线], size: 6.0pt)
  lbl(2.3, 1.45, [趋肤深度 $delta$], size: 5.8pt)
  arw((2.3, 1.05), (2.3, 0.72), stroke: 0.5pt + ink, scale: 0.22)
  // w 与 h
  draw.line((0.25, -1.05), (4.35, -1.05), stroke: 0.45pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.22))
  lbl(2.3, -1.38, [$w$], size: 6.0pt)
  draw.line((4.62, -0.72), (4.62, 0.72), stroke: 0.45pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.22))
  lbl(4.95, 0.0, [$h$], size: 6.0pt)
  // 图例
  draw.rect((1.75, -1.78), (2.15, -1.38), fill: rgb(47, 111, 168, 70), stroke: rgb("#2f6fa8"))
  lbl(2.25, -1.58, [$A_"eff"$ 近似], size: 5.4pt)
})

#let fig-10-6() = canvas(length: 0.84cm, {
  // 3D 薄片
  let p(x, y) = (x, y)
  draw.line((-2.6, -1.0), (2.3, -1.0), (3.6, 0.55), (-1.3, 0.55), close: true, fill: rgb("#f4f4f4"), stroke: 0.7pt + ink)
  draw.line((-2.6, -1.0), (-2.6, -0.55), (2.3, -0.55), (3.6, 1.0), (3.6, 0.55), stroke: 0.7pt + ink)
  draw.line((-1.3, 0.55), (-1.3, 1.0), (3.6, 1.0), stroke: 0.7pt + ink)
  draw.line((-2.6, -0.55), (-1.3, 1.0), stroke: 0.7pt + ink)
  // 电流方向箭头
  arw((-3.6, -0.9), (0.2, 0.3), stroke: 0.85pt + bblue, scale: 0.3)
  lbl(-2.9, 0.05, [电流方向 $I$ [A]], size: 5.6pt, fill-ink: bblue)
  // 尺寸
  draw.line((-2.6, -1.35), (2.3, -1.35), stroke: 0.45pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.22))
  lbl(0.0, -1.65, [$w$], size: 6.0pt)
  draw.line((2.55, -1.0), (3.85, 0.55), stroke: 0.45pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.22))
  lbl(3.85, -0.45, [$l$], size: 6.0pt)
  draw.line((3.9, 0.55), (3.9, 1.0), stroke: 0.45pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.2))
  lbl(4.18, 0.78, [$h$], size: 6.0pt)
  lbl(0.2, 0.95, [薄层 $h$（薄片）], size: 5.8pt)
})
