// =====================================================================
// 图 ch12_fig07 —— 不同模型海冰分割结果对比（VV/VH/入射角 + 6 个模型）
// 原图 924×775：3×3 面板，斜置 SAR 条带（a~c 输入，d~i 二值分割图），
// 红框标出 DAU-Net 显著优于 DenseNetFCN 与 U-Net 的区域
// 注：SAR 灰度纹理与二值海冰分布以矢量纹理/斑块近似重绘
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 775
#let wcm = 13.5
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt, lang: "zh", region: "cn")

#let rnd(state) = calc.rem(state * 1103515245 + 12345, 2147483648)

// 画一个带坐标框的面板：内容为斜置四边形条带
#let panel-frame(x0, y0, pw, ph) = {
  rect(x0, y0, x0 + pw, y0 + ph, fill: white, stroke: 0.6pt)
  // 经度刻度（顶部）
  for i in range(7) {
    let x = x0 + 14 + i * (pw - 28) / 6
    ln(((x, y0), (x, y0 + 4)), stroke: 0.4pt)
    txt(x, y0 - 2, [17#(30 - i * 3)°W], size: 4.8pt)
    txt(x, y0 + ph + 6, [17#(30 - i * 3)°W], size: 4.8pt)
  }
  // 纬度刻度（左右）
  for i in range(5) {
    let y = y0 + ph - 10 - i * (ph - 20) / 4
    ln(((x0, y), (x0 + 4, y)), stroke: 0.4pt)
    ln(((x0 + pw - 4, y), (x0 + pw, y)), stroke: 0.4pt)
    txt(x0 - 3, y, [6#(i + 3)°N], size: 4.8pt, anchor: "east")
    txt(x0 + pw + 3, y, [6#(i + 3)°N], size: 4.8pt, anchor: "west")
  }
}

// SAR 灰度条带（旋转变形后的平行四边形条带），kind=gray 灰度 / 0..3 二值模式
#let swath(x0, y0, pw, ph, kind, model) = {
  // 四角：斜置条带（左上高、右下低的平行四边形）
  let A = (x0 + pw * 0.14, y0 + ph * 0.10)
  let B = (x0 + pw * 0.86, y0 + ph * 0.22)
  let Cc = (x0 + pw * 0.76, y0 + ph * 0.88)
  let D = (x0 + pw * 0.10, y0 + ph * 0.72)
  if kind == "灰色" {
    poly((A, B, Cc, D), fill: rgb("#6a6a6a"), stroke: 0.5pt)
    // 左下半暗区、右上亮纹理
    poly(((A.at(0), A.at(1) + ph * 0.34), (B.at(0), B.at(1) + ph * 0.26), (Cc.at(0), Cc.at(1)), (D.at(0), D.at(1))), fill: rgb("#3a3a3a"), stroke: none)
    // 亮纹理白斑（右上）
    for i in range(260) {
      let r1 = rnd(i * 7 + 13)
      let r2 = rnd(r1 + 17)
      let uu = 0.3 + calc.rem(r1, 1000) / 1000 * 0.66
      let vv = 0.08 + calc.rem(r2, 1000) / 1000 * 0.5
      let px = x0 + pw * (0.14 + 0.72 * uu - 0.04 * vv)
      let py = y0 + ph * (0.10 + 0.12 * uu + 0.66 * vv)
      ell(px, py, 4.5, 3.2, fill: rgb("#d0d0d0"), stroke: none)
    }
  } else if kind == "角度" {
    // 入射角渐变（左白右黑）
    let n = 20
    for i in range(n) {
      let t = i / (n - 1)
      let g = 1 - t
      poly((
        (x0 + pw * 0.14 + t * pw * 0.72, y0 + ph * 0.10 + t * ph * 0.12),
        (x0 + pw * 0.14 + (i + 1) / n * pw * 0.72, y0 + ph * 0.10 + (i + 1) / n * ph * 0.12),
        (x0 + pw * 0.10 + (i + 1) / n * pw * 0.72, y0 + ph * 0.72 - (i + 1) / n * ph * 0.12),
        (x0 + pw * 0.10 + t * pw * 0.72, y0 + ph * 0.72 - t * ph * 0.12),
      ), fill: rgb(g * 100%, g * 100%, g * 100%), stroke: none)
    }
  } else {
    // 二值图：黑=水，白=海冰；mode 控制上半部分海冰比例
    poly((A, B, Cc, D), fill: black, stroke: 0.5pt)
    // 条带内上半部分绘制白色海冰斑块
    let cover = if kind == 0 { 0.42 } else if kind == 1 { 0.50 } else if kind == 2 { 0.46 } else if kind == 3 { 0.44 } else if kind == 4 { 0.48 } else { 0.52 }
    for i in range(620) {
      let r1 = rnd(i * 5 + 11 + model * 53)
      let r2 = rnd(r1 + 7)
      let uu = calc.rem(r1, 1000) / 1000
      let vv = calc.rem(r2, 1000) / 1000
      // 海冰区在条带上半部，边界随 uu 起伏
      let boundary = cover + 0.08 * calc.sin(uu * 9) + 0.05 * calc.sin(uu * 23)
      if vv < boundary {
        let px = x0 + pw * (0.14 + 0.72 * uu - 0.04 * vv)
        let py = y0 + ph * (0.10 + 0.12 * uu + 0.66 * vv)
        let s = 3.6 + calc.rem(r2, 4)
        ell(px, py, s, s * 0.75, fill: white, stroke: none)
      }
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let pw = 286
  let ph = 190
  let gx = (16, 318, 620)
  let gy = (20, 268, 516)
  // 面板标签
  let 标签s = (
    "a VV", "b VH", "c 入射角",
    "d CNN$_(wing)$", "e DenseNet$_(FCN)$", "f U-Net",
    "g DAU-Net$_(CAM)$", "h DAU-Net$_(PAM)$", "i DAU-Net",
  )
  let kinds = ("灰色", "灰色", "角度", 0, 1, 2, 3, 4, 5)
  for idx in range(9) {
    let r = calc.floor(idx / 3)
    let c = calc.rem(idx, 3)
    let x = gx.at(c)
    let y = gy.at(r)
    panel-frame(x, y, pw, ph)
    swath(x, y, pw, ph, kinds.at(idx), idx)
    txt(x + pw / 2, y + ph + 20, 标签s.at(idx), size: 9pt)
  }
  // 红框（面板 e/f 中，突出 DAU-Net 优势区域）
  for c in (1, 2) {
    let x = gx.at(c) + pw * 0.46
    let y = gy.at(1) + ph * 0.16
    rect(x, y, x + pw * 0.38, y + ph * 0.5, fill: none, stroke: (paint: rgb("#d02020"), thickness: 0.9pt))
  }
  let x = gx.at(2) + pw * 0.46
  let y = gy.at(2) + ph * 0.16
  rect(x, y, x + pw * 0.38, y + ph * 0.5, fill: none, stroke: (paint: rgb("#d02020"), thickness: 0.9pt))

  // 底部图例
  let ly = 748
  rect(220, ly - 10, 260, ly + 8, fill: white, stroke: 0.7pt)
  txt(265, ly, [海冰], size: 8pt, anchor: "west")
  rect(360, ly - 10, 400, ly + 8, fill: black, stroke: 0.7pt)
  txt(405, ly, [水体], size: 8pt, anchor: "west")
  rect(484, ly - 10, 524, ly + 8, fill: white, stroke: (paint: rgb("#d02020"), thickness: 0.9pt))
  txt(530, ly, [DAU-Net 显著优于 DenseNetFCN 和 U-Net 的区域。], size: 8pt, anchor: "west")
})
