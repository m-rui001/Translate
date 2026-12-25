// =====================================================================
// 图 3.14 —— NCBI Structure 数据库首页截图（检索 “normal human insulin”）
// 原图：figures/fig_3.14.jpeg（1241×871）
// 纯矢量重绘网页界面：顶部导航栏、检索框（红框高亮）、深色横幅、
// 三栏链接与页脚链接列表，全部文字与原图逐一对应。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1241
#let H = 871
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, poly, txt, u) = (k.P, k.rect, k.circle, k.ln, k.poly, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let linkc = rgb("#1a3a9a")
#let barblue = rgb("#2f5597")
#let brown = rgb("#704a2a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 顶部蓝色导航条 ----------------
  rect(0, 0, W, 34, fill: barblue, stroke: none)
  txt(20, 17, [NCBI], size: 9pt, fill: white, weight: "bold", anchor: "west")
  txt(105, 17, [资源], size: 7.5pt, fill: white, anchor: "west")
  txt(178, 17, [▾], size: 6pt, fill: white, anchor: "west")
  txt(230, 17, [操作指南], size: 7.5pt, fill: white, anchor: "west")
  txt(282, 17, [▾], size: 6pt, fill: white, anchor: "west")
  txt(1222, 17, [登录NCBI], size: 7.5pt, fill: white, anchor: "east")

  // ---------------- 浅灰检索区 ----------------
  rect(0, 34, W, 105, fill: rgb("#e9e9e9"), stroke: none)
  ln((0, 105), (W, 105), stroke: st(rgb("#c8c8c8"), 0.6pt))
  txt(38, 54, [结构], size: 11pt, fill: rgb("#333333"), anchor: "west")
  // 下拉框
  rect(185, 40, 300, 63, fill: rgb("#f4f4f4"), stroke: st(rgb("#b0b0b0"), 0.8pt))
  txt(192, 52, [结构], size: 8pt, anchor: "west")
  txt(288, 52, [▾], size: 7pt)
  // 搜索输入框
  rect(305, 38, 1000, 66, fill: white, stroke: st(rgb("#b0b0b0"), 0.8pt))
  txt(318, 52, [人胰岛素], size: 8pt, anchor: "west")
  // 红框高亮
  rect(308, 33, 474, 69, fill: none, stroke: st(rgb("#e01010"), 2.2pt), radius: 8pt)
  // Search 按钮
  rect(1016, 38, 1073, 63, fill: barblue, stroke: st(rgb("#1f3f7a"), 0.8pt), radius: 3pt)
  txt(1044, 50, [搜索], size: 7.5pt, fill: white, weight: "bold")
  txt(320, 76, [高级], size: 6.8pt, fill: linkc, anchor: "west")
  txt(1222, 78, [帮助], size: 7.5pt, fill: linkc, anchor: "east")

  // ---------------- 深色横幅 ----------------
  rect(15, 108, 1230, 246, fill: rgb("#1c1c2e"), stroke: none)
  // 左侧蛋白结构（彩色点簇）
  rect(15, 108, 388, 246, fill: rgb("#0a0a0a"), stroke: none)
  let clusters = (
    (rgb("#8a5a3a"), 195, 140, 34, 28),
    (rgb("#2a2ad0"), 180, 175, 42, 26),
    (rgb("#c8c81a"), 245, 160, 26, 28),
    (rgb("#b02ab0"), 218, 205, 30, 22),
  )
  for (col, cx, cy, rx, ry) in clusters {
    for i in range(36) {
      let ang = i * 2.39996
      let rr = calc.sqrt(i / 36.0)
      let px = cx + rx * rr * calc.cos(ang)
      let py = cy + ry * rr * calc.sin(ang)
      circle(px, py, 4.2, fill: col, stroke: st(rgb("#202020"), 0.3pt))
    }
  }
  // 右侧标题与说明
  rect(388, 108, 1230, 148, fill: rgb("#2a2a44"), stroke: none)
  txt(410, 126, [结构], size: 17pt, fill: white, weight: "bold", anchor: "west")
  txt(418, 172, [三维结构提供了有关生物学功能和进化史的丰富信息], size: 7.4pt, fill: white, anchor: "west")
  txt(418, 190, [大分子。它们可用于研究序列-结构-功能关系、相互作用、活性位点、], size: 7.4pt, fill: white, anchor: "west")
  txt(418, 208, [等等。], size: 7.4pt, fill: white, anchor: "west")

  // ---------------- 三栏链接 ----------------
  let L(x, y, s, size: 6.4pt) = {
    draw.content(P(x, y), anchor: "west", text(size: size, fill: linkc, underline(text(size: size, s))))
  }
  let dotted(x0, x1, y) = ln((x0, y), (x1, y), stroke: st(rgb("#d0d0d0"), 0.5pt, dash: (1pt, 1.5pt)))
  let H3(x, y, s) = txt(x, y, s, size: 8.4pt, fill: brown, weight: "bold", anchor: "west")

  H3(20, 284, [使用结构])
  let l1 = ([搜索], [操作指南（快速入门）], [帮助], [新闻], [FTP], [出版物], [发现])
  for (i, s) in l1.enumerate() {
    L(20, 312 + i * 27.5, s)
    dotted(20, 380, 322 + i * 27.5)
  }

  H3(420, 284, [结构工具])
  let l2 = ([大分子资源概述], [iCn3D（基于网页的3D查看器）], [Cn3D（3D 查看器应用程序）],
            [IBIS], [VAST], [VAST+])
  for (i, s) in l2.enumerate() {
    L(420, 312 + i * 27.5, s)
    dotted(420, 770, 322 + i * 27.5)
  }

  H3(820, 284, [更多资源])
  let l3 = ([PDB], [蛋白质], [CDD], [PubChem], [NCBI结构组资源与研究])
  for (i, s) in l3.enumerate() {
    L(820, 312 + i * 27.5, s)
    dotted(820, 1150, 322 + i * 27.5)
  }

  // ---------------- 页脚 ----------------
  rect(0, 598, W, 606, fill: barblue, stroke: none)
  txt(20, 622, [您当前的位置： NCBI  >  结构域和结构  >  结构（分子建模数据库）],
      size: 6.6pt, fill: linkc, anchor: "west")
  txt(1222, 622, [支持中心], size: 6.6pt, fill: linkc, anchor: "east")

  let F(x, y, s) = draw.content(P(x, y), anchor: "west", text(size: 5.6pt, fill: linkc, s))
  let FH(x, y, s) = txt(x, y, s, size: 6.4pt, fill: ink, weight: "bold", anchor: "west")

  FH(20, 655, [GETTING STARTED])
  let f1 = ([NCBI 教育], [NCBI 帮助手册], [NCBI 手册], [培训和教程], [提交数据])
  for (i, s) in f1.enumerate() { F(20, 682 + i * 18, s) }

  FH(260, 655, [RESOURCES])
  let f2 = ([化学品和生物测定], [数据和软件], [DNA & RNA], [结构域和结构], [基因与表达],
            [遗传学与医学], [基因组与图谱], [同源性], [文献], [蛋白质], [序列分析])
  for (i, s) in f2.enumerate() { F(260, 682 + i * 18, s) }

  FH(498, 655, [POPULAR])
  let f3 = ([PubMed], [书架], [PubMed Central], [BLAST], [核苷酸], [基因组], [SNP], [基因], [蛋白质], [PubChem])
  for (i, s) in f3.enumerate() { F(498, 682 + i * 18, s) }

  FH(748, 655, [FEATURED])
  let f4 = ([基因检测登记册], [GenBank], [参考序列], [基因表达综合数据库], [基因组数据查看器],
            [人类基因组], [小鼠基因组], [流感病毒], [Primer-BLAST], [序列读取档案])
  for (i, s) in f4.enumerate() { F(748, 682 + i * 18, s) }

  FH(995, 655, [NCBI INFORMATION])
  let f5 = ([关于NCBI], [NCBI的研究], [NCBI新闻和博客], [NCBI FTP 站点], [NCBI Facebook 页面],
            [NCBI的Twitter], [NCBI YouTube频道], [隐私政策])
  for (i, s) in f5.enumerate() { F(995, 682 + i * 18, s) }
})
