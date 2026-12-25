// 图 2.17 —— 人类 Y 染色体上的 STR 位置示意图（原图 720×540）
// 上方为 0–30 Mb 坐标轴与各 DYS 位点标记；下方为 Y 染色体 p/q 臂 ideogram、
// 端粒（橙色）、着丝粒与异染色质区；黄色红框为最小单倍型位点集合。
#import "/figures/_vec_common.typ": *
#let W = 720
#let H = 540
#let u = 10.5 / W
#let blue = rgb("#1F3BAE")
#let orange = rgb("#E89020")

#fig(W, H, u, P => {
  let ink = black
  // 标题
  t(P, 360, 30, "Y STR Positions along Y 染色体", size: 14pt, anchor: "center")
  t(P, 360, 68, "New Y STRs from Mike Hammer's group", size: 9.5pt, style: "italic", anchor: "center")
  // 坐标轴
  let ax0 = 102
  let xm(v) = ax0 + v * 16.3 // 每 Mb 像素
  let ay = 210
  seg(P, 95, ay, 600, ay, paint: ink, sw: 1.6pt)
  for v in range(0, 31) {
    let len = if calc.rem(v, 5) == 0 { 8 } else { 4 }
    seg(P, xm(v), ay, xm(v), ay + len, paint: ink, sw: 1.2pt)
  }
  for v in (0, 5, 10, 15, 20, 25, 30) {
    t(P, xm(v), ay + 20, str(v), size: 9pt, anchor: "center")
  }
  t(P, 72, ay + 20, "Mb", size: 9pt, anchor: "end")
  // 黑色“新 STR”标记：位置与标签（上方引线）
  let newstr = (
    ("DYS453", 1.0, (4, 185)), ("DYS456", 2.2, (1, 196)), ("DYS446", 2.5, (0, 165)),
    ("DYS463", 3.0, (0, 138)), ("DYS458", 3.8, (2, 108)), ("DYS455", 4.2, (-4, 150)),
    ("DYS450", 4.6, (12, 122)), ("DYS449", 5.0, (20, 150)), ("DYS454", 5.3, (28, 162)),
    ("DYS447", 11.2, (0, 185)),
    ("DYS464a", 18.4, (-8, 145)), ("DYS448", 19.1, (8, 170)), ("DYS464b", 19.6, (10, 120)),
    ("DYS452", 20.0, (8, 188)), ("DYS459a", 21.3, (10, 110)), ("DYS464c", 22.4, (20, 140)),
    ("DYS464d", 23.0, (28, 168)), ("DYS459b", 23.6, (8, 190)),
  )
  for (name, mb, (dx, ly)) in newstr {
    let xx = xm(mb)
    seg(P, xx, ay, xx, ay - 42, paint: ink, sw: 1pt)
    let lx = xx + dx
    // 折线引线到标签
    seg(P, xx, ay - 42, lx + 12, ly + 4, paint: ink, sw: 1pt)
    t(P, lx + 4, ly, name, size: 7.6pt, anchor: "start")
  }
  // 蓝色“最小单倍型”标记及标签（下方）
  let bl = (
    ("DYS393", 0.5, -5, 290), ("DYS19", 7.8, 0, 296), ("DYS391", 10.4, 2, 320),
    ("DYS389I", 12.8, -8, 302), ("DYS389II", 14.0, 0, 318), ("DYS390", 16.4, 0, 296),
    ("DYS385a", 18.4, -4, 320), ("DYS385b", 20.2, -2, 320), ("DYS392", 23.0, 0, 296),
  )
  for (name, mb, dx, ly) in bl {
    let xx = xm(mb)
    seg(P, xx, ay, xx, ay + 42, paint: blue, sw: 2.4pt)
    seg(P, xx, ay + 42, xx + dx, ly - 8, paint: blue, sw: 1pt)
    t(P, xx + dx, ly, name, size: 8pt, fill: blue, weight: "bold", anchor: "center")
  }
  // 黄色红框：Minimal haplotype loci
  box(P, 65, 352, 282, 384, fill: rgb("#F7E22B"), paint: rgb("#D8262C"), sw: 2pt)
  t(P, 174, 368, "Minimal haplotype loci", size: 9pt, fill: rgb("#E8501A"), weight: "bold", anchor: "center")
  // 红框上方的虚线连接
  seg(P, 105, 232, 105, 350, paint: ink, sw: 0.9pt, dash: (3pt, 3pt))
  seg(P, 174, 384, 174, 405, paint: ink, sw: 0.9pt, dash: (3pt, 3pt))
  // 从坐标轴到染色体异染色质区的虚线
  seg(P, 420, 232, 495, 405, paint: ink, sw: 0.9pt, dash: (3pt, 3pt))
  seg(P, 600, 232, 660, 405, paint: ink, sw: 0.9pt, dash: (3pt, 3pt))

  // 底部染色体 ideogram
  let cy = 430
  let hh = 46
  // 主体（左右圆角长条）
  let pts = ()
  for k in range(11) {
    let a = -calc.pi / 2 + k * calc.pi / 10
    pts.push((100 + 20 * calc.cos(a), cy + hh / 2 * calc.sin(a)))
  }
  pts.push((668, cy + hh / 2))
  for k in range(11) {
    let a = calc.pi / 2 + k * calc.pi / 10
    pts.push((682 + 20 * calc.cos(a), cy + hh / 2 * calc.sin(a)))
  }
  pts.push((682, cy - hh / 2))
  pts.push((100, cy - hh / 2))
  ln(P, pts, closed: true, fill: white, paint: ink, sw: 1.6pt)
  // 橙色端粒（两端）
  box(P, 78, cy - hh / 2, 112, cy + hh / 2, fill: orange, paint: ink, sw: 1pt, radius: 8pt)
  box(P, 668, cy - hh / 2, 702, cy + hh / 2, fill: orange, paint: ink, sw: 1pt, radius: 8pt)
  // 着丝粒
  box(P, 255, cy - hh / 2, 272, cy + hh / 2, fill: white, paint: ink, sw: 1.4pt)
  seg(P, 255, cy, 272, cy, paint: ink, sw: 1.2pt)
  // p / q 标签
  t(P, 180, cy + 4, "p", size: 12pt, weight: "bold", anchor: "center")
  t(P, 410, cy + 4, "q", size: 12pt, weight: "bold", anchor: "center")
  // 异染色质交叉网纹区
  box(P, 495, cy - hh / 2, 650, cy + hh / 2, paint: ink, sw: 1.2pt)
  for k in range(14) {
    let x1 = 495 + k * 11
    seg(P, x1, cy - hh / 2, x1 + 26, cy + hh / 2, paint: rgb("#666666"), sw: 0.6pt)
    seg(P, x1 + 26, cy - hh / 2, x1, cy + hh / 2, paint: rgb("#666666"), sw: 0.6pt)
  }
  // 底部文字
  t(P, 42, 492, "Pseudoautosomal", size: 8pt, fill: orange, anchor: "start")
  t(P, 42, 505, "区域", size: 8pt, fill: orange, anchor: "start")
  t(P, 495, 492, "heterochromatin", size: 8pt, fill: ink, anchor: "start")
  t(P, 585, 492, "Pseudoautosomal", size: 8pt, fill: orange, anchor: "start")
  t(P, 585, 505, "区域", size: 8pt, fill: orange, anchor: "start")
}, size: 8pt)
