// =====================================================================
// 图 7.12 —— 放射暴露所致性别相关健康风险汇总（男性/女性）
// 原图：fig_7.12.png（1247×566 px）
// 纯 CeTZ 手绘：中央男女剪影（浅蓝/紫）、两侧橙色 Increase 箭头、
// 左右两组 Chernobyl/A-bomb/职业暴露条目文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1247
#let H = 566
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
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

#context canvas({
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
})
