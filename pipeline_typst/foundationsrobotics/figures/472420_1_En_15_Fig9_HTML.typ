// 图 15.9  二维卷积：输入图像、卷积核与卷积输出特征图
// 原图 1360×671（输入照片以矢量简笔花朵示意）
#import "_kit.typ": *
#fig(1360, 671, wcm: 14, h => {
  let (P, rect, circle, ellipse, txt, ln, pl, arr) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let blue = rgb("#2b3fa8")
  let red = rgb("#d02020")
  // ============ 输入图像（矢量花朵示意）============
  let px0 = 190
  let py0 = 238
  let pw = 94
  let ph = 93
  // 深绿底色
  rect(px0, py0, px0 + 6 * pw, py0 + 4 * ph, fill: rgb("#2c4a1e"), stroke: none)
  // 花朵（橙色花瓣 + 深褐花心）
  let flower(cx, cy, s: 1.0, ang: 0) = {
    let n = 13
    for i in range(0, n) {
      let a = (i * 360 / n) + ang
      let dx = 28 * s * calc.cos(a * 1deg)
      let dy = 28 * s * calc.sin(a * 1deg)
      // 用旋转椭圆近似花瓣
      let pts = ()
      for k in range(0, 14) {
        let t = k * 360 / 14
        let ex = 20 * s * calc.cos(t * 1deg)
        let ey = 8 * s * calc.sin(t * 1deg)
        pts.push((cx + dx + ex * calc.cos(a * 1deg) - ey * calc.sin(a * 1deg),
          cy + dy + ex * calc.sin(a * 1deg) + ey * calc.cos(a * 1deg)))
      }
      pl(pts, fill: rgb("#f0a020"), stroke: st(rgb("#b06010"), 0.8pt), close: true)
    }
    circle(cx, cy, 12 * s, fill: rgb("#3a2410"), stroke: none)
    circle(cx - 4 * s, cy - 3 * s, 4 * s, fill: rgb("#5a3a18"), stroke: none)
  }
  // 放置花朵（约 12 朵，位置与构图对应）
  flower(232, 268, s: 0.72, ang: 10)
  flower(330, 300, s: 0.85, ang: 25)
  flower(500, 292, s: 0.9, ang: 15)
  flower(700, 285, s: 0.8, ang: 30)
  flower(260, 400, s: 0.95, ang: 5)
  flower(420, 380, s: 0.8, ang: 20)
  flower(590, 390, s: 0.9, ang: 35)
  flower(720, 400, s: 0.75, ang: 10)
  flower(240, 520, s: 0.8, ang: 15)
  flower(380, 530, s: 0.9, ang: 30)
  flower(540, 520, s: 0.85, ang: 5)
  flower(680, 530, s: 0.9, ang: 20)
  // 白色网格线
  for c in range(0, 7) {
    ln((px0 + c * pw, py0), (px0 + c * pw, py0 + 4 * ph), stroke: st(white, 4pt))
  }
  for r in range(0, 5) {
    ln((px0, py0 + r * ph), (px0 + 6 * pw, py0 + r * ph), stroke: st(white, 4pt))
  }
  // 左上角窗口红框
  rect(px0 + 3, py0 + 3, px0 + pw - 3, py0 + ph - 3, fill: none, stroke: st(red, 4pt))
  // 卷积核 6×6 网格
  let kx0 = 192
  let ky0 = 4
  let ks = 19
  rect(kx0, ky0, kx0 + 6 * ks, ky0 + 6 * ks, fill: white, stroke: st(blue, 2.4pt))
  for i in range(1, 6) {
    ln((kx0 + i * ks, ky0), (kx0 + i * ks, ky0 + 6 * ks), stroke: st(blue, 1.6pt))
    ln((kx0, ky0 + i * ks), (kx0 + 6 * ks, ky0 + i * ks), stroke: st(blue, 1.6pt))
  }
  let kv = (("0", "0", "0", "0", "0", "0"), ("0", "0", "0", "0", "0", "0"), ("0", "0", "0", "0", "0", "0"),
    ("0", "0", "0", "0.7", "0", "0"), ("0", "0", "0.8", "0", "0.7", "0"), ("0", "0", "0.9", "0", "0", "0.8"))
  for r in range(0, 6) {
    for c in range(0, 6) {
      txt(kx0 + c * ks + ks / 2, ky0 + r * ks + ks / 2, kv.at(r).at(c), size: 11pt, fill: blue, font: "Consolas")
    }
  }
  // 蓝色引线：卷积核 -> 红框窗口
  ln((294, 122), (248, 240), stroke: st(blue, 2.4pt))
  // 文字
  txt(62, 266, "逐像素", size: 25pt)
  txt(62, 298, "卷积", size: 25pt)
  txt(62, 330, "滤波器", size: 25pt)
  txt(350, 42, "卷积滤波器是由可调权重构成的张量", size: 26pt, fill: blue, anchor: "west")
  txt(542, 162, "卷积", size: 26pt, fill: red)
  // 红色弧形箭头
  let arc-arrow = ()
  for i in range(0, 21) {
    let t = i / 20
    let x = 262 + t * 560
    let y = 240 - 4 * 150 * t * (1 - t)
    arc-arrow.push((x, y))
  }
  pl(arc-arrow, stroke: st(red, 3.4pt))
  let e = arc-arrow.at(20)
  let e1 = arc-arrow.at(19)
  pl(((e.at(0) + 14, e.at(1) + 4), (e1.at(0) - 4, e1.at(1) - 12), (e1.at(0) + 2, e1.at(1) + 12)), fill: red, stroke: none, close: true)
  // ============ 输出特征图 6×4 ============
  let ox0 = 796
  let oy0 = 236
  let ow = 94
  let oh = 93
  let shade = (
    ("#d8d8d8", "#6e6e6e", "#dadada", "#9a9a9a", "#8a8a8a", "#2a2a2a"),
    ("#8a8a8a", "#999999", "#8a8a8a", "#d2d2d2", "#d0d0d0", "#2a2a2a"),
    ("#8a8a8a", "#dadada", "#dcdcdc", "#282828", "#c8c8c8", "#d0d0d0"),
    ("#7a7a7a", "#e6e6e6", "#9a9a9a", "#e0e0e0", "#d4d4d4", "#dadada"),
  )
  for r in range(0, 4) {
    for c in range(0, 6) {
      rect(ox0 + c * ow, oy0 + r * oh, ox0 + (c + 1) * ow, oy0 + (r + 1) * oh,
        fill: rgb(shade.at(r).at(c)), stroke: st(blk, 4pt))
    }
  }
  // 输出左上角红框
  rect(ox0 + 8, oy0 + 8, ox0 + ow - 8, oy0 + oh - 8, fill: none, stroke: st(red, 4pt))
  // 底部标签
  txt(474, 656, "输入", size: 27pt)
  txt(1076, 656, "输出", size: 27pt)
})
