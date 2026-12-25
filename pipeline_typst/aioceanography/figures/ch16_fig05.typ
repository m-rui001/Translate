// =====================================================================
// 图 ch16_fig05 —— 多尺度特征金字塔预测结构（自顶向下融合）
// 原图 924×604：左/右上为三层特征图（深青=高层，浅蓝=中层，灰=底层），
// 各层输出 预测；虚线放大展示融合单元：2× up 与 1×1 Conv 相加
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 604
#let wcm = 13.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let teal = rgb("#3a8a9a")
#let lightblue = rgb("#b8d8e8")
#let grayf = rgb("#d0d0d0")
#let band-bg = rgb("#b8d8e4")

// 三层特征图堆叠：从后往前画（灰→浅蓝→深青）
#let feature-stack(x0, y0, pw, ph, 标签s) = {
  // 底层灰（最大，最前）
  poly(((x0, y0 + ph * 0.34), (x0 + pw * 0.9, y0 + ph * 0.30), (x0 + pw * 0.9, y0 + ph), (x0, y0 + ph)), fill: grayf, stroke: rgb("#444444"))
  // 中层浅蓝
  poly(((x0 + pw * 0.1, y0 + ph * 0.14), (x0 + pw, y0 + ph * 0.10), (x0 + pw * 0.9, y0 + ph * 0.80), (x0 + pw * 0.1, y0 + ph * 0.84)), fill: lightblue, stroke: rgb("#444444"))
  // 高层深青
  poly(((x0 + pw * 0.22, y0), (x0 + pw * 0.94, y0 - ph * 0.02), (x0 + pw * 0.96, y0 + ph * 0.42), (x0 + pw * 0.26, y0 + ph * 0.46)), fill: teal, stroke: rgb("#2a5a6a"))
  // 层编号圆圈（在左侧两幅图中有）
  if 标签s {
    circ(x0 + pw * 0.52, y0 + ph * 0.28, 11, fill: white, stroke: 0.8pt)
    txt(x0 + pw * 0.52, y0 + ph * 0.28, [1], size: 9pt)
    circ(x0 + pw * 0.72, y0 + ph * 0.36, 11, fill: white, stroke: 0.8pt)
    txt(x0 + pw * 0.72, y0 + ph * 0.36, [2], size: 9pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧第 1 组（原始金字塔） =================
  // 底部实拍卫星图（绿色纹理块，左倾）
  let gx0 = 36; let gy0 = 380; let gw = 240; let gh = 190
  poly(((gx0, gy0), (gx0 + gw, gy0 - 26), (gx0 + gw, gy0 + gh - 26), (gx0, gy0 + gh)), fill: rgb("#245a34"), stroke: rgb("#1a3a24"))
  // 绿色植被纹理斑点
  for i in range(160) {
    let r1 = calc.rem(i * 37 + 11, 1000) / 1000
    let r2 = calc.rem(i * 91 + 7, 1000) / 1000
    let px = gx0 + gw * r1
    let py = gy0 + gh * r2 - 26 * r1
    let s = 14 + calc.rem(i, 4) * 6
    ell(px, py, s, s * 0.6, fill: if calc.rem(i, 3) == 0 { rgb("#4a8a4a") } else { rgb("#1a4a28") }, stroke: none)
  }
  // 特征堆叠 1（左）
  feature-stack(96, 30, 252, 330, false)
  // 从实拍图向上箭头：三层
  arr((126, 430), (150, 392), stroke: 1.4pt, scale: 0.55)
  arr((160, 400), (186, 340), stroke: 1.4pt, scale: 0.55)
  arr((206, 360), (226, 270), stroke: 1.4pt, scale: 0.55)

  // ================= 右侧第 2 组（融合后金字塔） =================
  feature-stack(488, 30, 252, 330, true)
  // 三层向右 预测 箭头
  arr((700, 76), (808, 76), stroke: 1.2pt, scale: 0.55)
  txt(822, 76, [预测], size: 10pt, anchor: "west")
  arr((718, 120), (808, 120), stroke: 1.2pt, scale: 0.55)
  txt(822, 120, [预测], size: 10pt, anchor: "west")
  arr((658, 164), (808, 164), stroke: 1.2pt, scale: 0.55)
  txt(822, 164, [预测], size: 10pt, anchor: "west")

  // 左侧 → 右侧 横向连接（三条）
  ln(((350, 86), (404, 86), (404, 120), (486, 120)), stroke: 1.2pt)
  arr((480, 120), (488, 120), stroke: 1.2pt, scale: 0.55)
  ln(((372, 140), (430, 140), (430, 170), (560, 170)), stroke: 1.2pt)
  arr((554, 170), (560, 170), stroke: 1.2pt, scale: 0.55)
  ln(((384, 240), (456, 240), (456, 196), (600, 196)), stroke: 1.2pt)
  arr((594, 196), (600, 196), stroke: 1.2pt, scale: 0.55)
  // 中间编号 3 圆圈
  circ(408, 186, 13, fill: white, stroke: 0.8pt)
  txt(408, 186, [3], size: 10pt)

  // ================= 下方：融合单元放大（虚线连接） =================
  // 从右侧底层小框引虚线到放大框
  let bx0 = 606; let by0 = 196
  rect(bx0, by0, bx0 + 56, by0 + 54, fill: none, stroke: (paint: rgb("#444444"), thickness: 1.0pt, dash: "dashed"))
  // 放大框（浅蓝大矩形）
  let zx0 = 460; let zy0 = 386; let zw = 420; let zh = 190
  ln(((bx0, by0 + 54), (zx0 + 40, zy0)), stroke: (paint: rgb("#555555"), thickness: 0.9pt), dash: "dashed")
  ln(((bx0 + 56, by0 + 54), (zx0 + zw - 40, zy0)), stroke: (paint: rgb("#555555"), thickness: 0.9pt), dash: "dashed")
  rect(zx0, zy0, zx0 + zw, zy0 + zh, fill: band-bg, stroke: rgb("#444444"))
  // 上输入箭头
  arr((zx0 + zw * 0.68, zy0 - 36), (zx0 + zw * 0.68, zy0 + 28), stroke: 1.2pt, scale: 0.55)
  // 2× up 框
  rect(zx0 + zw * 0.52, zy0 + 28, zx0 + zw * 0.86, zy0 + 66, fill: band-bg, stroke: rgb("#444444"))
  txt(zx0 + zw * 0.69, zy0 + 47, [$2 times$ up], size: 11pt)
  // 向下箭头到 ⊕
  arr((zx0 + zw * 0.68, zy0 + 66), (zx0 + zw * 0.68, zy0 + 128), stroke: 1.2pt, scale: 0.55)
  circ(zx0 + zw * 0.68, zy0 + 140, 16, fill: band-bg, stroke: rgb("#444444"))
  txt(zx0 + zw * 0.68, zy0 + 140, [$+$], size: 16pt)
  // 左输入 → 1×1 Conv
  arr((zx0 - 36, zy0 + 140), (zx0 + zw * 0.10, zy0 + 140), stroke: 1.2pt, scale: 0.55)
  rect(zx0 + zw * 0.10, zy0 + 120, zx0 + zw * 0.40, zy0 + 160, fill: band-bg, stroke: rgb("#444444"))
  txt(zx0 + zw * 0.25, zy0 + 140, [$1 times 1$ Conv], size: 10pt)
  // 1×1 Conv → ⊕
  arr((zx0 + zw * 0.40, zy0 + 140), (zx0 + zw * 0.52, zy0 + 140), stroke: 1.2pt, scale: 0.55)
  // 输出向下
  arr((zx0 + zw * 0.68, zy0 + 156), (zx0 + zw * 0.68, zy0 + zh + 30), stroke: 1.2pt, scale: 0.55)
})
