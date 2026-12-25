// 图 6.8：b1 位点副突变所需顺式元件及反式作用因子的遗传筛选
// 混合图：a b1 等位基因重复区结构（CeTZ）；b 染色质表观遗传特征（CeTZ）；
// c EMS 花粉诱变筛选流程（CeTZ 流程框/文字 + 三张玉米照片保留栅格）。
#set page(width: 13cm, height: (13 * 1053 / 1510) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1510
#let H = 1053
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let serif = ("Times New Roman", "Noto Serif SC")

// ===== 配色 =====
#let bar-grey = rgb("#c9c9c9")
#let exon-purp = rgb("#7a2e72")
#let exon-edge = rgb("#4c1746")
#let rep-yel = rgb("#ecc920")
#let rep-blu = rgb("#366d98")
#let cyan = rgb("#4fd0c8")
#let red-nuc = rgb("#a3241c")
#let grey-nuc = rgb("#747474")
#let orange-nuc = rgb("#e59d0c")
#let yellow-nuc = rgb("#f2e41c")

// ===== 通用图元 =====
// 一个串联重复（黄色小圆 + 蓝色箭头尖）
#let rep(cx, cy) = {
  draw.circle(P(cx, cy), radius: 6.2 * u, fill: rep-yel, stroke: none)
  draw.line(P(cx + 2, cy - 6), P(cx + 11, cy), P(cx + 2, cy + 6), close: true, fill: rep-blu, stroke: none)
}

// 核小体（半径为 23 像素的圆 + 双斜线）
#let nuc(cx, cy, fill, r: 23) = {
  draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: none)
  // 高光与双斜线
  draw.line(P(cx - r * 0.55, cy + r * 0.5), P(cx + r * 0.25, cy - r * 0.72), stroke: 2.2pt + rgb("#111111"))
  draw.line(P(cx - r * 0.15, cy + r * 0.66), P(cx + r * 0.62, cy - r * 0.5), stroke: 2.2pt + rgb("#111111"))
}

// 5-甲基胞嘧啶小菱形
#let diamond(cx, cy, s: 6) = {
  draw.line(P(cx, cy - s), P(cx + s, cy), P(cx, cy + s), P(cx - s, cy), close: true, fill: cyan, stroke: none)
}

// 块状箭头（白色填充、深灰轮廓）
#let blockarrow(x0, x1, ytop, ybot, tip, stroke-col: rgb("#3a3a3a")) = {
  let ym = (ytop + ybot) / 2
  let xh = x1 - 18
  let pts = (
    P(x0, ytop), P(xh, ytop), P(xh, ytop - 11), P(tip, ym),
    P(xh, ybot + 11), P(xh, ybot), P(x0, ybot),
  )
  draw.line(..pts, close: true, fill: white, stroke: 1.5pt + stroke-col)
}

// ===== 面板 a：等位基因结构 =====
// 一行等位基因：名称、灰色骨架、串联重复、// 断裂、紫色编码框、转录箭头、右侧状态圆
#let a-row(yc, name, nrep, rep-start, circ-col, strong: false) = {
  let top = yc - 8
  let bot = yc + 8
  // 灰色骨架（断裂处留白）
  draw.rect(P(245, top), P(589, bot), fill: bar-grey, stroke: none)
  draw.rect(P(426, yc - 14), P(441, yc + 14), fill: white, stroke: none)
  // 断裂符号 //
  draw.line(P(428, yc - 13), P(434, yc + 13), stroke: 2pt + ink)
  draw.line(P(437, yc - 13), P(443, yc + 13), stroke: 2pt + ink)
  // 重复单元
  for i in range(nrep) {
    rep(rep-start + i * 14, yc)
  }
  // 紫色编码框（b1 编码区）
  draw.rect(P(506, yc - 11), P(552, yc + 11), fill: exon-purp, stroke: 1.5pt + exon-edge)
  draw.rect(P(509, yc - 8), P(549, yc - 4), fill: rgb("#9b4d92"), stroke: none)
  // 转录箭头（B-I 为粗箭头，其余为细箭头）
  if strong {
    draw.line(P(516, yc + 12), P(516, yc + 36), stroke: 6pt + ink)
    draw.line(P(516, yc + 36), P(540, yc + 36), stroke: 6pt + ink,
      mark: (end: "stealth", scale: 1.1, fill: ink))
  } else {
    draw.line(P(514, yc + 12), P(514, yc + 28), stroke: 1.8pt + ink)
    draw.line(P(514, yc + 28), P(548, yc + 28), stroke: 1.8pt + ink,
      mark: (end: "stealth", scale: 0.6, fill: ink))
  }
  // 名称（斜体衬线）
  draw.content(P(132, yc), text(font: serif, style: "italic", size: 10.5pt, fill: ink, name), anchor: "west")
  // 状态圆
  draw.circle(P(634, yc), radius: 14 * u, fill: circ-col, stroke: 1.2pt + rgb("#777777"))
}

