// 图 7.1 树木保护策略与昆虫对策的对应关系（双栏框图）
// 原图 1378×1014 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1378
#let PH = 1014
#let W = 13.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.0pt, lang: "zh", region: "cn")

// 简化针叶树剪影
#let conifer(cx, base, h, w) = {
  let c = rgb("#111111")
  draw.line(P(cx - w * 0.06, base), P(cx - w * 0.06, base - h * 0.2),
    P(cx + w * 0.06, base - h * 0.2), P(cx + w * 0.06, base), close: true,
    fill: c, stroke: none)
  for k in range(5) {
    let yb = base - h * 0.15 - k * h * 0.16
    let ww = w * (1 - k * 0.17)
    let pts = ()
    for j in range(9) {
      let t = j / 8
      let x = cx - ww / 2 + ww * t
      let yy = yb - h * 0.16 * (1 - calc.abs(2 * t - 1)) + (if calc.rem(j, 2) == 0 { 6 } else { -4 })
      pts.push((x, yy))
    }
    pts.push((cx + ww / 2, yb + h * 0.05))
    pts.push((cx - ww / 2, yb + h * 0.05))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: c, stroke: none)
  }
}

// 简化甲虫剪影（右侧小蠹虫，朝左）
#let beetle(cx, cy) = {
  let c = rgb("#111111")
  // 鞘翅（长椭圆，倾斜）
  let body = ((cx - 68, cy + 8), (cx - 52, cy - 26), (cx - 10, cy - 42), (cx + 52, cy - 38),
    (cx + 84, cy - 18), (cx + 86, cy + 6), (cx + 54, cy + 24), (cx - 6, cy + 30), (cx - 52, cy + 28))
  draw.line(..body.map(p => P(p.at(0), p.at(1))), close: true, fill: c, stroke: none)
  // 头与前胸（左侧小圆）
  draw.circle(P(cx - 72, cy + 12), radius: 20 * u, fill: c, stroke: none)
  // 触角
  draw.line(P(cx - 86, cy + 4), P(cx - 106, cy - 14), P(cx - 122, cy - 10), stroke: 4pt + c)
  // 足
  for (dx, dy) in ((-54, 26), (-30, 30), (18, 30), (58, 26), (-44, -16), (10, -30)) {
    draw.line(P(cx + dx, cy + dy), P(cx + dx - 10, cy + dy + 26), P(cx + dx + 4, cy + dy + 40), stroke: 4pt + c)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 左侧绿色框：树木保护 ----------
  draw.rect(P(48, 80), P(612, 972), fill: rgb("#D5E6CE"), stroke: 2pt + rgb("#333333"))
  // 标题灰底条
  draw.rect(P(170, 108), P(520, 160), fill: rgb("#C3D5BB"), stroke: none)
  draw.content(P(345, 134), anchor: "center", text(size: 16.2pt)[树木保护])
  draw.rect(P(220, 176), P(400, 226), fill: rgb("#C3D5BB"), stroke: none)
  draw.content(P(310, 201), anchor: "center", text(size: 16.2pt)[策略：])
  // 子标题
  draw.rect(P(112, 258), P(340, 302), fill: rgb("#C9DCC2"), stroke: none)
  draw.content(P(226, 280), anchor: "center", text(size: 15.0pt)[主动防御])

  // 条目文字（左对齐）
  let lx = 100
  let items = (
    (335, "·", "物理防御"),
    (390, "", "（如软木树皮、石细胞、"),
    (440, "", "厚壁组织）"),
    (500, "·", "化学防御"),
    (552, "", "（如萜类、酚类）"),
    (612, "·", "组成型防御"),
    (664, "", "（如预存树脂）"),
    (724, "·", "诱导型防御"),
    (776, "", "（如创伤性树脂道）"),
  )
  for (yy, bullet, txt) in items {
    if bullet != "" {
      draw.content(P(lx, yy), anchor: "west", text(size: 16.2pt)[#bullet])
      draw.content(P(lx + 75, yy), anchor: "west", text(size: 15.0pt)[#txt])
    } else {
      draw.content(P(lx + 75, yy), anchor: "west", text(size: 14.4pt)[#txt])
    }
  }
  // 耐受性部分
  draw.content(P(lx + 80, 850), anchor: "west", text(size: 15.0pt)[耐受性])
  draw.content(P(lx + 140, 898), anchor: "west", text(size: 15.0pt)[高生长速率、提高])
  draw.content(P(lx + 200, 946), anchor: "west", text(size: 15.0pt)[光合速率、])
  draw.content(P(lx + 200, 994), anchor: "west", text(size: 15.0pt)[分枝增多。])
  draw.content(P(lx + 260, 1030), anchor: "west", text(size: 13.2pt)[根部碳储存])

  // 左上角针叶树
  conifer(75, 245, 240, 110)

  // ---------- 中间双箭头 ----------
  // 上方绿色三角（右向）
  draw.line(P(630, 290), P(706, 435), P(630, 580), close: true,
    fill: rgb("#C9DCC2"), stroke: 2pt + rgb("#333333"))
  // 下方黄色三角（右向）
  draw.line(P(630, 620), P(706, 765), P(630, 910), close: true,
    fill: rgb("#F5E6B8"), stroke: 2pt + rgb("#333333"))

  // ---------- 右侧黄色框：昆虫对策 ----------
  draw.rect(P(726, 80), P(1300, 972), fill: rgb("#F7EBC8"), stroke: 2pt + rgb("#333333"))
  draw.rect(P(900, 108), P(1130, 160), fill: rgb("#EEE0B4"), stroke: none)
  draw.content(P(1015, 134), anchor: "center", text(size: 16.2pt)[昆虫])
  draw.rect(P(800, 176), P(1080, 226), fill: rgb("#EEE0B4"), stroke: none)
  draw.content(P(940, 201), anchor: "center", text(size: 16.2pt)[对策：])

  draw.content(P(790, 285), anchor: "west", text(size: 17.4pt)[外部])
  draw.content(P(860, 345), anchor: "west", text(size: 15.0pt)[回避行为])
  draw.content(P(840, 398), anchor: "west", text(size: 15.0pt)[（寄主选择、产卵）])

  draw.content(P(770, 475), anchor: "west", text(size: 16.2pt)[内部])
  let ritems = (
    (520, "·", "尝味与回避"),
    (580, "·", "排泄（被动清除"),
    (632, "", "摄入的有毒物质"),
    (682, "", "经肠道排出）"),
    (740, "·", "解毒（化学"),
    (792, "", "转化与结合"),
    (840, "", "有毒物质）"),
    (898, "·", "隔离（利用有毒"),
    (948, "", "物质作防御或"),
    (998, "", "信息素产生）"),
  )
  for (yy, bullet, txt) in ritems {
    if bullet != "" {
      draw.content(P(790, yy), anchor: "west", text(size: 16.2pt)[#bullet])
      draw.content(P(860, yy), anchor: "west", text(size: 15.0pt)[#txt])
    } else {
      draw.content(P(900, yy), anchor: "west", text(size: 14.4pt)[#txt])
    }
  }
  // 右上角甲虫剪影
  beetle(1240, 120)
})
