// =====================================================================
// 图 11.3 —— 原书页面拼版：
// 上：图 11.2 的下半部分（放射防护剂/辐射缓解剂/放射增敏剂的
//     使用时机与作用环节；包含 RADIOPROTECTORS、RADIOMITIGATORS、
//     RADIOMODULATORS、RADIOMODULATORS、RADIOSENSITIZERS 梯形/胶囊与
//     右侧说明条目）及英文图注 "Fig. 11.2 ..."；
// 下：图 11.3 韦恩图——Applications of Radioprotectors：左侧蓝圆
//     Protect personnel + 三条情景，右侧紫圆 Provide safeguards +
//     三条情景，中间为三人群组图标。
// 原图：fig_11.3.png（1248×1322 px）
// 纯 CeTZ：梯形、胶囊、虚线框、圆/交叠区、连线与全部文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 1322
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let fpg(..pts, fill: none, stroke: none, th: 1pt) = draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
#let L(x1, y1, x2, y2, fill: rgb("#1a1a1a"), th: 1pt, dash: none) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: fill, thickness: th, dash: dash))
#let R(x1, y1, x2, y2, fill: none, stroke: none, th: 1pt, rad: 0) = draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) }, radius: rad * u)

#let blue = rgb("#1a4f9c")
#let purple = rgb("#7a1a6a")

// 圆（多边形逼近）
#let disc(cx, cy, r, fill: none, stroke: none, th: 1pt) = {
  let pts = ()
  for i in range(72) {
    let a = i / 72 * 2 * calc.pi
    pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
}

