// 图 8-4　表征层级与细胞群体动力学示意（CeTZ 重绘）
// A：γ（自下而上、感觉引导、节拍同步）与 β（自上而下、内部驱动、延续）频段及 S1–S3、C1–C3 条件；
// B：随时间变化的活跃细胞群（平面上的小圆圈阵列）；
// C：活跃群中单个细胞的间隔/序列顺序调谐曲线；
// 右侧：表征层级（Hierarchy in representational level）竖直箭头。
#import "@preview/cetz:0.5.3": canvas, draw
#import draw: *

#set page(width: 14cm, height: 488 / 456 * 14cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let W = 456
#let H = 488
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
// 灰度辅助：按 0–255 取值转换为 Typst 的 luma 0–100%
#let g(v) = luma(calc.clamp(v, 0, 255) / 255 * 100%)

// 平面上的双线性插值点：u 沿左右，v 沿前后（0=后边，1=前边）
#let bil(c, uu, vv) = {
  let (bl, br, fr, fl) = c
  let bx = bl.at(0) + (br.at(0) - bl.at(0)) * uu
  let by = bl.at(1) + (br.at(1) - bl.at(1)) * uu
  let fx = fl.at(0) + (fr.at(0) - fl.at(0)) * uu
  let fy = fl.at(1) + (fr.at(1) - fl.at(1)) * uu
  (bx + (fx - bx) * vv, by + (fy - by) * vv)
}

// 正弦/余弦波形（用于 γ 与 β 小波形）
#let wave(cx, cy, w, amp, cycles, phase: 0, stroke: 1.2pt) = {
  let pts = range(49).map(i => {
    let t = i / 48
    let x = cx - w / 2 + w * t
    let yy = cy - amp * calc.sin(2 * calc.pi * cycles * t + phase) * (0.65 + 0.35 * calc.sin(calc.pi * t))
    (x, yy)
  })
  line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke + black, line-cap: "round", line-join: "round")
}

// 小三角刻度（向下）
#let tri-down(x, y, s: 4) = {
  line(P(x - s, y - s), P(x + s, y - s), P(x, y + s), close: true, fill: black, stroke: none)
}

#let labels = ("S1", "S2", "S3", "C1", "C2", "C3")
#let triA = (72, 121, 182, 222, 278, 327)
#let tx = (82, 131, 192, 232, 288, 337)

