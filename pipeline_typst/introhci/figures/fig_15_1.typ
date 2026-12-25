// ============================================================
// 图 15.1 —— (a) 三位同行者的人物设定（目标与车辆）；
//             (b) 就“约定日期”这一目标的意图与活动流程
// 原图：figures/fig_15_1.png（1263×2069 px）；坐标系沿用原图像素（y 向下）
// 人物/车辆为矢量示意插画（保留原图配色与文字）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1263
#let H = 2069
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let blue = rgb("#7ec4e4")
#let orange = rgb("#f4a582")
#let green = rgb("#9bcf4e")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 8.4pt)

// 椭圆（脸部/身体）
#let ell(cx, cy, rx, ry, fill, stroke: none) = {
  draw.ellipse(P(cx - rx, cy), P(cx + rx, cy), fill: fill, stroke: stroke)
  // 用 circle 近似不便，改用路径多边形
}

// 多边形填充
#let poly(pts, fill, stroke: none) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), fill: fill, stroke: stroke, close: true)
}

// 色块圆形
#let disc(cx, cy, r, fill, stroke: none) = {
  draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: stroke)
}

// ---------- 简化任务头像 ----------
// style: "beard"（Alesandro）/ "longhair"（Merge）/ "beanie"（Dale）
#let avatar(cx, cy, r, skin, shirt, style) = {
  disc(cx, cy, r, rgb("#d8d8d8"))
  if style == "longhair" {
    // 橙色长发（头部后方的发型轮廓）
    poly(
      ((cx - 0.52 * r, cy - 0.10 * r), (cx - 0.42 * r, cy - 0.52 * r), (cx, cy - 0.62 * r),
       (cx + 0.42 * r, cy - 0.52 * r), (cx + 0.52 * r, cy - 0.10 * r),
       (cx + 0.48 * r, cy + 0.40 * r), (cx - 0.48 * r, cy + 0.40 * r)),
      rgb("#f08c2e"),
    )
  }
  // 肩部与上衣
  poly(
    ((cx - 0.60 * r, cy + 1.05 * r), (cx - 0.62 * r, cy + 0.58 * r), (cx - 0.34 * r, cy + 0.40 * r),
     (cx, cy + 0.36 * r), (cx + 0.34 * r, cy + 0.40 * r), (cx + 0.62 * r, cy + 0.58 * r),
     (cx + 0.60 * r, cy + 1.05 * r)),
    shirt,
  )
  // 脖子
  poly(((cx - 0.13 * r, cy + 0.20 * r), (cx + 0.13 * r, cy + 0.20 * r),
        (cx + 0.15 * r, cy + 0.42 * r), (cx - 0.15 * r, cy + 0.42 * r)), skin)
  // 头
  disc(cx, cy - 0.14 * r, 0.40 * r, skin)
  if style == "beard" {
    // 黑色短发与胡须
    poly(((cx - 0.40 * r, cy - 0.30 * r), (cx - 0.28 * r, cy - 0.54 * r), (cx, cy - 0.60 * r),
          (cx + 0.28 * r, cy - 0.54 * r), (cx + 0.40 * r, cy - 0.30 * r),
          (cx + 0.34 * r, cy - 0.36 * r), (cx - 0.34 * r, cy - 0.36 * r)), rgb("#1c1c1c"))
    poly(((cx - 0.34 * r, cy - 0.08 * r), (cx, cy + 0.02 * r), (cx + 0.34 * r, cy - 0.08 * r),
          (cx + 0.26 * r, cy + 0.28 * r), (cx, cy + 0.36 * r), (cx - 0.26 * r, cy + 0.28 * r)),
         rgb("#1c1c1c"))
    // 眼白与眼镜
    disc(cx - 0.16 * r, cy - 0.16 * r, 0.055 * r, rgb("#222222"))
    disc(cx + 0.16 * r, cy - 0.16 * r, 0.055 * r, rgb("#222222"))
    draw.rect(P(cx - 0.34 * r, cy - 0.27 * r), P(cx - 0.02 * r, cy - 0.08 * r),
      fill: none, stroke: (paint: rgb("#444444"), thickness: 1pt))
    draw.rect(P(cx + 0.02 * r, cy - 0.27 * r), P(cx + 0.34 * r, cy - 0.08 * r),
      fill: none, stroke: (paint: rgb("#444444"), thickness: 1pt))
    draw.line(P(cx - 0.02 * r, cy - 0.17 * r), P(cx + 0.02 * r, cy - 0.17 * r),
      stroke: (paint: rgb("#444444"), thickness: 1pt))
  }
  if style == "longhair" {
    // 刘海与五官
    poly(((cx - 0.40 * r, cy - 0.18 * r), (cx - 0.34 * r, cy - 0.50 * r), (cx, cy - 0.58 * r),
          (cx + 0.34 * r, cy - 0.50 * r), (cx + 0.40 * r, cy - 0.18 * r),
          (cx + 0.18 * r, cy - 0.34 * r), (cx, cy - 0.28 * r), (cx - 0.18 * r, cy - 0.34 * r)),
         rgb("#f08c2e"))
    disc(cx - 0.15 * r, cy - 0.15 * r, 0.045 * r, rgb("#3a6ea5"))
    disc(cx + 0.15 * r, cy - 0.15 * r, 0.045 * r, rgb("#3a6ea5"))
    draw.line(P(cx - 0.10 * r, cy + 0.06 * r), P(cx + 0.10 * r, cy + 0.06 * r),
      stroke: (paint: rgb("#d1506a"), thickness: 1.6pt))
  }
  if style == "beanie" {
    // 红色线帽与五官
    poly(((cx - 0.38 * r, cy - 0.32 * r), (cx - 0.28 * r, cy - 0.58 * r), (cx, cy - 0.64 * r),
          (cx + 0.28 * r, cy - 0.58 * r), (cx + 0.38 * r, cy - 0.32 * r),
          (cx, cy - 0.38 * r)), rgb("#c0392b"))
    disc(cx - 0.15 * r, cy - 0.13 * r, 0.045 * r, rgb("#333333"))
    disc(cx + 0.15 * r, cy - 0.13 * r, 0.045 * r, rgb("#333333"))
    draw.line(P(cx - 0.09 * r, cy + 0.07 * r), P(cx + 0.09 * r, cy + 0.07 * r),
      stroke: (paint: rgb("#b05050"), thickness: 1.4pt))
  }
}

