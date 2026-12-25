// ============================================================
// 图 8.4 CIAM 暑期学校学生设计（1956，Casabella 页面拼版，第 73 页）
// 原图：postwararchitecture/figures/fig_8.4.png（821×889）
// 说明：重绘杂志页面：组员名单、上下两段意/法/英三语图注、
//       六个分析图版（城市演化、Marghera 发展、教育、力场、Mestre 扩张、完全整合）。
//       各图版内的地图/散点/照片为示意近似。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16.0
#let H = W * 889 / 821
#let u = W / 821
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), lang: "en")

#let P(x, y) = (x * u, -y * u)

#context canvas({
  import draw: *
  // 满幅白纸底板
  draw.rect(P(0, 0), P(821, 889), fill: rgb("#f6f5f2"), stroke: none)
  let ink = luma(24)
  let panel-bg = rgb("#e4e2dc")

  // ---------- 页眉：组员名单 ----------
  draw.content(P(22, 10), anchor: "north-west", text(size: 5.0pt, weight: "bold", fill: ink, font: ("Arial", "Noto Sans SC"))[小组：])
  draw.content(P(22, 24), anchor: "north-west", text(size: 5.2pt, weight: "bold", fill: ink, font: ("Arial", "Noto Sans SC"))[Crumlish, Dewhirst, Gottwalles, Richards, Sauer, Saulnier, Stuart, Virdis, Virta])

  // ---------- 顶部三语图注（9. 10. 11.） ----------
  let cap1 = "9. Funzioni, interrelazioni, sviluppo della struttura sociale sono efficacemente visualizzati e messi a fuoco, in una fase preliminare di ricerca. 10. 11. L'atteggiamento del gruppo si ferma sul processo di evoluzione della città, della sua espansione, dei suoi “symboli”, soffermandosi sugli aspetti propri dell'Italia e di Mestre in particolare. * 9. Les fonctions, les corrélations, le développement de la structure sociale sont présentés clairement et mis au point dans une phase de recherches préliminaire. 10. 11. L'attitude du groupe se base sur le processus d'évolution de la ville, de son expansion, de ses “symboles”, en soulignant les aspects propres à l'Italie et à Mestre en particulier. * 9. 前期研究工作旨在聚焦社会结构的功能、相互关联与发展。10. 11. 本组的视角立足于城市的演化、扩张及其“象征体系”，并强调某些意大利特征，尤其是梅斯特雷（Mestre）自身的特征。"
  draw.content(P(22, 55), anchor: "north-west", block(width: 690 * u * 1cm, {
    set par(justify: true, leading: 0.42em, first-line-indent: 0pt)
    text(size: 3.9pt, style: "italic", fill: ink)[#cap1]
  }))

  // ---------- 六个图版 ----------
  let panel(x, y, w, h) = {
    draw.rect(P(x, y), P(x + w, y + h), fill: panel-bg, stroke: 0.5pt + luma(160))
  }

  // ===== 图版 9/10 左上：城市演化 / 扩张——城市 =====
  panel(18, 128, 272, 338)
  draw.content(P(96, 140), anchor: "center", text(size: 6.8pt, weight: "bold", fill: ink, font: ("Arial", "Noto Sans SC"))[城市演化])
  draw.content(P(210, 140), anchor: "center", text(size: 6.6pt, weight: "bold", fill: ink, font: ("Arial", "Noto Sans SC"))[扩张——城市])
  // 城市演化小图 1-4
  draw.circle(P(48, 192), radius: 14 * u, stroke: 0.6pt + ink, fill: rgb("#f0eee8"))
  draw.content(P(48, 212), anchor: "center", text(size: 5.4pt, weight: "bold")[1])
  draw.rect(P(68, 206), P(112, 228), fill: rgb("#f2f0ea"), stroke: 0.6pt + ink, transform: (stroke: 0.5pt + ink))
  draw.line(P(70, 210), P(100, 200), P(112, 218), stroke: 0.6pt + ink)
  draw.content(P(90, 238), anchor: "center", text(size: 5.4pt, weight: "bold")[2])
  // 小型聚落方块
  for k in range(4) {
    draw.rect(P(44 + calc.rem(k, 2) * 12, 246 + (k / 2) * 10), P(52 + calc.rem(k, 2) * 12, 253 + (k / 2) * 10), fill: rgb("#5a5852"), stroke: none)
  }
  draw.content(P(48, 276), anchor: "center", text(size: 5.4pt, weight: "bold")[3])
  // 星形网络图 4
  for k in range(6) {
    let a = k * 60deg
    let x = 108 + 24 * calc.cos(a)
    let y = 268 + 22 * calc.sin(a)
    draw.circle(P(x, y), radius: 7 * u, fill: luma(55), stroke: none)
    draw.line(P(108, 268), P(x, y), stroke: 1.2pt + ink)
  }
  draw.circle(P(108, 268), radius: 6 * u, fill: luma(35), stroke: none)
  draw.content(P(108, 300), anchor: "center", text(size: 5.4pt, weight: "bold")[4])
  // 右侧扩展模式 A-D
  let circle-pat(x, y, r, fillc) = {
    draw.circle(P(x, y), radius: r * u, fill: fillc, stroke: 0.5pt + ink)
    draw.circle(P(x, y), radius: r * 0.4 * u, stroke: 0.4pt + ink, fill: none)
  }
  circle-pat(166, 188, 18, rgb("#8a8880"))
  circle-pat(222, 190, 22, rgb("#9a9890"))
  circle-pat(170, 232, 15, rgb("#b8b6ae"))
  circle-pat(226, 234, 14, rgb("#c8c6be"))
  draw.line(P(186, 232), P(212, 232), stroke: 2.0pt + ink)
  draw.content(P(160, 164), anchor: "west", text(size: 5.0pt, weight: "bold")[A])
  draw.content(P(250, 168), anchor: "west", text(size: 5.0pt, weight: "bold")[B])
  draw.content(P(152, 252), anchor: "west", text(size: 5.0pt, weight: "bold")[C])
  draw.content(P(248, 192), anchor: "west", text(size: 5.0pt, weight: "bold")[D])
  // 网格状小图案（D）
  for j in range(3) {
    for k in range(4) {
      draw.rect(P(160 + j * 22 + k * 4, 268 + k * 6), P(164 + j * 22 + k * 4, 272 + k * 6), fill: luma(60), stroke: none)
    }
  }
  // 下半：手写小注与箭头
  draw.line(P(30, 292), P(88, 292), stroke: 0.4pt + luma(80))
  draw.content(P(30, 310), anchor: "north-west", text(size: 3.2pt, fill: luma(50))[城市结构的运作])
  draw.line(P(40, 330), P(96, 346), P(140, 330), stroke: 0.6pt + ink)
  draw.line(P(140, 330), P(168, 352), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.5, fill: ink))
  draw.rect(P(150, 358), P(260, 370), fill: rgb("#f0eee8"), stroke: 0.5pt + ink)
  draw.content(P(205, 364), anchor: "center", text(size: 3.2pt, fill: luma(50))[城市中的人与功能])
  // 建筑速写（巴黎/塔楼）
  draw.line(P(60, 420), P(70, 380), P(78, 420), stroke: 0.5pt + ink)
  draw.line(P(84, 420), P(84, 372), P(94, 372), P(94, 420), stroke: 0.5pt + ink)
  draw.line(P(84, 384), P(94, 384), stroke: 0.4pt + ink)
  draw.line(P(100, 420), P(108, 372), P(116, 420), stroke: 0.5pt + ink)
  draw.line(P(108, 372), P(108, 360), stroke: 0.5pt + ink)
  draw.line(P(122, 420), P(130, 386), P(138, 420), stroke: 0.5pt + ink)
  draw.line(P(30, 438), P(270, 438), stroke: 0.5pt + ink)
  draw.content(P(250, 448), anchor: "east", text(size: 4.0pt, weight: "bold")[9])
  draw.content(P(266, 448), anchor: "east", text(size: 4.0pt, weight: "bold")[10])

  // ===== 图版 10/11 中上：马尔盖拉的发展 =====
  panel(298, 128, 272, 338)
  draw.content(P(322, 140), anchor: "west", text(size: 6.6pt, weight: "bold", fill: ink)[马尔盖拉的发展])
  // 左上照片：人物剪影与工厂
  draw.rect(P(304, 156), P(362, 236), fill: rgb("#3a3936"), stroke: none)
  draw.circle(P(326, 186), radius: 10 * u, fill: rgb("#c8c4b8"), stroke: none)
  draw.rect(P(314, 200), P(338, 234), fill: rgb("#8a867c"), stroke: none)
  // 中上工厂天际线小图
  draw.rect(P(366, 156), P(478, 206), fill: rgb("#6a6862"), stroke: none)
  draw.rect(P(366, 198), P(478, 206), fill: rgb("#d8d5cc"), stroke: none)
  for k in range(6) {
    draw.rect(P(374 + k * 16, 184 - calc.rem(k, 3) * 6), P(388 + k * 16, 198), fill: rgb("#3a3936"), stroke: none)
    draw.line(P(378 + k * 16, 184), P(378 + k * 16, 160), stroke: 1.6pt + rgb("#4a4844"))
  }
  // 右上：Marghera 地图线稿
  draw.line(P(490, 160), P(520, 172), P(548, 166), P(560, 196), P(540, 224), P(556, 250), P(520, 258), P(492, 238), P(484, 206), close: true, fill: rgb("#f0eee8"), stroke: 0.6pt + ink)
  for k in range(12) {
    let x = 494 + k * 5.4
    draw.line(P(x, 172 + calc.rem(k, 3) * 4), P(x + 8, 250 - calc.rem(k, 2) * 6), stroke: 0.35pt + ink)
  }
  for k in range(8) {
    draw.line(P(492, 180 + k * 10), P(556, 190 + k * 8), stroke: 0.35pt + ink)
  }
  draw.content(P(522, 270), anchor: "center", text(size: 3.4pt, fill: luma(40))[马尔盖拉的发展])
  // 左下：两位参观者剪影 + 厂房剖面
  draw.line(P(300, 246), P(336, 244), P(380, 246), stroke: 0.6pt + ink)
  draw.circle(P(318, 264), radius: 7 * u, fill: luma(50), stroke: none)
  draw.rect(P(310, 272), P(328, 300), fill: luma(60), stroke: none)
  draw.circle(P(340, 262), radius: 7 * u, fill: luma(50), stroke: none)
  draw.rect(P(332, 270), P(350, 298), fill: luma(70), stroke: none)
  // 剖面台阶与竖线
  draw.line(P(300, 314), P(380, 314), stroke: 0.8pt + ink)
  for k in range(7) {
    draw.line(P(366 + k * 4, 314), P(366 + k * 4, 280 - k * 3), stroke: 1.2pt + ink)
  }
  // 中下：绘图桌/建筑速写
  draw.rect(P(386, 260), P(456, 330), fill: rgb("#f0eee8"), stroke: 0.6pt + ink)
  draw.line(P(390, 300), P(410, 274), P(430, 296), P(450, 270), stroke: 0.8pt + ink)
  draw.circle(P(414, 318), radius: 8 * u, stroke: 0.6pt + ink, fill: none)
  draw.content(P(420, 344), anchor: "center", text(size: 3.4pt, fill: luma(40))[新城市中心])
  // 右下：港口/工业区透视线稿
  draw.line(P(460, 350), P(486, 300), P(506, 330), P(540, 286), P(562, 340), stroke: 0.7pt + ink)
  for k in range(6) {
    draw.line(P(470 + k * 16, 352), P(474 + k * 16, 320 + calc.rem(k, 2) * 8), stroke: 1.0pt + ink)
  }
  draw.line(P(458, 352), P(566, 352), stroke: 0.8pt + ink)
  draw.content(P(510, 366), anchor: "center", text(size: 3.4pt, fill: luma(40))[工业 + 港口])
  // 右下角标记 6
  draw.content(P(562, 448), anchor: "east", text(size: 4.0pt, weight: "bold")[11])

  // ===== 图版 11 右上：教育 =====
  panel(578, 128, 238, 338)
  draw.content(P(592, 140), anchor: "west", text(size: 7.0pt, weight: "bold", fill: ink)[教育])
  // 高塔立面/剖面（细线网格）
  draw.rect(P(586, 150), P(660, 330), fill: rgb("#efede7"), stroke: 0.4pt + luma(140))
  for k in range(9) {
    draw.line(P(600, 150 + k * 20), P(600, 166 + k * 20), stroke: 1.4pt + ink)
    draw.line(P(606, 150 + k * 20), P(606, 166 + k * 20), stroke: 1.0pt + ink)
    draw.line(P(612, 150 + k * 20), P(612, 166 + k * 20), stroke: 1.0pt + ink)
  }
  draw.line(P(596, 158), P(596, 330), stroke: 0.6pt + ink)
  draw.line(P(622, 158), P(622, 330), stroke: 0.6pt + ink)
  draw.content(P(606, 340), anchor: "center", text(size: 3.0pt, fill: luma(50))[塔楼 + 学校])
  // 右侧两张照片
  draw.rect(P(668, 150), P(808, 232), fill: rgb("#4a4844"), stroke: none)
  draw.rect(P(676, 158), P(796, 224), fill: rgb("#6a6862"), stroke: none)
  draw.line(P(676, 200), P(796, 190), stroke: 1.4pt + rgb("#c8c4b8"))
  // 照片下地图与注记
  draw.line(P(668, 246), P(790, 240), P(800, 262), P(700, 276), stroke: 0.5pt + ink)
  for k in range(5) {
    draw.circle(P(700 + k * 18, 252 + calc.rem(k, 2) * 8), radius: 3 * u, fill: luma(50), stroke: none)
  }
  draw.content(P(734, 286), anchor: "center", text(size: 3.2pt, fill: luma(50))[学校分布])
  // 下部 A/B 小图
  draw.line(P(586, 380), P(640, 372), P(680, 386), stroke: 0.7pt + ink)
  draw.line(P(590, 404), P(636, 396), P(678, 410), stroke: 0.7pt + ink)
  draw.content(P(584, 372), anchor: "west", text(size: 4.0pt, weight: "bold")[A])
  draw.content(P(584, 396), anchor: "west", text(size: 4.0pt, weight: "bold")[B])
  draw.content(P(584, 420), anchor: "west", text(size: 4.0pt, weight: "bold")[C])
  draw.line(P(588, 430), P(640, 426), P(680, 438), stroke: 0.7pt + ink)
  // 右侧小教堂/城镇速写
  draw.rect(P(704, 380), P(792, 452), fill: rgb("#3a3936"), stroke: none)
  draw.rect(P(724, 400), P(744, 452), fill: rgb("#c8c4b8"), stroke: none)
  draw.rect(P(752, 406), P(772, 452), fill: rgb("#c8c4b8"), stroke: none)
  draw.line(P(724, 400), P(734, 388), P(744, 400), stroke: 0.8pt + rgb("#e0dcd2"))
  draw.line(P(752, 406), P(762, 394), P(772, 406), stroke: 0.8pt + rgb("#e0dcd2"))
  draw.content(P(748, 462), anchor: "center", text(size: 3.2pt, fill: luma(50))[社区中心/教堂])
  draw.content(P(806, 448), anchor: "east", text(size: 4.0pt, weight: "bold")[11])

  // ===== 图版 12/13 左下：力场与整合示意 =====
  panel(18, 474, 272, 342)
  draw.content(P(28, 484), anchor: "west", text(size: 4.0pt, weight: "bold")[12])
  draw.content(P(48, 484), anchor: "west", text(size: 4.0pt, weight: "bold")[13])
  // A/B/C 文字段
  draw.content(P(30, 498), anchor: "north-west", text(size: 3.2pt, fill: luma(40))[A　在人口密度场中，城市核心往往向中心形成])
  draw.content(P(30, 520), anchor: "north-west", text(size: 3.2pt, fill: luma(40))[B　在现有场中引入较小密度核心会形成新场，新核心趋于形成新中心])
  draw.content(P(30, 548), anchor: "north-west", text(size: 3.2pt, fill: luma(40))[C　小而高度活跃的高密度核心会形成大规模扩展……])
  // 右上 A/B/C 放射网络
  let net(cx, cy, n, r) = {
    for k in range(n) {
      let a = k * 360deg / n
      let x = cx + r * calc.cos(a)
      let y = cy + r * calc.sin(a)
      draw.line(P(cx, cy), P(x, y), stroke: 1.0pt + ink)
      draw.circle(P(x, y), radius: 5.0 * u, fill: luma(55), stroke: none)
    }
    draw.circle(P(cx, cy), radius: 4.5 * u, fill: luma(30), stroke: none)
    draw.content(P(cx, cy + 16), anchor: "center", text(size: 4.0pt, weight: "bold")[#n])
  }
  net(160, 512, 6, 22)
  net(160, 556, 7, 24)
  net(160, 600, 5, 20)
  draw.line(P(215, 510), P(248, 510), stroke: 0.6pt + ink, mark: (end: "stealth", scale: 0.5, fill: ink))
  draw.content(P(252, 592), anchor: "west", text(size: 4.0pt, weight: "bold")[C])
  // 下部：大 X 与两个“力场”方块
  draw.line(P(60, 660), P(120, 636), P(150, 660), P(150, 740), P(120, 716), P(60, 760), stroke: 1.6pt + ink, fill: none)
  draw.line(P(60, 760), P(120, 716), P(150, 740), stroke: 1.6pt + ink)
  draw.line(P(150, 660), P(200, 700), P(260, 716), stroke: 1.6pt + ink)
  draw.line(P(150, 740), P(210, 716), P(260, 640), stroke: 1.6pt + ink)
  // 左方块（向心箭头）
  draw.rect(P(64, 690), P(144, 756), fill: rgb("#f0eee8"), stroke: 0.7pt + ink)
  for k in range(8) {
    let a = k * 45deg
    draw.line(P(104 + 10 * calc.cos(a), 723 + 10 * calc.sin(a)), P(104 + 30 * calc.cos(a), 723 + 30 * calc.sin(a)), stroke: 1.2pt + ink, mark: (end: "stealth", scale: 0.45, fill: ink))
  }
  // 右圆（离心箭头）
  draw.circle(P(220, 692), radius: 38 * u, fill: rgb("#d0cec6"), stroke: 0.7pt + ink)
  for k in range(8) {
    let a = k * 45deg + 22.5deg
    draw.line(P(220 + 10 * calc.cos(a), 692 + 10 * calc.sin(a)), P(220 + 32 * calc.cos(a), 692 + 32 * calc.sin(a)), stroke: 1.1pt + ink, mark: (end: "stealth", scale: 0.45, fill: ink))
  }
  draw.content(P(104, 768), anchor: "center", text(size: 3.4pt, fill: luma(40))[吸引场])
  draw.content(P(230, 742), anchor: "center", text(size: 3.4pt, fill: luma(40))[扩张场])
  draw.line(P(150, 740), P(180, 790), stroke: 0.6pt + ink)

  // ===== 图版 13 中下：扩张——梅斯特雷 与 北 =====
  panel(298, 474, 272, 342)
  // 地图细线
  for k in range(10) {
    draw.line(P(304 + k * 10, 482), P(360 + k * 18, 560), stroke: 0.35pt + luma(110))
    draw.line(P(304, 500 + k * 12), P(566, 520 + k * 8), stroke: 0.35pt + luma(130))
  }
  draw.line(P(304, 600), P(420, 560), P(520, 580), P(566, 540), stroke: 0.6pt + ink)
  // 北 指北针
  draw.line(P(520, 494), P(520, 554), stroke: 1.2pt + ink)
  draw.line(P(520, 530), P(500, 514), stroke: 1.6pt + ink)
  draw.line(P(520, 530), P(540, 514), stroke: 1.4pt + ink)
  draw.line(P(520, 550), P(500, 566), stroke: 1.0pt + ink)
  draw.line(P(520, 550), P(540, 566), stroke: 1.0pt + ink)
  draw.content(P(520, 480), anchor: "center", text(size: 7.4pt, weight: "bold", fill: ink)[北])
  // 标题与比例尺
  draw.content(P(440, 674), anchor: "center", text(size: 7.2pt, weight: "bold", fill: ink)[扩张——梅斯特雷])
  draw.content(P(440, 688), anchor: "center", text(size: 3.4pt, fill: luma(40))[第一年计划])
  draw.content(P(440, 698), anchor: "center", text(size: 3.4pt, fill: luma(40))[比例 1:10 000])
  // 底部数据表
  draw.content(P(310, 720), anchor: "west", text(size: 4.0pt, weight: "bold")[独立住宅 + 交通系统])
  let rows = (("公共空间", "56.500"), ("私密空间", "50.000"), ("总用地面积", "66.500"))
  for (i, r) in rows.enumerate() {
    draw.content(P(320, 738 + i * 12), anchor: "west", text(size: 3.4pt)[#r.at(0)])
    draw.content(P(430, 738 + i * 12), anchor: "east", text(size: 3.4pt)[#r.at(1)])
  }
  draw.line(P(314, 764), P(448, 764), stroke: 0.5pt + ink)
  draw.content(P(430, 778), anchor: "east", text(size: 4.0pt, weight: "bold")[132.000])
  draw.content(P(562, 748), anchor: "east", text(size: 4.0pt, weight: "bold")[13])

  // ===== 图版 14 右下：完全整合 =====
  panel(578, 474, 238, 342)
  // 散点场（大小圆点，表示密度）
  for i in range(16) {
    for j in range(16) {
      let x = 590 + i * 14 + calc.rem(j, 3) * 2
      let y = 486 + j * 14 + calc.rem(i, 2) * 2
      let r = 1.4 + calc.rem(i * 3 + j * 5, 4)
      draw.circle(P(x, y), radius: r * u, fill: if calc.rem(i + j, 3) == 0 { luma(40) } else { luma(120) }, stroke: none)
    }
  }
  // 右侧地界线与路网
  draw.line(P(690, 486), P(708, 560), P(740, 620), P(790, 700), P(790, 800), P(720, 800), P(690, 720), P(650, 680), stroke: 0.8pt + ink)
  draw.line(P(660, 500), P(720, 540), P(760, 610), stroke: 0.7pt + ink)
  draw.line(P(700, 600), P(660, 650), P(640, 720), stroke: 0.6pt + ink)
  // 右下深色密集点区
  for i in range(8) {
    for j in range(6) {
      let x = 680 + i * 11
      let y = 700 + j * 12 + calc.rem(i, 2) * 5
      if (x - 700) * (x - 700) / 3000 + (y - 735) * (y - 735) / 2600 < 1.3 {
        draw.circle(P(x, y), radius: 3.4 * u, fill: luma(25), stroke: none)
      }
    }
  }
  draw.content(P(696, 782), anchor: "center", text(size: 8.2pt, weight: "bold", fill: ink)[完全整合])
  draw.content(P(696, 798), anchor: "center", text(size: 3.6pt, fill: luma(40))[审视马尔盖拉工业园 · 商贸/居住 · 私密 · 交通 · 游憩])
  draw.content(P(696, 810), anchor: "center", text(size: 4.0pt, weight: "bold")[比例 1:10 000])

  // ---------- 底部三语图注（12. 13. 14.） ----------
  let cap2 = "12. Lo studio dei “campi di forza” che agiscono entro la struttura sociale permette di individuare alcuni aspetti essenziali, e di concepire una morfologia urbanistica complessa, dotata di una trama nella quale iniziative pubbliche e private si intessono organicamente con le costruzioni esistenti. 13. 14. Il gruppo conclude che il lavoro può dirsi a questo punto impostato e sottopone una serie di proposte programmatiche per attuare la pianificazione. * 12. L'étude des “champs de force” qui agissent à l'intérieur de la structure sociale permet d'individualiser quelques aspects essentiels, et de concevoir une morphologie urbaine complexe, donnée d'une trame dans laquelle les initiatives publiques et privées se mêlent de façon organique avec les constructions existantes. 13. 14. Le groupe conclut que le travail à ce stade peut être considéré comme ayant démarré et donc il soumet une série de suggestions pour réaliser la programme de Town-planning. * 12. 研究社会结构内部起作用的“力场”，可以辨明若干本质方面，并构想一种复杂的城市形态学，其肌理使公共与私人创举同既有结构有机结合。13. 14. 本组认为，工作到此阶段可算已经开局，因此提交一系列建议，以落实一项城市规划方案。"
  draw.content(P(18, 822), anchor: "north-west", block(width: 780 * u * 1cm, {
    set par(justify: true, leading: 0.42em, first-line-indent: 0pt)
    text(size: 3.45pt, style: "italic", fill: ink)[#cap2]
  }))
  // 页码
  draw.content(P(808, 878), anchor: "east", text(size: 7.0pt, fill: ink)[73])
})
