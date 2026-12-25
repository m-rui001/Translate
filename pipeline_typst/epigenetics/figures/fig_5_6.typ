// 图 5.6：15q11-q13（PWS/AS 区域）父源与母源印记基因簇结构
#set page(width: 13cm, height: (13 * 740 / 1510) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1510
#let H = 740
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")

// 染色体条带（圆头渐变条）
#let bar(y, col1, col2, cap: none) = {
  let cap = if cap == none { col2 } else { cap }
  draw.rect(P(226, y - 13), P(1470, y + 13), radius: 13 * u, fill: gradient.linear(col1, col2, angle: 0deg), stroke: 1pt + rgb("#555555"))
  draw.circle(P(228, y), radius: 14 * u, fill: cap, stroke: 1pt + rgb("#444444"))
}

// 外显子/基因盒（跨条带的圆角块）
#let gbox(x1, x2, y, col) = {
  draw.rect(P(x1, y - 22), P(x2, y + 22), radius: 8 * u, fill: gradient.linear(col.lighten(15%), col.darken(20%), angle: 0deg), stroke: 1.4pt + rgb("#555555"))
}

// 折线小启动子箭头（向上再向右）
#let prom(x, y0, ytop, col: rgb("#444444")) = {
  draw.line(P(x, y0), P(x, ytop), P(x + 46, ytop), stroke: (paint: col, thickness: 2.4pt), mark: (end: "stealth", scale: 0.9, fill: col))
}

// 竖排基因名（旋转 -90°）
#let vname(x, ytop, s, size: 8pt) = {
  draw.content(P(x, ytop), text(size: size, weight: "bold", rotate(-90deg, reflow: true, s)), anchor: "north")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 顶部浅蓝灰色横条
  draw.rect(P(100, 0), P(1470, 35), fill: rgb("#dce4f0"), stroke: none)
  draw.rect(P(100, 35), P(1470, 42), fill: rgb("#a8b4c8"), stroke: none)

  // ================= 父源行 =================
  draw.content(P(125, 165), text(size: 12.5pt, weight: "bold", "父源"), anchor: "center")
  let yp = 220
  bar(yp, rgb("#6a78c8"), rgb("#4a58a0"), cap: rgb("#3a4890"))
  // 灰色启动子相关盒
  for (x1, x2) in ((318, 355), (383, 420), (445, 482), (510, 548)) {
    gbox(x1, x2, yp, rgb("#b8b8b8"))
    prom(x1 + 18, yp - 25, 160)
  }
  // 绿色盒
  for (x1, x2) in ((590, 622), (1305, 1342), (1368, 1406)) { gbox(x1, x2, yp, rgb("#8ab060")) }
  // 灰色 ICE 盒
  gbox(660, 708, yp, rgb("#c0c0c0"))
  prom(672, yp - 25, 160)
  // 紫色盒（snoRNA 簇）
  for (x1, x2) in ((780, 805), (830, 860), (900, 925), (960, 1040), (1105, 1185)) { gbox(x1, x2, yp, rgb("#7a6aa8")) }
  for x in (792, 838, 895, 950, 1112) { prom(x, yp - 25, 160) }

  // 长箭头 LNCAT
  draw.line(P(665, 190), P(665, 122), P(1335, 122), stroke: (paint: rgb("#555555"), thickness: 2.4pt), mark: (end: "stealth", scale: 1.0, fill: rgb("#555555")))
  draw.content(P(1270, 136), text(size: 8.6pt, weight: "bold", style: "italic", "LNCAT"), anchor: "center")

  // ================= 竖排基因名 =================
  let names = (
    (338, 250, "MKRN3"), (405, 250, "MAGEL2"), (468, 250, "NDN"), (530, 250, "C15orf2"),
    (685, 250, "SNURF-SNRPN", 7.6pt), (786, 250, "SNORD107", 7.6pt), (845, 250, "SNORD64", 7.6pt),
    (912, 250, "SNORD109A", 7.6pt), (975, 250, "SNORD116", 7.6pt), (1120, 250, "SNORD115", 7.6pt),
    (1318, 250, "UBE3A"), (1384, 250, "ATP10A"),
  )
  for item in names {
    let x = item.at(0)
    let yt = item.at(1)
    let s = item.at(2)
    let sz = if item.len() > 3 { item.at(3) } else { 8pt }
    vname(x, yt, s, size: sz)
  }
  draw.content(P(600, 340), text(size: 13pt, weight: "bold", "ICE"), anchor: "center")

  // ================= 母源行 =================
  draw.content(P(125, 515), text(size: 12.5pt, weight: "bold", "母源"), anchor: "center")
  let ym = 560
  bar(ym, rgb("#e08090"), rgb("#b84060"), cap: rgb("#a02040"))
  for (x1, x2) in ((318, 355), (383, 420), (445, 482), (510, 548)) { gbox(x1, x2, ym, rgb("#b8b8b8")) }
  for (x1, x2) in ((590, 622), (1305, 1342), (1368, 1406)) { gbox(x1, x2, ym, rgb("#8ab060")) }
  gbox(660, 708, ym, rgb("#c0c0c0"))
  for (x1, x2) in ((780, 805), (830, 860), (900, 925), (960, 1040), (1105, 1185)) { gbox(x1, x2, ym, rgb("#7a6aa8")) }

  // 母源 UBE3A 下方小折箭头
  draw.line(P(1318, ym + 24), P(1318, 620), P(1286, 620), stroke: (paint: rgb("#444444"), thickness: 2.4pt), mark: (end: "stealth", scale: 0.9, fill: rgb("#444444")))

  // ================= 底部大括号 =================
  draw.line(P(298, 628), P(298, 650), P(1210, 650), P(1210, 628), stroke: 3pt + ink)
  draw.content(P(755, 680), text(size: 12pt, weight: "bold", "PWS 区域"), anchor: "center")
  draw.line(P(1245, 628), P(1245, 650), P(1435, 650), P(1435, 628), stroke: 3pt + ink)
  draw.content(P(1345, 680), text(size: 12pt, weight: "bold", "AS 区域"), anchor: "center")
})
