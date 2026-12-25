// =====================================================================
// 图 9.22 -- DNA 错配修复(DNA Mismatch Repair)
// 原图:figures/fig_9.22.png(1326×1042)
// 1. MutS/MutL 识别模板链错配;2. MutH 切开未甲基化 GATC;
// 3. 错配链被去除;4. DNA pol III 重合成;5. DNA 连接酶封口。
// 底部:修复完成。橙色/红色标注 G-T 错配 -> G-C 正确配对。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1326
#let H = 1042
#let U = 0.03 * 1cm
#let P(x, y) = (x * U, -y * U)
#let redc = rgb("#dd1111")
#let bluec = rgb("#2233aa")

// 画一段双螺旋 DNA:两条正弦相交链 + 碱基竖线
// letters 为顶部错配碱基(红色)信息;with-bot 为下方配对字母
#let helix(cx, cy, w, h, lt, lb, col: black, rungs: true) = {
  let n = 60
  let xs = range(n + 1).map(i => cx - w / 2 + w * i / n)
  let y1(i) = cy - h / 2 * calc.sin(2 * calc.pi * 4 * i / n)
  let y2(i) = cy + h / 2 * calc.sin(2 * calc.pi * 4 * i / n)
  for i in range(n) {
    draw.line(P(xs.at(i), y1(i)), P(xs.at(i + 1), y1(i + 1)), stroke: (paint: col, thickness: 2pt))
    draw.line(P(xs.at(i), y2(i)), P(xs.at(i + 1), y2(i + 1)), stroke: (paint: col, thickness: 2pt))
    if rungs and calc.rem(i, 3) == 0 {
      draw.line(P(xs.at(i), y1(i)), P(xs.at(i), y2(i)), stroke: (paint: rgb("#888888"), thickness: 1.2pt))
    }
  }
  // 错配碱基(红色)竖排标注
  if lt != "" {
    draw.content(P(cx - 4, cy - h / 2 - 16), text(size: 12.59pt, weight: "bold", fill: redc)[#lt])
  }
  if lb != "" {
    draw.content(P(cx - 4, cy + h / 2 + 16), text(size: 12.59pt, weight: "bold", fill: redc)[#lb])
  }
  // 5'/3' 端点标注
  draw.content(P(cx - w / 2 - 8, cy - 18), text(size: 9.94pt, weight: "bold")[5'])
  draw.content(P(cx - w / 2 - 8, cy + 12), text(size: 9.94pt, weight: "bold")[3'])
  draw.content(P(cx + w / 2 + 8, cy - 18), text(size: 9.94pt, weight: "bold")[3'])
  draw.content(P(cx + w / 2 + 8, cy + 12), text(size: 9.94pt, weight: "bold")[5'])
}

// 粗黑向下箭头
#let down-arrow(x, y0, y1) = {
  draw.line(P(x, y0), P(x, y1), stroke: (paint: black, thickness: 7pt))
  draw.line(P(x, y1), P(x - 14, y1 - 20), stroke: (paint: black, thickness: 6pt))
  draw.line(P(x, y1), P(x + 14, y1 - 20), stroke: (paint: black, thickness: 6pt))
}

#canvas({
  draw.rect((0, 0), (W * U, -H * U), fill: white, stroke: none)

  // 顶部标题
  draw.content(P(670, 42), text(size: 29.17pt, weight: "bold")[DNA错配修复])

  // 三行引言
  draw.content(P(670, 140), text(size: 25.19pt, weight: "bold")[当核苷酸错配发生在])
  draw.content(P(670, 195), text(size: 25.19pt, weight: "bold")[
    replication, #emph[错配修复] efficiently fixes the
  ])
  draw.content(P(670, 250), text(size: 25.19pt, weight: "bold")[问题，即~99%的时间！])

  // ================= 左列步骤 1-3 =================
  // 第一段双链(错配 G-T)
  helix(130, 365, 190, 56, "G", "T")
  down-arrow(200, 405, 480)
  draw.content(P(15, 420), anchor: "west", text(size: 19.89pt, weight: "bold")[1. MutS，])
  draw.content(P(55, 460), anchor: "west", text(size: 19.89pt, weight: "bold")[MutL])
  draw.content(P(228, 425), anchor: "west", text(size: 18.56pt, weight: "bold")[检测错配])
  draw.content(P(228, 465), anchor: "west", text(size: 18.56pt, weight: "bold")[在模板DNA上])

  // 第二段双链(带缺口/弯曲)
  helix(130, 545, 190, 60, "G", "T")
  down-arrow(200, 580, 730)
  draw.content(P(15, 630), anchor: "west", text(size: 18.56pt, weight: "bold")[2. MutH])
  draw.content(P(15, 668), anchor: "west", text(size: 18.56pt, weight: "bold")[finds CH#sub[3]])
  draw.content(P(15, 706), anchor: "west", text(size: 18.56pt, weight: "bold")[在GACT处])
  draw.content(P(15, 744), anchor: "west", text(size: 18.56pt, weight: "bold")[位点...])
  draw.content(P(228, 605), anchor: "west", text(size: 17.9pt, weight: "bold")[……中的裂解])
  draw.content(P(228, 643), anchor: "west", text(size: 17.9pt, weight: "bold")[GATC位点（在])
  draw.content(P(228, 681), anchor: "west", text(size: 17.9pt, weight: "bold")[一定距离])
  draw.content(P(228, 719), anchor: "west", text(size: 17.9pt, weight: "bold")[来自错配）])

  // 第三段双链(切开的链)
  helix(130, 765, 190, 56, "G", "T")

  // 步骤 3:错配链被去除,长弯箭头指向右上
  let curve(pts, col: black, w: 3pt) = {
    for i in range(pts.len() - 1) {
      draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)),
        stroke: (paint: col, thickness: w))
    }
  }
  curve(((415, 780), (490, 760), (540, 700), (565, 620), (585, 540), (610, 470), (650, 415), (700, 380), (760, 360), (820, 355), (875, 350)), col: black, w: 3pt)
  draw.line(P(875, 350), P(855, 340), stroke: (paint: black, thickness: 3pt))
  draw.line(P(875, 350), P(855, 362), stroke: (paint: black, thickness: 3pt))
  // 沿弯箭头的说明(竖排)
  draw.content(P(618, 560), rotate(-70deg, text(size: 18.56pt, weight: "bold")[3. 去除错配]))
  draw.content(P(610, 720), rotate(70deg, text(size: 18.56pt, weight: "bold")[3. 去除错配]))

  // ================= 右列步骤 4-5 =================
  // 第四段双链(仅保留模板 G,错配 T 已去除)
  helix(1010, 370, 190, 56, "G", "")
  down-arrow(1080, 410, 555)
  draw.content(P(805, 430), anchor: "west", text(size: 19.89pt, weight: "bold")[4.  DNA 聚合酶 III；再合成，])
  draw.content(P(830, 475), anchor: "west", text(size: 19.89pt, weight: "bold")[替换错配])

  // 第五段双链(补入 C,形成 G-C 配对)
  helix(1010, 610, 190, 56, "G", "C")
  down-arrow(1080, 650, 795)
  draw.content(P(805, 680), anchor: "west", text(size: 19.89pt, weight: "bold")[5. DNA 连接酶，连接])

  // 第六段双链(修复完成)
  helix(1010, 845, 190, 56, "G", "C")

  // 底部结论
  draw.content(P(1010, 925), text(size: 23.86pt, weight: "bold")[错配修复，])
  draw.content(P(1010, 972), text(size: 23.86pt, weight: "bold")[修复已完成])
})
