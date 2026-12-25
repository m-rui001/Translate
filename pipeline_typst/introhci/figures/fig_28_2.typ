// ============================================================
// 图 28.2 —— Xerox 6085 Workstation 的桌面界面（Example ViewPoint Document）：
// 左侧文档（XEROX 6085 介绍、表 1、条形图、字号示例），右侧桌面图标，
// 以及两个重叠窗口（Brother Dominic 动画、DOS & Lotus 文件列表）
// 原图：figures/fig_28_2.png（1387×1022 px）；坐标系沿用原图像素（y 向下）
// 文档内小字、图标与人物肖像为简化重绘，保留原图文字与布局
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1387
#let H = 1022
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#161616")
#let st = (paint: ink, thickness: 1.2pt)
#let st2 = (paint: ink, thickness: 0.8pt)

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 4.7pt)

// 单行小字（左对齐）
#let tl(x, y, s, size: 4.7pt, weight: "regular", fill: ink) = {
  draw.content(P(x, y), anchor: "west", text(size: size, weight: weight, fill: fill)[#s])
}
// 居中
#let tc(x, y, s, size: 5pt, weight: "regular", color: ink) = {
  draw.content(P(x, y), anchor: "center", text(size: size, weight: weight, fill: color)[#s])
}
// 桌面图标：小方框 + 下方标签
#let ic(colx, rowy, label, w: 40, h: 34) = {
  draw.rect(P(colx, rowy), P(colx + w, rowy + h), fill: rgb("#ffffff"), stroke: st)
  draw.rect(P(colx + 6, rowy + 5), P(colx + w - 6, rowy + h - 5), fill: rgb("#e8e8e8"), stroke: st2)
  draw.content(P(colx + w / 2, rowy + h + 14), anchor: "center", text(size: 3.4pt, weight: "bold")[#label])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 外框与顶部栏 =================
  draw.rect(P(10, 10), P(1378, 1012), fill: rgb("#d4d4d4"), stroke: (paint: ink, thickness: 2pt))
  draw.rect(P(32, 32), P(1356, 986), fill: white, stroke: (paint: ink, thickness: 1.6pt))
  // 文档名条
  draw.rect(P(56, 60), P(420, 96), fill: white, stroke: st)
  tl(64, 80, [Example ViewPoint Document], size: 6pt, weight: "bold")
  // 顶部按钮
  let tbtn(x0, x1, s) = {
    draw.rect(P(x0, 68), P(x1, 96), fill: white, stroke: st)
    tc((x0 + x1) / 2, 82, s, size: 5.6pt, weight: "bold")
  }
  tbtn(430, 504, [Close])
  tbtn(510, 562, [Save])
  tbtn(568, 618, [Reset])
  tbtn(624, 700, [Save&Edit])
  // 三个小图标
  for (kx) in (712, 730, 748) {
    draw.rect(P(kx, 72), P(kx + 14, 88), fill: white, stroke: st)
  }
  tl(1028, 64, [2294 Free Disk Pages], size: 5.4pt, weight: "bold")
  tl(1206, 58, [Help], size: 8pt, weight: "bold")

  // ================= 文档页（左） =================
  draw.rect(P(56, 104), P(662, 940), fill: white, stroke: (paint: ink, thickness: 1.4pt))
  // 标题
  tl(78, 158, [XEROX], size: 10.5pt, weight: "bold")
  tl(78, 182, [6085 Workstation], size: 8.8pt, weight: "bold")
  tl(78, 206, [User-Interface Design], size: 5.8pt, weight: "bold")

  // 正文（多段小字）
  let para(x, y, lines, lh: 12.4) = {
    for (i, s) in lines.enumerate() {
      tl(x, y + i * lh, s)
    }
  }
  para(78, 236, (
    [To make it easy to compose text and graphics, to],
    [do electronic filing, printing, and mailing all at],
    [the same workstation, requires a revolutionary],
    [user interface design.],
  ))
  para(78, 296, (
    [Bit-map display - Each of the pixels on the 19"],
    [screen is mapped to a bit in memory; thus,],
    [arbitrarily complex images can be displayed.],
    [The 6085 displays all fonts and graphics as they],
    [will be printed. In addition, familiar office],
    [objects such as documents, folders, file drawers],
    [and in-baskets are portrayed as recognizable],
    [images.],
  ))
  para(78, 398, (
    [The mouse - A unique pointing device that allows],
    [the user to quickly select any text, graphic or],
    [office object on the display.],
  ))
  tl(78, 452, [See and Point], size: 6.4pt, weight: "bold")
  para(78, 476, (
    [All functions are visible to the user on the],
    [keyboard or on the screen. The user does filing],
    [and retrieval by selecting them with the mouse],
    [and touching the MOVE, COPY, DELETE or PROPERTIES],
    [command keys. Text and graphics are edited],
    [with the same keys.],
  ))

  // 设备示意图（显示器/键盘/鼠标）
  draw.rect(P(152, 610), P(248, 698), fill: white, stroke: st)
  draw.rect(P(162, 620), P(238, 686), fill: rgb("#f0f0f0"), stroke: st2)
  tl(170, 636, [Xerox], size: 5.4pt, weight: "bold")
  tl(170, 646, [6085], size: 5pt)
  draw.rect(P(170, 654), P(200, 676), fill: white, stroke: st2)
  for (rr) in range(4) {
    draw.line(P(174, 659 + rr * 4), P(196, 659 + rr * 4), stroke: (paint: ink, thickness: 0.6pt))
  }
  // 显示器底座与键盘
  draw.rect(P(186, 698), P(214, 708), fill: white, stroke: st)
  draw.line(P(120, 716), P(270, 712), P(276, 724), P(126, 730), fill: rgb("#e8e8e8"), stroke: st, close: true)
  // 鼠标
  draw.rect(P(300, 716), P(330, 734), radius: 5 * u, fill: rgb("#e8e8e8"), stroke: st)
  // 小标注
  tl(268, 650, [DISPLAY:], size: 4.2pt, weight: "bold")
  tl(268, 658, [text, graphics,], size: 4.2pt)
  tl(268, 666, [office objects], size: 4.2pt)
  tl(120, 748, [KEYBOARD: values,], size: 4.2pt, weight: "bold")
  tl(120, 756, [text, graphics], size: 4.2pt)
  tl(300, 744, [MOUSE: select], size: 4.2pt, weight: "bold")
  tl(300, 752, [objects, move], size: 4.2pt)

  // 下方文字
  tl(78, 846, [Shorter Production Times], size: 6.4pt, weight: "bold")
  para(78, 870, (
    [Experience at Xerox with prototype work],
    [stations has shown shorter production times and],
    [thus lower costs, as a function of the percentage],
    [of use of the workstations. The following],
    [equation can be used to express this:],
  ))

  // ---------- 表 1（右上） ----------
  let tx0 = 470
  let ty0 = 132
  let cw = 60
  let rh = 25
  draw.rect(P(tx0, ty0), P(tx0 + cw * 3, ty0 + rh * 7), fill: white, stroke: (paint: ink, thickness: 1.6pt))
  for (i) in range(1, 3) {
    draw.line(P(tx0 + i * cw, ty0), P(tx0 + i * cw, ty0 + rh * 7), stroke: st)
  }
  for (j) in range(1, 7) {
    draw.line(P(tx0, ty0 + j * rh), P(tx0 + cw * 3, ty0 + j * rh), stroke: st)
  }
  tc(tx0 + cw * 0.5, ty0 + 13, [Year], size: 5.6pt, weight: "bold")
  tc(tx0 + cw * 1.5, ty0 + 8, [Non], size: 5.0pt, weight: "bold")
  tc(tx0 + cw * 1.5, ty0 + 17, [6085], size: 5.0pt, weight: "bold")
  tc(tx0 + cw * 2.5, ty0 + 13, [6085], size: 5.6pt, weight: "bold")
  let rows = ((1978, 85.2, 15.8), (1980, 61.1, 39.9), (1982, 45, 55), (1984, 30, 70),
    (1986, 10, 90), (1988, 5, 95))
  for (i, (yr, a, b)) in rows.enumerate() {
    let yy = ty0 + (i + 1) * rh + 13
    tc(tx0 + cw * 0.5, yy, str(yr), size: 5.4pt, weight: "bold")
    tc(tx0 + cw * 1.5, yy, str(a), size: 5.2pt, weight: "bold")
    tc(tx0 + cw * 2.5, yy, str(b), size: 5.2pt, weight: "bold")
  }
  tl(470, 334, [Table 1: Percentages of use of methods], size: 4.6pt, weight: "bold")

  // ---------- 条形图（表中数据） ----------
  tl(486, 374, [Activity under the old and the new ...], size: 5.6pt, weight: "bold")
  // 坐标轴与刻度
  draw.line(P(486, 420), P(654, 420), stroke: st)
  draw.line(P(486, 404), P(486, 420), stroke: st)
  for (k) in range(11) {
    draw.line(P(486 + k * 16.8, 414), P(486 + k * 16.8, 420), stroke: (paint: ink, thickness: 0.6pt))
  }
  tl(482, 402, [0], size: 4.8pt, weight: "bold")
  tl(540, 402, [50], size: 4.8pt, weight: "bold")
  tl(600, 402, [100], size: 4.8pt, weight: "bold")
  // 六个年份的横条（黑条长度按百分比）
  let bars = ((1978, 85), (1980, 61), (1982, 45), (1984, 30), (1986, 10), (1988, 5))
  for (i, (yr, pct)) in bars.enumerate() {
    let yy = 436 + i * 24
    tc(478, yy + 7, str(yr), size: 5.0pt, weight: "bold")
    draw.rect(P(488, yy), P(488 + pct * 1.28, yy + 13), fill: rgb("#111111"), stroke: none)
  }
  tl(482, 606, [Figure 1: Data from Table 1 drive ...], size: 4.6pt, weight: "bold")

  // ---------- 公式与右栏文字（部分被窗口遮挡） ----------
  tl(482, 642, [J(x) =], size: 6pt, weight: "bold")
  tl(522, 636, [Σ ∫], size: 8pt)
  tl(544, 634, [A + pp], size: 5pt)
  draw.line(P(544, 640), P(586, 640), stroke: st2)

  tl(478, 688, [Workstation usage percentages ...], size: 4.7pt)
  tl(478, 700, [Table 1 and illustrated in Figure ...], size: 4.7pt)
  tl(478, 712, [6085 users are likely to do mo...], size: 4.7pt)
  tl(478, 724, [composition and layout, contro...], size: 4.7pt)
  tl(478, 736, [process including printing and di...], size: 4.7pt)

  tl(478, 764, [Text and Graphics], size: 6.4pt, weight: "bold")
  tl(478, 784, [To replace typesetting, the 6085 offers a share], size: 4.7pt)
  tl(478, 796, [type fonts and sizes from 6 point to 36 point:], size: 4.7pt)
  tl(478, 812, [Here is a sentence of 10 point text.], size: 6.6pt)
  tl(478, 824, [Here is a sentence of 12 point text.], size: 8pt)
  tl(478, 848, [18-point text.], size: 9.5pt)
  tl(478, 878, [24-point text.], size: 12.5pt)
  tl(478, 918, [36-point text.], size: 18.5pt)

  // 文档底部滚动条
  draw.rect(P(56, 944), P(662, 960), fill: rgb("#e8e8e8"), stroke: st)
  draw.line(P(64, 952), P(72, 948), P(72, 956), fill: ink, stroke: none, close: true)
  draw.line(P(96, 952), P(88, 948), P(88, 956), fill: ink, stroke: none, close: true)

  // ================= Brother Dominic 窗口 =================
  draw.rect(P(660, 92), P(1006, 452), fill: white, stroke: (paint: ink, thickness: 1.6pt))
  draw.rect(P(660, 92), P(1006, 122), fill: rgb("#3a3a3a"), stroke: none)
  tl(674, 110, [Brother Dominic], size: 6.4pt, weight: "bold", fill: white)
  // 标题栏按钮
  for (bx) in (902, 928, 958) {
    draw.rect(P(bx, 98), P(bx + 20, 116), fill: rgb("#e8e8e8"), stroke: st)
  }
  // 肖像：头、五官、法袍、手与桌面文件
  draw.circle(P(790, 212), radius: 58 * u, fill: rgb("#f2ece2"), stroke: st)
  // 头发与耳朵
  draw.line(P(736, 200), P(730, 180), P(752, 162), P(790, 154), P(826, 166), stroke: st)
  draw.circle(P(733, 220), radius: 9 * u, fill: rgb("#f2ece2"), stroke: st)
  // 眉眼与鼻子
  draw.line(P(762, 200), P(780, 196), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(802, 196), P(820, 200), stroke: (paint: ink, thickness: 1.6pt))
  draw.circle(P(772, 212), radius: 3.2 * u, fill: ink)
  draw.circle(P(810, 212), radius: 3.2 * u, fill: ink)
  draw.line(P(790, 218), P(782, 238), P(794, 242), P(800, 238), stroke: st)
  draw.line(P(768, 258), P(792, 266), P(818, 254), stroke: st) // 微笑
  // 法袍（肩部与胸前）
  draw.line(P(694, 400), P(704, 310), P(736, 272), P(790, 260), P(846, 272), P(880, 310),
    P(890, 400), fill: rgb("#f6f2ea"), stroke: st, close: true)
  // 托腮的手
  draw.line(P(842, 270), P(870, 300), P(860, 340), P(836, 348), P(824, 310),
    fill: rgb("#f2ece2"), stroke: st, close: true)
  // 桌面文件（前景波浪边）
  draw.line(P(720, 398), P(760, 382), P(820, 390), P(890, 378), P(980, 398), P(980, 438),
    P(720, 438), fill: rgb("#fafafa"), stroke: st, close: true)
  for (k) in range(5) {
    draw.line(P(760 + k * 8, 410), P(880 + k * 11, 406), stroke: (paint: ink, thickness: 0.6pt))
  }

  // ================= DOS & Lotus data 窗口 =================
  draw.rect(P(614, 470), P(978, 792), fill: rgb("#f4f4f4"), stroke: (paint: ink, thickness: 1.6pt))
  draw.rect(P(614, 470), P(978, 502), fill: rgb("#2a2a2a"), stroke: none)
  tl(628, 488, [DOS & Lotus data], size: 6.4pt, weight: "bold", fill: white)
  draw.rect(P(822, 476), P(874, 497), fill: rgb("#e8e8e8"), stroke: st)
  tc(848, 488, [Close], size: 5.2pt, weight: "bold")
  draw.rect(P(878, 476), P(948, 497), fill: rgb("#e8e8e8"), stroke: st)
  tc(913, 488, [Redisplay], size: 5.2pt, weight: "bold")
  draw.rect(P(952, 478), P(968, 494), fill: rgb("#e8e8e8"), stroke: st)
  // 表头
  let cols = ((638, [NAME]), (734, [EXTENSION]), (826, [SIZE]), (916, [DATE]))
  for (cx, s) in cols {
    tl(cx, 520, s, size: 5.6pt, weight: "bold")
  }
  let files = (
    ("COMMAND", "COM", "22677", "15-..."), ("ANSI", "SYS", "2556", "10-..."),
    ("ASSIGN", "COM", "364", "25-..."), ("ATTRIB", "EXE", "15091", "14-..."),
    ("BACKUP", "COM", "17024", "38-..."), ("CHKDSK", "COM", "9435", "24-..."),
    ("CHMOD", "COM", "6528", "27-..."), ("COMP", "COM", "3018", "10-..."),
    ("DEBUG", "EXE", "15364", "15-..."),
  )
  for (i, (nm, ext, sz, dt)) in files.enumerate() {
    let yy = 548 + i * 22
    tl(638, yy, nm, size: 5.6pt)
    tl(734, yy, ext, size: 5.6pt)
    tl(826, yy, sz, size: 5.6pt)
    tl(916, yy, dt, size: 5.6pt)
  }
  // 底部水平滚动条
  draw.rect(P(620, 756), P(968, 780), fill: rgb("#dcdcdc"), stroke: st)
  draw.line(P(632, 768), P(642, 762), P(642, 774), fill: ink, stroke: none, close: true)
  draw.line(P(956, 768), P(946, 762), P(946, 774), fill: ink, stroke: none, close: true)

  // ================= 桌面图标（右侧） =================
  // 第一行：时钟 / Local / Kevin J. / Outbasket
  draw.rect(P(1012, 96), P(1064, 158), fill: rgb("#2a2a2a"), stroke: st)
  tc(1038, 114, [8:27:24], size: 5.4pt, weight: "bold", color: white)
  tc(1038, 130, [10-29-85], size: 4.2pt, color: white)
  tc(1038, 146, [N H], size: 4.6pt, color: white)
  draw.rect(P(1072, 100), P(1136, 150), fill: rgb("#f8f8f8"), stroke: st)
  tc(1104, 126, [Local], size: 5pt, weight: "bold")
  ic(1146, 108, [Kevin J.], w: 44)
  ic(1220, 108, [Outbasket], w: 44)
  // 第二行
  draw.rect(P(1002, 190), P(1040, 228), fill: white, stroke: st2)
  tc(1021, 212, [Brother], size: 4pt)
  tc(1021, 220, [Domini], size: 4pt)
  tc(1021, 228, [c], size: 4pt)
  ic(1060, 196, [Calendar], w: 46)
  ic(1128, 196, [Calc], w: 40)
  ic(1194, 196, [Loader], w: 44)
  // 第三行
  ic(1060, 270, [Blank User], w: 54)
  tc(1087, 314, [Dictionary], size: 3.4pt, weight: "bold")
  ic(1140, 270, [Empty], w: 50)
  tc(1165, 314, [Dictionary], size: 3.4pt, weight: "bold")
  ic(1212, 270, [Blank], w: 44)
  tc(1234, 314, [Record File], size: 3.4pt, weight: "bold")
  // 第四行
  draw.rect(P(1000, 364), P(1052, 404), fill: white, stroke: st)
  tc(1026, 388, [2.0], size: 5.4pt, weight: "bold")
  ic(1062, 368, [TTY], w: 48)
  tc(1086, 414, [Beep.bnd], size: 3.4pt, weight: "bold")
  ic(1134, 368, [Monthly], w: 48)
  tc(1158, 414, [Profit], size: 3.4pt, weight: "bold")
  ic(1204, 368, [Blank], w: 44)
  tc(1226, 414, [Folder], size: 3.4pt, weight: "bold")
  // 第五行
  ic(1004, 452, [C Tools], w: 46)
  ic(1068, 452, [blank], w: 50)
  tc(1093, 498, [Illustrator], size: 3.4pt, weight: "bold")
  ic(1140, 452, [Blank], w: 44)
  tc(1162, 498, [canvas], size: 3.4pt, weight: "bold")
  // 第六行
  ic(1004, 532, [PC], w: 40)
  tc(1024, 568, [], size: 4pt)
  ic(1052, 532, [Converter], w: 46)
  ic(1112, 532, [Blank], w: 48)
  tc(1136, 578, [Shared Book], size: 3.2pt, weight: "bold")
  ic(1180, 532, [Blank], w: 44)
  tc(1202, 578, [Book], size: 3.4pt, weight: "bold")
  // 第七行
  ic(1004, 612, [Emulated], w: 46)
  tc(1027, 658, [Hard Disk], size: 3.4pt, weight: "bold")
  ic(1068, 612, [Virtual], w: 46)
  tc(1091, 658, [Floppy], size: 3.4pt, weight: "bold")
  ic(1128, 612, [Example], w: 46)
  tc(1151, 658, [ViewPo], size: 3.4pt, weight: "bold")
  ic(1190, 602, [Remote], w: 46)
  tc(1213, 648, [Files], size: 3.4pt, weight: "bold")
  // 第八行
  ic(1004, 700, [Drawers], w: 48)
  tc(1028, 746, [in Japan], size: 3.4pt, weight: "bold")
  draw.rect(P(1076, 716), P(1142, 752), fill: rgb("#e0e0e0"), stroke: st)
  tc(1109, 734, [swaps], size: 4.6pt, weight: "bold")
  tc(1216, 730, [DOS &], size: 4.6pt, weight: "bold")
  tc(1216, 740, [Lotus], size: 4.6pt, weight: "bold")
  ic(1190, 682, [14:17], w: 46)
  tc(1213, 730, [Blank], size: 3.4pt, weight: "bold")
  tc(1213, 740, [Reference], size: 3.4pt, weight: "bold")
  // 第九行
  ic(1004, 804, [Mackey], w: 46)
  ic(1060, 804, [OSBU], w: 46)
  ic(1112, 804, [Xerox], w: 44)
  ic(1164, 804, [Tape], w: 44)
  tc(1186, 850, [Drive], size: 3.4pt, weight: "bold")
  ic(1212, 804, [Floppy], w: 44)
  tc(1234, 850, [Drive], size: 3.4pt, weight: "bold")
  ic(1260, 804, [Wastebasket], w: 46)
  ic(1260, 860, [Directory], w: 44)
}, length: 1cm)
