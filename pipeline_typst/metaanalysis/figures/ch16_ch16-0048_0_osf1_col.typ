// ============================================================
// 图 16.x OSF 设置页：“Personal access tokens”概览
// 原图：ch16_ch16-0048_0_osf1_col.png（1344×714 px）
// OSF 深色导航栏 + 浅蓝公告栏 + 左侧设置菜单 + 右侧令牌面板与页脚。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st

#let W = 1344
#let H = 714
#let k = kit(W, H, wcm: 15.0)
#let rect = k.rect
#let txt = k.txt
#let pl = k.pl
#let P = k.P
#let t(x, y, body, size: 4.6pt, fill: rgb("#333333"), anchor: "west", weight: "regular") = txt(x, y, body, size: size, fill: fill, anchor: anchor, weight: weight)

// 顶部导航栏（OSF）
#let topbar() = {
  rect(0, 0, W, 40, fill: rgb("#182838"), stroke: none)
  // OSF 星形标志 + 文字
  draw.circle(P(26, 20), radius: 11 * k.u, fill: rgb("#e8e8e8"), stroke: none)
  for i in range(8) {
    let a = i * 45deg
    draw.circle(P(26 + 11 * calc.sin(a), 20 - 11 * calc.cos(a)), radius: 4 * k.u, fill: rgb("#e8e8e8"), stroke: none)
  }
  draw.circle(P(26, 20), radius: 5 * k.u, fill: rgb("#182838"), stroke: none)
  t(46, 20, [OSFHOME ▾], size: 6pt, fill: white, weight: "bold")
  let items = ((776, "My Quick Files"), (884, "My Projects"), (976, "Search"), (1032, "Support"), (1092, "Donate"))
  for (x, s) in items { t(x, 20, s, size: 4.6pt, fill: rgb("#d8e0e8")) }
  draw.circle(P(1200, 20), radius: 10 * k.u, fill: rgb("#8a6a3a"), stroke: none)
  t(1218, 20, [Mathias Harrer ▾], size: 4.6pt, fill: rgb("#d8e0e8"))
}
// 公告栏
#let notice() = {
  rect(0, 40, W, 68, fill: rgb("#cfe2ee"), stroke: none)
  t(18, 54, [Notice: The site will undergo maintenance between Oct 17, 2019 3:00 AM and Oct 17, 2019 8:00 AM (UTC).], size: 4.2pt, fill: rgb("#2a4a66"))
  t(18, 60, [Thank you for your patience.], size: 4.2pt, fill: rgb("#2a4a66"))
}
// 左侧设置菜单
#let settingsmenu(active: 5) = {
  t(36, 112, [Settings], size: 9pt, fill: rgb("#222222"))
  rect(34, 140, 172, 372, fill: rgb("#f7f7f7"), stroke: st(rgb("#dddddd"), 1pt))
  let items = ("Profile information", "Account settings", "Configure add-on accounts", "Notifications", "Developer apps", "Personal access tokens")
  for (i, s) in items.enumerate() {
    let y = 158 + i * 32
    if i == active {
      rect(38, y - 14, 168, y + 14, fill: rgb("#2f6fb5"), stroke: none)
      t(48, y, s, size: 4.4pt, fill: white)
    } else {
      t(48, y, s, size: 4.4pt, fill: rgb("#2a5fa0"))
    }
  }
}
// 页脚版权
#let footer() = {
  draw.line(P(0, 664), P(W, 664), stroke: st(rgb("#e2e2e2"), 1pt))
  t(215, 682, [Copyright © 2011-2019 Center for Open Science | Terms of Use | Privacy Policy | Status | API], size: 4.2pt, fill: rgb("#2a5fa0"))
  t(352, 698, [OSF Guidelines | Reproducibility Project: Psychology | Reproducibility Project: Cancer Biology], size: 4.2pt, fill: rgb("#2a5fa0"))
}

#set page(width: 15.0cm, height: 15.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.6pt, lang: "en")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  topbar()
  notice()
  settingsmenu(active: 5)
  // 右侧面板
  rect(196, 140, 1304, 300, fill: white, stroke: st(rgb("#dddddd"), 1pt))
  t(212, 168, [Personal access tokens], size: 6pt, fill: rgb("#222222"), weight: "bold")
  t(212, 198, [Personal access tokens function like ordinary OAuth access tokens. They can be used to authenticate to], size: 4.4pt)
  t(212, 212, [the API.], size: 4.4pt)
  rect(1158, 186, 1288, 214, fill: rgb("#2f6fb5"), stroke: none, radius: 3pt)
  t(1223, 200, [Create token], size: 4.6pt, fill: white, anchor: "center")
  footer()
})