// 多行文本（居中，给定行距）
#let lines(cx, y0, rows, size: 8pt, lh: 18, ..a) = {
  for i in range(rows.len()) {
    T(cx, y0 + i * lh, rows.at(i), size: size, ..a)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =====================================================
  // 上部：图 11.2 的下半部分
  // =====================================================
  // --- 两列说明文字 + 竖直色条 ---
  // 左列（蓝色条 x 472）
  L(472, 6, 472, 96, fill: rgb("#1a4fae"), th: 5pt)
  lines(28, 22, ("保护细胞免受原发辐射", "诱导的自由基损伤"), size: 6.8pt, lh: 28, anchor: "west")
  L(472, 102, 472, 186, fill: rgb("#1a4fae"), th: 5pt)
  lines(28, 108, ("放疗中显著保护正常细胞", "免受辐射，且不改变", "肿瘤细胞的放射敏感性"), size: 6.8pt, lh: 28, anchor: "west")
  // 右列（紫色条 x 780）
  L(780, 4, 780, 96, fill: rgb("#7a1a6a"), th: 5pt)
  lines(798, 22, ("即使在辐射暴露后仍", "可降低毒性"), size: 6.8pt, lh: 28, anchor: "west")
  L(780, 100, 780, 190, fill: rgb("#7a1a6a"), th: 5pt)
  lines(798, 108, ("通过激活不同通路", "增强 DNA 修复能力"), size: 6.8pt, lh: 28, anchor: "west")

  // --- 左梯形（浅蓝） ---
  fpg(P(10, 210), P(497, 210), P(440, 333), P(8, 333), fill: rgb("#c2d8ec"))
  lines(250, 232, ("在照射期间于物理化学", "与生化水平作用于细胞，", "部分中和放射增敏效应"), size: 6.8pt, lh: 27)
  // --- 右梯形（浅粉紫） ---
  fpg(P(780, 210), P(1240, 210), P(1195, 333), P(765, 333), fill: rgb("#f0e0ec"))
  lines(998, 235, ("在系统水平发挥作用，", "促进放射敏感组织", "照射后的恢复"), size: 6.8pt, lh: 27)

  // --- 胶囊：RADIOPROTECTORS / RADIOMITIGATORS ---
  R(142, 330, 358, 364, fill: blue, rad: 17)
  T(250, 347, [放射防护剂], size: 7.2pt, fill: white, weight: "bold")
  R(880, 330, 1086, 364, fill: purple, rad: 17)
  T(983, 347, [放射缓解剂], size: 7.2pt, fill: white, weight: "bold")

  // --- 中央白梯形（黑边） ---
  fpg(P(385, 368), P(862, 368), P(800, 470), P(415, 470), fill: white, stroke: rgb("#333333"), th: 1pt)
  lines(620, 388, ("通过适应性调节", "抗氧化保护效能，", "增强机体对辐射的抵抗"), size: 6.8pt, lh: 27)

  // --- 灰点虚线：从两个胶囊向下 + 包围 RADIOMODULATORS 的圆角框 ---
  let dotdash = (array: (2pt, 2.5pt), phase: 0pt)
  L(250, 364, 250, 402, fill: rgb("#8a8a8a"), th: 1.1pt, dash: dotdash)
  L(982, 364, 982, 402, fill: rgb("#8a8a8a"), th: 1.1pt, dash: dotdash)
  draw.rect(P(238, 398), P(980, 496), fill: none, stroke: (paint: rgb("#8a8a8a"), thickness: 1.1pt, dash: dotdash), radius: 14 * u)
  R(520, 480, 720, 512, fill: white)
  T(620, 496, [放射调节剂], size: 7.2pt, weight: "bold")

  // --- 水平分隔线 ---
  L(195, 521, 1020, 521, fill: rgb("#222222"), th: 1.3pt)

  // --- 胶囊：RADIOSENSITIZERS ---
  R(500, 535, 730, 570, fill: rgb("#7a2a8a"), rad: 17)
  T(615, 552, [放射增敏剂], size: 7.2pt, fill: white, weight: "bold")

  // --- 紫梯形（放射增敏剂作用） ---
  fpg(P(422, 575), P(792, 575), P(832, 698), P(392, 698), fill: rgb("#d4c2dc"))
  lines(612, 595, ("通过加速 DNA 损伤", "并间接生成自由基，", "增强对肿瘤细胞的", "杀伤作用"), size: 6.8pt, lh: 27)

  // --- 右下两条说明（紫色竖条 x 605） ---
  L(605, 702, 605, 766, fill: purple, th: 4pt)
  lines(618, 714, ("减轻肿瘤周围健康组织的", "短期与长期不良反应"), size: 6.8pt, lh: 26, anchor: "west")
  L(605, 786, 605, 862, fill: purple, th: 4pt)
  lines(618, 800, ("通过使肿瘤细胞对辐射增敏，", "提高放射治疗的疗效"), size: 6.8pt, lh: 26, anchor: "west")

  // --- 英文图注（粗体图号） ---
  draw.content(P(5, 952), text(size: 7pt)[#text(weight: "bold")[图 11.2] #h(0.5em) 放射防护剂、放射缓解剂与放射增敏剂在照射前、照射中或照射后的使用], anchor: "west")

  // =====================================================
  // 下部：图 11.3 韦恩图
  // =====================================================
  let R0 = 157
  // 左蓝圆 / 右紫圆
  disc(544, 1155, R0, fill: rgb("#c2e8f8"))
  disc(705, 1154, R0, fill: rgb("#c69dc9"))
  // 交叠区（lens）：逐行扫描求左右边界，构成多边形
  let lens = ()
  let ys = ()
  for i in range(0, 162) {
    let y = 1018 + i * 2
    let dy1 = y - 1155
    let dy2 = y - 1154
    let a = R0 * R0 - dy1 * dy1
    let b = R0 * R0 - dy2 * dy2
    if a > 0 and b > 0 {
      let xl = calc.max(544 - calc.sqrt(a), 705 - calc.sqrt(b))
      let xr = calc.min(544 + calc.sqrt(a), 705 + calc.sqrt(b))
      if xr > xl {
        lens.push((xl, y))
        ys.push((xr, y))
      }
    }
  }
  let poly = ()
  for p in lens { poly.push(P(p.at(0), p.at(1))) }
  for i in range(ys.len()) {
    let p = ys.at(ys.len() - 1 - i)
    poly.push(P(p.at(0), p.at(1)))
  }
  draw.line(..poly, close: true, fill: rgb("#aa92c5"), stroke: none)

  // 左侧三条浅蓝水平线（文字 → 圆）
  L(0, 1099, 404, 1099, fill: rgb("#8ec8ee"), th: 1.6pt)
  L(0, 1164, 392, 1164, fill: rgb("#8ec8ee"), th: 1.6pt)
  L(0, 1229, 404, 1229, fill: rgb("#8ec8ee"), th: 1.6pt)
  // 右侧三条紫色水平线（圆 → 文字）
  L(858, 1154, 1248, 1154, fill: rgb("#b08ab8"), th: 1.6pt)
  L(855, 1219, 1248, 1219, fill: rgb("#b08ab8"), th: 1.6pt)
  L(862, 1284, 1248, 1284, fill: rgb("#b08ab8"), th: 1.6pt)

  // 左侧情景文字
  T(192, 1062, [辐射现场清理、放射恐怖主义], size: 6.8pt)
  T(192, 1094, [与军事场景], size: 6.8pt)
  T(192, 1130, [消除职业辐射危害], size: 6.8pt)
  T(192, 1204, [核电站事故/核灾难], size: 6.8pt)
  // 右侧情景文字
  T(1015, 1078, [计划内（放疗与核医学）或], size: 6.8pt)
  T(1015, 1110, [计划外（工业核事故或核战争）], size: 6.8pt)
  T(1015, 1142, [辐射暴露], size: 6.8pt)
  T(1015, 1182, [降低正常组织的致死性、], size: 6.8pt)
  T(1015, 1214, [致突变性与致癌性], size: 6.8pt)
  T(1015, 1260, [太空探索（航天员）], size: 6.8pt)

  // 圆内竖排文字（顺时针旋转 90°）
  draw.content(P(452, 1190), text(size: 8.4pt, fill: rgb("#1a5fae"), weight: "bold", rotate(90deg, reflow: true)[保护人员]))
  draw.content(P(812, 1190), text(size: 8.4pt, fill: rgb("#7a2a8a"), weight: "bold", rotate(90deg, reflow: true)[提供保障]))

  // 中央：三人群组图标（简化剪影）
  // 后排两人（淡紫蓝）
  disc(600, 1108, 20, fill: rgb("#c0d0e8"))
  fpg(P(574, 1160), P(578, 1130), P(600, 1122), P(622, 1130), P(626, 1160), fill: rgb("#c0d0e8"))
  disc(656, 1108, 20, fill: rgb("#c0d0e8"))
  fpg(P(630, 1160), P(634, 1130), P(656, 1122), P(678, 1130), P(682, 1160), fill: rgb("#c0d0e8"))
  // 前排中间人（深蓝）
  disc(628, 1118, 20, fill: rgb("#1a4f9c"))
  fpg(P(600, 1168), P(606, 1142), P(628, 1134), P(650, 1142), P(656, 1168), fill: rgb("#1a4f9c"))

  // 中央标题
  T(628, 1168, [放射防护剂], size: 8.4pt, weight: "bold")
  T(628, 1198, [的], size: 8.4pt, weight: "bold")
  T(628, 1230, [应用], size: 8.4pt, weight: "bold")
})
