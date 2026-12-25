// =====================================================================
// 图 6.50 —— AM 制造硅胶耳的典型 SPPC 流程
// 原图：figures/fig6.50.jpg（677×500）
// 结构：扫描 → 建模腔 → 打印 → 丙酮抛光 → 浇注硅胶 → 80°C 2 小时
//       脱模；各步以蓝色箭头连接，下方附照片式结果示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 677
#let H = 500
#let kit = kit(W, H, wcm: 12.5)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let bl = rgb("#7a9ab8")
#let bl2 = rgb("#4a6a88")
#let 箭头 = rgb("#9ab8cc")

// 粗箭头（向右）
#let r箭头(x, y, w, h) = {
  pl(((x, y - h * 0.28), (x + w * 0.72, y - h * 0.28), (x + w * 0.72, y - h * 0.5), (x + w, y), (x + w * 0.72, y + h * 0.5), (x + w * 0.72, y + h * 0.28), (x, y + h * 0.28)), close: true, fill: 箭头, stroke: 0.8pt + bl2)
}
// 斜向箭头（左上/左下方向）
#let d箭头(a, b, w: 10) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(bl2, 3.0pt))
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  let px = -uy
  let py = ux
  pl(((b.at(0), b.at(1)), (b.at(0) - ux * 18 + px * 8, b.at(1) - uy * 18 + py * 8), (b.at(0) - ux * 18 - px * 8, b.at(1) - uy * 18 - py * 8)), close: true, fill: bl2, stroke: none)
}

