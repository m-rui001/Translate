// 图 14.7 方法学挑战及克服它们的提出的解决方案
// 原图 1670 × 1510 px。左列为“Challenges”（4 个左上角留空的方框，供图标嵌入），
// 右列为“Solutions”（4 个完整矩形框），中间 4 个 T 形杆—空心三角箭头逐行指向。
// 坐标全部按原图像素量取；图标（放大镜、PCR 仪、离心管、电脑）为显式手绘矢量。
#set page(width: 15.0cm, height: 13.563cm, margin: 0pt)
#set text(font: ("Segoe UI", "Arial"), size: 8.0pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1510
#let u = 15.0cm / W
#let P(x, y) = (x * u, -(y * u))

// 字号层级（1pt ≈ 3.93 px）
#let FS-TITLE = 20.5pt   // 顶部列标题 Challenges / Solutions
#let FS-HEAD = 8.2pt     // 框内小标题（粗体）
#let FS-BODY = 7.9pt     // 正文
#let LINE = rgb("#0d0d0d")
#let TEAL = rgb("#1bb7b2")

// 左对齐文字：x 左缘，bt 为原图文字行带顶
#let L(x, bt, body, size: FS-BODY, bold: false, fill: LINE) = draw.content(
  P(x, bt),
  text(size: size, weight: if bold { "bold" } else { "regular" }, fill: fill, body),
  anchor: "north-west",
)

// 折线（不闭合，用于“缺角”方框）
#let poly(pts, th: 1.3pt) = draw.line(
  ..pts.map(p => P(p.at(0), p.at(1))),
  stroke: (paint: LINE, thickness: th),
)

// 闭合多边形（图标填充/描边）
#let shape(pts, fill: none, th: 1.3pt) = draw.line(
  ..pts.map(p => P(p.at(0), p.at(1))),
  close: true, fill: fill, stroke: (paint: LINE, thickness: th),
)

// 水平箭头：T 形竖杆在 x=916，空心三角尖端朝右（x=1017）
#let arrow-row(y) = {
  let hw = 23.5
  draw.line(P(916, y - hw), P(916, y + hw), stroke: (paint: LINE, thickness: 1.3pt)) // T 形竖杆
  draw.line(P(916, y), P(970, y), stroke: (paint: LINE, thickness: 1.3pt))           // 箭杆
  shape(((970, y - hw), (1017, y), (970, y + hw)), fill: none, th: 1.7pt)            // 空心三角头
}

