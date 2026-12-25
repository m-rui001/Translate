// 图 8.3　容器按设计促进可复现性与可移植性
// 上半部：Dockerfile（R 4.1、sf 1.0.16、libgdal-dev）→ build → 容器镜像 → run → 桌面/云环境；
// 下半部：原图自带英文注释（Note: In a containerized environment ...）。
#set page(width: 15cm, height: 15cm * 575 / 1382, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 575
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let ink = luma(25)

  // ---------------- 上半部：容器构建示意图 ----------------
  // Dockerfile 文档图标
  let fx = 85
  let fy = 115
  draw.line(P(fx, fy), P(fx + 105, fy), P(fx + 105, fy + 150), P(fx, fy + 150), close: true, fill: white, stroke: 1.6pt + ink)
  // 折角
  draw.line(P(fx + 80, fy), P(fx + 80, fy + 28), P(fx + 105, fy + 28), stroke: 1.6pt + ink)
  draw.content(P(fx + 55, fy + 62), text(size: 7.0pt, fill: rgb("#2b6cb0"))[libgdal-dev])
  draw.content(P(fx + 55, fy + 88), text(size: 8.2pt, fill: rgb("#2b6cb0"))[R 4.1])
  draw.content(P(fx + 55, fy + 114), text(size: 8.2pt, fill: rgb("#2b6cb0"))[sf 1.0.16])
  draw.content(P(fx + 55, fy + 185), text(size: 8.8pt, fill: ink)[Dockerfile])

  // build 箭头
  draw.line(P(fx + 130, fy + 68), P(fx + 285, fy + 68), stroke: 1.4pt + ink, mark: (end: "stealth"))
  draw.content(P(fx + 205, fy + 92), text(size: 8.6pt, fill: ink)[构建])

  // 容器圆角矩形
  let cx = 350
  let cy = 95
  draw.rect(P(cx, cy), P(cx + 430, cy + 280), fill: white, stroke: 1.6pt + ink, radius: 26pt)
  // 容器内文件/代码图标
  draw.rect(P(cx + 90, cy + 55), P(cx + 165, cy + 120), fill: white, stroke: 1.5pt + ink)
  draw.content(P(cx + 127, cy + 88), text(size: 11pt, fill: ink)[</>])
  // Docker 鲸鱼示意（简化为小方块 + 鲸身轮廓）
  draw.rect(P(cx + 290, cy + 28), P(cx + 380, cy + 76), fill: luma(240), stroke: 1.4pt + ink, radius: 4pt)
  for k in range(4) {
    draw.line(P(cx + 300 + k * 18, cy + 30), P(cx + 300 + k * 18, cy + 50), stroke: 1.2pt + ink)
    draw.line(P(cx + 304 + k * 18, cy + 30), P(cx + 304 + k * 18, cy + 50), stroke: 0.6pt + ink)
  }
  // R 标志（蓝色椭圆 + R）
  draw.circle(P(cx + 300, cy + 210), radius: 48 * u, fill: luma(190), stroke: 1.4pt + ink)
  draw.content(P(cx + 300, cy + 210), text(font: "Times New Roman", size: 30pt, weight: "bold", fill: rgb("#2b6cb0"))[R])

  // run 箭头与运行环境（桌面 / 云）
  let ax = cx + 430
  draw.line(P(ax, cy + 110), P(ax + 120, cy + 55), stroke: 1.4pt + ink, mark: (end: "stealth"))
  draw.line(P(ax, cy + 140), P(ax + 120, cy + 230), stroke: 1.4pt + ink, mark: (end: "stealth"))
  draw.content(P(ax + 46, cy + 84), text(size: 8.6pt, fill: ink)[运行])
  draw.content(P(ax + 46, cy + 186), text(size: 8.6pt, fill: ink)[运行])
  // 显示器
  draw.rect(P(ax + 140, cy + 18), P(ax + 245, cy + 80), fill: white, stroke: 1.5pt + ink)
  draw.line(P(ax + 192, cy + 80), P(ax + 192, cy + 102), stroke: 1.5pt + ink)
  draw.line(P(ax + 168, cy + 102), P(ax + 216, cy + 102), stroke: 1.5pt + ink)
  // 服务器机箱
  draw.rect(P(ax + 130, cy + 45), P(ax + 152, cy + 98), fill: white, stroke: 1.4pt + ink)
  for k in range(3) { draw.line(P(ax + 134, cy + 58 + k * 10), P(ax + 148, cy + 58 + k * 10), stroke: 0.9pt + ink) }
  // 云朵（几段圆弧/圆叠加）
  let clx = ax + 190
  let cly = cy + 235
  for (ox, oy, rr) in ((0, 12, 38), (38, 2, 42), (78, 12, 36), (40, 22, 44)) {
    draw.circle(P(clx + ox, cly + oy), radius: rr * u, fill: white, stroke: 1.5pt + ink)
  }
  // 云内数据库/服务器
  draw.rect(P(clx + 22, cly + 4), P(clx + 58, cly + 44), fill: white, stroke: 1.4pt + ink)
  for k in range(3) { draw.line(P(clx + 28, cly + 14 + k * 10), P(clx + 52, cly + 14 + k * 10), stroke: 1.0pt + ink) }
  // 遮盖云内圆弧交叉线（白色填充小块）
  draw.rect(P(clx + 20, cly - 4), P(clx + 60, cly + 42), fill: white, stroke: none)
  draw.rect(P(clx + 22, cly + 4), P(clx + 58, cly + 44), fill: white, stroke: 1.4pt + ink)
  for k in range(3) { draw.line(P(clx + 28, cly + 14 + k * 10), P(clx + 52, cly + 14 + k * 10), stroke: 1.0pt + ink) }


})
