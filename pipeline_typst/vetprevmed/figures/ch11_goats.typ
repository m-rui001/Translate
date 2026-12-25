// =====================================================================
// 图 ch11_goats —— 山羊/母羊各生理阶段的营养要点（干奶期、妊娠期、妊娠后期、泌乳期）
// 原图：ch11_goats.png（1000 × 3000 px）
// =====================================================================
#set page(width: 11cm, height: 33cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 11 / 1000
#let P(x, y) = (x * u, -y * u)

// 配色
#let maroon = rgb("#7a0f22")
#let border-yellow = rgb("#f2d37a")
#let gold = rgb("#f6c126")
#let gold-dark = rgb("#e0a51c")
#let deco = rgb("#f0c64a")
#let bottle-line = rgb("#c9c9c9")
#let bottle-shadow = rgb("#e4e4e4")

// 标题
#let sec-title(x, y, s) = draw.content(P(x, y), anchor: "center", text(size: 11.5pt, weight: "bold", fill: maroon)[#s])
// 要点条目：圆点 + 文字
#let item(x, y, s) = {
  draw.circle(P(x, y - 1), radius: 4.8 * u, fill: maroon, stroke: none)
  draw.content(P(x + 24, y), anchor: "west", text(size: 7.8pt, fill: maroon)[#s])
}
// 无圆点的续行
#let item-cont(x, y, s) = draw.content(P(x, y), anchor: "west", text(size: 7.8pt, fill: maroon)[#s])

// 黄色雪花装饰
#let snowflake(cx, cy, r, col: deco) = {
  for ang in (0deg, 60deg, 120deg) {
    let dx = calc.cos(ang) * r
    let dy = calc.sin(ang) * r
    draw.line(P(cx - dx, cy - dy), P(cx + dx, cy + dy), stroke: (paint: col, thickness: 1.2pt))
    // 每条臂末端小枝
    for sgn in (-1, 1) {
      let ex = cx + sgn * dx
      let ey = cy + sgn * dy
      for off in (-35deg, 35deg) {
        let ax = calc.cos(ang + off) * r * 0.35
        let ay = calc.sin(ang + off) * r * 0.35
        draw.line(P(ex, ey), P(ex - sgn * ax, ey - sgn * ay), stroke: (paint: col, thickness: 1.0pt))
      }
    }
  }
}

