// ============================================================
// 图 16.x OSF 设置页：创建 Personal access token 表单
// 原图：ch16_ch16-0052_0_osf2_col.png（1344×732 px）
// Token name 输入框（OSF Token）、四项 Scope 复选框、Create token 按钮。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st

#let W = 1344
#let H = 732
#let k = kit(W, H, wcm: 15.0)
#let rect = k.rect
#let txt = k.txt
#let pl = k.pl
#let P = k.P
#let t(x, y, body, size: 4.6pt, fill: rgb("#333333"), anchor: "west", weight: "regular") = txt(x, y, body, size: size, fill: fill, anchor: anchor, weight: weight)

#set page(width: 15.0cm, height: 15.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.6pt, lang: "en")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 顶部导航
  rect(0, 0, W, 40, fill: rgb("#182838"), stroke: none)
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
  // 公告
  rect(0, 40, W, 68, fill: rgb("#cfe2ee"), stroke: none)
  t(18, 54, [Notice: The site will undergo maintenance between Oct 17, 2019 3:00 AM and Oct 17, 2019 8:00 AM (UTC).], size: 4.2pt, fill: rgb("#2a4a66"))
  t(18, 60, [Thank you for your patience.], size: 4.2pt, fill: rgb("#2a4a66"))
  // 设置菜单
  t(36, 112, [Settings], size: 9pt, fill: rgb("#222222"))
  rect(34, 140, 172, 372, fill: rgb("#f7f7f7"), stroke: st(rgb("#dddddd"), 1pt))
  let items2 = ("Profile information", "Account settings", "Configure add-on accounts", "Notifications", "Developer apps", "Personal access tokens")
  for (i, s) in items2.enumerate() {
    let y = 158 + i * 32
    if i == 5 {
      rect(38, y - 14, 168, y + 14, fill: rgb("#2f6fb5"), stroke: none)
      t(48, y, s, size: 4.4pt, fill: white)
    } else {
      t(48, y, s, size: 4.4pt, fill: rgb("#2a5fa0"))
    }
  }
  // 右侧表单面板
  rect(196, 140, 1304, 618, fill: white, stroke: st(rgb("#dddddd"), 1pt))
  t(212, 166, [Personal access tokens], size: 6pt, weight: "bold")
  draw.line(P(196, 184), P(1304, 184), stroke: st(rgb("#e0e0e0"), 1pt))
  // 返回链接
  pl(((222, 210), (212, 202), (222, 194)), stroke: st(rgb("#2f6fb5"), 1.2pt))
  t(230, 202, [Back to list of tokens], size: 4.4pt, fill: rgb("#2a5fa0"))
  t(212, 236, [Create token], size: 5.6pt, weight: "bold")
  t(212, 268, [Token name], size: 4.4pt, weight: "bold")
  rect(212, 282, 1298, 320, fill: white, stroke: st(rgb("#b8b8b8"), 1.2pt), radius: 2pt)
  t(224, 301, [OSF Token], size: 4.6pt)
  // Scopes
  t(212, 352, [Scopes], size: 5.6pt, weight: "bold")
  t(212, 378, [Scopes limit access for personal access tokens.], size: 4.4pt)
  let scopes = (
    ("osf.full_read", "View all information associated with this account, including for private projects."),
    ("osf.full_write", "View and edit information associated with this account, including for private projects."),
    ("osf.users.profile_read", "Read your profile data"),
    ("osf.users.email_read", "Read your primary email address."),
  )
  for (i, (name, desc)) in scopes.enumerate() {
    let y = 404 + i * 42
    rect(214, y - 8, 230, y + 8, fill: rgb("#2f6fb5"), stroke: none, radius: 2pt)
    pl(((218, y), (222, y + 5), (228, y - 4)), stroke: st(white, 1.4pt))
    t(240, y, name, size: 4.4pt, weight: "bold")
    t(240, y + 13, desc, size: 4.2pt, fill: rgb("#666666"))
  }
  rect(212, 570, 308, 602, fill: rgb("#2f6fb5"), stroke: none, radius: 3pt)
  t(260, 586, [Create token], size: 4.6pt, fill: white, anchor: "center")
  // 页脚
  draw.line(P(0, 664), P(W, 664), stroke: st(rgb("#e2e2e2"), 1pt))
  t(215, 682, [Copyright © 2011-2019 Center for Open Science | Terms of Use | Privacy Policy | Status | API], size: 4.2pt, fill: rgb("#2a5fa0"))
  t(352, 698, [OSF Guidelines | Reproducibility Project: Psychology | Reproducibility Project: Cancer Biology], size: 4.2pt, fill: rgb("#2a5fa0"))
})