// ===== 面板 b：染色质纤维 =====
// 一段染色质行：factor = 0 无 5mC；flag 显示 5mC 菱形
#let chrom-row(yc, nuc-col, m5: (), show-m5: true) = {
  // 灰色纤维（长线）
  draw.line(P(105, yc), P(1200, yc), stroke: 8pt + rgb("#d2d2d2"))
  // 断裂
  draw.rect(P(1072, yc - 22), P(1102, yc + 22), fill: white, stroke: none)
  draw.line(P(1078, yc - 22), P(1090, yc + 22), stroke: 2.4pt + rgb("#222222"))
  draw.line(P(1092, yc - 22), P(1104, yc + 22), stroke: 2.4pt + rgb("#222222"))
  // 轮廓组
  let yt = yc - 34
  let yb = yc + 34
  draw.rect(P(225, yt), P(330, yb), fill: none, stroke: 1.5pt + rgb("#3a3a3a"))
  blockarrow(338, 500, yt, yb, 520)
  blockarrow(700, 955, yt, yb, 978)
  draw.rect(P(1225, yt), P(1338, yb), fill: none, stroke: 1.5pt + rgb("#3a3a3a"))
  // 左侧 4 个核小体 + 右侧 4 个 + 末端 2 个
  let xs1 = (260, 319, 375, 445, 745, 815, 873, 928)
  for x in xs1 {
    nuc(x, yc, nuc-col, r: 24)
  }
  let xs2 = (1253, 1312)
  for x in xs2 {
    nuc(x, yc, if nuc-col == red-nuc { orange-nuc } else { yellow-nuc }, r: 22)
  }
  // 5mC 菱形（红色纤维上）
  if show-m5 {
    for k in m5 {
      let x = xs1.at(k)
      diamond(x - 14, yc - 16)
      diamond(x - 3, yc - 21)
      diamond(x + 8, yc - 14)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 面板 a =====================
  draw.content(P(32, 42), text(size: 12pt, fill: ink, weight: "bold", "a"), anchor: "center")
  a-row(102, "B-I", 7, 250, rgb("#b3d293"))
  a-row(188, "B′", 7, 250, rgb("#be5629"))
  a-row(273, "b-5R", 5, 272, rgb("#be5629"))
  a-row(360, "b-3R", 3, 280, rgb("#fad0ac"))
  a-row(446, "b-N", 1, 304, rgb("#dcdcdc"))

  // 面板 a 图例（四种状态）
  let leg(x, y, col, lab) = {
    draw.circle(P(x, y), radius: 14 * u, fill: col, stroke: 1.2pt + rgb("#777777"))
    draw.content(P(x + 26, y), text(size: 8.3pt, fill: ink, lab), anchor: "west")
  }
  leg(135, 536, rgb("#b3d293"), "副突变感受性")
  leg(415, 536, rgb("#be5629"), "副突变原性")
  leg(135, 580, rgb("#dcdcdc"), "中性")
  leg(415, 580, rgb("#fad0ac"), "< 副突变原性")

  // ===================== 面板 c（右上，流程与文字） =====================
  draw.content(P(678, 38), text(size: 12pt, fill: ink, weight: "bold", "c"), anchor: "center")

  // 两个亲本基因型框（文字为斜体衬线）
  let gtext(x, y, s, size: 9.5pt) = {
    draw.content(P(x, y), text(font: serif, style: "italic", size: size, fill: ink, s), anchor: "center")
  }
  draw.rect(P(875, 22), P(1065, 92), fill: none, stroke: 1.5pt + ink)
  gtext(970, 47, "gl2  B-I  wt")
  gtext(970, 76, "gl2  B-I  wt")
  draw.rect(P(1158, 22), P(1340, 92), fill: none, stroke: 1.5pt + ink)
  gtext(1249, 47, "Gl2  B′  Wt")
  gtext(1249, 76, "Gl2  B′  Wt")
  draw.content(P(1108, 60), text(size: 12pt, fill: ink, "×"), anchor: "center")

  // 亲本表型说明
  let lines3(x, y0, dy, a, b, c) = {
    draw.content(P(x, y0), text(size: 8pt, fill: ink, a), anchor: "west")
    draw.content(P(x, y0 + dy), text(size: 8pt, fill: ink, b), anchor: "west")
    draw.content(P(x, y0 + dy * 2), text(size: 8pt, fill: ink, c), anchor: "west")
  }
  lines3(878, 128, 30, "有光泽叶片", "深色植株", "白色尖端")
  lines3(1152, 128, 30, "蜡质叶片", "浅色植株", "无白色尖端")

  // EMS 处理箭头与标注（指向父本）
  draw.line(P(1310, 135), P(1258, 94), stroke: 3pt + rgb("#d96a9a"),
    mark: (end: "stealth", scale: 0.8, fill: rgb("#d96a9a")))
  draw.content(P(1332, 158), text(size: 8.6pt, fill: ink, weight: "bold", rotate(-90deg, reflow: true)[EMS]), anchor: "center")

  // M1 分支线
  draw.line(P(1090, 95), P(1090, 258), stroke: 2pt + ink)
  draw.line(P(985, 258), P(1295, 258), stroke: 2pt + ink)
  draw.line(P(985, 258), P(985, 286), stroke: 2pt + ink, mark: (end: "stealth", scale: 0.7, fill: ink))
  draw.line(P(1295, 258), P(1295, 286), stroke: 2pt + ink, mark: (end: "stealth", scale: 0.7, fill: ink))
  draw.content(P(1055, 242), text(font: serif, style: "italic", size: 11pt, fill: ink, "M1"), anchor: "center")

  // F1 基因型框（带分数横线）
  draw.rect(P(875, 330), P(1170, 395), fill: none, stroke: 1.5pt + ink)
  draw.line(P(880, 362), P(1165, 362), stroke: 1.3pt + ink)
  gtext(1022, 346, "+  gl2  B-I*  wt", size: 9.2pt)
  gtext(1022, 380, "Mop2-1  Gl2  B′  Wt", size: 9.2pt)
  draw.rect(P(1210, 330), P(1470, 395), fill: none, stroke: 1.5pt + ink)
  draw.line(P(1215, 362), P(1465, 362), stroke: 1.3pt + ink)
  gtext(1340, 346, "+  gl2  B′*  wt", size: 9.2pt)
  gtext(1340, 380, "+  Gl2  B′  Wt", size: 9.2pt)

  // F1 表型说明
  lines3(920, 425, 30, "蜡质叶片", "深色植株", "无白色尖端")
  lines3(1260, 425, 30, "蜡质叶片", "浅色植株", "无白色尖端")

  // 下箭头与结果统计
  draw.line(P(985, 498), P(985, 530), stroke: 2pt + ink, mark: (end: "stealth", scale: 0.7, fill: ink))
  draw.line(P(1295, 498), P(1295, 530), stroke: 2pt + ink, mark: (end: "stealth", scale: 0.7, fill: ink))
  draw.content(P(1092, 570), text(size: 8.4pt, fill: ink, "特殊深色植株"), anchor: "center")
  draw.content(P(1305, 570), text(size: 8.4pt, fill: ink, "约 7300 株"), anchor: "center")
  // 虚线箭头指向左侧照片
  draw.line(P(1012, 592), P(885, 592), stroke: (paint: ink, thickness: 1.5pt, dash: "dotted"),
    mark: (end: "stealth", scale: 0.65, fill: ink))

  // ===================== 面板 b（下方，染色质纤维） =====================
  draw.content(P(42, 650), text(size: 12pt, fill: ink, weight: "bold", "b"), anchor: "center")

  // 第一行：B′（红色核小体，带 5mC）
  chrom-row(712, red-nuc, m5: (0, 2, 3, 4, 5, 7))
  // 第二行：B-I（灰色未修饰核小体）
  chrom-row(832, grey-nuc, show-m5: false)

  // 启动子转录箭头（B′ 低表达；B-I 高表达）
  // B′：细折线箭头
  draw.line(P(1240, 676), P(1240, 655), stroke: 2pt + ink)
  draw.line(P(1240, 655), P(1345, 655), stroke: 2pt + ink, mark: (end: "stealth", scale: 0.7, fill: ink))
  // B-I：粗折线箭头
  draw.line(P(1240, 806), P(1240, 780), stroke: 5.5pt + ink)
  draw.line(P(1240, 780), P(1320, 780), stroke: 5.5pt + ink, mark: (end: "stealth", scale: 1.1, fill: ink))

  // 右侧等位基因标签
  draw.rect(P(1365, 676), P(1430, 730), fill: none, stroke: 2pt + rgb("#6a9a2a"))
  draw.content(P(1397, 703), text(font: serif, style: "italic", size: 12pt, fill: ink, "B′"), anchor: "center")
  draw.rect(P(1365, 796), P(1430, 850), fill: none, stroke: 2pt + exon-purp)
  draw.content(P(1397, 823), text(font: serif, style: "italic", size: 12pt, fill: ink, "B-I"), anchor: "center")

  // 面板 b 图例
  // 左：5-甲基胞嘧啶、未修饰核小体
  diamond(130, 930, s: 7)
  draw.content(P(154, 930), text(size: 8pt, fill: ink, "5-甲基胞嘧啶"), anchor: "west")
  nuc(395, 938, grey-nuc, r: 20)
  draw.content(P(427, 930), text(size: 8pt, fill: ink, "未修饰核小体"), anchor: "west")
  // 右：三种组蛋白修饰核小体
  nuc(700, 938, red-nuc, r: 20)
  draw.content(P(728, 928), text(size: 8pt, fill: ink, "H3K9me2"), anchor: "west")
  draw.content(P(728, 952), text(size: 8pt, fill: ink, "& H3K27me2"), anchor: "west")
  nuc(935, 938, orange-nuc, r: 20)
  draw.content(P(963, 928), text(size: 8pt, fill: ink, "H3K27me2"), anchor: "west")
  draw.content(P(963, 952), text(size: 8pt, fill: ink, "& H3ac"), anchor: "west")
  nuc(1150, 938, yellow-nuc, r: 20)
  draw.content(P(1178, 938), text(size: 8pt, fill: ink, "H3ac"), anchor: "west")
})

// ===== 面板 c：玉米照片（保留栅格） =====
#place(top + left, dx: 690 * u * 1cm, dy: 18 * u * 1cm, image("fig_6_8_p1.png", width: 172 * u * 1cm))
#place(top + left, dx: 690 * u * 1cm, dy: 250 * u * 1cm, image("fig_6_8_p2.png", width: 172 * u * 1cm))
#place(top + left, dx: 1345 * u * 1cm, dy: 12 * u * 1cm, image("fig_6_8_p3.png", width: 155 * u * 1cm))