#context canvas({
  // 白色满幅底板
  draw.rect((0pt, 0pt), (15.0cm, -13.563cm), fill: white, stroke: none)

  // ───────────── 列标题 ─────────────
  L(230, 14, [挑战], size: FS-TITLE, bold: true)
  L(1051, 12, [解决方案], size: FS-TITLE, bold: true)

  // ───────────── 左列：Challenges（4 个缺角方框） ─────────────
  // 第 1 行：左上角留给放大镜图标，上边自 x=261 起、左边自 y=224 起
  poly(((261, 129), (890, 129), (890, 388), (76, 388), (76, 224)))
  // 第 2 行：右上角留给 PCR 仪图标，上边止于 x=683、右边自 y=635 起
  poly(((76, 539), (683, 539)))
  poly(((889, 635), (889, 783), (76, 783), (76, 539)))
  // 第 3 行：左上角留给离心管图标，上边自 x=169 起、左边自 y=1036 起
  poly(((169, 884), (890, 884), (890, 1073), (84, 1073), (84, 1036)))
  // 第 4 行：右上角留给电脑图标，上边止于 x=684、右边自 y=1411 起
  poly(((76, 1267), (684, 1267)))
  poly(((890, 1411), (890, 1502), (76, 1502), (76, 1267)))

  // 左列文字
  L(104, 159, [DNA 可及性与可检测性], size: FS-HEAD, bold: true)
  L(104, 215, [水体中目标寄生虫 DNA 含量低])
  L(104, 270, [季节性及生活史特征影响可检测性])
  L(104, 324, [eDNA 持久性/降解妨碍结果解读])

  L(104, 571, [DNA 扩增], size: FS-HEAD, bold: true)
  L(104, 625, [引物偏好导致假阴性/假阳性信号])
  L(104, 676, [PCR 抑制导致假阴性信号])
  L(104, 729, [使用多种分子标记])

  L(112, 911, [DNA 定量], size: FS-HEAD, bold: true)
  L(112, 966, [缺乏详细的定量信息])
  L(112, 1016, [读数不能反映实际丰度])

  L(104, 1291, [DNA 鉴定], size: FS-HEAD, bold: true)
  L(104, 1347, [参考数据库中])
  L(104, 1382, [序列数据不足])
  L(104, 1428, [所选区域不足以鉴定物种])

  // ───────────── 右列：Solutions（4 个完整矩形框） ─────────────
  draw.rect(P(1042, 129), P(1666, 410), fill: none, stroke: (paint: LINE, thickness: 1.3pt))
  L(1079, 180, [提高对目标寄生虫生态学的认识])
  L(1079, 263, [增加采样点与样本重复])
  L(1079, 317, [应用 eRNA 以提高检测])
  L(1079, 351, [准确性])

  draw.rect(P(1043, 463), P(1666, 813), fill: none, stroke: (paint: LINE, thickness: 1.3pt))
  L(1079, 506, [纯化并使用耐抑制剂聚合酶])
  L(1079, 544, [使用类群特异性引物混合物])
  L(1079, 582, [指定单一类群特异性])
  L(1079, 620, [分子标记])
  L(1079, 686, [使用类群特异性引物混合物])
  L(1079, 724, [指定单一类群特异性])
  L(1079, 762, [分子标记])

  draw.rect(P(1043, 884), P(1666, 1123), fill: none, stroke: (paint: LINE, thickness: 1.3pt))
  L(1077, 933, [充分测试并验证])
  L(1077, 968, [靶向检测方法])
  L(1077, 1022, [采用无 PCR 方法实现])
  L(1077, 1056, [无偏定量])

  draw.rect(P(1043, 1265), P(1666, 1505), fill: none, stroke: (paint: LINE, thickness: 1.3pt))
  L(1079, 1309, [识别并量化])
  L(1079, 1344, [条形码缺口])
  L(1079, 1397, [为缺失类群生成])
  L(1079, 1431, [DNA 序列数据])

  // ───────────── 行间箭头 ─────────────
  arrow-row(270)
  arrow-row(646)
  arrow-row(980)
  arrow-row(1366)

  // ───────────── 图标 1：放大镜 + 青色手柄（左上角） ─────────────
  // 手柄为倾斜矩形，由轴端点与半宽算得四角
  shape(((3.2, 189.6), (75.2, 113.6), (98.8, 134.4), (26.8, 210.4)), fill: TEAL, th: 1.0pt)
  draw.line(P(84, 121), P(101, 105), stroke: (paint: LINE, thickness: 2.2pt)) // 镜框与手柄连接短柄
  draw.circle(P(125, 75), radius: 50 * u, fill: white, stroke: (paint: LINE, thickness: 1.05pt))

  // ───────────── 图标 2：PCR 仪（第 2 行右上角） ─────────────
  // 左侧小型控制面板与右侧主机连成一体
  draw.rect(P(721, 501), P(791, 585), fill: white, stroke: (paint: LINE, thickness: 1.15pt))
  draw.rect(P(791, 461), P(916, 585), fill: white, stroke: (paint: LINE, thickness: 1.15pt))
  draw.line(P(730, 518), P(782, 518), stroke: (paint: LINE, thickness: 1.0pt))
  draw.line(P(730, 528), P(782, 528), stroke: (paint: LINE, thickness: 1.0pt))
  draw.rect(P(731, 538), P(783, 562), fill: none, stroke: (paint: LINE, thickness: 1.0pt))
  draw.line(P(827, 473), P(897, 473), stroke: (paint: LINE, thickness: 1.0pt))
  // 青色显示屏 + 白色荧光扩增曲线
  draw.rect(P(827, 490), P(906, 542), fill: TEAL, stroke: (paint: LINE, thickness: 1.0pt))
  // 荧光扩增曲线：3.5 个周期的平滑正弦（逐点采样 60 点）
  let wave = range(0, 61).map(i => {
    let t = i / 60
    let ph = t * 3.2 * 2 * calc.pi
    // 主周期 + 高次谐波叠加，模拟原图不规则的锯齿状荧光信号
    (831 + t * 70, 516 - 5.5 * calc.sin(ph) - 2.6 * calc.sin(2.9 * ph + 0.7) - 1.6 * calc.sin(5.3 * ph))
  })
  draw.line(..wave.map(p => P(p.at(0), p.at(1))), stroke: (paint: white, thickness: 1.0pt))
  draw.circle(P(896, 559), radius: 8 * u, fill: white, stroke: (paint: LINE, thickness: 1.2pt))

  // ───────────── 图标 3：开盖离心管（第 3 行左上角） ─────────────
  // 倾斜的管盖：上方小盖体 + 下方长盖缘（均为 -10° 倾斜的平行四边形）
  shape(((111, 852), (148, 846), (151, 858), (114, 864)), fill: white, th: 0.95pt)   // 盖体
  shape(((97, 867), (167, 855), (169, 865), (99, 877)), fill: white, th: 0.95pt)     // 盖缘
  // 管身白色轮廓（直壁到 y≈985 后收成锥形尖底）
  let body = ((33, 897), (92, 897), (92, 985), (57, 1058), (33, 985))
  shape(body, fill: white, th: 0.95pt)
  // 管缘（顶部圆角横条）
  draw.rect(P(23, 881), P(102, 897), fill: white, stroke: (paint: LINE, thickness: 0.95pt), radius: 0.03cm)
  // 管底青色液体（液面在 y≈938）
  shape(((36, 938), (89, 938), (89, 985), (57, 1050), (36, 985)), fill: TEAL, th: 0.8pt)
  // 左侧刻度线（液面上 3 条黑线，液面下 1 条白线）
  for yy in (905, 920, 934) {
    draw.line(P(38, yy), P(54, yy), stroke: (paint: LINE, thickness: 0.9pt))
  }
  draw.line(P(40, 953), P(55, 953), stroke: (paint: white, thickness: 0.9pt))
  // 管液中的 +/- 符号（原图多色，依次为蓝、紫、红、白、黄、紫）
  L(66, 949, [+], size: 4.8pt, bold: true, fill: rgb("#1f9fb5"))
  L(46, 964, [×], size: 4.8pt, bold: true, fill: rgb("#3e4c80"))
  L(75, 974, [×], size: 4.8pt, bold: true, fill: rgb("#db6e69"))
  L(51, 991, [+], size: 4.6pt, bold: true, fill: white)
  L(63, 1006, [×], size: 4.8pt, bold: true, fill: rgb("#fdd07d"))
  L(60, 1022, [×], size: 4.8pt, bold: true, fill: rgb("#7a5da8"))

  // ───────────── 图标 4：电脑（第 4 行右上角） ─────────────
  // 主机箱与面板细节
  draw.rect(P(735, 1175), P(809, 1330), fill: white, stroke: (paint: LINE, thickness: 1.15pt))
  draw.line(P(757, 1200), P(789, 1200), stroke: (paint: LINE, thickness: 1.0pt))
  draw.rect(P(752, 1210), P(790, 1230), fill: none, stroke: (paint: LINE, thickness: 1.0pt))
  draw.rect(P(752, 1247), P(790, 1267), fill: none, stroke: (paint: LINE, thickness: 1.0pt))
  draw.circle(P(772, 1311), radius: 9 * u, fill: none, stroke: (paint: LINE, thickness: 1.1pt))
  // 显示器外框与内屏
  draw.rect(P(810, 1202), P(930, 1297), fill: white, stroke: (paint: LINE, thickness: 1.15pt))
  draw.rect(P(816, 1209), P(924, 1291), fill: none, stroke: (paint: LINE, thickness: 1.0pt))
  // 屏幕中的软件窗口：青色标题栏 + 两个白点 + 序列文本
  draw.rect(P(841, 1222), P(901, 1269), fill: white, stroke: (paint: LINE, thickness: 1.0pt))
  draw.rect(P(841, 1222), P(901, 1232), fill: TEAL, stroke: (paint: LINE, thickness: 1.0pt))
  draw.circle(P(846, 1227), radius: 2 * u, fill: white, stroke: none)
  draw.circle(P(853, 1227), radius: 2 * u, fill: white, stroke: none)
  draw.content(P(846, 1241), text(font: "DejaVu Sans Mono", size: 1.35pt, fill: LINE)[ATGAGGGCATGCC])
  // 支架与底座
  draw.rect(P(854, 1292), P(868, 1320), fill: white, stroke: (paint: LINE, thickness: 1.1pt))
  draw.rect(P(826, 1320), P(878, 1329), fill: white, stroke: (paint: LINE, thickness: 1.1pt))
})
