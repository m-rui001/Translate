// =====================================================================
// 图 9.49 —— 建筑遗迹航拍照片（左）与平面复原图（右）
// 原图：figures/fig_9.49.jpg（1043×516）
// 说明：左半为土黄色夯土/泥砖建筑基址俯瞰照片：多个矩形房间的残墙、
//       黑色阴影、两处方形基座（圆孔/柱础）与楼梯，底部中央一段台阶。
//       右半为白底黑墙平面图：粗黑墙体围成多间房（左上大间、右上大间、
//       右侧小间群、左下 L 形与右下大间），中部两处方形双圈基座
//       （方框内圆+斜线），左下楼梯（横线），右下外侧小比例尺。
//       无文字标注。以矢量色块示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1043
#let H = 516
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let ink = rgb("#0f0f0f")
#let soil = rgb("#b89a6e")
#let soild = rgb("#8a6e48")
#let soill = rgb("#d4bc94")
#let wall = rgb("#d8c29c")
#let shad = rgb("#3a2c1c")

// ——— 左侧航拍照片示意 ———
// 土面背景 + 斑驳
#let groundPhoto() = {
  draw.rect(P(2, 2), P(508, 514), fill: soil, stroke: none)
  // 斑驳土色块
  for i in range(28) {
    let fx = calc.fract(i * 0.6180339 + 0.11)
    let fy = calc.fract(i * 0.7548776 + 0.29)
    let r = 18 + 26 * calc.fract(i * 0.37)
    draw.circle(P(10 + fx * 490, 10 + fy * 495), radius: r * u,
      fill: if calc.even(i) { rgb("#a88a5c") } else { rgb("#c4a878") }, stroke: none)
  }
}
// 中心建筑房址（泥砖残墙 + 阴影 + 方基座 + 楼梯）
#let ruinWalls() = {
  // 主要墙基（浅色墙顶）
  let walls = (
    // 左上大房
    ((98, 62), (172, 52), (176, 210), (104, 214)),
    ((68, 196), (340, 214), (340, 300), (70, 282)),
    // 中上墙
    ((168, 58), (176, 128), (286, 134), (284, 82), (178, 66)),
    // 右中墙块
    ((286, 136), (352, 150), (346, 214), (288, 206)),
    ((280, 216), (404, 228), (408, 330), (348, 322)),
    // 下部墙与台
    ((176, 300), (236, 310), (230, 384), (170, 376)),
    ((238, 314), (346, 326), (340, 378), (232, 366)),
    ((352, 310), (400, 320), (420, 362), (372, 368)),
    // 左下长墙
    ((72, 330), (108, 336), (120, 420), (102, 444), (66, 430)),
    // 底部横墙
    ((66, 428), (320, 458), (316, 486), (62, 462)),
  )
  for poly in walls {
    draw.line(..poly.map(p => P(p.at(0), p.at(1))), close: true, fill: wall, stroke: (paint: soild, thickness: 0.6pt))
  }
  // 黑色投影（墙体右下侧）
  let shadows = (
    ((98, 62), (110, 74), (180, 68), (176, 52)),
    ((70, 282), (104, 214), (124, 296), (96, 306)),
    ((340, 300), (340, 214), (358, 226), (366, 312)),
    ((176, 128), (286, 134), (286, 150), (176, 148)),
    ((286, 206), (346, 214), (344, 232), (284, 224)),
    ((170, 376), (230, 384), (228, 402), (168, 394)),
    ((232, 366), (340, 378), (338, 396), (230, 384)),
    ((372, 368), (420, 362), (424, 384), (368, 390)),
    ((102, 444), (120, 420), (146, 440), (124, 462)),
    ((316, 486), (320, 458), (350, 470), (340, 492)),
  )
  for poly in shadows {
    draw.line(..poly.map(p => P(p.at(0), p.at(1))), close: true, fill: shad, stroke: none)
  }
  // 两处方形基座（圆孔/柱础）
  for (bx, by) in ((146, 160), (306, 206)) {
    draw.rect(P(bx, by), P(bx + 26, by + 24), fill: rgb("#c8b088"), stroke: (paint: soild, thickness: 0.7pt))
    draw.circle(P(bx + 13, by + 12), radius: 6 * u, fill: rgb("#6a5236"), stroke: (paint: soild, thickness: 0.6pt))
  }
  // 小暗坑/阴影块（散落）
  for (ax, ay, aw, ah) in ((60, 130, 26, 10), (356, 182, 22, 12), (238, 278, 28, 12), (420, 276, 22, 14)) {
    draw.rect(P(ax, ay), P(ax + aw, ay + ah), fill: rgb("#2e2418"), stroke: none)
  }
  // 底部台阶（横线，中央偏左）
  for k in range(6) {
    draw.line(P(256, 402 + k * 7), P(300, 408 + k * 7), stroke: (paint: rgb("#6a5436"), thickness: 1.6pt))
  }
  // 右侧长条沟/坡
  draw.line(P(430, 60), P(496, 430), stroke: (paint: rgb("#c8ae84"), thickness: 3pt))
  draw.line(P(438, 60), P(504, 430), stroke: (paint: rgb("#9a825a"), thickness: 1.4pt))
}
// ——— 右侧平面图（黑墙） ———
#let plan() = {
  // 平面区域偏移：x 540–1036, y 70–470，略旋转（按原图轻微顺时针）
  let ox = 552
  let oy = 66
  // 基础外框/房墙（用粗线画墙）
  let wallT = 15
  // 外墙折线（逐段粗线，模拟厚重黑墙）
  let segs = (
    // 左上大间外墙
    ((ox + 4, oy + 58), (ox + 150, oy + 4), (ox + 152, oy + 120)),
    ((ox + 4, oy + 58), (ox + 6, oy + 190)),
    ((ox + 6, oy + 190), (ox + 96, oy + 196)),
    // 左上大间与中部隔墙
    ((ox + 58, oy + 32), (ox + 64, oy + 112)),
    ((ox + 116, oy + 126), (ox + 240, oy + 118)),
    // 右上大间
    ((ox + 152, oy + 120), (ox + 152, oy + 4), (ox + 280, oy + 0), (ox + 286, oy + 186)),
    // 中部隔墙（分隔上下）
    ((ox + 116, oy + 210), (ox + 260, oy + 220)),
    ((ox + 260, oy + 220), (ox + 270, oy + 250)),
    // 右侧小间群
    ((ox + 226, oy + 120), (ox + 360, oy + 112)),
    ((ox + 286, oy + 186), (ox + 364, oy + 190)),
    ((ox + 300, oy + 154), (ox + 372, oy + 158)),
    ((ox + 300, oy + 154), (ox + 300, oy + 216)),
    ((ox + 330, oy + 156), (ox + 334, oy + 210)),
    // 左下 L 形小间
    ((ox + 56, oy + 236), (ox + 62, oy + 320), (ox + 150, oy + 330)),
    ((ox + 78, oy + 240), (ox + 80, oy + 302)),
    ((ox + 80, oy + 302), (ox + 144, oy + 308)),
    // 楼梯旁墙
    ((ox + 124, oy + 254), (ox + 150, oy + 256), (ox + 154, oy + 322)),
    // 右下大间
    ((ox + 268, oy + 266), (ox + 360, oy + 260), (ox + 372, oy + 340), (ox + 280, oy + 350), (ox + 268, oy + 266)),
    // 右下大间内隔墙
    ((ox + 310, oy + 270), (ox + 314, oy + 330)),
    ((ox + 268, oy + 310), (ox + 310, oy + 306)),
  )
  // 底边 L 形连接
  let segs2 = (
    ((ox + 56, oy + 320), (ox + 148, oy + 350), (ox + 144, oy + 392)),
    ((ox + 144, oy + 392), (ox + 262, oy + 380), (ox + 268, oy + 262)),
  )
  // 画粗墙（用双线+填充的近似：粗黑线）
  let wln = (paint: ink, thickness: wallT * u)
  for s in segs {
    let pts = s
    for k in range(pts.len() - 1) {
      draw.line(P(pts.at(k).at(0), pts.at(k).at(1)), P(pts.at(k + 1).at(0), pts.at(k + 1).at(1)), stroke: wln)
    }
  }
  for s in segs2 {
    let pts = s
    for k in range(pts.len() - 1) {
      draw.line(P(pts.at(k).at(0), pts.at(k).at(1)), P(pts.at(k + 1).at(0), pts.at(k + 1).at(1)), stroke: wln)
    }
  }
  // 墙端头收圆（方形端用圆点补齐）
  // 两处方形基座（方框内圆+斜线）
  for (bx, by) in ((ox + 148, oy + 96), (ox + 168, oy + 214)) {
    draw.rect(P(bx, by), P(bx + 26, by + 26), fill: white, stroke: (paint: ink, thickness: 2pt))
    draw.circle(P(bx + 13, by + 13), radius: 8 * u, fill: white, stroke: (paint: ink, thickness: 1.4pt))
    draw.line(P(bx + 6, by + 6), P(bx + 20, by + 20), stroke: (paint: ink, thickness: 1pt))
    draw.line(P(bx + 20, by + 6), P(bx + 6, by + 20), stroke: (paint: ink, thickness: 1pt))
  }
  // 楼梯（左下，横线格）
  draw.rect(P(ox + 124, oy + 258), P(ox + 148, oy + 318), fill: white, stroke: (paint: ink, thickness: 1.6pt))
  for k in range(7) {
    draw.line(P(ox + 126, oy + 266 + k * 8), P(ox + 146, oy + 266 + k * 8), stroke: (paint: ink, thickness: 1.1pt))
  }
  // 右下外侧小比例尺（细条 + 刻度）
  let sx = ox + 128
  let sy = oy + 388
  for k in range(5) {
    draw.rect(P(sx + k * 14, sy), P(sx + (k + 1) * 14, sy + 5),
      fill: if calc.even(k) { ink } else { white }, stroke: (paint: ink, thickness: 0.5pt))
  }
  draw.line(P(sx, sy - 6), P(sx, sy + 8), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(sx + 70, sy - 6), P(sx + 70, sy + 8), stroke: (paint: ink, thickness: 0.7pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：航拍照片 =================
  groundPhoto()
  ruinWalls()

  // ================= 右：平面图 =================
  plan()
})
