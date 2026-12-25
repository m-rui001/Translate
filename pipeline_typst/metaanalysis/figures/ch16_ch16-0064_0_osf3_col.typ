// ============================================================
// 图 16.x OSF 项目主页：“Meta-Analysis Project”概览
// 原图：ch16_ch16-0064_0_osf3_col.png（1344×761 px）
// OSF 导航/项目导航/公告栏 + 标题与操作按钮 + 元数据 +
// Wiki、Files、Citation、Components、Tags 面板。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st

#let W = 1344
#let H = 761
#let k = kit(W, H, wcm: 15.0)
#let rect = k.rect
#let txt = k.txt
#let pl = k.pl
#let P = k.P
#let t(x, y, body, size: 4.4pt, fill: rgb("#333333"), anchor: "west", weight: "regular") = txt(x, y, body, size: size, fill: fill, anchor: anchor, weight: weight)
#let box(x0, y0, x1, y1, title, titleSize: 5pt) = {
  rect(x0, y0, x1, y1, fill: white, stroke: st(rgb("#dddddd"), 1pt))
  t(x0 + 12, y0 + 20, title, size: titleSize, weight: "bold")
  draw.line(P(x0, y0 + 34), P(x1, y0 + 34), stroke: st(rgb("#e4e4e4"), 0.8pt))
}

