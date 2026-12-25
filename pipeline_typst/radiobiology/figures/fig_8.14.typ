// =====================================================================
// 图 8.14 —— 急性放射综合征（Acute Radiation Syndrome, ARS）临床演进
// 四阶段（前驱期、潜伏期、发病期、恢复/死亡）与五类综合征及剂量
// 原图：fig_8.14.png（1247×1395 px）
// 纯 CeTZ 手绘：顶部标题与时间栏、四个紫色箭头阶段、人体剪影；
// 五个彩色说明框（神经血管、造血、肺、胃肠、皮肤效应）与剂量。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1247
#let H = 1395
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 6.5pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 紫色箭头块（阶段）
#let phase(x1, x2, y1, y2, label, fs: 17pt) = {
  let cy = (y1 + y2) / 2
  let pts = (P(x1 + 24, y1), P(x2, y1), P(x2 + 32, cy), P(x2, y2), P(x1 + 24, y2), P(x1, cy))
  draw.line(..pts, close: true, fill: rgb("#8e3a8e"), stroke: none)
  T((x1 + x2) / 2 + 8, cy, label, size: fs, fill: white, weight: "bold")
}

// 说明框
#let box(x1, y1, x2, y2, fill, title, items, dose) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: none, radius: 12pt)
  T(x1 + 30, y1 + 34, title, size: 8.12pt, fill: white, weight: "bold", anchor: "west")
  let yy = y1 + 68
  for it in items {
    T(x1 + 30, yy, it, size: 7.15pt, fill: white, anchor: "west")
    yy += 29
  }
  T(x2 - 22, y2 - 32, dose, size: 7.8pt, fill: white, weight: "bold", anchor: "east")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 标题 =================
  T(624, 44, [急性放射综合征], size: 16.9pt, weight: "bold")
  T(18, 112, [临床演进阶段], size: 13.0pt, fill: rgb("#8fc4e8"), anchor: "west")

  // 时间栏
  draw.rect(P(8, 142), P(1238, 186), fill: rgb("#dcecf4"), stroke: none, radius: 6pt)
  T(45, 164, [*时间*], size: 8.45pt)
  T(224, 164, [数分钟至数周], size: 8.45pt)
  T(552, 164, [数小时至数周], size: 8.45pt)
  T(890, 164, [数小时至数月], size: 8.45pt)
  T(1146, 164, [数周至 2 年], size: 8.45pt)

  // 四个阶段箭头
  phase(100, 384, 206, 322, "前驱期", fs: 19pt)
  phase(396, 680, 206, 322, "潜伏期", fs: 19pt)
  phase(690, 974, 206, 322, "发病期", fs: 19pt)
  phase(984, 1232, 206, 322, [恢复期 / 或死亡], fs: 13pt)

  // 向下蓝箭头
  draw.rect(P(780, 342), P(838, 392), fill: rgb("#8fc4e8"), stroke: none)
  draw.line(P(752, 392), P(866, 392), P(809, 436), close: true, fill: rgb("#8fc4e8"), stroke: none)

  // ================= 人体剪影 =================
  // 头
  draw.circle(P(808, 500), radius: 82 * u, fill: rgb("#5a5a5a"), stroke: none)
  // 躯干（圆角长条）
  draw.rect(P(692, 590), P(924, 1004), fill: rgb("#5a5a5a"), stroke: none, radius: 40pt)
  // 手臂
  draw.line(P(684, 620), P(600, 760), P(600, 980), stroke: (paint: rgb("#5a5a5a"), thickness: 58pt, cap: "round"))
  draw.line(P(932, 620), P(1010, 760), P(1010, 980), stroke: (paint: rgb("#5a5a5a"), thickness: 58pt, cap: "round"))
  // 腿
  draw.line(P(748, 980), P(756, 1250), stroke: (paint: rgb("#5a5a5a"), thickness: 70pt, cap: "round"))
  draw.line(P(868, 980), P(872, 1250), stroke: (paint: rgb("#5a5a5a"), thickness: 70pt, cap: "round"))
  // 脚
  draw.circle(P(742, 1290), radius: 42 * u, fill: rgb("#5a5a5a"), stroke: none)
  draw.circle(P(884, 1290), radius: 42 * u, fill: rgb("#5a5a5a"), stroke: none)

  // ================= 五个说明框 =================
  box(890, 498, 1222, 710, rgb("#1f4a9a"), [神经血管综合征], ("- 嗜睡", "- 震颤", "- 惊厥", "- 共济失调", "- 昏迷"), ">20 Gy")
  box(448, 722, 796, 1082, rgb("#4a2a6a"), [造血综合征], ("- 全身不适", "- 发热", "- 呼吸困难", "- 乏力", "- 贫血", "- 白细胞减少", "- 血小板减少", "- 紫癜"), ">1 Gy")
  box(894, 762, 1222, 932, rgb("#8a4a96"), [肺部效应], ("- 肺炎", "- 纤维化"), "5 - 50 Gy")
  box(872, 1000, 1222, 1364, rgb("#6a3a8a"), [胃肠综合征], ("- 全身不适", "- 厌食", "- 恶心", "- 呕吐", "- 腹泻", "- 胃肠道改变", "- 发热", "- 脱水", "- 电解质丢失", "- 循环衰竭"), ">5 Gy")
  box(448, 1152, 756, 1372, rgb("#8a3a8a"), [皮肤效应：], ("- 脱毛", "- 红斑", "- 脱屑", "- 水肿"), "0.5 - 20 Gy")
})
