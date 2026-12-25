// ============================================================
// 图 11.5 SweetPotatoBase 网站截图：Search Wizard 页面
// 原图：figures/fig11-5.png（1442×821 px）
// 顶部导航 + 四列（Breeding Programs / Years / Trials / Accessions）+ 底部面板。
// 所有文字、按钮、列表项均按原图逐项重绘；页面为静态界面示意。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_sweet_lib.typ": ink

#let PW = 1442
#let PH = 821
#let W = 16.0
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#let R(x0, y0, x1, y1, fill: none, stroke: none, r: 0) = draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke, radius: r * u)
#let T(x, y, body, size: 4.6pt, fill: ink, anchor: "center", weight: "regular") = draw.content(P(x, y), anchor: anchor, text(size: size, fill: fill, weight: weight, body))
#let S(col, t) = (paint: col, thickness: t)

#let pagec = rgb("#f6f6f6")
#let panelc = rgb("#f4f4f5")
#let border = rgb("#d9d9d9")
#let bound = rgb("#c2c2c2")
#let blue = rgb("#2f6fb5")
#let green = rgb("#2e9b46")
#let red = rgb("#cf3b3b")
#let linkc = rgb("#2e7cc0")
#let itemc = rgb("#8c5a2b")
#let txc = rgb("#555555")

// 下拉框（可带蓝色焦点边框）
#let dropdown(x0, y0, x1, y1, label, focus: false) = {
  R(x0, y0, x1, y1, fill: white, stroke: S(if focus { rgb("#4d90d0") } else { bound }, if focus { 1.3pt } else { 0.8pt }), r: 4)
  T(x0 + 12, (y0 + y1) / 2, label, size: 3.4pt, fill: rgb("#3a3a3a"), anchor: "west")
  draw.line(P(x1 - 22, (y0 + y1) / 2 - 3), P(x1 - 17, (y0 + y1) / 2 + 3), P(x1 - 12, (y0 + y1) / 2 - 3), stroke: S(rgb("#444444"), 1.4pt))
}

// 小按钮（Select All / Clear）
#let smallbtn(x0, y0, w, label, active: false) = {
  if active { R(x0, y0, x0 + w, y0 + 20, fill: blue, stroke: none, r: 3) }
  T(x0 + w / 2, y0 + 10, label, size: 3.2pt, fill: if active { white } else { rgb("#444444") }, weight: if active { "bold" } else { "regular" })
}

// 列表项：check = true 为绿勾，false 为红叉
#let item(x0, y0, w, label, ok: true) = {
  let col = if ok { green } else { red }
  R(x0, y0, x0 + 27, y0 + 21, fill: col, stroke: none, r: 2)
  if ok {
    draw.line(P(x0 + 7, y0 + 11), P(x0 + 12, y0 + 15), P(x0 + 21, y0 + 6), stroke: S(white, 1.6pt))
  } else {
    draw.line(P(x0 + 9, y0 + 6), P(x0 + 18, y0 + 15), stroke: S(white, 1.6pt))
    draw.line(P(x0 + 18, y0 + 6), P(x0 + 9, y0 + 15), stroke: S(white, 1.6pt))
  }
  R(x0 + 30, y0, x0 + w, y0 + 21, fill: white, stroke: S(rgb("#e2e2e2"), 0.8pt), r: 2)
  T(x0 + 30 + (w - 30) / 2, y0 + 10, label, size: 3.3pt, fill: itemc)
}

