// =====================================================================
// 图 7.2 —— 电离辐射暴露后细胞内/外生物标志物与损伤类型总览
// 原图：fig_7.2.png（1247×815 px）
// 纯 CeTZ 手绘：中央细胞轮廓与放大细胞核（ROS、氧化修饰、脂质/
// 蛋白/DNA/染色体损伤、组蛋白修饰），四周 10 组紫色标题及条目：
// Cytogenetics、Nucleotide pool damage...、Germline...、Induced
// mutations、Transcriptional...、Epigenetic...、Lipid peroxidation、
// Others、Biophysical。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1247
#let H = 815
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.93pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 4.93pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

#let purple = rgb("#5a2a6a")
#let lightp = rgb("#c9b8d8")
#let cellfill = rgb("#d8cfe8")

// 紫色标题圆角框
#let hpill(x1, y1, x2, y2, lines, size: 4.93pt) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: purple, stroke: none, radius: 16pt)
  let yy = (y1 + y2) / 2 - (lines.len() - 1) * 14
  for ln in lines {
    T((x1 + x2) / 2, yy, ln, size: size, fill: white, weight: "bold")
    yy += 28
  }
}

// 左对齐圆点列表（右侧带圆点）
#let rlist(xr, y1, items, lh: 25, fill: purple, size: 5.22pt) = {
  let yy = y1
  for s in items {
    T(xr, yy, s, size: size, fill: fill, anchor: "east")
    draw.circle(P(xr + 7, yy - 1), radius: 2.8 * u, fill: fill, stroke: none)
    yy += lh
  }
}
// 左侧带圆点（圆点在左）
#let llist(x, y1, items, lh: 25, fill: purple, size: 5.22pt) = {
  let yy = y1
  for s in items {
    draw.circle(P(x, yy - 1), radius: 2.8 * u, fill: fill, stroke: none)
    T(x + 12, yy, s, size: size, fill: fill, anchor: "west")
    yy += lh
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部标题 =================
  T(624, 12, [致谢：Marjan Moreels], size: 6.38pt)
  T(624, 36, [PPARγ 与 RXR α/β 及配体], size: 6.67pt)

  // ================= 中央细胞 =================
  let cx = 624
  let cy = 420
  // 外膜双层（浅紫大圆 + 磷脂点）
  draw.circle(P(cx, cy), radius: 272 * u, fill: cellfill, stroke: (paint: rgb("#b8a8c8"), thickness: 3pt))
  for k in range(80) {
    let a = k / 80 * 360deg
    draw.circle(P(cx + 262 * calc.cos(a), cy + 262 * calc.sin(a)), radius: 4 * u, fill: rgb("#9a8ab8"), stroke: none)
    draw.circle(P(cx + 252 * calc.cos(a), cy + 252 * calc.sin(a)), radius: 3 * u, fill: rgb("#c8b8d8"), stroke: none)
  }
  // 膜蛋白（4 处紫色跨膜块）
  for (aa, col) in ((255, "#a898c8"), (300, "#b8a8d8"), (190, "#a898c8"), (160, "#b8a8d8")) {
    let a = aa * 1deg
    let x = cx + 250 * calc.cos(a)
    let y = cy + 250 * calc.sin(a)
    draw.circle(P(x, y), radius: 26 * u, fill: rgb(col), stroke: rgb("#7a6a9a"))
    draw.line(P(x - 14 * calc.cos(a), y - 14 * calc.sin(a)), P(x + 14 * calc.cos(a), y + 14 * calc.sin(a)), stroke: (paint: rgb("#7a6a9a"), thickness: 4pt))
  }
  // 线粒体（绿色椭圆）
  for (x, y, ang) in ((450, 170, -25deg), (466, 340, -30deg), (470, 610, 20deg)) {
    let pts = ()
    for i in range(24) {
      let a = i / 24 * 360deg
      let px = 34 * calc.cos(a)
      let py = 15 * calc.sin(a)
      pts.push(P(x + px * calc.cos(ang) - py * calc.sin(ang), y + px * calc.sin(ang) + py * calc.cos(ang)))
    }
    draw.line(..pts, close: true, fill: rgb("#b8d8b0"), stroke: rgb("#6a9a5a"))
  }

  // 细胞核（内部淡紫大区）
  draw.circle(P(cx, cy + 20), radius: 176 * u, fill: rgb("#c8bcdc"), stroke: (paint: rgb("#a898c0"), thickness: 2.4pt))

  // ROS 黄色圆
  draw.circle(P(cx + 34, cy - 182), radius: 28 * u, fill: rgb("#f2c94c"), stroke: rgb("#c9a02a"))
  T(cx + 34, cy - 182, [ROS], size: 5.8pt)
  // ROS 化学式
  T(cx + 34, cy - 132, [•OH, H2O2, ROO•, ROOH, O2•−, OH−], size: 4.64pt)

  // 放射源
  draw.circle(P(906, 80), radius: 54 * u, fill: white, stroke: (paint: rgb("#a83a3a"), thickness: 4pt))
  for k in range(3) {
    let a0 = (-90 + k * 120 - 28) * 1deg
    let a1 = (-90 + k * 120 + 28) * 1deg
    let pts = (P(906, 80), P(906 + 34 * calc.cos(a0), 80 + 34 * calc.sin(a0)))
    for j in range(1, 7) {
      let a = a0 + (a1 - a0) * j / 6
      pts.push(P(906 + 34 * calc.cos(a), 80 + 34 * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: rgb("#a83a3a"), stroke: none)
  }
  draw.circle(P(906, 80), radius: 8 * u, fill: rgb("#a83a3a"), stroke: none)
  // 红色波浪线（入射辐射）
  for k in range(3) {
    let pts = ()
    for i in range(20) {
      let t = i / 19
      pts.push(P(880 - t * 100, 124 + k * 12 + 7 * calc.sin(t * 600deg)))
    }
    draw.line(..pts, stroke: (paint: rgb("#a83a3a"), thickness: 3pt))
  }
  hpill(820, 112, 940, 152, ([应激原],))
  // 红色箭头（指向细胞）
  for k in range(4) {
    let x1 = 900 - k * 22
    let y1 = 100 + k * 12
    draw.line(P(x1, y1), P(x1 - 66, y1 + 50 + k * 8), stroke: (paint: rgb("#a83a3a"), thickness: 3pt))
  }

  // 细胞内部标签
  T(cx - 66, cy - 190, [氧化的细胞], size: 5.22pt, fill: rgb("#2a6a5a"), weight: "bold")
  T(cx - 66, cy - 164, [信号蛋白], size: 5.22pt, fill: rgb("#2a6a5a"), weight: "bold")
  // 黑色虚线框括号
  draw.line(P(cx - 160, cy - 200), P(cx - 160, cy - 150), P(cx - 140, cy - 150), stroke: (paint: rgb("#2a6a5a"), thickness: 2pt))
  draw.line(P(cx - 18, cy - 226), P(cx - 18, cy - 200), P(cx - 2, cy - 200), stroke: (paint: rgb("#2a6a5a"), thickness: 2pt))
  // 箭头向下
  draw.line(P(cx + 34, cy - 120), P(cx + 34, cy - 86), stroke: (paint: black, thickness: 2pt))
  draw.line(P(cx + 34, cy - 86), P(cx + 28, cy - 96), stroke: 2pt)
  draw.line(P(cx + 34, cy - 86), P(cx + 40, cy - 96), stroke: 2pt)
  T(cx + 22, cy - 62, [氧化], size: 4.93pt, fill: rgb("#a03a6a"))
  T(cx + 22, cy - 40, [修饰], size: 4.93pt, fill: rgb("#a03a6a"))

  // 四个损伤框
  draw.rect(P(cx - 128, cy - 36), P(cx - 8, cy + 34), fill: rgb("#a898b8"), stroke: rgb("#7a6a8a"), radius: 4pt)
  T(cx - 68, cy - 15, [DNA/RNA], size: 5.51pt)
  T(cx - 68, cy + 14, [损伤], size: 5.51pt)
  draw.rect(P(cx + 52, cy - 62), P(cx + 160, cy + 18), fill: rgb("#f2c94c"), stroke: rgb("#c9a02a"), radius: 4pt)
  draw.content(P(cx + 106, cy - 22), text(size: 5.8pt, rotate(-35deg, reflow: true)[脂质损伤]), anchor: "center")
  draw.rect(P(cx + 132, cy + 30), P(cx + 236, cy + 92), fill: rgb("#f2b8b8"), stroke: rgb("#c07a7a"), radius: 4pt)
  T(cx + 184, cy + 48, [蛋白质], size: 5.51pt)
  T(cx + 184, cy + 76, [损伤], size: 5.51pt)
  draw.rect(P(cx - 16, cy + 48), P(cx + 118, cy + 118), fill: rgb("#9ac0c8"), stroke: rgb("#5a8a9a"), radius: 4pt)
  T(cx + 51, cy + 70, [染色体], size: 5.51pt)
  T(cx + 51, cy + 98, [损伤], size: 5.51pt)
  draw.rect(P(cx + 52, cy + 130), P(cx + 168, cy + 196), fill: rgb("#8a8a8a"), stroke: rgb("#555555"), radius: 4pt)
  T(cx + 110, cy + 152, [组蛋白], size: 5.51pt)
  T(cx + 110, cy + 180, [修饰], size: 5.51pt)
  // 虚线连接（ROS→各损伤）
  for (x1, y1, x2, y2) in ((cx + 34, cy - 100, cx - 68, cy - 40), (cx + 34, cy - 100, cx + 100, cy - 70), (cx + 34, cy - 100, cx + 86, cy + 28), (cx + 34, cy - 100, cx + 30, cy + 44)) {
    for j in range(int(calc.sqrt((x2 - x1) * (x2 - x1) + (y2 - y1) * (y2 - y1)) / 12)) {
      let t0 = j / 12
      let t1 = (j + 0.55) / 12
      draw.line(P(x1 + (x2 - x1) * t0, y1 + (y2 - y1) * t0), P(x1 + (x2 - x1) * t1, y1 + (y2 - y1) * t1), stroke: (paint: black, thickness: 1.4pt))
    }
  }
  // 染色体图标（核内）
  draw.line(P(cx - 50, cy + 126), P(cx + 16, cy + 142), stroke: (paint: rgb("#b84a5a"), thickness: 12pt, cap: "round"))
  draw.line(P(cx - 46, cy + 184), P(cx + 44, cy + 164), stroke: (paint: rgb("#b84a5a"), thickness: 12pt, cap: "round"))
  draw.line(P(cx - 20, cy + 130), P(cx + 20, cy + 176), stroke: (paint: rgb("#3a5ab5"), thickness: 6pt))
  // 组蛋白（绿色球串）
  for k in range(3) {
    draw.circle(P(cx - 10 + k * 14, cy + 200 - k * 3), radius: 10 * u, fill: rgb("#8ac86a"), stroke: rgb("#4a8a3a"))
  }

  // 细胞下 DNA 双螺旋小图标
  draw.line(P(cx - 8, cy + 246), P(cx + 50, cy + 274), stroke: (paint: rgb("#7a5a8a"), thickness: 3pt))
  for k in range(4) {
    draw.line(P(cx - 4 + k * 12, cy + 250 + k * 5), P(cx + 12 + k * 12, cy + 266 + k * 5), stroke: (paint: rgb("#3a5ab5"), thickness: 3pt))
  }

  // ================= 左侧条目 =================
  // 1 Cytogenetics
  hpill(192, 36, 336, 62, ([细胞遗传学],))
  rlist(308, 84, ("双着丝粒体", "易位", "复杂染色体重排", "早熟染色体凝集", "微核", "端粒长度"), lh: 25)
  // 2 Nucleotide pool damage and DNA damage
  hpill(92, 236, 336, 292, ([核苷酸池损伤], [与 DNA 损伤]))
  rlist(336, 316, ("DNA 片段化", "SSB、DSB", "γH2AX", "细胞外 8-oxo-dG"), lh: 20)
  // 3 Germline inherited mutations or variants
  hpill(110, 434, 360, 512, ([生殖系遗传], [突变或变异]))
  rlist(308, 524, ("SNPs", "遗传性基因突变", "拷贝数变异与改变"), lh: 22)
  // 4 Induced mutations
  hpill(230, 618, 458, 652, ([诱发突变],))
  // 渐变胶囊 DNA 字样
  draw.rect(P(282, 586), P(392, 614), fill: rgb("#d8d2e2"), stroke: rgb("#b0a6c0"), radius: 14pt)
  T(337, 600, [A T C G A C T], size: 6.38pt, fill: rgb("#5a4a6a"))
  rlist(426, 668, ("血型杂合子中的 Glycophorin A", "HPRT（次黄嘌呤-鸟嘌呤磷酸核糖转移酶）"), lh: 26, size: 4.93pt)

  // ================= 右侧条目 =================
  // Biophysical
  hpill(1012, 62, 1196, 100, ([生物物理],))
  llist(1014, 118, ("骨骼、牙釉质、", "指甲与毛发"), lh: 25)
  // 骨骼/牙齿小图标
  draw.line(P(958, 42), P(1014, 74), stroke: (paint: rgb("#e0d2c0"), thickness: 10pt, cap: "round"))
  draw.circle(P(956, 42), radius: 12 * u, fill: rgb("#e8dcc8"), stroke: rgb("#c8b8a0"))
  draw.rect(P(1018, 30), P(1062, 78), fill: rgb("#e8dcc8"), stroke: rgb("#c8b8a0"), radius: 6pt)
  // Others
  hpill(990, 200, 1100, 228, ([其他],))
  llist(980, 252, ("活性氧（ROS）", "代谢物与代谢组学", "细胞周期阻滞、凋亡", "与细胞存活"), lh: 25)
  // Lipid peroxidation
  hpill(1000, 370, 1215, 398, ([脂质过氧化],))
  llist(975, 420, ("4-HNE", "HODE", "MDA(TBARS)", "异前列腺素（IsoPs）"), lh: 25)
  // 脂质链小图标
  for k in range(5) {
    draw.circle(P(940 + k * 14, 356 + k * 3), radius: 6 * u, fill: rgb("#e8a0b0"), stroke: rgb("#c07a8a"))
  }
  // Epigenetic modifications
  hpill(856, 548, 1186, 578, ([表观遗传修饰],))
  llist(864, 604, ("组蛋白修饰", "DNA 甲基化", "磷酸化蛋白质组", "miRNA"), lh: 25)
  // 核小体串小图标
  for k in range(6) {
    draw.circle(P(884 + k * 22, 518 + 5 * calc.sin(k * 50deg)), radius: 8 * u, fill: rgb("#d8a8d8"), stroke: rgb("#a86aa8"))
  }

  // ================= 底部：Transcriptional and Translational changes =================
  hpill(540, 640, 814, 672, ([转录与翻译改变],))
  llist(556, 690, ("ATM/CHK/p53 通路", "细胞因子转录本", "转录组学", "血清淀粉酶、CRP", "细胞因子", "蛋白质组学"), lh: 21, size: 4.93pt)
  // 核糖体/转录小图标
  draw.circle(P(620, 616), radius: 20 * u, fill: rgb("#c8d8ec"), stroke: rgb("#7a9ab8"))
  draw.circle(P(620, 616), radius: 9 * u, fill: rgb("#7a9ab8"), stroke: none)
})
