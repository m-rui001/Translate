// =====================================================================
// 图 1.10 —— 3D 打印蓝牙键盘/遥控器实物照片（矢量示意）
// 原图：figures/fig1.10.jpg（510×276）。白色圆角机身斜放，上方为
// 黑色圆点按键阵列，中央为圆形方向拨盘，左下为深色侧壁与底座。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 276
#let kit = kit(W, H, wcm: 10.5)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 10.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let bg = rgb("#e8e8e8")
#let body = rgb("#f4f4f2")
#let body-sh = rgb("#cfcfcb")
#let keyc = rgb("#2a2a2a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: bg, stroke: none)

  // 桌面阴影
  ell(285, 250, 220, 22, fill: rgb("#b8b8b8"), stroke: none)

  // 机身底板（白色圆角矩形，略带透视）
  pl(((140, 26), (462, 40), (470, 236), (156, 252)), close: true, fill: body-sh, stroke: st(rgb("#a8a8a4"), 0.8pt))
  // 斜置的白色顶面
  pl(((132, 18), (458, 30), (466, 222), (152, 238)), close: true, fill: body, stroke: st(rgb("#b0b0ac"), 0.7pt))

  // 左下方深色侧壁/支脚
  pl(((56, 196), (150, 186), (162, 238), (70, 252)), close: true, fill: rgb("#3a3a3a"), stroke: none)
  pl(((70, 252), (162, 238), (170, 250), (78, 264)), close: true, fill: rgb("#282828"), stroke: none)
  // 侧壁高光
  ln((70, 200), (144, 191), stroke: st(rgb("#6a6a6a"), 1.2pt))

  // 顶面按键阵列：以斜置小圆角方块近似透视下的黑键
  // 中央拨盘左侧 2 列 × 3 行
  for r in range(3) {
    for c in range(2) {
      let x0 = 176 + c * 26 + r * 3
      let y0 = 48 + r * 30
      draw.rect(P(x0, y0), P(x0 + 20, y0 + 22), radius: 4pt, fill: keyc, stroke: none)
    }
  }
  // 中央拨盘右侧 2 列 × 3 行
  for r in range(3) {
    for c in range(2) {
      let x0 = 352 + c * 26 + r * 3
      let y0 = 52 + r * 30
      draw.rect(P(x0, y0), P(x0 + 20, y0 + 22), radius: 4pt, fill: keyc, stroke: none)
    }
  }
  // 顶部中间一排按键（拨盘上方）
  for c in range(4) {
    let x0 = 250 + c * 28
    let y0 = 34 + c * 1.6
    draw.rect(P(x0, y0), P(x0 + 22, y0 + 20), radius: 4pt, fill: keyc, stroke: none)
  }
  // 拨盘下方的小圆点键
  for c in range(2) {
    circle(232 + c * 42, 176 + c * 2, 4.5, fill: keyc, stroke: none)
  }

  // 中央圆形拨盘：外圈浅灰凸环 + 黑色环 + 深色圆盘
  circle(287, 126, 52, fill: rgb("#d8d8d4"), stroke: st(rgb("#9a9a96"), 0.8pt))
  circle(287, 126, 44, fill: keyc, stroke: none)
  circle(287, 126, 33, fill: rgb("#3c3c3c"), stroke: st(rgb("#555555"), 0.7pt))
  circle(287, 126, 12, fill: rgb("#2a2a2a"), stroke: st(rgb("#4a4a4a"), 0.6pt))
  // 拨盘高光
  ell(277, 113, 14, 6, ang: -30, fill: rgb("#5a5a5a"), stroke: none)

  // 机身右下散热槽
  for k in range(3) {
    ln((420 + k * 7, 200), (424 + k * 7, 212), stroke: st(rgb("#7a7a7a"), 1.0pt))
  }
  // 右缘小圆孔
  circle(445, 232, 3.2, fill: rgb("#5a5a5a"), stroke: none)
})