#context canvas({
  rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ═══════════ 面板 A ═══════════
  content(P(3, 9), anchor: "north-west", text(size: 9.5pt)[A])
  // γ 与 β 波形及文字
  wave(97, 50, 42, 9, 5, stroke: 1.3pt)
  content(P(97, 24), anchor: "center", text(size: 8.5pt)[γ])
  for (yy, s) in ((72, "自下而上"), (92, "感觉引导"), (113, "节拍同步")) {
    content(P(97, yy), anchor: "center", text(size: 7.4pt)[#s])
  }
  wave(263, 45, 42, 8, 1.5, phase: 1.2, stroke: 1.3pt)
  content(P(263, 22), anchor: "center", text(size: 8.5pt)[β])
  for (yy, s) in ((65, "自上而下"), (85, "内部驱动"), (105, "延续")) {
    content(P(263, yy), anchor: "center", text(size: 7.4pt)[#s])
  }

  // 渐变楔形（左白右黑）与主基线
  let ramp-n = 30
  for i in range(ramp-n) {
    let t0 = i / ramp-n
    let t1 = (i + 1) / ramp-n
    let x0 = 48 + 320 * t0
    let x1 = 48 + 320 * t1
    let h0 = 4 + 10 * t0
    let h1 = 4 + 10 * t1
    let yb0 = 132 - (x0 - 22) * 0.031
    let yb1 = 132 - (x1 - 22) * 0.031
    line(P(x0, yb0 - h0), P(x1, yb1 - h1), P(x1, yb1), P(x0, yb0), close: true,
      fill: g(238 * (1 - t0) + 8), stroke: none)
  }
  // 基线（从左下到右上微斜）
  line(P(22, 132), P(385, 122), stroke: 2.2pt + black)
  for (k, xx) in triA.enumerate() {
    tri-down(xx, 131 - (xx - 22) * 0.031, s: 4.5)
    content(P(tx.at(k), 148), anchor: "north", text(size: 8pt)[#labels.at(k)])
  }

  // ═══════════ 面板 B ═══════════
  content(P(2, 172), anchor: "north-west", text(size: 9.5pt)[B])
  content(P(215, 193), anchor: "center", text(size: 8.6pt)[细胞群体动态])

  // 平面：后左、后右、前右、前左
  let planeB = ((32, 227), (315, 217), (360, 285), (75, 292))
  let (bl, br, fr, fl) = planeB
  // 网格线（3 条纵向 + 若干横向）
  for vv in (0.12, 0.40, 0.68, 0.96) {
    let a = bil(planeB, 0, vv)
    let b = bil(planeB, 1, vv)
    line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 0.7pt + g(60))
  }
  for uu in (0.15, 0.33, 0.53, 0.66, 0.82, 0.95) {
    let a = bil(planeB, uu, 0)
    let b = bil(planeB, uu, 1)
    line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 0.6pt + g(90), dash: "dashed")
  }
  // 外框（粗黑）
  line(P(bl.at(0), bl.at(1)), P(br.at(0), br.at(1)), P(fr.at(0), fr.at(1)), P(fl.at(0), fl.at(1)),
    close: true, stroke: 2.4pt + black)
  // 左缘 450/650/850 标签
  for (k, lab) in ((0.12, "450"), (0.48, "650"), (0.84, "850")) {
    let pt = bil(planeB, 0, k)
    content(P(pt.at(0) - 4, pt.at(1)), anchor: "east", text(size: 7.4pt)[#lab])
  }
  content(P(213, 236), anchor: "center", text(size: 7.6pt)[时变活跃集合])
  // 活跃细胞群：沿 v≈0.34–0.66 的密集小圆圈（用正弦抖动做确定性伪随机）
  let xs = range(68).map(i => 0.04 + i * 0.0138)
  for (row, v0) in ((0, 0.34), (1, 0.42), (2, 0.50), (3, 0.58), (4, 0.66)) {
    for (i, uu) in xs.enumerate() {
      let jitter = 0.012 * calc.sin(i * 2.7 + row * 1.9)
      let vv = v0 + jitter
      let pt = bil(planeB, uu, vv)
      // 中央区域更密更突出
      let c = 1 - calc.abs(uu - 0.45) * 1.4
      let rr = (0.8 + 0.6 * calc.max(0, c)) * u
      circle(P(pt.at(0), pt.at(1)), radius: rr, fill: white, stroke: 0.55pt + g(55))
    }
  }
  // 前缘三角刻度与标签
  for (k, uu) in (0.15, 0.33, 0.53, 0.66, 0.82, 0.95).enumerate() {
    let pt = bil(planeB, uu, 1)
    tri-down(pt.at(0), pt.at(1) + 1, s: 4.5)
    content(P(pt.at(0) + 6, 302), anchor: "north", text(size: 8pt)[#labels.at(k)])
  }

  // 从活跃群向下到调谐曲线峰顶的竖直点线
  line(P(185, 255), P(185, 371), stroke: 1.4pt + black, dash: "dotted")

  // ═══════════ 面板 C ═══════════
  content(P(2, 339), anchor: "north-west", text(size: 9.5pt)[C])
  let planeC = ((25, 400), (332, 405), (360, 470), (62, 472))
  let (cbl, cbr, cfr, cfl) = planeC
  // 外框
  line(P(cbl.at(0), cbl.at(1)), P(cbr.at(0), cbr.at(1)), P(cfr.at(0), cfr.at(1)), P(cfl.at(0), cfl.at(1)),
    close: true, stroke: 2.4pt + black)
  // 横向虚线网格（450/650/850）
  for (vv, lab) in ((0.16, "450"), (0.50, "650"), (0.84, "850")) {
    let a = bil(planeC, 0, vv)
    let b = bil(planeC, 1, vv)
    line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 0.7pt + g(50), dash: "dashed")
    content(P(a.at(0) - 4, a.at(1)), anchor: "east", text(size: 7.4pt)[#lab])
  }
  // 纵向斜虚线
  let cus = (0.09, 0.25, 0.40, 0.58, 0.74, 0.91)
  for uu in cus {
    let a = bil(planeC, uu, 0)
    let b = bil(planeC, uu, 1)
    line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 0.6pt + g(90), dash: "dashed")
  }
  // 前缘标签
  for (k, uu) in cus.enumerate() {
    let pt = bil(planeC, uu, 1)
    content(P(pt.at(0) + 4, 482), anchor: "north", text(size: 8pt)[#labels.at(k)])
  }

  // 调谐曲线（钟形，竖直灰度渐变填充：顶部深、底部浅）
  let apex = 371
  let base = 448
  let cx = 185
  let sig = 42
  let n = 24
  for i in range(n) {
    let t0 = i / n
    let t1 = (i + 1) / n
    // 水平切片宽度按高斯曲线确定
    let w0 = sig * calc.sqrt(-2 * calc.ln(0.02 + t0 * 0.98)) * 0.36
    let w1 = sig * calc.sqrt(-2 * calc.ln(0.02 + t1 * 0.98)) * 0.36
    let y0 = apex + (base - apex) * t0
    let y1 = apex + (base - apex) * t1
    line(P(cx - w0, y0), P(cx + w0, y0), P(cx + w1, y1), P(cx - w1, y1), close: true,
      fill: g(30 + 210 * t0), stroke: none)
  }

  // 说明文字
  content(P(205, 352), anchor: "north-west", text(size: 7.4pt)[间隔/序列顺序])
  content(P(205, 368), anchor: "north-west", text(size: 7.4pt)[活跃集合中细胞的])
  content(P(205, 384), anchor: "north-west", text(size: 7.4pt)[调谐曲线])

  // ═══════════ 右侧层级箭头 ═══════════
  // 竖直条与箭头
  for i in range(30) {
    let t0 = i / 29
    let y0 = 458 - 430 * t0
    let y1 = 458 - 430 * ((i + 1) / 29)
    rect(P(423, y1), P(433, y0), fill: g(195 - 60 * t0), stroke: none)
  }
  // 箭头头部
  line(P(417, 34), P(428, 14), P(439, 34), close: true, fill: g(135), stroke: none)
  content(P(444, 280), anchor: "center", angle: 90deg, text(size: 8pt)[表征层级])
})
