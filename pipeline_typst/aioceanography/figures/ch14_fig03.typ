// =====================================================================
// 图 ch14_fig03 —— 基于 Sentinel-1 SAR 与 U-Net 的海岸线/水边线提取网络
// 原图 923×364：输入（SAR 图像）→ 收缩路径（编码器 5 级）→
// 扩张路径（解码器 5 级，含 复制与裁剪 跳跃连接）→ 输出（水边线）
// 损失函数：α-balanced Cross-entropy；图例：Conv3x3 / 复制与裁剪 / Max Pool3x2 /
// Up-Conv 2x2 / Conv 1x1 Sigmoid
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 923
#let H = 364
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6pt, lang: "zh", region: "cn")

// 立体特征块
#let f模块(x0, y0, w, h, fillc, d: 6) = {
  // 顶面
  poly(((x0, y0), (x0 + d, y0 - d), (x0 + w + d, y0 - d), (x0 + w, y0)), fill: rgb("#b8b890"), stroke: none)
  // 右侧面
  poly(((x0 + w, y0), (x0 + w + d, y0 - d), (x0 + w + d, y0 + h - d), (x0 + w, y0 + h)), fill: rgb("#a8a878"), stroke: none)
  rect(x0, y0, x0 + w, y0 + h, fill: fillc, stroke: rgb("#8a8a60"))
}

