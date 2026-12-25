// =====================================================================
// 图 2.3 —— 启动子处 Pol II 转录起始、暂停与暂停释放（a–e）
// 原图：figures/fig_2_3.png（1510×2003 px）
// (a) 启动子开放/染色质重塑；(b) 前起始复合物组装（TF1、GTFs、Pol II、
//   新生 RNA）；NELF + DSIF 加入；(c) 暂停（Pause region +20 to +60）；
//   P-TEFb 与 TF2 加入；(d) 暂停释放（磷酸化 P 标记、Pol II 与因子解离）；
//   (e) 生产性延伸与暂停区再装载。以下保留全部英文标签、形状与相对布局；
//   核小体/蛋白形状为简化矢量示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1510
#let H = 2003
#let u = 14.0 / W
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#1a1a1a")
#let blue = rgb("#3f9fd8")
#let dblue = rgb("#2b6fa8")
#let orange = rgb("#e8862a")
#let purple = rgb("#b9a8c8")
#let green = rgb("#7fae6a")
#let tan = rgb("#e7d6b5")
#let red = rgb("#d24a35")
#let gray = rgb("#b8b8b8")
#let pink = rgb("#e0709a")

#let txt(x, y, body, size: 7pt, anchor: "center", weight: "regular", angle: 0deg) = {
  let c = text(font: ("Arial", "Noto Sans SC"), size: size, fill: ink, weight: weight, body)
  if angle != 0deg { c = rotate(angle, origin: center, reflow: true, c) }
  draw.content(P(x, y), anchor: anchor, c)
}
#let ln(a, b, s: (paint: ink, thickness: 1.2pt), mark: none) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: s, mark: mark)
#let arrow(a, b, s: (paint: ink, thickness: 5pt), scale: 1.2) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: rgb("#444444"), thickness: 4.5pt), mark: (end: "stealth", scale: scale, fill: rgb("#444444")))
}
#let poly(pts, fill: none, s: (paint: ink, thickness: 1.2pt)) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: s)

