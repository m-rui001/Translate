// ============================================================
// 图 16.x OSF Registries “New registration” 表单页面
// 原图：ch16_ch16-0083_0_osf6_col.png（2410×1312 px）
// 深蓝顶栏与标题带 + 左侧步骤导航 + Registration Metadata 表单
// （Title / Description / Contributors）+ Next 按钮与自动保存提示。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st

#let W = 2410
#let H = 1312
#let k = kit(W, H, wcm: 16.0)
#let rect = k.rect
#let txt = k.txt
#let pl = k.pl
#let P = k.P
#let t(x, y, body, size: 5pt, fill: rgb("#333333"), anchor: "west", weight: "regular") = txt(x, y, body, size: size, fill: fill, anchor: anchor, weight: weight)

#set page(width: 16.0cm, height: 16.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#eef2f5"), stroke: none)

  // ---- 顶部深蓝栏 ----
  rect(0, 0, W, 74, fill: rgb("#16283a"), stroke: none)
  // 星形标志 + OSF REGISTRIES
  draw.circle(P(58, 37), radius: 16 * k.u, fill: rgb("#e8e8e8"), stroke: none)
  for i in range(8) {
    let a = i * 45deg
    draw.circle(P(58 + 16 * calc.sin(a), 37 - 16 * calc.cos(a)), radius: 6 * k.u, fill: rgb("#e8e8e8"), stroke: none)
  }
  draw.circle(P(58, 37), radius: 7 * k.u, fill: rgb("#16283a"), stroke: none)
  t(88, 37, [OSF REGISTRIES ▾], size: 7pt, fill: white, weight: "bold")
  for (x, s) in ((1750, "Add New"), (1870, "Help"), (1960, "Donate")) { t(x, 37, s, size: 6pt, fill: rgb("#d8e0e8")) }
  draw.circle(P(2150, 37), radius: 16 * k.u, fill: rgb("#8a6a3a"), stroke: none)

  // ---- 标题带（深蓝渐变）----
  rect(0, 74, W, 220, fill: rgb("#1e3a52"), stroke: none)
  t(38, 130, [Meta-Analysis Project >], size: 6pt, fill: rgb("#b8c8d8"))
  t(38, 190, [New registration], size: 13pt, fill: white)

  // ---- 左侧步骤卡片 ----
  rect(60, 270, 430, 1020, fill: white, stroke: st(rgb("#d8dde2"), 1.2pt), radius: 4pt)
  let steps = ("Metadata", "Study Information", "Design Plan", "Sampling Plan", "Variables", "Analysis Plan", "Other", "Review")
  for (i, s) in steps.enumerate() {
    let y = 320 + i * 70
    draw.circle(P(98, y), radius: 12 * k.u, fill: if i == 0 { rgb("#2f6fb5") } else { white }, stroke: st(if i == 0 { rgb("#2f6fb5") } else { rgb("#9aa8b5") }, 1.5pt))
    if i > 0 {
      draw.line(P(98, y - 58), P(98, y - 12), stroke: st(rgb("#c8d0d8"), 1.2pt))
    }
    t(122, y, s, size: 6.4pt, fill: if i == 0 { rgb("#222222") } else { rgb("#555555") }, weight: if i == 0 { "bold" } else { "regular" })
  }
  // 底部蓝色小三角（滚动提示）
  draw.line(P(190, 990), P(210, 1010), P(230, 990), stroke: st(rgb("#2f6fb5"), 2pt))

  // ---- 主表单卡片 ----
  rect(460, 270, 2350, 1020, fill: white, stroke: st(rgb("#d8dde2"), 1.2pt), radius: 4pt)
  t(500, 322, [Registration Metadata], size: 8.6pt, fill: rgb("#222222"), weight: "bold")
  t(500, 362, [This metadata applies only to the registration you are creating and will not be applied to your], size: 5.4pt, fill: rgb("#555555"))
  t(500, 384, [project.], size: 5.4pt, fill: rgb("#555555"))
  t(500, 448, [Title #raw("*")], size: 5.6pt, weight: "bold")
  rect(500, 466, 1780, 530, fill: white, stroke: st(rgb("#8ab0d0"), 1.4pt), radius: 3pt)
  t(520, 498, [Meta-Analysis Project], size: 6pt)
  t(500, 578, [Description #raw("*")], size: 5.6pt, weight: "bold")
  rect(500, 596, 1780, 800, fill: white, stroke: st(rgb("#8ab0d0"), 1.4pt), radius: 3pt)
  t(500, 858, [Contributors], size: 6.4pt, weight: "bold")
  t(500, 882, [Edit contributors on your project], size: 5pt, fill: rgb("#555555"))
  // 贡献者表头
  rect(500, 904, 1780, 946, fill: rgb("#f4f6f8"), stroke: st(rgb("#dde2e6"), 0.8pt))
  t(560, 925, [Name], size: 5.6pt, weight: "bold")
  t(1000, 925, [Permission], size: 5.6pt, weight: "bold")
  t(1360, 925, [Citation], size: 5.6pt, weight: "bold")
  // 一行（底部被裁切）
  rect(500, 948, 1780, 1020, fill: white, stroke: st(rgb("#e4e8ec"), 0.8pt))
  draw.circle(P(540, 984), radius: 16 * k.u, fill: rgb("#d8c8a8"), stroke: none)
  draw.circle(P(540, 974), radius: 7 * k.u, fill: rgb("#8a6a4a"), stroke: none)
  t(574, 984, [Mathias Harrer], size: 5.6pt)

  // ---- 右侧 Next 按钮与自动保存 ----
  rect(2080, 430, 2290, 500, fill: rgb("#2f6fb5"), stroke: none, radius: 6pt)
  t(2160, 466, [Next →], size: 7.4pt, fill: white, weight: "bold")
  // 自动保存提示（位于按钮下方偏右）
  t(2080, 548, [Auto-saved:], size: 5.4pt, fill: rgb("#444444"), weight: "bold")
  t(2080, 572, [a minute ago], size: 5.4pt, fill: rgb("#777777"))
})
