// =====================================================================
// 图 ch13_checklist —— 生物安全核查清单（设施 / 动物圈舍与引种 / 人员与访客）
// 原图：ch13_checklist.png（1000 × 1619 px）
// =====================================================================
#set page(width: 11cm, height: 1619 / 1000 * 11cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 11 / 1000
#let P(x, y) = (x * u, -y * u)

// 配色
#let gold = rgb("#f0b000")
#let maroon = rgb("#6e1f1a")
#let text-col = rgb("#7a2828")
#let white = rgb("#ffffff")

// 金色勾选框：x 左边，y 顶边，s 边长
#let checkbox(x, y, s: 56) = {
  draw.rect(P(x, y), P(x + s, y + s), fill: white, stroke: (paint: rgb("#8a1a18"), thickness: 2.2pt))
  // 金色对勾
  draw.line(P(x + 8, y + s * 0.52), P(x + s * 0.40, y + s * 0.84), P(x + s - 6, y + s * 0.14), stroke: (paint: gold, thickness: 3.8pt))
}

// 正文条目文字：x 左，y 垂直中心
#let item(x, y, s, size: 7.4pt) = {
  draw.content(P(x, y), anchor: "west", text(size: size, fill: text-col)[#s])
}
// 菱形小圆点
#let diamond(x, y) = draw.polygon(P(x, y), 4, radius: 6 * u, fill: text-col, stroke: none)

// 章节金色条 + 标题
#let section-bar(y1, y2, title) = {
  draw.rect(P(60, y1), P(946, y2), fill: gold, stroke: none)
  draw.content(P(500, (y1 + y2) / 2), anchor: "center", text(size: 11.2pt, weight: "bold", fill: maroon)[#title])
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1000, 1619), fill: white, stroke: none)

  // 顶部金色标题带
  draw.rect(P(0, 0), P(1000, 148), fill: gold, stroke: none)
  draw.content(P(500, 62), anchor: "center", text(size: 20pt, weight: "bold", fill: maroon)[生物安全核查清单])

  // ================= 一、设施指南 =================
  section-bar(186, 252, "设施指南")
  let s1 = (
    "车辆停放必须在场外,且易于清洁和消毒",
    "农场边界必须清晰划定,并设有防野生动物围栏",
    "饲料塔应设在周边,并配有各自的吹送管道",
    "良好的粪浆收集和处置设施",
  )
  for (i, s) in s1.enumerate() {
    checkbox(90, 288 + i * 48)
    item(168, 292 + i * 48, s)
  }

  // ================= 二、动物圈舍与引种指南 =================
  section-bar(500, 572, "动物圈舍与引种指南")
  checkbox(90, 612)
  item(168, 628, "通往动物单元外围的长装载通道")
  let sub2 = (
    "应穿过边界,两端设有集结栏",
    "外栏应可冲洗,并向远离单元的方向排水",
    "卡车司机应留在坡道上,养殖者应留在院内",
  )
  for (i, s) in sub2.enumerate() {
    diamond(140, 686 + i * 48)
    item(168, 686 + i * 48, s)
  }
  let s2 = (
    "为新购动物设置现场隔离设施",
    "动物圈舍和建筑物应使犬、猫和害兽无法进入",
    "完全独立的场外尸体收集间",
  )
  for (i, s) in s2.enumerate() {
    checkbox(90, 792 + i * 48)
    item(168, 806 + i * 48, s)
  }

  // ================= 三、设施工作人员与访客指南 =================
  section-bar(976, 1056, "设施工作人员与访客指南")
  checkbox(90, 1094)
  item(168, 1108, "农场设施工作人员必须可使用:")
  let sub3 = (
    "更衣/淋浴设施,有清洁区和污染区分开",
    "洗手站",
    "定期清洁的厕所",
    "专用农场设备",
    "防护服、靴子和车辆",
  )
  for (i, s) in sub3.enumerate() {
    diamond(140, 1162 + i * 48)
    item(168, 1162 + i * 48, s)
  }
  // 访客条目（两行）
  checkbox(90, 1382)
  item(168, 1398, "所有访客需要了解其进入农场可能带来的风险、农场主对他们")
  item(168, 1436, "的期望,以及在不同农场之间需要采取的预防措施")

  // 脚踏消毒池条目 + 两个子项
  checkbox(90, 1478)
  item(168, 1494, "脚踏消毒池应放置合理、维护良好并定期消毒")
  let sub4 = (
    "靴子和脚踏消毒池是生物安全最大的薄弱点",
    "必须清洁,并使用有效消毒剂且定期更换",
  )
  for (i, s) in sub4.enumerate() {
    diamond(140, 1548 + i * 44)
    item(168, 1548 + i * 44, s)
  }
})