// ---------- 车轮 ----------
#let wheel(cx, cy, r) = {
  disc(cx, cy, r, rgb("#1a1a1a"))
  disc(cx, cy, r * 0.58, rgb("#555555"))
  disc(cx, cy, r * 0.30, rgb("#1a1a1a"))
}

#let fbox(x0, y0, x1, y1, body, fill: white, size: 6.4pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: (paint: rgb("#555555"), thickness: 1pt))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center", text(size: size, fill: rgb("#1a1a1a"), body))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 人物设定 ============
  draw.content(P(18, 30), anchor: "west", text(size: 11pt)[(a)])

  // 三张浅灰卡片
  for (x0, x1) in ((25, 430), (455, 860), (880, 1245)) {
    draw.rect(P(x0, 60), P(x1, 805), fill: rgb("#f2f2f2"), stroke: none)
  }

  // 头像（圆心、半径、肤色、衣色、发型）
  avatar(230, 235, 128, rgb("#b5815a"), rgb("#1c1c1c"), "beard")
  avatar(655, 245, 128, rgb("#f0c8a8"), rgb("#8cc63e"), "longhair")
  avatar(1090, 245, 128, rgb("#f5d3b0"), rgb("#b03a2e"), "beanie")

  // 文字目标
  let goal(tx, cx, lines, bx) = {
    draw.content(P(tx, 458), anchor: "center", text(size: 9.6pt, weight: "bold", fill: rgb("#111111"))[#lines.at(0)])
    for (i, ln) in lines.slice(1).enumerate() {
      draw.content(P(bx, 492 + i * 38), anchor: "west", text(size: 9.4pt, fill: rgb("#111111"))[• #ln])
    }
  }
  goal(230, 230, ("Alesandro 的目标", "开快点", "玩得开心"), 100)
  goal(660, 655, ("Merge 的目标", "注意安全", "舒适些"), 600)
  goal(1080, 1090, ("Dale 的目标", "拉大件货物", "可靠耐用"), 1005)

  // ---- 车辆 1：红色敞篷跑车 ----
  poly(
    ((55, 700), (65, 676), (112, 668), (150, 672), (176, 626), (250, 620), (282, 666),
     (350, 668), (390, 680), (405, 700), (398, 722), (368, 736), (92, 736), (60, 720)),
    rgb("#e8502e"),
  )
  poly(((180, 630), (246, 626), (270, 664), (170, 666)), rgb("#8a2a1a"))
  poly(((150, 672), (190, 650), (286, 646), (350, 668)), rgb("#c9411f"))
  wheel(135, 734, 28)
  wheel(330, 734, 28)

  // ---- 车辆 2：深灰两厢车 ----
  poly(
    ((476, 700), (482, 662), (520, 640), (562, 600), (690, 595), (742, 640), (790, 654),
     (800, 694), (794, 728), (750, 742), (520, 742), (486, 726)),
    rgb("#555555"),
  )
  poly(((570, 612), (610, 610), (610, 648), (528, 650)), rgb("#cfcfcf"))
  poly(((624, 610), (680, 608), (720, 646), (624, 648)), rgb("#cfcfcf"))
  draw.line(P(610, 604), P(610, 700), stroke: (paint: rgb("#333333"), thickness: 1.5pt))
  wheel(560, 742, 27)
  wheel(730, 742, 27)

  // ---- 车辆 3：蓝色皮卡（车斗里坐着一只小狗） ----
  poly(
    ((920, 692), (926, 656), (1002, 648), (1012, 604), (1090, 600), (1116, 646),
     (1134, 650), (1134, 586), (1198, 586), (1204, 656), (1210, 698), (1204, 730),
     (1150, 740), (950, 740), (926, 720)),
    rgb("#3fa9dc"),
  )
  poly(((1022, 612), (1084, 608), (1102, 640), (1012, 642)), rgb("#cfeaf6"))
  // 小狗
  poly(((1100, 582), (1112, 568), (1126, 570), (1132, 588), (1128, 604), (1104, 604)), rgb("#b07a4a"))
  disc(1112, 562, 14, rgb("#c08a56"))
  disc(1100, 552, 7, rgb("#7a4a24"))
  disc(1124, 552, 7, rgb("#7a4a24"))
  disc(1113, 560, 2.6, rgb("#222222"))
  wheel(975, 742, 28)
  wheel(1145, 742, 28)

  // ============ (b) 意图/活动流程图 ============
  draw.content(P(18, 942), anchor: "west", text(size: 11pt)[(b)])

  // 外框与绿色标题条
  draw.rect(P(20, 970), P(1216, 2063), fill: none, stroke: (paint: rgb("#333333"), thickness: 1.4pt))
  draw.rect(P(20, 970), P(1216, 1024), fill: green, stroke: (paint: rgb("#7fa83a"), thickness: 1pt))
  draw.content(P(48, 997), anchor: "west", text(size: 8.8pt)[约定日期])

  // 流程框（蓝=活动，橙=意图）
  fbox(32, 1064, 236, 1219, [随着时间推移，\ 可采取以下\ 一种或多种做法：], fill: blue)
  // 第一行
  fbox(32, 1256, 236, 1415, [与同行者面对面\ 讨论可能的日期], fill: blue)
  fbox(250, 1256, 476, 1415, [意图：确保核心\ 成员都有空], fill: orange)
  fbox(496, 1256, 722, 1415, [意图：趁大家同处\ 一地，让安排\ 更容易], fill: orange)
  fbox(736, 1256, 970, 1415, [缺席的核心成员\ 通过电子邮件\ 提出可选日期], fill: blue)
  fbox(980, 1256, 1208, 1415, [意图：选出所有人\ 都能参加的日期], fill: orange)

  // 第二行
  fbox(32, 1452, 236, 1612, [因一名核心成员\ 无法参加而\ 未能确定日期], fill: blue)
  draw.rect(P(250, 1460), P(476, 1600), fill: white, stroke: (paint: rgb("#333333"), thickness: 1pt))
  draw.content(P(363, 1530), anchor: "center", text(size: 8.4pt)[如果不是所有人\ 都在场，面对面\ 也无济于事])
  // 红色斜线（划掉批注）
  draw.line(P(268, 1596), P(310, 1474), stroke: (paint: rgb("#d63020"), thickness: 2.2pt))

  // 第三行
  fbox(32, 1654, 236, 1814, [约定日期], fill: blue)

  // 第四行
  fbox(32, 1852, 236, 2012, [致电旅行地点\ 附近的家人并\ 告知旅行日期], fill: blue)
  fbox(250, 1852, 476, 2012, [意图：趁此行\ 探望家人], fill: orange)
  fbox(496, 1852, 722, 2012, [意图：请家人\ 协助出行，如\ 机场接机], fill: orange)

  // 连接线与箭头
  let arr(x1, y1, x2, y2) = {
    draw.line(P(x1, y1), P(x2, y2),
      stroke: (paint: rgb("#555555"), thickness: 1.2pt), mark: (end: "stealth", size: 5.5pt))
  }
  let ln(x1, y1, x2, y2) = {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#555555"), thickness: 1.2pt))
  }
  arr(120, 1024, 120, 1064)          // 绿条 → 起始框
  arr(1216, 1142, 236, 1142)         // 右侧反馈 → 起始框
  arr(120, 1219, 120, 1256)          // 起始框 → 第一行第一框
  ln(120, 1251, 853, 1251)           // 分支到“Missing core...”
  arr(853, 1251, 853, 1256)
  arr(120, 1415, 120, 1452)          // → 第二行
  arr(120, 1612, 120, 1654)          // → 第三行
  arr(120, 1814, 120, 1852)          // → 第四行
  arr(120, 2012, 120, 2063)          // 第四行 → 底部
  arr(853, 1415, 853, 1620)          // “Missing core...” → 底线
  ln(853, 1620, 1216, 1620)
}, length: 1cm)
