// =====================================================================
// 图 7.13 —— 放射暴露所致性别相关健康风险汇总（男性/女性）
// 原图：fig_7.13.png（1247×1263 px）
// 纯 CeTZ 手绘：中央男女剪影（浅蓝/紫）、两侧橙色 Increase 箭头、
// 左右两组 Chernobyl/A-bomb/职业暴露条目文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1247
#let H = 1263
#let wcm = 16
#let u = wcm / W
#let CROP = 640
#set page(width: wcm * 1cm, height: (H - CROP) * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.51pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 5.51pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

#let blue = rgb("#8fc4e8")
#let purple = rgb("#8a5594")
#let blueT = rgb("#5a9ac8")

// 上升箭头（黄橙渐变）
#let up-arrow(cx, y1, y2) = {
  let w = 26
  for k in range(18) {
    let t = k / 17
    let yy = y2 - t * (y2 - y1)
    let col = rgb("#f2d27a").transparentize(100% - (20 + t * 80) * 1%)
    draw.rect(P(cx - w / 2, yy - (y2 - y1) / 18), P(cx + w / 2, yy + 2), fill: col, stroke: none)
  }
  draw.line(P(cx - 20, y1 + 30), P(cx, y1), P(cx + 20, y1 + 30), close: true, fill: rgb("#f0c05a"), stroke: none)
  draw.content(P(cx, (y1 + y2) / 2 + 10), text(size: 6.09pt, rotate(-90deg, reflow: true)[升高]), anchor: "center")
}

// 左侧文字（右对齐，圆点在末尾）
#let litem(x, y, b, normal, dot: false, size: 5.8pt) = {
  if dot {
    T(x, y, normal, size: size, anchor: "east")
    draw.circle(P(x - 2, y - 1), radius: 2.6 * u, fill: rgb("#2a3a6a"), stroke: none)
  } else if normal == "" {
    T(x, y, b, size: size, fill: rgb("#1f4a9a"), weight: "bold", anchor: "east")
  } else {
    T(x, y, normal, size: size, anchor: "east")
  }
}