// 山羊插画：ox,oy 原点偏移，sc 缩放，body 主体色，shade 阴影色
#let goat(ox, oy, sc, body, shade) = {
  let Q(x, y) = P(ox + x * sc, oy + y * sc)
  // 躯干
  draw.catmull(Q(40, 60), Q(58, 46), Q(90, 42), Q(126, 46), Q(152, 56), Q(158, 78), Q(150, 96), Q(120, 100), Q(80, 98), Q(50, 90), close: true, fill: body, stroke: none)
  // 颈 + 头（朝左）
  draw.catmull(Q(46, 54), Q(38, 36), Q(28, 26), Q(14, 26), Q(6, 34), Q(4, 46), Q(10, 54), Q(20, 52), Q(32, 58), Q(44, 66), close: true, fill: body, stroke: none)
  // 角 + 耳
  draw.catmull(Q(22, 26), Q(16, 8), Q(10, 4), Q(14, 16), Q(20, 28), close: true, fill: body, stroke: none)
  draw.catmull(Q(28, 28), Q(34, 14), Q(40, 12), Q(38, 24), Q(34, 30), close: true, fill: body, stroke: none)
  draw.catmull(Q(22, 36), Q(6, 34), Q(0, 40), Q(14, 44), Q(24, 42), close: true, fill: body, stroke: none)
  // 胡须
  draw.catmull(Q(8, 56), Q(4, 68), Q(12, 62), Q(14, 56), close: true, fill: shade, stroke: none)
  // 四条腿
  draw.catmull(Q(56, 90), Q(54, 112), Q(50, 136), Q(54, 146), Q(66, 144), Q(64, 126), Q(70, 100), Q(74, 90), close: true, fill: body, stroke: none)
  draw.catmull(Q(82, 96), Q(82, 118), Q(84, 140), Q(88, 150), Q(98, 146), Q(96, 130), Q(96, 104), Q(98, 94), close: true, fill: shade, stroke: none)
  draw.catmull(Q(126, 98), Q(124, 118), Q(126, 140), Q(130, 150), Q(142, 146), Q(140, 128), Q(138, 104), Q(140, 90), close: true, fill: body, stroke: none)
  draw.catmull(Q(144, 88), Q(146, 110), Q(150, 134), Q(154, 144), Q(164, 142), Q(162, 122), Q(158, 96), Q(154, 78), close: true, fill: shade, stroke: none)
  // 尾部上翘
  draw.catmull(Q(150, 56), Q(162, 48), Q(166, 36), Q(158, 42), Q(150, 50), close: true, fill: body, stroke: none)
  // 阴影（腹部 + 颊）
  draw.catmull(Q(58, 84), Q(92, 88), Q(132, 86), Q(148, 92), Q(120, 98), Q(80, 96), Q(54, 92), close: true, fill: shade, stroke: none)
  draw.catmull(Q(14, 32), Q(24, 30), Q(28, 44), Q(20, 50), Q(10, 46), close: true, fill: shade, stroke: none)
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1000, 3000), fill: white, stroke: none)

  // ================= 第一段：干奶期/未妊娠（黄框） =================
  draw.rect(P(34, 48), P(975, 698), fill: white, stroke: (paint: border-yellow, thickness: 2.6pt))
  sec-title(444, 116, "干奶期/未妊娠")
  item(72, 171, "营养需要较低")
  item(72, 212, "目标是略微增重,为配种保持良好体况")
  item(72, 253, "中等质量牧草或中等质量干草即可满足")
  item(72, 294, "必须提供充足的饲料量")
  // 右下角金色雪花/枝叶装饰
  snowflake(940, 540, 20)
  snowflake(940, 592, 17)
  snowflake(946, 650, 16)
  // 小枝叶
  draw.line(P(870, 640), P(890, 668), stroke: (paint: deco, thickness: 1.6pt))
  for (dx, dy) in ((-28, -6), (-20, -22), (-6, -30), (10, -26), (22, -14), (28, 2)) {
    draw.catmull(P(880, 660), P(880 + dx * 0.5, 660 + dy * 0.5), P(880 + dx, 660 + dy), P(880 + dx * 0.8, 660 + dy * 0.4), close: true, fill: deco, stroke: none)
  }

  // ================= 第二段：妊娠期 =================
  sec-title(500, 782, "妊娠期")
  item(72, 858, "初冬到仲冬")
  item(72, 900, "目标是维持体况并让母羊保暖")
  item(72, 942, "饲喂粗饲料和补充料组分")
  item(72, 984, "粗饲料可以是干草、放牧保留草,或廉价的副产物粗饲料")
  item(72, 1026, "补充料通常含能量、蛋白质以及维生素和矿物质")
  // 小金色装饰（右侧边缘）
  snowflake(952, 1050, 12)

  // 山羊插画（左）
  goat(96, 1436, 1.0, gold, rgb("#9a1226"))
  // 右下方续接的补充料要点
  item(300, 1468, "补充料包括整粒带壳玉米、放牧舔块、甜饲料")
  item-cont(300, 1510, "、蛋白质和糖蜜块或桶,以及液体饲料")

  // ================= 第三段：妊娠后期（黄框） =================
  draw.rect(P(34, 1712), P(975, 2272), fill: white, stroke: (paint: border-yellow, thickness: 2.6pt))
  sec-title(500, 1806, "妊娠后期")
  item(130, 1875, "能量需要增加")
  item(130, 1916, "妊娠最后 4~6 周采食量可能下降")
  item(130, 1957, "需要营养更密集的日粮并进行运动")

  // ================= 第四段：泌乳期 =================
  sec-title(665, 2360, "泌乳期")
  item(360, 2420, "母羊营养需要非常高")
  item(360, 2462, "随着泌乳阶段推进,营养需要下降")
  item(360, 2504, "如果有充足的高质量牧草,母羊几乎可以摄")
  item-cont(390, 2546, "入足够的营养")

  // 奶瓶插画（左下，简化）
  // 瓶身（白色，浅灰轮廓）
  draw.catmull(P(112, 2470), P(128, 2444), P(170, 2432), P(242, 2432), P(282, 2444), P(298, 2470), P(296, 2900), P(286, 2932), P(260, 2950), P(160, 2950), P(128, 2932), P(114, 2900), close: true, fill: white, stroke: (paint: bottle-line, thickness: 2.6pt))
  // 瓶颈
  draw.rect(P(164, 2368), P(246, 2440), fill: white, stroke: (paint: bottle-line, thickness: 2.6pt))
  // 黄色瓶盖
  draw.catmull(P(158, 2372), P(160, 2328), P(190, 2318), P(224, 2318), P(250, 2328), P(252, 2372), close: true, fill: rgb("#f5c518"), stroke: none)
  // 瓶肩灰影
  draw.catmull(P(130, 2462), P(180, 2450), P(240, 2452), P(282, 2466), P(260, 2484), P(170, 2486), close: true, fill: bottle-shadow, stroke: none)
  // 标签上的酒红山羊剪影
  goat(140, 2670, 0.72, rgb("#a06a72"), rgb("#7a4a52"))
})
