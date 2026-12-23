// =====================================================================
// 图 4.91 —— 三种纳米/微米结构的透射电镜（TEM）形貌示意（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_91.png（925×272 px）
// 内容：三幅并列的灰度显微照片，由矢量图形近似重绘：
//   (a) 针状/棒状纳米晶体（浅灰渐变背景）；
//   (b) 团聚成链状的无定形纳米颗粒（浅灰背景）；
//   (c) 分散的球形纳米颗粒（中灰背景）。
// 每幅右下角有白色标尺条，左上角有圆圈斜体分图标签 (a)(b)(c)。
// 坐标：沿用原图像素坐标（左上原点，y 向下），P(x, y) 换算到画布 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let u = 20 / 925
#set page(width: 20cm, height: 272 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// ------------------------- 调色板（取样自原图灰度） -------------------------
#let c-bg     = rgb("#FFFFFF")
#let c-ink    = rgb("#1E1E1E")
#let c-panel-a0 = rgb("#9FA0A8")   // (a) 左上浅灰
#let c-panel-a1 = rgb("#5F606A")   // (a) 右下深灰
#let c-panel-b0 = rgb("#D2D3D4")   // (b) 亮背景
#let c-panel-b1 = rgb("#B4B6B7")
#let c-panel-c0 = rgb("#585D5F")   // (c) 中灰背景（取自原图样本中值）
#let c-panel-c1 = rgb("#494E50")
#let c-rod     = rgb("#383A42")     // 棒状晶体
#let c-rod-hi  = rgb("#4B4D56")     // 棒边缘的浅色反衬
#let c-blob    = rgb("#8E9193")     // (b) 团聚体外围浅灰
#let c-blob-dk = rgb("#4A4D50")     // (b) 团聚体中心深色
#let c-sphere  = rgb("#2C3032")     // (c) 球形颗粒

// ------------------------- 图形辅助 -------------------------
// 圆形分图标签：(cx,cy) 圆心，r 半径，lab 斜体字母
#let badge(cx, cy, lab) = {
  draw.circle(P(cx, cy), radius: 17 * u, fill: c-bg, stroke: (paint: c-ink, thickness: 1pt))
  draw.content(P(cx, cy), anchor: "center",
    text(font: ("Times New Roman", "Arial"), style: "italic", weight: "bold", size: 11pt, fill: c-ink, lab))
}

// 白色标尺条
#let scalebar(x0, x1, yc) = {
  draw.rect(P(x0, yc - 3.5), P(x1, yc + 3.5), fill: c-bg, stroke: none)
}

// 棒状晶体：用带圆头粗线绘制一根棒（可加一条浅色伴随线表现立体感）
#let rod(x1, y1, x2, y2, w: 5, col: c-rod) = {
  draw.line(P(x1, y1), P(x2, y2),
    stroke: (paint: col.transparentize(10%), thickness: w * u, cap: "round", join: "round"))
}

// 团聚体颗粒：一个不规则团块 = 浅灰大圆 + 若干深色小圆
#let blob(x, y, r, dark: true) = {
  draw.circle(P(x, y), radius: r * u, fill: c-blob.transparentize(35%), stroke: none)
  if dark {
    draw.circle(P(x + r * 0.15, y - r * 0.1), radius: r * 0.45 * u,
      fill: c-blob-dk.transparentize(20%), stroke: none)
  }
}

// 球形颗粒：深色球 + 左侧略亮的边缘高光
#let sphere(x, y, r) = {
  draw.circle(P(x, y), radius: (r + 1.5) * u, fill: c-panel-c1.transparentize(50%), stroke: none)
  draw.circle(P(x, y), radius: r * u, fill: c-sphere.transparentize(8%), stroke: none)
  draw.circle(P(x - r * 0.25, y - r * 0.2), radius: r * 0.18 * u,
    fill: rgb("#6D7074").transparentize(40%), stroke: none)
}

