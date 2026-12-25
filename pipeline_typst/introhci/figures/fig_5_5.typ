// ============================================================
// 图 5.5 -- 手动气泵的部件与步骤图示(三区)
// 上左: PARTS ILLUSTRATION(标注 HANDLE / PISTON / INLET VALVE /
//       OUTLET VALVE / HOSE);上右: STEPS ILLUSTRATION(拉出活塞吸气、
//       推入活塞排气两段文字);下: PARTS AND STEPS ILLUSTRATION
//       (左: 拉出状态图文;右: 推入状态图文,保留原文 "oulet" 拼写)。
// 原图:figures/fig_ex_p109_1? 实际为 figures/fig_5_5.png(1436×1884 px)
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1436
#let H = 1884
#let wcm = 15
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1c1c1c")
#let serif = ("Times New Roman", "Liberation Serif", "Noto Serif SC")
#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: serif, lang: "en", size: 9pt)

#let L(pts, th: 3.2pt, paint: ink, fill: none, close: false) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: (paint: paint, thickness: th),
    fill: fill, close: close)
}
#let T(x, y, body, size: 9.5pt, anchor: "west", bold: false) = {
  draw.content(P(x, y), anchor: anchor,
    text(size: size, weight: if bold { "bold" } else { "regular" }, body))
}
// 实心黑箭头(线段 + 三角头)
#let sarrow(a, b, th: 4.5pt, hw: 16, hl: 26) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let nx = -uy
  let ny = ux
  let base = (b.at(0) - ux * hl, b.at(1) - uy * hl)
  draw.line(P(..a), P(..base), stroke: (paint: ink, thickness: th))
  let p1 = (base.at(0) + nx * hw, base.at(1) + ny * hw)
  let p2 = (base.at(0) - nx * hw, base.at(1) - ny * hw)
  draw.line(P(..b), P(..p1), P(..p2), fill: ink, stroke: none, close: true)
}
// 引线(细黑线)
#let leader(a, b, th: 2.2pt) = {
  draw.line(P(..a), P(..b), stroke: (paint: ink, thickness: th))
}