#set page(width: 15.0cm, height: 15.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.4pt, lang: "en")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f7f7f7"), stroke: none)
  // 顶部 OSF 导航
  rect(0, 0, W, 38, fill: rgb("#182838"), stroke: none)
  draw.circle(P(24, 19), radius: 10 * k.u, fill: rgb("#e8e8e8"), stroke: none)
  for i in range(8) {
    let a = i * 45deg
    draw.circle(P(24 + 10 * calc.sin(a), 19 - 10 * calc.cos(a)), radius: 3.6 * k.u, fill: rgb("#e8e8e8"), stroke: none)
  }
  draw.circle(P(24, 19), radius: 4.6 * k.u, fill: rgb("#182838"), stroke: none)
  t(44, 19, [OSFHOME ▾], size: 5.6pt, fill: white, weight: "bold")
  for (x, s) in ((776, "My Quick Files"), (884, "My Projects"), (976, "Search"), (1032, "Support"), (1092, "Donate")) { t(x, 19, s, size: 4.4pt, fill: rgb("#d8e0e8")) }
  draw.circle(P(1200, 19), radius: 10 * k.u, fill: rgb("#8a6a3a"), stroke: none)
  t(1218, 19, [Mathias Harrer ▾], size: 4.4pt, fill: rgb("#d8e0e8"))

  // 项目子导航
  rect(0, 38, W, 74, fill: white, stroke: st(rgb("#e0e0e0"), 0.8pt))
  t(34, 56, [Meta-Analysis Project], size: 5.6pt, fill: rgb("#222222"), weight: "bold")
  for (x, s) in ((216, "Files"), (262, "Wiki"), (302, "Analytics"), (360, "Registrations"), (450, "Contributors"), (532, "Add-ons"), (590, "Settings")) {
    t(x, 56, s, size: 4.4pt, fill: rgb("#555555"))
  }
  // 公告栏
  rect(0, 76, W, 102, fill: rgb("#cfe2ee"), stroke: none)
  t(18, 88, [Notice: The site will undergo maintenance between Oct 17, 2019 3:00 AM and Oct 17, 2019 8:00 AM (UTC).], size: 3.8pt, fill: rgb("#2a4a66"))
  t(18, 96, [Thank you for your patience.], size: 3.8pt, fill: rgb("#2a4a66"))

  // 项目标题与操作按钮
  t(34, 130, [Meta-Analysis Project], size: 10pt, fill: rgb("#222222"))
  rect(970, 118, 1034, 142, fill: white, stroke: st(rgb("#c8c8c8"), 0.9pt), radius: 2pt)
  t(1002, 130, [Private], size: 4.2pt, anchor: "center")
  rect(1044, 118, 1130, 142, fill: white, stroke: st(rgb("#c8c8c8"), 0.9pt), radius: 2pt)
  t(1087, 130, [Make Public], size: 4.2pt, anchor: "center")
  rect(1140, 118, 1218, 142, fill: white, stroke: st(rgb("#c8c8c8"), 0.9pt), radius: 2pt)
  t(1179, 130, [⚯ 0], size: 4.2pt, anchor: "center")
  rect(1228, 118, 1274, 142, fill: white, stroke: st(rgb("#c8c8c8"), 0.9pt), radius: 2pt)
  t(1251, 130, [···], size: 4.6pt, anchor: "center")

  // 元数据
  t(34, 156, [Contributors:], size: 4.2pt, fill: rgb("#777777"))
  t(100, 156, [Mathias Harrer], size: 4.2pt, fill: rgb("#2a5fa0"))
  t(34, 172, [Date created: 2019-10-16 05:55 PM | Last Updated: 2019-10-16 05:55 PM], size: 4pt, fill: rgb("#555555"))
  t(34, 188, [#text(weight: "bold")[Category:]], size: 4pt, fill: rgb("#555555"))
  t(34, 204, [Description: Add a brief description to your project], size: 4pt, fill: rgb("#777777"))
  t(34, 220, [License: Add a license], size: 4pt, fill: rgb("#777777"))

  // ---- 左列：Wiki / Files ----
  box(34, 240, 654, 320, [Wiki], titleSize: 4.8pt)
  rect(48, 286, 640, 308, fill: white, stroke: st(rgb("#c8c8c8"), 0.8pt))
  t(58, 297, [Add important information, links, or images here to describe your project.], size: 4pt, fill: rgb("#777777"))

  box(34, 336, 654, 548, [Files], titleSize: 4.8pt)
  rect(48, 382, 640, 406, fill: rgb("#f2f2f2"), stroke: st(rgb("#c8c8c8"), 0.8pt))
  t(58, 394, [Click on a storage provider or drag and drop to upload], size: 4pt, fill: rgb("#777777"))
  // 文件表头
  rect(34, 418, 654, 440, fill: rgb("#f0f0f0"), stroke: st(rgb("#dddddd"), 0.8pt))
  t(46, 429, [Name ▲], size: 4pt, fill: rgb("#777777"))
  t(520, 429, [Modified ▲], size: 4pt, fill: rgb("#777777"))
  // 两行
  rect(34, 442, 654, 470, fill: white, stroke: st(rgb("#e4e4e4"), 0.8pt))
  draw.circle(P(58, 456), radius: 9 * k.u, fill: rgb("#2f6fb5"), stroke: none)
  t(78, 456, [Meta-Analysis Project], size: 4.4pt)
  t(522, 456, [—], size: 4.2pt)
  rect(34, 472, 654, 500, fill: white, stroke: st(rgb("#e4e4e4"), 0.8pt))
  draw.circle(P(58, 486), radius: 9 * k.u, fill: rgb("#2f6fb5"), stroke: none)
  t(78, 486, [OSF Storage (United States)], size: 4.4pt)
  t(522, 486, [—], size: 4.2pt)

  // ---- 右列：Citation / Components / Tags ----
  box(672, 240, 1310, 350, [Citation], titleSize: 4.8pt)
  rect(1080, 274, 1296, 304, fill: rgb("#f4f4f4"), stroke: st(rgb("#c8c8c8"), 0.8pt))
  t(1092, 289, [▾], size: 4pt, fill: rgb("#777777"))
  draw.line(P(672, 318), P(1310, 318), stroke: st(rgb("#e4e4e4"), 0.8pt))

  box(672, 366, 1310, 446, [Components], titleSize: 4.8pt)
  rect(1098, 376, 1196, 400, fill: rgb("#f2f2f2"), stroke: st(rgb("#c8c8c8"), 0.8pt))
  t(1147, 388, [Add Component], size: 4pt, anchor: "center")
  rect(1204, 376, 1296, 400, fill: rgb("#f2f2f2"), stroke: st(rgb("#c8c8c8"), 0.8pt))
  t(1250, 388, [Link Projects], size: 4pt, anchor: "center")
  t(684, 422, [Add components to organize your project.], size: 4pt, fill: rgb("#777777"))

  box(672, 462, 1310, 560, [Tags], titleSize: 4.8pt)
  rect(686, 510, 1296, 538, fill: white, stroke: st(rgb("#c8c8c8"), 0.8pt))
  t(698, 524, [Add a tag to enhance discoverability], size: 4pt, fill: rgb("#777777"))
})