#canvas({
  // 固定画布边界
  draw.rect(P(0, 0), P(925, 272), fill: c-bg, stroke: none)

  // ===================================================================
  // 面板 (a)：针状/棒状纳米晶体
  // 面板范围 x = 88..300, y = 18..259
  // ===================================================================
  let ax0 = 88
  let ax1 = 300
  let ay0 = 18
  let ay1 = 259
  // 背景：用 40 条细水平灰带平滑模拟左上亮、右下暗的渐变（避免明显条带）
  let a-c0 = (98, 99, 108)
  let a-c1 = (87, 88, 97)
  let nstrip = 40
  let sh = (ay1 - ay0) / nstrip
  for i in range(0, nstrip) {
    let t = i / (nstrip - 1)
    let col = rgb(
      int(calc.round(a-c0.at(0) * (1 - t) + a-c1.at(0) * t)),
      int(calc.round(a-c0.at(1) * (1 - t) + a-c1.at(1) * t)),
      int(calc.round(a-c0.at(2) * (1 - t) + a-c1.at(2) * t)),
    )
    // 多画 0.6 px 重叠，消除相邻色带间的抗锯齿白缝
    draw.rect(P(ax0, ay0 + i * sh), P(ax1, ay0 + (i + 1) * sh + 0.6), fill: col, stroke: none)
  }
  // 棒状晶体：按原图位置逐根摆放（细棒用半透明深灰）
  let rods = (
    // 左上方斜棒
    (170, 22, 132, 84, 4), (166, 28, 128, 90, 3),
    // 顶部中央的小棒束（放射状）
    (218, 16, 205, 98, 4.5), (224, 16, 238, 95, 3.5),
    (232, 20, 252, 86, 3), (212, 24, 196, 92, 3),
    (238, 26, 262, 76, 3), (250, 24, 280, 52, 3),
    (258, 28, 283, 68, 2.5), (204, 30, 186, 88, 2.5),
    // 右侧斜向长棒
    (340, 62, 110, 232, 6), (350, 78, 150, 222, 5.5),
    (335, 96, 130, 228, 5), (326, 112, 185, 214, 5),
    (360, 92, 210, 182, 5.5), (300, 128, 202, 192, 4.5),
    (290, 142, 220, 206, 4.5), (262, 108, 254, 150, 4),
    // 下方与边缘短棒
    (260, 180, 188, 246, 4), (292, 152, 222, 222, 4),
    (212, 208, 196, 250, 3.2), (232, 192, 206, 232, 3.2),
    (220, 126, 256, 104, 3), (320, 140, 246, 196, 4),
    (305, 168, 238, 216, 3.5),
  )
  // 将棒坐标线性压缩到面板内（横向 0.70 倍、纵向保持），确保不越出照片边界
  let fitx(x) = calc.min(299, calc.max(89, 88 + (x - 88) * 0.70))
  let fity(y) = calc.min(258, calc.max(19, 18 + (y - 18) * 0.98))
  for r in rods {
    let (x1, y1, x2, y2, w) = r
    rod(fitx(x1) + 1.5, fity(y1) + 1.5, fitx(x2) + 1.5, fity(y2) + 1.5, w: w * 0.8, col: c-rod-hi)
    rod(fitx(x1), fity(y1), fitx(x2), fity(y2), w: w, col: c-rod)
  }
  // 面板描边
  draw.rect(P(ax0, ay0), P(ax1, ay1), fill: none, stroke: (paint: rgb("#44454B"), thickness: 0.8pt))
  // 标尺与标签
  scalebar(265, 286, 245)
  badge(ax0 - 58, 30, [a])

  // ===================================================================
  // 面板 (b)：链状团聚的无定形纳米颗粒
  // 面板范围 x = 393..607, y = 18..258
  // ===================================================================
  let bx0 = 393
  let bx1 = 607
  let by0 = 18
  let by1 = 258
  // 背景：用 40 条细水平灰带平滑模拟浅灰渐变（避免明显条带）
  let b-c0 = (170, 173, 174)
  let b-c1 = (160, 163, 165)
  let nstrip = 40
  let sh = (by1 - by0) / nstrip
  for i in range(0, nstrip) {
    let t = i / (nstrip - 1)
    let col = rgb(
      int(calc.round(b-c0.at(0) * (1 - t) + b-c1.at(0) * t)),
      int(calc.round(b-c0.at(1) * (1 - t) + b-c1.at(1) * t)),
      int(calc.round(b-c0.at(2) * (1 - t) + b-c1.at(2) * t)),
    )
    // 多画 0.6 px 重叠，消除相邻色带间的抗锯齿白缝
    draw.rect(P(bx0, by0 + i * sh), P(bx1, by0 + (i + 1) * sh + 0.6), fill: col, stroke: none)
  }

  // 团聚链：沿两条分支逐点堆放团块（坐标按原图相对位置取定）
  // 分支 1：从左上 (405,42) → 中部 (455,108) → 右下 (545,238)
  let chain1 = (
    (400, 36, 11), (412, 30, 10), (424, 34, 9), (418, 48, 10), (408, 56, 8),
    (432, 52, 10), (442, 62, 9), (430, 72, 9), (424, 84, 8), (438, 86, 8),
    (446, 96, 10), (456, 104, 11), (466, 110, 9), (452, 116, 8),
    (440, 100, 8), (434, 112, 8), (444, 126, 9), (456, 130, 9),
    (468, 122, 10), (478, 132, 8), (490, 136, 9), (500, 146, 10),
    (508, 158, 9), (514, 170, 10), (520, 184, 9), (526, 196, 10),
    (532, 208, 9), (540, 220, 10), (548, 232, 9), (556, 240, 8),
    (462, 118, 7), (476, 124, 7), (488, 146, 7), (502, 162, 8),
    (510, 176, 7), (518, 192, 8), (528, 204, 8), (536, 216, 8),
    (544, 226, 8), (552, 236, 7),
  )
  // 分支 2：自中部向左下回卷 (455,108) → (405,150) → (440,200)
  let chain2 = (
    (448, 120, 8), (436, 128, 8), (424, 134, 9), (412, 140, 9),
    (404, 152, 9), (416, 160, 8), (428, 156, 9), (438, 164, 9),
    (446, 174, 9), (436, 184, 8), (448, 190, 9), (460, 198, 8),
    (468, 208, 8), (478, 218, 8), (488, 228, 7), (496, 238, 7),
    (410, 166, 7), (424, 172, 7), (438, 178, 7),
  )
  // 右上角独立小团聚簇
  let cluster3 = (
    (566, 28, 9), (580, 34, 10), (594, 30, 8), (600, 42, 8),
    (588, 46, 9), (574, 44, 8), (562, 40, 7), (596, 54, 7),
    (580, 56, 7),
  )
  // 先画浅灰大团块，再画深色核心，形成层次感
  for grp in (chain1, chain2, cluster3) {
    for p in grp {
      let (x, y, r) = p
      draw.circle(P(x, y), radius: r * u, fill: c-blob.transparentize(38%), stroke: none)
    }
  }
  for grp in (chain1, chain2, cluster3) {
    for (i, p) in grp.enumerate() {
      let (x, y, r) = p
      // 仅部分团块带深色核心（原图中深色核心散布在链节处）
      if calc.rem(i, 3) == 0 or calc.rem(i, 7) == 1 {
        draw.circle(P(x + r * 0.2, y - r * 0.15), radius: r * 0.5 * u,
          fill: c-blob-dk.transparentize(15%), stroke: none)
      }
      // 细小的触须状突起
      if calc.rem(i, 4) == 0 {
        draw.circle(P(x + r * 1.15, y + r * 0.6), radius: r * 0.32 * u,
          fill: c-blob.transparentize(30%), stroke: none)
      }
    }
  }
  // 面板描边
  draw.rect(P(bx0, by0), P(bx1, by1), fill: none, stroke: (paint: rgb("#77797A"), thickness: 0.8pt))
  scalebar(554, 600, 244)
  badge(bx0 - 58, 30, [b])

  // ===================================================================
  // 面板 (c)：分散的球形纳米颗粒
  // 面板范围 x = 700..912, y = 18..258
  // ===================================================================
  let cx0 = 700
  let cx1 = 912
  let cy0 = 18
  let cy1 = 258
  // 背景：中灰，中心略亮的径向感（多层半透明大圆模拟）
  draw.rect(P(cx0, cy0), P(cx1, cy1), fill: c-panel-c0, stroke: none)
  for i in range(0, 5) {
    let t = i / 4
    draw.circle(P((cx0 + cx1) / 2, (cy0 + cy1) / 2), radius: (90 - i * 16) * u,
      fill: rgb("#626769").transparentize(80% + t * 10%), stroke: none)
  }
  // 细微的颗粒状背景纹理（规则稀疏散点，模拟非晶碳膜噪声）
  for ix in range(0, 26) {
    for iy in range(0, 28) {
      let x = cx0 + 6 + ix * 8.1 + calc.rem(iy * 37, 5)
      let y = cy0 + 6 + iy * 8.6 + calc.rem(ix * 23, 5)
      if x < cx1 - 2 and y < cy1 - 2 {
        draw.circle(P(x, y), radius: 1.1 * u,
          fill: if calc.rem(ix + iy, 2) == 0 { rgb("#7E8284").transparentize(55%) } else { rgb("#44484A").transparentize(55%) },
          stroke: none)
      }
    }
  }
  // 球形颗粒（按原图大致位置与大小）
  let balls = (
    (733, 43, 8.5), (760, 34, 9), (800, 42, 8), (808, 72, 8.5),
    (797, 90, 8), (737, 92, 8), (828, 80, 9), (862, 74, 8.5),
    (858, 94, 8.5), (854, 122, 8), (722, 142, 8), (787, 142, 8.5),
    (872, 188, 9), (732, 214, 9), (740, 232, 9), (765, 208, 8),
    (768, 228, 8), (812, 249, 8), (812, 232, 8), (823, 247, 8),
    (833, 249, 8), (841, 247, 8), (848, 232, 8), (828, 216, 8),
    (888, 202, 9), (808, 160, 8.5), (786, 112, 8),
  )
  for b in balls {
    let (x, y, r) = b
    sphere(x, y, r)
  }
  // 面板描边
  draw.rect(P(cx0, cy0), P(cx1, cy1), fill: none, stroke: (paint: rgb("#55575A"), thickness: 0.8pt))
  scalebar(861, 907, 244)
  badge(cx0 - 58, 30, [c])
})