// 元宝状耳模
#let ear(cx, cy, sc: 1.0, fillc: rgb("#9a9a9a"), strokec: rgb("#555555")) = {
  let pts = ()
  for i in range(0, 36) {
    let t = i / 36 * 360deg
    let r = 1 + 0.18 * calc.sin(t * 2)
    pts.push((cx + 46 * sc * r * calc.cos(t), cy + 22 * sc * r * calc.sin(t) + 8 * sc * calc.sin(t * 1) * calc.cos(t)))
  }
  pl(pts, close: true, fill: fillc, stroke: 0.8pt + strokec)
  // 内侧耳廓线
  pl(((cx - 24 * sc, cy - 6 * sc), (cx - 8 * sc, cy - 16 * sc), (cx + 6 * sc, cy - 8 * sc), (cx + 2 * sc, cy + 8 * sc), (cx - 12 * sc, cy + 6 * sc)), stroke: st(strokec, 0.7pt))
  pl(((cx + 8 * sc, cy - 10 * sc), (cx + 22 * sc, cy - 4 * sc), (cx + 18 * sc, cy + 10 * sc)), stroke: st(strokec, 0.7pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ======== 第一行：扫描 → 建模腔 → 打印 ========
  // 1) 扫描
  ear(84, 62, sc: 0.78, fillc: rgb("#9a9a9a"), strokec: rgb("#444444"))
  txt(84, 132, [扫描], size: 13pt, fill: black)
  // STL 文件 箭头
  r箭头(154, 46, 70, 26)
  txt(189, 24, [STL 文件], size: 11pt, fill: black)
  // 2) 建模腔（灰色方块中的耳形凹腔）
  draw.rect(P(238, 8), P(346, 92), fill: rgb("#9a9a9a"), stroke: 0.8pt + rgb("#555555"))
  // 立方体透视
  pl(((346, 8), (366, 22), (366, 106), (346, 92)), close: true, fill: rgb("#7a7a7a"), stroke: 0.8pt + rgb("#555555"))
  pl(((238, 8), (258, 22), (366, 22), (346, 8)), close: true, fill: rgb("#b0b0b0"), stroke: 0.8pt + rgb("#555555"))
  ear(298, 56, sc: 0.62, fillc: rgb("#c8c8c8"), strokec: rgb("#555555"))
  txt(300, 132, [制作模具], size: 13pt, fill: black)
  txt(300, 156, [型腔], size: 13pt, fill: black)
  // G 代码文件 箭头
  r箭头(370, 46, 78, 26)
  txt(409, 24, [G 代码文件], size: 11pt, fill: black)
  // 3) 打印（红色模具）
  let mold3d = ((472, 38), (564, 20), (628, 46), (628, 88), (562, 112), (472, 84))
  pl(mold3d, close: true, fill: rgb("#e46a72"), stroke: 0.8pt + rgb("#a83a44"))
  pl(((472, 38), (562, 64), (628, 46)), stroke: st(rgb("#a83a44"), 0.6pt))
  ear(552, 66, sc: 0.62, fillc: rgb("#8a1a2a"), strokec: rgb("#5a0a18"))
  txt(530, 128, [通过以下设备打印], size: 11pt, fill: black)
  txt(530, 148, [桌面打印机], size: 11pt, fill: black)

  // 斜箭头：打印 → 抛光（右下）
  d箭头((612, 104), (650, 152), w: 9)
  // 4) 丙酮抛光（右下红色块）
  let mold4 = ((536, 196), (628, 178), (682, 204), (682, 248), (614, 272), (536, 244))
  pl(mold4, close: true, fill: rgb("#e05a66"), stroke: 0.8pt + rgb("#a83a44"))
  ear(610, 224, sc: 0.62, fillc: rgb("#8a1a2a"), strokec: rgb("#5a0a18"))
  txt(600, 300, [用丙酮抛光], size: 11pt, fill: black)
  txt(600, 320, [丙酮], size: 11pt, fill: black)

  // 斜箭头：抛光 → 浇注（左下）
  d箭头((520, 300), (466, 350), w: 9)
  // 5) 浇注硅胶（中间下方红色圆柱容器）
  draw.rect(P(362, 364), P(450, 430), fill: rgb("#d84a58"), stroke: 0.8pt + rgb("#a83a44"))
  draw.rect(P(368, 370), P(444, 382), fill: rgb("#f0a0a8"), stroke: none)
  txt(406, 448, [用硅胶浇注], size: 13pt, fill: black)
  txt(406, 472, [硅胶], size: 13pt, fill: black)
  // 左上：倒硅胶的烧杯
  let cup = ((440, 322), (476, 310), (506, 322), (500, 372), (462, 386), (446, 372))
  pl(cup, close: true, fill: rgb("#e8e8e8"), stroke: 0.8pt + rgb("#666666"))
  pl(((456, 350), (498, 338), (494, 368), (460, 380)), close: true, fill: rgb("#e8a0a8"), stroke: none)
  ln((452, 344), (430, 372), stroke: st(rgb("#e8a0a8"), 5pt))

  // 左箭头 80°C 2 小时 → 脱模
  r箭头(304, 356, 54, 34)
  txt(326, 326, [80°C,], size: 11pt, fill: black)
  txt(326, 344, [2 小时后], size: 11pt, fill: black)

  // 6) 脱模照片式四宫格（蓝色背景）
  let px = 84
  let py = 340
  let pw = 166
  let ph = 132
  draw.rect(P(px, py), P(px + pw, py + ph), fill: rgb("#2f8ac8"), stroke: none)
  // 四个硅胶耳（肤色/粉色）
  ear(px + 44, py + 36, sc: 0.42, fillc: rgb("#e8b0a0"), strokec: rgb("#b07a6a"))
  // 竖切片状
  pl(((px + 102, py + 10), (px + 132, py + 14), (px + 136, py + 56), (px + 108, py + 52)), close: true, fill: rgb("#f0c0b0"), stroke: st(rgb("#b07a6a"), 0.6pt))
  ear(px + 42, py + 98, sc: 0.42, fillc: rgb("#f0c0b8"), strokec: rgb("#c08a7a"))
  pl(((px + 100, py + 76), (px + 142, py + 82), (px + 152, py + 124), (px + 114, py + 126)), close: true, fill: rgb("#f4c8bc"), stroke: st(rgb("#c08a7a"), 0.6pt))
  txt(167, 492, [脱模], size: 13pt, fill: black)
  // 底部小字
  txt(4, 492, [典型 SPPC 工艺 (All photographs were taken by the author, Guang-huai Xue).], size: 5.2pt, fill: rgb("#444444"), anchor: "west")
})
