// 图 1.6：活跃基因的特征性组蛋白修饰（ChIP-seq 分布示意）
#set page(width: 12cm, height: (12 * 1015 / 1399) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.2pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1399
#let H = 1015
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let grn = rgb("#2ca02c")
#let sky = rgb("#5bb4e5")

// 采样曲线并闭合为填充多边形：f(x) 为相对基线高度（像素），n 为采样点数
#let filled-curve(x1, x2, ybase, f, fill-col, n: 80) = {
  let pts = ((x1 * u, -ybase * u),)
  for i in range(n + 1) {
    let x = x1 + (x2 - x1) * i / n
    pts.push((x * u, -(ybase - f(x)) * u))
  }
  pts.push((x2 * u, -ybase * u))
  draw.line(..pts, close: true, fill: fill-col, stroke: 1.4pt + ink)
}

// 平滑阶跃函数
#let ss(t) = {
  let c = calc.min(1.0, calc.max(0.0, t))
  3 * c * c - 2 * c * c * c
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  draw.content(P(755, 34), text(size: 9pt, fill: rgb("#1f3d6b"), "活性基因的特征性组蛋白修饰"), anchor: "center")

  // ===== 上方基因示意 =====
  draw.line(P(55, 185), P(860, 185), stroke: 2pt + ink)
  // 转录起始折线箭头
  draw.line(P(105, 185), P(105, 105), P(240, 105), stroke: (paint: ink, thickness: 2.2pt), mark: (end: "stealth", scale: 0.9, fill: ink))
  draw.content(P(265, 100), text(size: 7.6pt, "活跃转录的基因"), anchor: "west")
  // 多聚腺苷酸化位点 pA
  draw.line(P(798, 130), P(798, 185), stroke: 2pt + ink)
  draw.content(P(798, 108), text(size: 7.6pt, "pA"), anchor: "center")

  // ===== 上排：H3K4me3 窄峰（高斯） =====
  filled-curve(40, 185, 452, x => 196 * calc.exp(-0.5 * calc.pow((x - 118) / 24, 2)), grn)
  draw.content(P(118, 478), text(size: 7.6pt, "H3K4me3"), anchor: "center")

  // ===== 上排：H3K36me3 宽峰 =====
  filled-curve(185, 805, 452, x => 182 * calc.exp(-0.5 * calc.pow(calc.abs((x - 490) / 158), 3)), sky)
  draw.content(P(500, 478), text(size: 7.6pt, "H3K36me3"), anchor: "center")

  // 指向宽峰的说明箭头
  draw.line(P(872, 338), P(808, 372), stroke: (paint: ink, thickness: 1.6pt), mark: (end: "stealth", scale: 0.7, fill: ink))

  // 右侧说明文字
  let right-para = ("沉淀得到的 DNA", "片段经测序后，", "其序列可被比对到", "已知的基因组", "序列上")
  for (i, s) in right-para.enumerate() {
    draw.content(P(878, 300 + i * 36), text(size: 7.4pt, s), anchor: "west")
  }
  let right-para2 = ("随后，将重叠 DNA", "片段的数量沿", "基因组坐标的分布", "绘制成图")
  for (i, s) in right-para2.enumerate() {
    draw.content(P(878, 600 + i * 36), text(size: 7.4pt, s), anchor: "west")
  }

  // ===== 中下：高分辨下转录起始位点处核小体缺失 =====
  draw.content(P(530, 615), text(size: 7.4pt, "在极高分辨率下，可观察到"), anchor: "center")
  draw.content(P(530, 650), text(size: 7.4pt, "转录起始位点处核小体的缺失"), anchor: "center")
  draw.content(P(530, 684), text(size: 7.4pt, "（例如 ChIP-seq 数据）"), anchor: "center")

  // 折线箭头指向双峰
  draw.line(P(240, 668), P(175, 668), P(110, 712), stroke: (paint: ink, thickness: 1.6pt), mark: (end: "stealth", scale: 0.7, fill: ink))

  // 双峰绿色分布（启动子处核小体缺失形成凹谷）
  filled-curve(15, 190, 920, x => 196 * (calc.exp(-0.5 * calc.pow((x - 66) / 21, 2)) + calc.exp(-0.5 * calc.pow((x - 127) / 21, 2))), grn)

  // 底部转录单元括号
  draw.line(P(95, 932), P(95, 962), P(785, 962), P(785, 932), stroke: 2pt + ink)
  draw.content(P(440, 988), text(size: 7.6pt, "转录单元"), anchor: "center")
})
