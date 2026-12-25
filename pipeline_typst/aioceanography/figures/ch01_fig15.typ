// =====================================================================
// 图 ch01_fig15 —— 生成对抗网络（GAN）原理示意
// 原图 924×408：随机噪声 → 生成器 → 生成图像；真实/生成图像 → 判别器 → 真/假
// 注：照片类子图以灰阶/线框矢量示意近似
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 408
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 单层网络绘制：输入黄、隐藏绿、输出橙
#let net = (cx, cy, r) => {
  let nin = 3
  let nhid = 4
  let nout = 2
  let xin = cx - 68
  let xh = cx
  let xout = cx + 68
  let ys = (cy - 48, cy - 16, cy + 16, cy + 48)
  let yin = (cy - 32, cy, cy + 32)
  let yout = (cy - 16, cy + 16)
  for y1 in yin {
    for y2 in ys { ln(((xin, y1), (xh, y2)), stroke: 0.6pt) }
  }
  for y1 in ys {
    for y2 in yout { ln(((xh, y1), (xout, y2)), stroke: 0.6pt) }
  }
  for y in yin { circ(xin, y, 9, fill: rgb("#f1c232"), stroke: none) }
  for y in ys { circ(xh, y, 9, fill: rgb("#6aa84f"), stroke: none) }
  for y in yout { circ(xout, y, 9, fill: rgb("#e69138"), stroke: none) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 真实人脸堆叠（灰阶矩形示意）
  txt(240, 24, [真实人脸], size: 11pt, weight: "bold")
  let faces = ((200, 42, rgb("#cfd8dc")), (224, 54, rgb("#b0bec5")), (248, 70, rgb("#90a4ae")))
  for f in faces {
    rect(f.at(0), f.at(1), f.at(0) + 108, f.at(1) + 112, fill: f.at(2), stroke: 0.8pt)
  }
  // 简化人像轮廓
  ell(304, 124, 24, 28, fill: rgb("#f5d6c6"), stroke: 0.8pt)
  ln(((280, 152), (280, 178), (328, 178), (328, 152)), stroke: 0.8pt)
  txt(150, 128, [随机噪声], size: 10pt, weight: "bold")
  // 噪声方块
  for i in range(3) {
    rect(28 + i * 6, 178 + i * 4, 108 + i * 6, 248 + i * 4, fill: rgb("#e0e0e0"), stroke: 0.7pt)
  }
  // 生成器与判别器
  net(250, 284, 9)
  txt(250, 200, [生成器], size: 11pt, weight: "bold")
  net(672, 152, 9)
  txt(664, 72, [判别器], size: 11pt, weight: "bold")

  // 蓝色箭头：噪声 → 生成器
  arr((124, 214), (176, 258), stroke: 2pt, scale: 0.8)
  // 生成器 → 生成人脸
  arr((326, 284), (424, 284), stroke: 2pt, scale: 0.8)
  // 真实人脸折线 → 放大镜
  ln(((454, 128), (454, 152)), stroke: (paint: rgb("#4a86e8"), thickness: 2pt))
  arr((454, 152), (454, 180), stroke: 2pt, scale: 0.8)
  // 生成人脸（黑色方块 + 白色笑脸）
  rect(420, 248, 512, 340, fill: black, stroke: 0.8pt)
  circ(466, 284, 22, fill: white, stroke: 0.8pt)
  ln(((448, 302), (454, 314), (478, 312), (486, 300)), stroke: 1.2pt)
  circ(458, 280, 3, fill: black, stroke: none)
  circ(474, 280, 3, fill: black, stroke: none)
  txt(436, 374, [生成人脸], size: 10.5pt, weight: "bold")
  // 生成人脸 → 放大镜
  arr((466, 244), (466, 196), stroke: 2pt, scale: 0.8)
  // 放大镜图标（圆 + 手柄）
  circ(466, 190, 14, fill: white, stroke: 1.6pt)
  ln(((476, 200), (492, 216)), stroke: 1.6pt)
  // 放大镜 → 判别器
  arr((502, 190), (568, 166), stroke: 2pt, scale: 0.8)
  // 判别器 → 分叉输出
  arr((750, 152), (794, 152), stroke: 2pt, scale: 0.8)
  ln(((794, 152), (826, 152), (826, 104), (838, 104)), stroke: 2pt)
  ln(((826, 152), (826, 202), (838, 202)), stroke: 2pt)
  arr((838, 104), (864, 104), stroke: 2pt, scale: 0.8)
  arr((838, 202), (864, 202), stroke: 2pt, scale: 0.8)
  circ(884, 104, 16, fill: rgb("#ea4335"), stroke: none)
  circ(884, 202, 16, fill: rgb("#34a853"), stroke: none)
  txt(888, 104, [伪造], size: 10.5pt, weight: "bold", anchor: "west")
  txt(888, 202, [真实], size: 10.5pt, weight: "bold", anchor: "west")
})