// 气泵模板: (ox, oy) 左上参考点, s 缩放, ho 为手柄/活塞杆竖直偏移(负=拉出)
// 局部坐标: 缸体 0..240 宽, 140..580 高; 手柄在 y=-50+ho..-10+ho
#let pump(ox, oy, s: 1.0, ho: 0, hose-to: 390) = {
  let Q(x, y) = P(ox + x * s, oy + y * s)
  // 外缸体(白色矩形 + 粗边)
  draw.rect(Q(0, 140), Q(240, 580), fill: white, stroke: (paint: ink, thickness: 5.0pt))
  // 内腔
  draw.rect(Q(26, 168), Q(214, 554), fill: white, stroke: (paint: ink, thickness: 3.2pt))
  // 底部开口与排气管(右侧)
  draw.rect(Q(214, 490), Q(246, 546), fill: white, stroke: none)
  L((Q(214, 490), Q(246, 490)), th: 4.2pt)
  L((Q(214, 546), Q(246, 546)), th: 4.2pt)
  // 软管(两条平行线)
  L((Q(240, 492), Q(hose-to, 492)), th: 4.6pt)
  L((Q(240, 544), Q(hose-to, 544)), th: 4.6pt)
  // 活塞杆
  let ry0 = ho
  draw.rect(Q(108, ry0 - 8), Q(132, 404), fill: white, stroke: (paint: ink, thickness: 4.2pt))
  // 手柄(胶囊形)
  draw.rect(Q(-14, -52 + ho), Q(254, -8 + ho), radius: 20 * u * s,
    fill: white, stroke: (paint: ink, thickness: 5.0pt))
  // 活塞
  draw.rect(Q(84, 404), Q(214, 430), fill: white, stroke: (paint: ink, thickness: 4.2pt))
  // 进气阀(黑色粗斜片)
  L((Q(84, 438), Q(162, 492)), th: 11pt)
  L((Q(84, 438), Q(162, 492)), fill: ink, th: 11pt)
  // 出气阀(右下方黑色小楔形)
  L((Q(198, 506), Q(236, 496), Q(240, 522), Q(202, 532)), fill: ink, th: 0pt, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部标题 =================
  T(16, 26, [零件图], size: 12.5pt, bold: true)
  T(632, 26, [步骤图], size: 12.5pt, bold: true)
  T(16, 1004, [零件与步骤图], size: 12.5pt, bold: true)

  // ================= 上左: PARTS ILLUSTRATION =================
  draw.rect(P(26, 66), P(612, 902), fill: none, stroke: (paint: ink, thickness: 3.2pt))
  pump(118, 225, s: 1.0, ho: 0, hose-to: 300)
  // 部件标注与引线
  T(394, 196, [手柄], size: 8.8pt)
  leader((372, 192), (300, 192))
  T(394, 632, [活塞], size: 8.8pt)
  leader((362, 630), (300, 622))
  T(394, 676, [进气阀], size: 8.8pt)
  leader((362, 676), (255, 676))
  T(404, 738, [出气阀], size: 8.4pt)
  leader((400, 742), (360, 745))
  T(404, 780, [软管], size: 8.4pt)
  leader((400, 776), (360, 766))

  // ================= 上右: STEPS ILLUSTRATION =================
  draw.rect(P(634, 66), P(1412, 902), fill: none, stroke: (paint: ink, thickness: 3.2pt))
  pump(700, 330, s: 0.95, ho: 0, hose-to: 370)
  // 缸内向下箭头(拉出时空气流过活塞)
  sarrow((820, 420), (820, 600), th: 4.0pt, hw: 14, hl: 24)
  // 两段说明文字(按原图换行排布)
  let lines1 = ([拉出手柄时，], [空气通过活塞], [进入活塞与], [出气阀之间的空间。])
  for (i, s) in lines1.enumerate() { T(1076, 340 + i * 32, s, size: 6.3pt) }
  let lines2 = ([推入手柄时，], [进气阀关闭，], [活塞将空气], [压出出气阀。])
  for (i, s) in lines2.enumerate() { T(1076, 540 + i * 32, s, size: 6.3pt) }

  // ================= 下: PARTS AND STEPS ILLUSTRATION =================
  draw.rect(P(18, 1024), P(1418, 1860), fill: none, stroke: (paint: ink, thickness: 3.2pt))
  L(((710, 1024), (710, 1860)), th: 3.2pt)

  // ---- 左下: 拉出状态 ----
  pump(118, 1150, s: 1.0, ho: -40, hose-to: 320)
  // 手柄上方的向上箭头
  sarrow((250, 1040), (250, 1098), th: 4.5pt, hw: 15, hl: 24)
  T(420, 1080, [手柄], size: 9pt)
  leader((392, 1082), (380, 1080))
  T(388, 1120, [拉出手柄时，], size: 8.0pt)
  leader((418, 1114), (386, 1108))
  // 活塞/阀/软管标注
  T(400, 1572, [活塞], size: 9pt)
  leader((398, 1568), (310, 1558))
  T(400, 1616, [进气阀], size: 9pt)
  leader((398, 1612), (260, 1596))
  T(400, 1700, [出气阀], size: 9pt)
  T(400, 1740, [软管], size: 9pt)
  leader((398, 1712), (360, 1710))
  leader((398, 1738), (358, 1728))
  // "air passes through the piston" + 弯箭头
  T(382, 1486, [空气通过活塞], size: 8.0pt)
  leader((380, 1496), (300, 1530))
  // 向下弯曲箭头(进气阀下方)
  let curve = ((318, 1578), (330, 1640), (330, 1700), (318, 1750))
  L(curve, th: 4.0pt)
  L(((318, 1750), (302, 1722), (332, 1716)), fill: ink, th: 0pt, close: true)
  // 底部说明
  T(200, 1800, [并进入活塞与出气阀], size: 9pt)
  T(200, 1830, [之间的空间。], size: 9pt)

  // ---- 右下: 推入状态 ----
  pump(830, 1170, s: 0.95, ho: 0, hose-to: 330)
  // 手柄上方向下箭头
  sarrow((935, 1042), (935, 1098), th: 4.5pt, hw: 15, hl: 24)
  T(1090, 1130, [推入手柄时], size: 9pt)
  leader((1088, 1124), (1068, 1118))
  // 缸内向下箭头
  sarrow((945, 1210), (945, 1400), th: 4.0pt, hw: 14, hl: 24)
  // 进气阀关闭标注
  T(1090, 1548, [进气阀关闭], size: 9pt)
  leader((1084, 1552), (950, 1554))
  // 底部说明
  T(990, 1760, [活塞将空气压出], size: 9pt)
  T(990, 1792, [出气阀。], size: 9pt)
  leader((1020, 1748), (960, 1690))
}, length: 1cm)