#place(top + left, dy: -CROP * u * 1cm, context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 中央人物剪影 =================
  // 男性（浅蓝）
  draw.circle(P(548, 48), radius: 36 * u, fill: blue, stroke: none)
  let mbody = (P(514, 92), P(582, 92), P(590, 130), P(586, 250), P(596, 350), P(590, 490), P(578, 496), P(566, 360), P(558, 220), P(550, 360), P(548, 494), P(530, 494), P(522, 360), P(514, 250), P(500, 280), P(484, 270), P(500, 160), P(508, 104))
  draw.line(..mbody, close: true, fill: blue, stroke: none)
  // 女性（紫色）
  draw.circle(P(612, 48), radius: 36 * u, fill: purple, stroke: none)
  let fbody = (P(590, 92), P(650, 92), P(680, 130), P(700, 230), P(716, 310), P(704, 322), P(682, 260), P(690, 330), P(660, 350), P(676, 450), P(680, 490), P(656, 496), P(646, 400), P(622, 342), P(608, 360), P(606, 494), P(588, 494), P(582, 200), P(584, 110))
  draw.line(..fbody, close: true, fill: purple, stroke: none)
  // 标签
  T(500, 50, [男性], size: 6.96pt, fill: blueT)
  T(678, 50, [女性], size: 6.96pt, fill: purple)

  // 橙色上升箭头
  up-arrow(474, 78, 340)
  up-arrow(692, 78, 340)

  // ================= 左侧条目 =================
  let lx = 452
  T(lx, 128, [切尔诺贝利事故：], size: 6.38pt, fill: rgb("#1f4a9a"), weight: "bold", anchor: "east")
  litem(lx, 156, "", [癌症相关死亡], dot: true)
  litem(lx, 182, "", [儿童癌症死亡——主要为白血病], dot: true)
  litem(lx, 208, "", [宫内暴露后甲状腺素变化], dot: true)
  T(lx, 238, [原子弹爆炸幸存者：], size: 6.38pt, fill: rgb("#1f4a9a"), weight: "bold", anchor: "east")
  litem(lx, 266, "", [癌症相关死亡], dot: true)
  litem(lx, 292, "", [儿童癌症死亡——主要为白血病], dot: true)
  litem(lx, 318, "", [宫内暴露后甲状腺素变化], dot: true)
  T(lx, 348, [职业暴露：], size: 6.38pt, fill: rgb("#1f4a9a"), weight: "bold", anchor: "east")
  litem(lx, 376, "", [结肠、胰腺与睾丸癌的相对风险], dot: true)

  // ================= 右侧条目 =================
  let rx = 714
  T(rx, 128, [切尔诺贝利事故：], size: 6.38pt, fill: rgb("#1f4a9a"), weight: "bold", anchor: "west")
  for (yy, s) in ((156, "总体癌症发病率"), (182, "儿童癌症死亡——主要为脑肿瘤"), (208, "睾酮水平与生长异常"), (234, "下肢血流受损")) {
    draw.circle(P(rx + 4, yy - 1), radius: 2.6 * u, fill: rgb("#2a3a6a"), stroke: none)
    T(rx + 16, yy, s, size: 5.8pt, anchor: "west")
  }
  T(rx, 264, [原子弹爆炸幸存者：], size: 6.38pt, fill: rgb("#1f4a9a"), weight: "bold", anchor: "west")
  for (yy, s) in ((292, "癌症相关死亡"), (318, "儿童癌症死亡——主要为白血病"), (344, "宫内暴露后甲状腺素变化")) {
    draw.circle(P(rx + 4, yy - 1), radius: 2.6 * u, fill: rgb("#2a3a6a"), stroke: none)
    T(rx + 16, yy, s, size: 5.8pt, anchor: "west")
  }
  T(rx, 374, [职业暴露：], size: 6.38pt, fill: rgb("#1f4a9a"), weight: "bold", anchor: "west")
  for (yy, s) in ((402, "原发性不孕"), (428, "肺癌、肝癌与骨癌每 Gy 的超额相对风险")) {
    draw.circle(P(rx + 4, yy - 1), radius: 2.6 * u, fill: rgb("#2a3a6a"), stroke: none)
    T(rx + 16, yy, s, size: 5.8pt, anchor: "west")
  }

  // ================= 图注 =================
  T(20, 594, [*图 7.12*  放射暴露所致性别相关健康风险汇总。（经许可转载自 [149]）], size: 6.38pt, anchor: "west")

  // ================= 下部标题 =================
  T(624, 654, [*最常见的放射暴露相关疾病*], size: 6.96pt)

  // ================= 下部男女剪影 =================
  // 男性（浅蓝）
  draw.circle(P(556, 716), radius: 34 * u, fill: blue, stroke: none)
  let m2 = (P(522, 756), P(590, 756), P(606, 806), P(600, 940), P(610, 1110), P(604, 1148), P(588, 1148), P(574, 950), P(562, 820), P(552, 950), P(548, 1150), P(528, 1150), P(522, 950), P(514, 840), P(500, 900), P(476, 892), P(488, 800))
  draw.line(..m2, close: true, fill: blue, stroke: none)
  // 女性（紫色）
  draw.circle(P(632, 716), radius: 34 * u, fill: purple, stroke: none)
  let f2 = (P(602, 756), P(664, 756), P(692, 800), P(706, 880), P(724, 960), P(712, 970), P(692, 910), P(702, 986), P(670, 1004), P(694, 1130), P(702, 1160), P(662, 1170), P(654, 1080), P(636, 1012), P(616, 1030), P(614, 1160), P(594, 1160), P(590, 840), P(594, 780))
  draw.line(..f2, close: true, fill: purple, stroke: none)
  T(512, 704, [男性], size: 6.38pt, fill: blueT)
  T(676, 704, [女性], size: 6.38pt, fill: purple)

  // ================= 左下：男性疾病列表 =================
  draw.rect(P(20, 790), P(500, 1058), fill: rgb("#dceaf6"), stroke: none)
  let lx2 = 482
  for (i, s) in (
    "甲状腺肿/炎；50 岁以上男性甲状腺癌",
    "男童甲状腺素降低",
    "男性早发阳痿/勃起功能障碍",
    "精子数量减少、活力下降",
    "前列腺癌",
    "男童白血病",
    "肺癌",
  ).enumerate() {
    let yy = 826 + i * 32
    T(lx2, yy, s, size: 5.51pt, fill: rgb("#1f4a9a"), anchor: "east")
    draw.circle(P(lx2 + 8, yy - 2), radius: 2.8 * u, fill: rgb("#2a3a6a"), stroke: none)
  }

  // ================= 右下：女性疾病列表 =================
  draw.rect(P(690, 770), P(1214, 1210), fill: rgb("#dceaf6"), stroke: none)
  let rx2 = 706
  for (i, s) in (
    "各年龄段女性甲状腺癌",
    "甲状腺肿与甲状腺炎",
    "女童甲状腺球蛋白生成",
    "年轻女性睾酮升高",
    "下肢血流受损",
    "生殖系统紊乱",
    "生育力丧失",
    "分娩并发症、子宫出血",
    "流产与妊娠并发症增多",
    "总体癌症发病率升高",
    "乳腺癌",
    "子宫肌瘤与子宫癌",
    "女童脑肿瘤",
    "职业暴露女性肺癌",
  ).enumerate() {
    let yy = 800 + i * 30
    draw.circle(P(rx2 + 4, yy - 1), radius: 2.8 * u, fill: rgb("#2a3a6a"), stroke: none)
    T(rx2 + 16, yy, s, size: 5.8pt, fill: rgb("#1f4a9a"), anchor: "west")
  }
}))