// 面板控制区：Match ANY/MIN/ALL + Add/Create 两行
#let controls(px, y0) = {
  let cx = px + 14
  let w = 202
  // Match 行
  T(cx + 62, y0 + 10, [匹配], size: 3.4pt, fill: rgb("#333333"), anchor: "east")
  smallbtn(cx + 68, y0, 42, [任一], active: true)
  smallbtn(cx + 112, y0, 42, [最少])
  smallbtn(cx + 156, y0, 40, [全部])
  // Add to List 行
  dropdown(cx, y0 + 30, cx + 152, y0 + 56, [加入列表…])
  R(cx + 158, y0 + 30, cx + 202, y0 + 56, fill: blue, stroke: none, r: 3)
  T(cx + 180, y0 + 43, [添加], size: 3.4pt, fill: white)
  // Create New List 行
  R(cx, y0 + 64, cx + 147, y0 + 90, fill: white, stroke: S(bound, 0.8pt), r: 3)
  T(cx + 12, y0 + 77, [新建列表…], size: 3.2pt, fill: rgb("#999999"), anchor: "west")
  R(cx + 152, y0 + 64, cx + 202, y0 + 90, fill: blue, stroke: none, r: 3)
  T(cx + 177, y0 + 77, [创建], size: 3.4pt, fill: white)
}

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "zh")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ============ 顶部导航栏 ============
  draw.rect(P(0, 0), P(PW, 62), fill: rgb("#f7f7f7"), stroke: none)
  draw.line(P(0, 63), P(PW, 63), stroke: S(rgb("#e0e0e0"), 0.8pt))
  // 左侧 logo：甜薯 + Sweet GAINS 文字
  draw.circle(P(26, 22), radius: 12 * u, fill: rgb("#f0a23a"), stroke: none)
  draw.circle(P(18, 30), radius: 7 * u, fill: rgb("#f2b24a"), stroke: none)
  draw.circle(P(37, 13), radius: 4 * u, fill: rgb("#8bbf3f"), stroke: none)
  T(26, 41, [Sweet], size: 3.8pt, fill: rgb("#e0662a"), weight: "bold")
  T(26, 52, [GAINS], size: 3.8pt, fill: rgb("#e0662a"), weight: "bold")
  // 站点名与菜单
  T(102, 35, [SweetPotatoBase], size: 5.8pt, fill: rgb("#555555"), anchor: "west")
  T(258, 35, [搜索], size: 3.9pt, fill: rgb("#555555"), anchor: "west")
  T(333, 35, [管理], size: 3.9pt, fill: rgb("#555555"), anchor: "west")
  T(405, 35, [分析], size: 3.9pt, fill: rgb("#555555"), anchor: "west")
  T(478, 35, [基因组], size: 3.9pt, fill: rgb("#555555"), anchor: "west")
  T(555, 35, [关于], size: 3.9pt, fill: rgb("#555555"), anchor: "west")
  // 搜索框（放大镜）
  R(1004, 14, 1044, 48, fill: white, stroke: S(rgb("#dddddd"), 0.8pt), r: 3)
  draw.circle(P(1020, 27), radius: 4.8 * u, stroke: S(rgb("#555555"), 1.3pt))
  draw.line(P(1024, 31), P(1028, 36), stroke: S(rgb("#555555"), 1.5pt))
  // 右侧按钮组：bellerbrock / Lists / Datasets / Calendar / 退出
  let nb = (1044, 1135, 1210, 1300, 1365)
  R(1044, 10, 1133, 48, fill: blue, stroke: none, r: 3)
  T(1088, 29, [bellerbrock], size: 3.6pt, fill: white)
  R(1135, 10, 1208, 48, fill: rgb("#2a84b8"), stroke: none, r: 3)
  T(1178, 29, [列表], size: 3.6pt, fill: white)
  R(1210, 10, 1298, 48, fill: rgb("#2a84b8"), stroke: none, r: 3)
  T(1254, 29, [数据集], size: 3.6pt, fill: white)
  R(1300, 10, 1363, 48, fill: blue, stroke: none, r: 3)
  T(1331, 29, [日历], size: 3.6pt, fill: white)
  // 小图标（列表/日历/退出，简化）
  R(1146, 23, 1156, 33, fill: none, stroke: S(white, 1pt))
  R(1220, 22, 1232, 34, fill: none, stroke: S(white, 1pt))
  draw.arc(P(1378, 29), start: 40deg, stop: 320deg, radius: 7 * u, stroke: S(rgb("#555555"), 1.4pt))

  // ============ 标题与右侧按钮 ============
  T(695, 102, [搜索向导], size: 4.8pt, fill: rgb("#7fb43a"), weight: "bold")

  // 四列面板公共参数
  let cols = ((247, "Breeding Programs"), (488, "Years"), (728, "Trials"), (968, "Accessions"))
  let on = (true, true, true, true)
  for (ci, (px, title)) in cols.enumerate() {
    let bottom = if ci == 3 { 518 } else { 636 }
    // 面板背景
    R(px, 134, px + 216, bottom, fill: panelc, stroke: S(rgb("#e0e0e0"), 0.9pt), r: 4)
    // 标题下拉框
    dropdown(px + 14, 145, px + 200, 175, title, focus: ci == 3)
    // 搜索框 / 文本输入框
    if ci == 2 {
      R(px + 14, 185, px + 200, 212, fill: white, stroke: S(bound, 0.8pt), r: 3)
      T(px + 26, 198, [OT], size: 3.6pt, fill: rgb("#333333"), anchor: "west")
    } else {
      R(px + 14, 185, px + 200, 212, fill: white, stroke: S(bound, 0.8pt), r: 3)
      T(px + 26, 198, [搜索], size: 3.4pt, fill: rgb("#999999"), anchor: "west")
    }
    // Select All 行
    let (ns, cnt) = ((1, "2/28"), (1, "1/13"), (2, "10/19"), (3, "0/1900")).at(ci)
    T(px + 74, 230, [全选], size: 3.2pt, fill: rgb("#444444"))
    R(px + 112, 219, px + 144, 240, fill: blue, stroke: none, r: 2)
    T(px + 128, 229, cnt, size: 3.2pt, fill: white, weight: "bold")
    T(px + 169, 230, [清除], size: 3.2pt, fill: rgb("#444444"))
    // 列表外框
    R(px + 14, 256, px + 200, 518, fill: rgb("#f8f8f8"), stroke: S(rgb("#dddddd"), 0.8pt), r: 2)
  }

  // ---- 第 1 列：Breeding Programs 列表 ----
  let items1 = (("SARI", true), ("TARI", true), ("UMN", true), ("USDA", true), ("ZARI", true),
    ("Uganda-CIP", false), ("Uganda-NaCRRI", false))
  for (i, (lab, ok)) in items1.enumerate() {
    let yy = if i < 5 { 264 + i * 24.5 } else { 393.5 + (i - 5) * 25 }
    item(264, yy, 181, lab, ok: ok)
  }
  // 滚动条
  R(449, 264, 455, 496, fill: rgb("#e2e2e2"), stroke: none, r: 1)
  R(450, 300, 454, 360, fill: rgb("#bcbcbc"), stroke: none, r: 1)
  // 上下小箭头
  draw.line(P(451, 262), P(447, 268), P(455, 268), fill: rgb("#555555"), stroke: none, close: true)
  draw.line(P(447, 500), P(455, 500), P(451, 506), fill: rgb("#555555"), stroke: none, close: true)

  // ---- 第 2 列：Years ----
  let items2 = (("2017", true), ("2018", true), ("2020", true), ("2021", true), ("2022", true), ("2019", false))
  for (i, (lab, ok)) in items2.enumerate() {
    let yy = if i < 5 { 260 + i * 24.5 } else { 395 }
    if i == 5 { item(504, yy, 182, lab, ok: ok) }
  }
  // 第 2 列列表内可见区域（裁剪超出部分）：重画列表底部遮挡
  draw.rect(P(502, 398), P(686, 518), fill: rgb("#f8f8f8"), stroke: none)
  item(504, 395, 182, "2019", ok: false)
  // 前 5 项及被裁切的第 6 项（2023 顶部残留）
  for (i, lab) in ("2017", "2018", "2020", "2021", "2022").enumerate() {
    if i < 5 { item(504, 260 + i * 24.5, 182, lab, ok: true) }
  }
  // 第 6 项仅露出顶部绿色按钮（被滚动区裁切）
  R(504, 377, 531, 384, fill: green, stroke: none, r: 2)
  R(449 + 42, 264, 455 + 42, 496, fill: rgb("#e2e2e2"), stroke: none, r: 1)
  R(492, 320, 496, 380, fill: rgb("#bcbcbc"), stroke: none, r: 1)

  // ---- 第 3 列：Trials ----
  let items3 = ("UGP2019KAC-OT01", "UGP2019KAC-OT02", "UGP2019NAM-OT01", "UGP2019NAM-OT02", "UGP2019NAM-OT03")
  for (i, lab) in items3.enumerate() {
    item(745, 395 + i * 24.5, 182, lab, ok: false)
  }
  R(930, 395, 936, 515, fill: rgb("#e2e2e2"), stroke: none, r: 1)
  R(931, 420, 935, 465, fill: rgb("#bcbcbc"), stroke: none, r: 1)

  // ---- 第 4 列：Accessions ----
  let items4 = ("10-NC99-524-1", "APA323", "APA335", "APA352", "APA356")
  for (i, lab) in items4.enumerate() {
    item(985, 263 + i * 24.5, 182, lab, ok: true)
  }
  R(1170, 263, 1176, 384, fill: rgb("#e2e2e2"), stroke: none, r: 1)
  R(1171, 270, 1175, 310, fill: rgb("#bcbcbc"), stroke: none, r: 1)
  draw.line(P(1171, 260), P(1167, 266), P(1175, 266), fill: rgb("#555555"), stroke: none, close: true)
  draw.line(P(1167, 385), P(1175, 385), P(1171, 391), fill: rgb("#555555"), stroke: none, close: true)

  // ---- 各列底部控制区 ----
  controls(247, 522)
  controls(488, 522)
  controls(728, 522)

  // 右侧刷新/更新按钮（叠在面板上方，与原图一致）
  T(895, 134, [看不到您的数据？], size: 3.6pt, fill: rgb("#555555"), anchor: "east")
  R(905, 120, 986, 148, fill: white, stroke: S(bound, 0.8pt), r: 3)
  T(945, 134, [刷新列表], size: 3.6pt, fill: rgb("#444444"))
  R(990, 120, 1078, 148, fill: white, stroke: S(bound, 0.8pt), r: 3)
  T(1034, 134, [更新向导], size: 3.6pt, fill: rgb("#444444"))

  // ============ 底部面板 ============
  // 左侧：Load/Create Datasets
  R(247, 652, 707, 764, fill: panelc, stroke: S(rgb("#e0e0e0"), 0.9pt), r: 4)
  T(266, 676, [加载/创建数据集，使用], size: 3.8pt, fill: rgb("#444444"), anchor: "west")
  R(418, 665, 462, 687, fill: white, stroke: S(bound, 0.8pt), r: 2)
  T(440, 676, [匹配], size: 3.2pt, fill: rgb("#666666"))
  T(470, 676, [列], size: 3.8pt, fill: rgb("#444444"), anchor: "west")
  // Load Dataset 行
  dropdown(262, 698, 442, 723, [加载数据集])
  R(448, 698, 508, 723, fill: blue, stroke: none, r: 3)
  T(478, 711, [加载], size: 3.6pt, fill: white)
  R(514, 698, 610, 723, fill: blue, stroke: none, r: 3)
  T(562, 711, [设为公开], size: 3.6pt, fill: white)
  R(616, 698, 692, 723, fill: red, stroke: none, r: 3)
  T(654, 711, [删除], size: 3.6pt, fill: white)
  // Create New Dataset 行
  R(262, 733, 610, 758, fill: white, stroke: S(bound, 0.8pt), r: 3)
  T(274, 746, [新建数据集], size: 3.6pt, fill: rgb("#999999"), anchor: "west")
  R(616, 733, 692, 758, fill: blue, stroke: none, r: 3)
  T(654, 746, [创建], size: 3.6pt, fill: white)

  // 右侧：相关数据卡片（4 条）
  let cards = ("Related Genotype Data", "Archived Genotype Data", "Related Trial Metadata", "Related Trial Phenotypes")
  for (i, lab) in cards.enumerate() {
    let yy = 652 + i * 42
    R(728, yy, 1183, yy + 36, fill: rgb("#f7f7f7"), stroke: S(rgb("#e2e2e2"), 0.9pt), r: 4)
    T(760, yy + 18, lab, size: 3.8pt, fill: linkc, anchor: "west")
  }
})