// 网络块（浅黄）与箭头
#let conv模块(x0, y0, x1, y1, d: 5) = f模块(x0, y0, x1 - x0, y1 - y0, rgb("#f0f0b8"), d: d)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 标题 =================
  txt(36, 24, [输入], size: 13pt, weight: "bold")
  txt(830, 24, [输出], size: 13pt, weight: "bold")

  // ================= 左侧 SAR 输入（两幅灰度斜置图） =================
  let sw = (A, B, C, D, seed) => {
    poly((A, B, C, D), fill: rgb("#5a5a5a"), stroke: 0.5pt)
    for i in range(140) {
      let r1 = calc.rem(i * 7 + seed, 1000) / 1000
      let r2 = calc.rem(i * 13 + seed * 3, 1000) / 1000
      let px = A.at(0) + (B.at(0) - A.at(0)) * r1 * 0.9 + (D.at(0) - A.at(0)) * r2 * 0.9
      let py = A.at(1) + (B.at(1) - A.at(1)) * r1 * 0.9 + (D.at(1) - A.at(1)) * r2 * 0.9
      let s = 2.2 + calc.rem(i, 4)
      ell(px, py, s, s * 0.8, fill: if calc.rem(i, 5) < 2 { rgb("#c8c8c8") } else { rgb("#3a3a3a") }, stroke: none)
    }
  }
  sw((14, 66), (108, 46), (86, 74), (26, 196), 3)
  sw((70, 84), (160, 62), (138, 88), (76, 204), 7)
  txt(92, 300, [Sentinel-1 SAR 图像], size: 10.5pt, weight: "bold")

  // 输入 → 网络
  arr((166, 130), (206, 130), stroke: 2.5pt, fill: rgb("#d05020"), scale: 0.75)

  // ================= 收缩路径（编码器） =================
  txt(340, 72, [收缩路径], size: 12pt, fill: rgb("#a8a8a8"))
  // 五级编码：逐级下移
  let enc = (
    (214, 52, 244, 112),
    (262, 92, 292, 152),
    (354, 130, 386, 186),
    (446, 168, 478, 222),
    (540, 204, 572, 254),
  )
  for e in enc {
    conv模块(e.at(0), e.at(1), e.at(2), e.at(3))
    // 块内数字（通道数）
  }
  txt(229, 44, [1], size: 5.5pt)
  txt(254, 50, [64], size: 5.5pt)
  txt(276, 86, [64], size: 5.5pt)
  txt(300, 92, [128], size: 5.5pt)
  txt(370, 124, [128], size: 5.5pt)
  txt(394, 130, [256], size: 5.5pt)
  txt(464, 162, [256], size: 5.5pt)
  txt(488, 168, [512], size: 5.5pt)
  txt(556, 198, [512], size: 5.5pt)
  txt(580, 204, [1024], size: 5.5pt)
  // 通道数旋转标注
  let v标签s = ((236, 212, "1"), (284, 262, "64"), (376, 354, "128"), (468, 446, "256"), (562, 540, "512"))
  // 下采样 Max Pool 箭头（橙色）
  let orange = rgb("#e06020")
  arr((236, 116), (252, 158), stroke: 2.2pt, fill: orange, scale: 0.65)
  arr((292, 160), (344, 196), stroke: 2.2pt, fill: orange, scale: 0.65)
  arr((386, 198), (436, 232), stroke: 2.2pt, fill: orange, scale: 0.65)
  arr((478, 230), (528, 262), stroke: 2.2pt, fill: orange, scale: 0.65)
  // 水平绿色 Conv 箭头（同一级）
  let green = rgb("#2a9a4a")
  arr((250, 84), (296, 84), stroke: 2pt, fill: green, scale: 0.6)
  arr((300, 122), (348, 122), stroke: 2pt, fill: green, scale: 0.6)
  arr((392, 160), (440, 160), stroke: 2pt, fill: green, scale: 0.6)
  arr((484, 196), (534, 196), stroke: 2pt, fill: green, scale: 0.6)

  // ================= 底部瓶颈 =================
  conv模块(630, 238, 676, 282)
  txt(653, 260, [1024], size: 5.5pt)
  txt(628, 230, [1024], size: 5.5pt)
  arr((578, 242), (620, 260), stroke: 2.2pt, fill: orange, scale: 0.65)
  // 瓶颈上方蓝色 Up-Conv 箭头
  let blue = rgb("#306fc0")
  arr((655, 232), (632, 232), stroke: 2.2pt, fill: blue, scale: 0.65)
  arr((722, 240), (694, 268), stroke: 2.2pt, fill: blue, scale: 0.65)

  // ================= 扩张路径（解码器） =================
  txt(636, 72, [扩张路径], size: 12pt, fill: rgb("#a8a8a8"))
  let dec = (
    (686, 60, 714, 110),
    (728, 104, 756, 154),
    (778, 144, 804, 194),
    (828, 180, 852, 228),
    (872, 214, 892, 258),
  )
  for e in dec { conv模块(e.at(0), e.at(1), e.at(2), e.at(3), d: 4) }
  txt(700, 52, [128], size: 5.2pt)
  txt(742, 96, [64], size: 5.2pt)
  txt(790, 138, [64], size: 5.2pt)
  txt(838, 172, [64], size: 5.2pt)
  txt(884, 206, [1], size: 5.2pt)
  txt(712, 62, [64], size: 5pt)
  txt(754, 106, [128], size: 5pt)
  txt(804, 146, [256], size: 5pt)
  txt(850, 182, [512], size: 5pt)
  txt(894, 216, [1], size: 5pt)
  // 蓝色 Up-Conv 箭头（解码器向下→上）
  arr((694, 160), (712, 108), stroke: 2.2pt, fill: blue, scale: 0.6)
  arr((752, 200), (748, 156), stroke: 2.2pt, fill: blue, scale: 0.6)
  arr((806, 232), (796, 196), stroke: 2.2pt, fill: blue, scale: 0.6)
  arr((858, 258), (848, 230), stroke: 2.2pt, fill: blue, scale: 0.6)
  // 绿色水平 Conv
  arr((716, 82), (734, 102), stroke: 2pt, fill: green, scale: 0.6)
  arr((758, 126), (782, 142), stroke: 2pt, fill: green, scale: 0.6)
  arr((806, 166), (830, 178), stroke: 2pt, fill: green, scale: 0.6)
  arr((854, 202), (874, 214), stroke: 2pt, fill: green, scale: 0.6)
  // 红色输出箭头（卷积 1×1 Sigmoid）
  arr((894, 236), (940, 236), stroke: 2.5pt, fill: rgb("#d03030"), scale: 0.7)

  // 编码器 → 解码器 复制与裁剪 跳跃连接（灰线）
  let jumps = (
    ((232, 76), (676, 76)),
    ((286, 116), (726, 116)),
    ((378, 154), (784, 154)),
    ((470, 190), (838, 190)),
  )
  for j in jumps {
    ln(((j.at(0).at(0), j.at(0).at(1)), (j.at(1).at(0), j.at(1).at(1))), stroke: (paint: rgb("#b0a090"), thickness: 1.0pt))
  }

  // 中轴竖直虚线
  ln(((612, 40), (612, 300)), stroke: (paint: rgb("#555555"), thickness: 0.7pt), dash: "dashed")

  // ================= 右侧输出（两幅二值水边线图） =================
  let ow = (A, B, C, D, seed) => {
    poly((A, B, C, D), fill: black, stroke: 0.5pt)
    // 白色细线水边线（沿斜向的弯曲带）
    for k2 in range(2) {
      let pts = ()
      for i in range(18) {
        let t = i / 17
        let px = A.at(0) + (B.at(0) - A.at(0)) * t * 0.85 + (D.at(0) - A.at(0)) * (0.22 + 0.12 * k2)
        let py = A.at(1) + (B.at(1) - A.at(1)) * t * 0.85 + (D.at(1) - A.at(1)) * (0.22 + 0.12 * k2)
        pts.push((px, py))
      }
      ln(pts, stroke: (paint: white, thickness: 1.1pt))
    }
    for i in range(50) {
      let r1 = calc.rem(i * 11 + seed, 100) / 100
      let r2 = calc.rem(i * 17 + seed, 100) / 100
      let px = A.at(0) + (B.at(0) - A.at(0)) * r1 * 0.8 + (D.at(0) - A.at(0)) * r2 * 0.8
      let py = A.at(1) + (B.at(1) - A.at(1)) * r1 * 0.8 + (D.at(1) - A.at(1)) * r2 * 0.8
      circ(px, py, 1.6, fill: white, stroke: none)
    }
  }
  ow((796, 66), (880, 44), (858, 78), (800, 196), 5)
  ow((850, 84), (924, 64), (908, 96), (856, 208), 9)
  txt(870, 300, [水线], size: 10.5pt, weight: "bold")

  // ================= 底部损失函数与图例 =================
  txt(400, 336, [损失函数：α 平衡交叉熵], size: 9.5pt, fill: rgb("#3a5f8a"), weight: "bold")
  // 图例（右下）
  let lx = 684; let ly = 292
  arr((lx, ly), (lx + 26, ly), stroke: 1.8pt, fill: green, scale: 0.6)
  txt(lx + 34, ly, [卷积 3×3], size: 6pt, anchor: "west")
  ln(((lx + 104, ly), (lx + 130, ly)), stroke: (paint: rgb("#b0a090"), thickness: 1.0pt))
  txt(lx + 138, ly, [复制与裁剪], size: 6pt, anchor: "west")
  arr((lx, ly + 18), (lx + 26, ly + 18), stroke: 1.8pt, fill: orange, scale: 0.6)
  txt(lx + 34, ly + 18, [最大池化 3×2], size: 6pt, anchor: "west")
  arr((lx + 104, ly + 18), (lx + 130, ly + 18), stroke: 1.8pt, fill: blue, scale: 0.6)
  txt(lx + 138, ly + 18, [上卷积 2×2], size: 6pt, anchor: "west")
  arr((lx, ly + 36), (lx + 26, ly + 36), stroke: 1.8pt, fill: rgb("#d03030"), scale: 0.6)
  txt(lx + 34, ly + 36, [卷积 1×1 Sigmoid], size: 6pt, anchor: "west")
})
