// ============================================================
// 图 16.x OSF 项目 Contributors 页面
// 原图：ch16_ch16-0078_0_osf4_col.png（1344×570 px）
// 左侧筛选栏（Permissions / Bibliographic Contributor）+ 右侧贡献者表
// （Mathias Harrer, Administrator）+ View-only Links 区域。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st

#let W = 1344
#let H = 570
#let k = kit(W, H, wcm: 15.0)
#let rect = k.rect
#let txt = k.txt
#let pl = k.pl
#let P = k.P
#let t(x, y, body, size: 4.4pt, fill: rgb("#333333"), anchor: "west", weight: "regular") = txt(x, y, body, size: size, fill: fill, anchor: anchor, weight: weight)
#let radio(x, y, on: false) = {
  draw.circle(P(x, y), radius: 6 * k.u, fill: white, stroke: st(rgb("#999999"), 1pt))
  if on { draw.circle(P(x, y), radius: 3 * k.u, fill: rgb("#2f6fb5"), stroke: none) }
}

#set page(width: 15.0cm, height: 15.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.4pt, lang: "en")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 顶部导航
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
  rect(444, 38, 522, 74, fill: rgb("#2f6fb5"), stroke: none)
  t(462, 56, [Contributors], size: 4.4pt, fill: white)

  // ---- 左侧筛选栏 ----
  rect(34, 100, 172, 130, fill: white, stroke: st(rgb("#c8c8c8"), 0.9pt))
  t(44, 115, [Filter by name], size: 4pt, fill: rgb("#777777"))
  t(34, 160, [Permissions], size: 4.4pt, weight: "bold")
  let perms = ("Administrator", "Read + Write", "Read")
  for (i, s) in perms.enumerate() {
    radio(44, 184 + i * 24, on: i == 0)
    t(58, 184 + i * 24, s, size: 4.2pt)
  }
  t(34, 270, [Bibliographic Contributor], size: 4.4pt, weight: "bold")
  radio(44, 294, on: true)
  t(58, 294, [Bibliographic], size: 4.2pt)
  radio(44, 320)
  t(58, 320, [Non-Bibliographic], size: 4.2pt)

  // ---- 右侧主区 ----
  t(198, 112, [Contributors], size: 9pt, fill: rgb("#222222"))
  rect(346, 94, 436, 122, fill: rgb("#2f6fb5"), stroke: none, radius: 2pt)
  t(391, 108, [+ Add], size: 4.6pt, fill: white, anchor: "center")
  t(198, 152, [Drag and drop contributors to change listing order.], size: 4.2pt, fill: rgb("#777777"))

  // 表头
  rect(198, 170, 1330, 196, fill: rgb("#f4f4f4"), stroke: st(rgb("#dddddd"), 0.8pt))
  t(300, 183, [Name ▲], size: 4.2pt, fill: rgb("#555555"))
  t(590, 183, [Permissions ✎], size: 4.2pt, fill: rgb("#555555"))
  t(820, 178, [Bibliographic], size: 4.2pt, fill: rgb("#555555"))
  t(820, 188, [Contributor ⓘ], size: 4.2pt, fill: rgb("#555555"))
  // 行
  rect(198, 198, 1330, 246, fill: white, stroke: st(rgb("#e0e0e0"), 0.8pt))
  // 头像
  draw.circle(P(238, 222), radius: 17 * k.u, fill: rgb("#d8c8a8"), stroke: none)
  draw.circle(P(238, 214), radius: 8 * k.u, fill: rgb("#8a6a4a"), stroke: none)
  // 姓名
  t(266, 224, [Mathias Harrer], size: 4.6pt, fill: rgb("#2a5fa0"))
  // 权限下拉
  rect(488, 206, 648, 238, fill: white, stroke: st(rgb("#c8c8c8"), 0.9pt), radius: 2pt)
  t(500, 222, [Administrator], size: 4.4pt)
  pl(((628, 216), (634, 222), (640, 216)), stroke: st(rgb("#555555"), 1pt))
  // 勾选
  rect(820, 214, 836, 230, fill: rgb("#2f6fb5"), stroke: none, radius: 2pt)
  pl(((824, 222), (828, 227), (834, 218)), stroke: st(white, 1.5pt))
  // 删除
  draw.line(P(1212, 214), P(1226, 228), stroke: st(rgb("#666666"), 1.5pt))
  draw.line(P(1226, 214), P(1212, 228), stroke: st(rgb("#666666"), 1.5pt))

  // View-only Links
  draw.line(P(198, 280), P(1330, 280), stroke: st(rgb("#e4e4e4"), 1pt))
  t(198, 312, [View-only Links], size: 8.4pt, fill: rgb("#222222"))
  rect(400, 294, 470, 322, fill: rgb("#6aa85a"), stroke: none, radius: 2pt)
  t(435, 308, [+ Add], size: 4.4pt, fill: white, anchor: "center")
  t(198, 348, [Create a link to share this project to those who have the link can view—but not edit—the project.], size: 4.2pt, fill: rgb("#777777"))
  draw.line(P(0, 520), P(W, 520), stroke: st(rgb("#e2e2e2"), 1pt))
  t(215, 538, [Copyright © 2011-2019 Center for Open Science | Terms of Use | Privacy Policy | Status | API], size: 4.2pt, fill: rgb("#2a5fa0"))
  t(352, 554, [OSF Guidelines | Reproducibility Project: Psychology | Reproducibility Project: Cancer Biology], size: 4.2pt, fill: rgb("#2a5fa0"))
})
