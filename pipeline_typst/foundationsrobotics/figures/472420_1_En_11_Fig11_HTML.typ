// 图 11.11  虚拟信息素（键-值对）在机器人之间共享，用于协同搬运/探索
// 原图 1358×583（右侧为真实白蚁丘照片，此处用矢量线描示意）
#import "_kit.typ": *
#fig(1358, 583, wcm: 14, h => {
  let (P, rect, circle, ellipse, txt, ln, pl, curve) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl, h.curve)
  let blk = rgb("#111111")
  let purple = rgb("#9a72c2")
  // 机器人面孔 + 上方键值表
  let node(cx, cy, val) = {
    let r = 66
    let tx0 = cx - 95
    let tx1 = cx + 95
    let ty0 = cy - r - 108
    let ty1 = cy - r - 40
    let split = cx - 8
    // 表格边框（紫色粗线）
    rect(tx0, ty0, tx1, ty1, fill: white, stroke: st(purple, 4pt))
    ln((tx0, (ty0 + ty1) / 2), (tx1, (ty0 + ty1) / 2), stroke: st(blk, 1.6pt))
    ln((split, ty0), (split, ty1), stroke: st(blk, 1.6pt))
    txt((tx0 + split) / 2, ty0 + 16, "Key", size: 21pt)
    txt((split + tx1) / 2, ty0 + 16, "值", size: 21pt)
    txt((tx0 + split) / 2, ty0 + 50, "任务 1", size: 21pt)
    txt((split + tx1) / 2, ty0 + 50, val, size: 21pt)
    // 面孔（圆 + 两只竖椭圆眼睛）
    circle(cx, cy, r, fill: white, stroke: st(blk, 3pt))
    ellipse(cx - 30, cy, 11, 30, fill: blk, stroke: none)
    ellipse(cx + 30, cy, 11, 30, fill: blk, stroke: none)
  }
  node(66, 190, "1")
  node(66, 455, "1")
  node(252, 405, "1")
  node(388, 165, "1")
  node(388, 430, "0")
  node(655, 190, "0")
  node(655, 480, "0")
  // ============ 右侧实景：白蚁丘（矢量示意） ============
  let x0 = 835
  let x1 = 1358
  let y0 = 112
  let y1 = 515
  // 天空
  rect(x0, y0, x1, y1 - 200, fill: rgb("#c9d0d6"), stroke: none)
  rect(x0, y1 - 250, x1, y1 - 150, fill: rgb("#dfe4e6"), stroke: none)
  // 远处树带
  rect(x0, y1 - 180, x1, y1 - 90, fill: rgb("#3f5a35"), stroke: none)
  // 树冠轮廓（用一串半圆/起伏折线近似）
  let pts = ()
  for i in range(0, 31) {
    let xx = x0 + i * (x1 - x0) / 30
    let yy = y1 - 160 - 26 * calc.sin(i * 1.9) - 14 * calc.sin(i * 0.7)
    pts.push((xx, yy))
  }
  pts.push((x1, y1 - 80))
  pts.push((x0, y1 - 80))
  pl(pts, fill: rgb("#46653b"), stroke: none, close: true)
  // 草地与沙地
  rect(x0, y1 - 110, x1, y1, fill: rgb("#9a9b68"), stroke: none)
  rect(x0, y1 - 70, x1, y1, fill: rgb("#c9b892"), stroke: none)
  // 白蚁丘主体（灰褐色土丘：底座 + 中央塔身）
  let rock = rgb("#b3a184")
  let rock-dark = rgb("#8f7d63")
  let rock-light = rgb("#cbbba0")
  pl(((x0 + 20, y1 - 20), (x0 + 130, y1 - 120), (x0 + 260, y1 - 170), (x0 + 330, y1 - 260),
      (x0 + 355, y1 - 380), (x0 + 400, y1 - 420), (x0 + 440, y1 - 410), (x0 + 470, y1 - 340),
      (x0 + 495, y1 - 220), (x0 + 525, y1 - 150), (x1 - 20, y1 - 100), (x1 - 10, y1 - 20)),
    fill: rock, stroke: st(rock-dark, 2pt), close: true)
  // 土丘阴影与纹理
  pl(((x0 + 150, y1 - 90), (x0 + 250, y1 - 130), (x0 + 330, y1 - 145), (x0 + 430, y1 - 110), (x0 + 400, y1 - 60), (x0 + 200, y1 - 40)),
    fill: rock-dark, stroke: none, close: true)
  pl(((x0 + 365, y1 - 360), (x0 + 395, y1 - 395), (x0 + 420, y1 - 360), (x0 + 400, y1 - 250), (x0 + 370, y1 - 240)),
    fill: rock-light, stroke: none, close: true)
  // 前景草丛
  for (gx, gy, gs) in ((x0 + 40, y1 - 6, 1.0), (x0 + 500, y1 - 8, 0.9), (x0 + 300, y1 - 2, 0.8)) {
    for k in range(0, 7) {
      ln((gx + k * 9 * gs, gy), (gx + k * 9 * gs + 5 * gs, gy - 16 * gs), stroke: st(rgb("#5c6b3a"), 1.6pt))
    }
  }
})