// ---------- 核小体：3 个倾斜叠放的灰蓝圆盘 + 黑色 DNA 缠绕 ----------
#let nuc(cx, cy) = {
  // 从后到前 3 个圆盘
  for i in range(3) {
    let ox = -16 + i * 16
    let oy = 8 - i * 4
    // 倾斜椭圆（长轴约 60°，用旋转椭圆多边形近似）
    let pts = ()
    for k in range(96) {
      let a = k * 360deg / 96
      let ex = 16 * calc.cos(a)
      let ey = 38 * calc.sin(a)
      // 旋转 -22°
      let rx = ex * calc.cos(-22deg) - ey * calc.sin(-22deg)
      let ry = ex * calc.sin(-22deg) + ey * calc.cos(-22deg)
      pts.push((cx + ox + rx, cy + oy + ry))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#8f9aac"), stroke: (paint: ink, thickness: 1.3pt))
    // 内圈浅色高光
    let pts2 = ()
    for k in range(96) {
      let a = k * 360deg / 96
      let ex = 9 * calc.cos(a)
      let ey = 24 * calc.sin(a)
      let rx = ex * calc.cos(-22deg) - ey * calc.sin(-22deg)
      let ry = ex * calc.sin(-22deg) + ey * calc.cos(-22deg)
      pts2.push((cx + ox + rx, cy + oy + ry))
    }
    draw.line(..pts2.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#c3ccd8"), stroke: none)
  }
}
// ---------- DNA 主线（带绕过核小体的弯曲） ----------
#let dna-main(y, nucs: (355, 1050)) = {
  let pts = ((85, y),)
  for nx in nucs {
    pts.push((nx - 85, y))
    pts.push((nx - 45, y - 12))
    pts.push((nx - 20, y - 32))
    pts.push((nx, y - 40))
    pts.push((nx + 20, y - 32))
    pts.push((nx + 45, y - 12))
    pts.push((nx + 85, y))
  }
  pts.push((1405, y))
  // 分段绘制：主线较粗
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 3.0pt))
  // DNA 绕过核小体的双线缠绕（细线）
  for nx in nucs {
    draw.catmull(P(nx - 75, y - 2), P(nx - 50, y - 38), P(nx, y - 58), P(nx + 50, y - 38), P(nx + 75, y - 2), stroke: (paint: ink, thickness: 1.6pt))
  }
}
// ---------- Pol II：红色箭头形机体 ----------
#let pol2(x0, yc, rot: 0deg) = {
  let pts = ((x0, yc - 32), (x0 + 165, yc - 32), (x0 + 225, yc), (x0 + 165, yc + 32), (x0, yc + 32))
  poly(pts, fill: rgb("#d94e3a"), s: (paint: rgb("#8e2f20"), thickness: 1.2pt))
  draw.line(P(x0 + 6, yc - 16), P(x0 + 160, yc - 16), P(x0 + 205, yc), P(x0 + 160, yc + 16), P(x0 + 6, yc + 16), close: true, fill: rgb("#e76a55"), stroke: none)
  draw.content(P(x0 + 95, yc), text(font: ("Arial",), size: 7pt, fill: white, weight: "bold", "Pol II"))
}
// ---------- GTFs：灰色渐变矩形 ----------
#let gtfs(x0, y0) = {
  draw.rect(P(x0, y0), P(x0 + 180, y0 + 50), fill: rgb("#c8c8c8"), stroke: (paint: rgb("#666666"), thickness: 1.2pt))
  draw.line(P(x0 + 4, y0 + 6), P(x0 + 176, y0 + 6), P(x0 + 176, y0 + 22), P(x0 + 4, y0 + 22), close: true, fill: rgb("#dddddd"), stroke: none)
  draw.content(P(x0 + 90, y0 + 28), text(size: 6.0pt, "通用转录因子"))
}
// ---------- 蓝圆 TF1 ----------
#let tf1(cx, cy) = {
  draw.circle(P(cx, cy), radius: 42 * u, fill: blue, stroke: (paint: dblue, thickness: 1.2pt))
  draw.circle(P(cx - 10, cy - 8), radius: 24 * u, fill: rgb("#74bde8"), stroke: none)
  draw.content(P(cx, cy), text(size: 7pt, "TF1"))
}
// ---------- 橙圆 NELF ----------
#let nelf(cx, cy, r: 58) = {
  draw.circle(P(cx, cy), radius: r * u, fill: orange, stroke: (paint: rgb("#a85a10"), thickness: 1.2pt))
  draw.circle(P(cx - 8, cy - 8), radius: r * 0.55 * u, fill: rgb("#f2a44e"), stroke: none)
  draw.content(P(cx, cy), text(size: 6.8pt, "NELF"))
}
// ---------- 紫色五边形 DSIF ----------
#let dsif(cx, cy, r: 55) = {
  let pts = ()
  for k in range(5) {
    let a = (-90 + k * 72) * 1deg
    pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  poly(pts, fill: purple, s: (paint: rgb("#6e5a80"), thickness: 1.2pt))
  draw.content(P(cx, cy + 4), text(size: 6.2pt, "DSIF"))
}
// ---------- 绿色菱形 P-TEFb ----------
#let ptefb(cx, cy) = {
  poly(((cx - 110, cy), (cx, cy - 28), (cx + 90, cy), (cx, cy + 28)), fill: rgb("#6faa5e"), s: (paint: rgb("#3f6e34"), thickness: 1.2pt))
  draw.content(P(cx, cy), text(size: 5.5pt, "P-TEFb"))
}
// ---------- 棕褐色菱形 TF2 ----------
#let tf2(cx, cy, s: 1.0) = {
  let r = 42 * s
  poly(((cx - r, cy), (cx, cy - r * 0.85), (cx + r, cy), (cx, cy + r * 0.85)), fill: tan, s: (paint: rgb("#a48c60"), thickness: 1.2pt))
  draw.content(P(cx, cy), text(size: 6.2pt * s, "TF2"))
}
// ---------- 磷酸化标记 P ----------
#let pmark(cx, cy, col: pink, r: 20) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: (paint: rgb("#444444"), thickness: 1.2pt))
  draw.content(P(cx, cy), text(size: 7pt, fill: if col == pink { rgb("#b8305a") } else { rgb("#2a7a4a") }, weight: "bold", "P"))
  // 外圈淡淡色环示意
  draw.circle(P(cx, cy), radius: (r + 4) * u, stroke: (paint: rgb("#888888"), thickness: 0.6pt))
}
// ---------- 蓝色暂停区曲线 ----------
#let blue-loop(x0, x1, y) = {
  draw.catmull(P(x0, y - 25), P(x0 + 22, y + 22), P((x0 + x1) / 2, y + 40), P(x1 - 22, y + 22), P(x1, y - 25), stroke: (paint: rgb("#1890d8"), thickness: 3.2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== (a) Promoter opening ====================
  txt(100, 18, [a   启动子开放], size: 6.2pt, anchor: "west", weight: "bold")
  txt(460, 62, [染色质重塑], size: 7pt)
  dna-main(190, nucs: (355, 1055))
  nuc(355, 152)
  nuc(1055, 152)
  // 蓝色染色质重塑复合体（大球）
  draw.circle(P(650, 85), radius: 96 * u, fill: rgb("#3f8fc8"), stroke: (paint: rgb("#2a6ea0"), thickness: 1.4pt))
  draw.circle(P(640, 80), radius: 74 * u, fill: rgb("#6fb4e2"), stroke: none)
  draw.circle(P(628, 72), radius: 44 * u, fill: rgb("#9fd4f4"), stroke: none)
  tf1(650, 190)
  // TSS 符号（直角基因起始箭头）
  ln((780, 124), (835, 124), s: (paint: ink, thickness: 1.6pt))
  ln((835, 124), (835, 166), s: (paint: ink, thickness: 1.6pt), mark: (end: "stealth", scale: 0.6, fill: ink))
  txt(835, 214, [TSS], size: 6.2pt)

  // 向下箭头 a → b
  arrow((660, 250), (660, 330))
  // ==================== (b) Pre-initiation complex formation ====================
  txt(110, 336, [b   预起始复合物形成], size: 6.2pt, anchor: "west", weight: "bold")
  dna-main(580, nucs: (355, 1050))
  nuc(355, 542)
  nuc(1050, 542)
  tf1(650, 580)
  gtfs(568, 490)
  pol2(757, 520)
  // 新生 RNA（红色粗折线）
  draw.line(P(660, 430), P(700, 458), P(752, 478), stroke: (paint: rgb("#c82a1a"), thickness: 3.2pt))
  // TSS 小箭头
  ln((838, 540), (838, 566), s: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))

  // NELF + DSIF 结合
  nelf(380, 700, r: 60)
  txt(447, 700, [+], size: 13pt)
  dsif(535, 700, r: 56)
  // 弯曲箭头指向下一行
  draw.catmull(P(610, 688), P(640, 710), P(660, 735), P(660, 755), stroke: (paint: ink, thickness: 1.5pt), mark: (end: "stealth", scale: 0.6, fill: ink))
  arrow((660, 620), (660, 748))

  // ==================== (c) Pausing ====================
  txt(100, 772, [c   暂停], size: 6.2pt, anchor: "west", weight: "bold")
  dna-main(930, nucs: (355, 1100))
  nuc(355, 894)
  nuc(1100, 894)
  tf1(650, 930)
  gtfs(568, 864)
  pol2(832, 925)
  nelf(815, 848, r: 55)
  dsif(930, 830, r: 52)
  pmark(715, 825, col: pink)
  // 红色新生 RNA
  draw.line(P(650, 862), P(680, 845), P(710, 842), stroke: (paint: rgb("#c82a1a"), thickness: 3.0pt))
  // TSS 小箭头
  ln((840, 892), (840, 916), s: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  // 暂停区（Pause region +20 to +60）
  ln((835, 965), (835, 1005), s: (paint: ink, thickness: 1.0pt))
  ln((835, 1005), (1022, 1005), s: (paint: ink, thickness: 1.0pt))
  ln((1022, 1005), (1022, 965), s: (paint: ink, thickness: 1.0pt))
  blue-loop(840, 1018, 962)
  txt(905, 1034, [暂停区], size: 6.2pt)
  txt(905, 1056, [+20 至 +60], size: 6.2pt)

  // P-TEFb + TF2 加入（面板 c→d 之间）
  ptefb(420, 1088)
  tf2(490, 1118, s: 0.85)
  arrow((570, 1075), (600, 1150), s: (paint: ink, thickness: 4pt), scale: 0.9)

  // ==================== (d) Pause release ====================
  txt(100, 1190, [d   暂停释放], size: 6.2pt, anchor: "west", weight: "bold")
  // 从左下斜入的 P-TEFb 曲线路径（原图几何弧线）
  draw.catmull(P(565, 1140), P(620, 1070), P(650, 1040), P(690, 1010), stroke: (paint: ink, thickness: 1.4pt))
  dna-main(1460, nucs: (355, 1100))
  nuc(355, 1424)
  nuc(1100, 1424)
  tf2(482, 1422, s: 1.0)
  tf1(650, 1460)
  gtfs(568, 1392)
  pol2(832, 1392)
  ptefb(722, 1228)
  nelf(985, 1245, r: 56)
  dsif(890, 1310, r: 54)
  pmark(715, 1300, col: pink)
  pmark(808, 1312, col: green)
  pmark(908, 1232, col: green)
  // P-TEFb → DSIF/NELF 磷酸化箭头
  draw.catmull(P(790, 1230), P(835, 1240), P(870, 1250), P(892, 1268), stroke: (paint: ink, thickness: 1.5pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  draw.catmull(P(880, 1248), P(855, 1270), P(840, 1290), P(825, 1304), stroke: (paint: ink, thickness: 1.5pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  // 红色新生 RNA
  draw.line(P(735, 1320), P(765, 1340), P(795, 1352), stroke: (paint: rgb("#c82a1a"), thickness: 3.2pt))
  ln((840, 1352), (840, 1378), s: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  blue-loop(842, 1018, 1424)

  // 释放小图（红色 Pol II + 逃逸转录本）与向下箭头
  arrow((640, 1525), (640, 1690), s: (paint: ink, thickness: 4pt), scale: 1.0)
  draw.line(P(660, 1528), P(720, 1550), P(760, 1572), stroke: (paint: rgb("#c82a1a"), thickness: 3.2pt))
  pol2(690, 1592)
  blue-loop(700, 830, 1640)

  // ==================== (e) Productive elongation and refilling ====================
  txt(100, 1718, [e   生产性延伸], size: 6.2pt, anchor: "west", weight: "bold")
  txt(100, 1744, [及暂停区的重新装载], size: 6.2pt, anchor: "west", weight: "bold")
  dna-main(1900, nucs: (355, 1100))
  nuc(355, 1864)
  nuc(1100, 1864)
  tf2(482, 1864, s: 1.0)
  tf1(650, 1900)
  gtfs(568, 1830)
  pol2(762, 1800)
  nelf(765, 1805, r: 50)
  dsif(860, 1795, r: 52)
  pmark(700, 1785, col: pink)
  pmark(870, 1763, col: green)
  draw.line(P(705, 1800), P(730, 1818), P(760, 1825), stroke: (paint: rgb("#c82a1a"), thickness: 3.0pt))
  ln((770, 1840), (770, 1864), s: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  // 下游第二个 Pol II 正在延伸
  pol2(1080, 1795)
  dsif(1160, 1760, r: 52)
  pmark(1058, 1780, col: pink)
  pmark(1160, 1738, col: green)
  draw.line(P(1100, 1762), P(1080, 1788), P(1060, 1800), stroke: (paint: rgb("#c82a1a"), thickness: 3.0pt))
  ln((1095, 1840), (1095, 1864), s: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  // 蓝色新生 RNA 曲线（延伸/再装载）
  draw.catmull(P(760, 1912), P(800, 1958), P(870, 1972), P(930, 1940), P(980, 1905), stroke: (paint: rgb("#1890d8"), thickness: 3.2pt))
  draw.catmull(P(900, 1978), P(980, 2000), P(1080, 1990), P(1155, 1940), P(1200, 1905), stroke: (paint: rgb("#1890d8"), thickness: 3.2pt))
})
