// ============================================================
// 练习题图(p259 第 1 题)-- 网页重访间隔的双对数直方图与聚类形态表
// 左:原始数据(锯齿下降)与分箱数据(虚线)的对数直方图;
// 右:Cluster Group / Name / Shape / Description 四列表格(F1-F5, M1-M2,
// S1-S4, H1 共 12 种重访形态曲线)。
// 原图:figures/fig_ex_p259_1.png(1526×773 px);坐标系沿用原图像素(y 向下)
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1526
#let H = 773
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let gray = rgb("#888888")
#let serif = ("Times New Roman", "Liberation Serif", "Noto Serif SC")
#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: serif, lang: "en", size: 9pt)

// 极细折线
#let poly(pts, paint: ink, th: 0.9pt) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: (paint: paint, thickness: th))
}
// 画框中文本
#let lab(x, y, body, size: 9.5pt, anchor: "center", fill: ink) = {
  draw.content(P(x, y), anchor: anchor, text(size: size, fill: fill, body))
}
// 表格中的迷你形态曲线(在 x0..x0+96, y0 处)
#let shape-curve(pts, y0) = {
  poly(pts.map(((dx, dy)) => (1016 + dx * 0.9, y0 + dy)), paint: rgb("#333333"), th: 1.0pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧:双对数直方图 =================
  let x0 = 88
  let x1 = 653
  let y0 = 310
  let y1 = 688
  // 边框
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: ink, thickness: 1.1pt))
  // 对数横轴刻度位置(1,10,100,1000,10000,60000)
  let xt = ((0, 1), (1, 10), (2, 100), (3, 1000), (4, 10000), (4.78, 60000))
  let xmap(t) = x0 + 22 + (t / 4.78) * (x1 - x0 - 30)
  // 竖直网格线:每个数量级及其中间(半对数位置)
  for (t, _) in ((0, 0), (0.5, 0), (1, 0), (1.5, 0), (2, 0), (2.5, 0), (3, 0),
                 (3.5, 0), (4, 0), (4.4, 0), (4.78, 0)) {
    let x = xmap(t)
    draw.line(P(x, y0), P(x, y1), stroke: (paint: rgb("#bbbbbb"), thickness: 0.6pt))
  }
  for (t, name) in xt {
    let x = xmap(t)
    draw.line(P(x, y1), P(x, y1 + 4), stroke: (paint: ink, thickness: 0.9pt))
    lab(x, y1 + 14, str(name), size: 4.8pt)
  }
  // 对数纵轴: 1E-5 .. 1000
  let yt = ((-5, "1E-005"), (-4, "0.0001"), (-3, "0.001"), (-2, "0.01"), (-1, "0.1"), (0, "1"), (1, "10"), (2, "100"), (3, "1000"))
  for (e, name) in yt {
    let y = y1 - 6 - ((e + 5) / 8) * (y1 - y0 - 8)
    draw.line(P(x0 - 4, y), P(x0, y), stroke: (paint: ink, thickness: 0.9pt))
    lab(x0 - 6, y, name, size: 4.5pt, anchor: "east")
  }
  // 分箱数据(虚线): 约 100~200 计数附近起伏,末端下降
  let binned = ((86, 335), (120, 350), (160, 360), (200, 372), (240, 378), (280, 375),
                (320, 368), (360, 350), (400, 340), (450, 338), (500, 345), (550, 372),
                (590, 395), (636, 415))
  draw.line(..binned.map(((x, y)) => P(x, y)),
    stroke: (paint: rgb("#777777"), thickness: 0.8pt, dash: "dashed"))
  // 对数纵坐标映射
  let ylog(v) = y1 - 6 - ((v + 5) / 8) * (y1 - y0 - 8)
  // 原始数据(缓慢下降 + 小幅锯齿): 从 1000 计数降到 1E-005 附近
  let raw = ()
  for i in range(0, 260) {
    let t = i / 259
    let x = 86 + t * 450
    let v = 3 - 6.0 * t + 0.18 * calc.sin(i * 0.32) * (0.2 + 0.8 * t) + 0.24 * calc.sin(i * 0.11) * t
    raw.push((x, ylog(v)))
  }
  poly(raw, paint: rgb("#1a1a1a"), th: 0.75pt)
  // 右侧高密锯齿带(10000 分钟后急剧下降的密集笔触,逐渐变长)
  for i in range(0, 130) {
    let x = 510 + i * 1.05
    let t = i / 129
    let vtop = 3 - 6.8 * (0.78 + 0.22 * t) + 0.16 * calc.sin(i * 0.9)
    let vbot = calc.max(vtop - 0.4 - 2.2 * t - 0.2 * calc.sin(i * 0.4), -4.85)
    draw.line(P(x, ylog(vtop)), P(x, ylog(vbot)),
      stroke: (paint: rgb("#3a3a3a"), thickness: 0.5pt))
  }
  // 轴标题
  lab(340, 720, [Time in Minutes], size: 6.8pt)
  draw.content(P(20, (y0 + y1) / 2), anchor: "center",
    text(size: 6.8pt, rotate(-90deg, reflow: true)[Normalized Histogram (Counts)]))
  // 右侧注记(位于绘图区内右缘)
  lab(648, 330, [Binned], size: 4.6pt, anchor: "east")
  lab(648, 340, [Data], size: 4.6pt, anchor: "east")
  lab(648, 630, [Raw], size: 4.6pt, anchor: "east")
  lab(648, 640, [Data], size: 4.6pt, anchor: "east")

  // ================= 右侧:聚类形态表 =================
  let tx0 = 668
  let tx1 = 1512
  let ty0 = 14
  let c1 = 900  // Cluster Group 右边
  let c2 = 1010 // Name 右边
  let c3 = 1114 // Shape 右边
  let hh = 58   // 表头高
  // 列线
  let vline(x, ya, yb) = draw.line(P(x, ya), P(x, yb), stroke: (paint: ink, thickness: 0.9pt))
  let hline(y, xa, xb) = draw.line(P(xa, y), P(xb, y), stroke: (paint: ink, thickness: 0.9pt))
  // 横线位置(表头下沿 + 各形态所在行边界)
  let row-h = (ty0 + hh, 117.6, 163.2, 208.8, 254.4, 300, 376, 452,
               483.5, 515, 546.5, 578, 690)
  vline(tx0, ty0, 690)
  vline(tx1, ty0, 690)
  vline(c1, ty0, 690)
  vline(c2, ty0, 690)
  vline(c3, ty0, 690)
  hline(ty0, tx0, tx1)
  hline(ty0 + hh, tx0, tx1) // 表头下沿
  // 行分隔线:组内仅在 Name/Shape 列画线(Cluster Group 与 Description 为合并单元格)
  for yy in row-h.slice(1) { hline(yy, c1, c3) }
  // 组边界线:全宽(Fast/Medium/Slow/Hybrid 四个分组的边界)
  for yy in (300, 452, 578, 690) { hline(yy, tx0, tx1) }
  // 表头文字
  lab((tx0 + c1) / 2, ty0 + 29, [Cluster Group], size: 8pt)
  lab((c1 + c2) / 2, ty0 + 29, [Name], size: 8pt)
  lab((c2 + c3) / 2, ty0 + 29, [Shape], size: 8pt)
  lab((c3 + tx1) / 2, ty0 + 29, [Description], size: 8pt)
  // 第一组: Fast Revisits
  lab((tx0 + c1) / 2, 160, [Fast Revisits], size: 6.4pt)
  lab((tx0 + c1) / 2, 186, [(\<hour)], size: 6.4pt)
  lab((tx0 + c1) / 2, 212, [23611 pages], size: 6.4pt)
  // 第二组: Medium
  lab((tx0 + c1) / 2, 350, [Medium], size: 6.4pt)
  lab((tx0 + c1) / 2, 376, [(hour to day)], size: 6.4pt)
  lab((tx0 + c1) / 2, 402, [9421 pages], size: 6.4pt)
  // 第三组: Slow Revisits
  lab((tx0 + c1) / 2, 490, [Slow Revisits], size: 6.4pt)
  lab((tx0 + c1) / 2, 515, [(\>day)], size: 6.4pt)
  lab((tx0 + c1) / 2, 540, [18422 pages], size: 6.4pt)
  // 第四组: Hybrid
  lab((tx0 + c1) / 2, 618, [Hybrid], size: 6.4pt)
  lab((tx0 + c1) / 2, 642, [3334 pages], size: 6.4pt)
  // 名称行(与行中心对齐)
  let names = ((94.8, "F1"), (140.4, "F2"), (186, "F3"), (231.6, "F4"), (277.2, "F5"),
               (338, "M1"), (414, "M2"), (467.8, "S1"), (499.3, "S2"), (530.8, "S3"),
               (562.3, "S4"), (634, "H1"))
  for (yy, nm) in names { lab((c1 + c2) / 2, yy, nm, size: 8pt) }
  // 形态曲线(以各自行 y 附近为基准的迷你曲线)
  // F1: 先略微下降后迅速下降并水平
  shape-curve(((0, -13), (9, -14), (13, 4), (19, 14), (90, 14)), 96)
  // F2: 平滑下凹衰减后水平
  shape-curve(((0, -9), (14, -2), (26, 10), (40, 16), (90, 16)), 140)
  // F3: 尖峰后下落再水平
  shape-curve(((0, 14), (18, 14), (22, -14), (28, 12), (36, 16), (90, 16)), 186)
  // F4: 尖峰后缓降
  shape-curve(((0, 18), (20, 18), (24, -14), (30, 4), (44, 10), (90, 10)), 232)
  // F5: 下降后保持低位
  shape-curve(((0, -10), (16, 6), (30, 16), (60, 15), (90, 12)), 277)
  // M1: 圆顶
  shape-curve(((0, 18), (16, 6), (32, -10), (48, -6), (62, 8), (90, 22)), 338)
  // M2: 阶梯后小峰
  shape-curve(((0, 14), (22, 12), (36, 14), (58, 8), (70, -8), (80, -2), (90, 8)), 414)
  // S1: 平缓后上扬
  shape-curve(((0, 6), (14, 10), (30, 12), (44, 8), (56, 6), (74, -4), (90, -12)), 468)
  // S2: 平缓后尖峰
  shape-curve(((0, 8), (18, 6), (34, 8), (46, 12), (64, 14), (70, -16), (78, 8), (90, 8)), 499)
  // S3: 平缓后尖峰
  shape-curve(((0, 10), (20, 8), (36, 10), (50, 14), (70, 14), (76, -18), (84, 12), (90, 14)), 531)
  // S4: 平缓后上扬
  shape-curve(((0, 10), (20, 12), (40, 12), (60, 14), (74, 6), (86, -16)), 562)
  // H1: 浅 U 形
  shape-curve(((0, -4), (12, 8), (28, 20), (46, 18), (62, 6), (90, 4)), 634)
  // 描述文字(可多行)
  let desc(x, y, ..ls) = {
    for (i, s) in ls.pos().enumerate() { lab(x, y + i * 24, s, size: 5.3pt, anchor: "west") }
  }
  desc(c3 + 10, 148, [Pornography & Spam, Hub &], [Spoke, Shopping & Reference],
    [Web sites, Auto Refresh, Fast], [Monitoring])
  desc(c3 + 10, 352, [Popular Homepages,], [Communication, .edu Domain,], [Browser Homepages])
  desc(c3 + 10, 479, [Entry pages, Weekend Activity,], [Search Engines used for],
    [Revisitation, Child-oriented], [Content, Software Updates])
  desc(c3 + 10, 610, [Popular but Infrequently used,], [Entertainment & Hobbies,],
    [Combined Fast & Slow])
}, length: 1cm)
