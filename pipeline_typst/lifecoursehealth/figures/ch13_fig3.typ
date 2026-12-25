// ============================================================
//  图 13.3（原 ch13_fig3.png） 口腔疾病与其他慢性疾病的共同危险因素模型
//  （来源：Tomar 2010）。左右六个椭圆危险因素指向中央八类疾病。
//  原图 784×423；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 784
#let H = 423
#let wcm = 14.5
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  // ---------- 八类疾病框 ----------
  let diseases = (
    "肥胖/超重", "糖尿病", "癌症", "心血管疾病",
    "呼吸系统疾病", "精神疾病", "龋齿", "牙周病",
  )
  let by0 = 12
  let bh = 42
  let bstep = 44
  for (i, d) in diseases.enumerate() {
    let yy = by0 + i * bstep
    rect(244, yy, 526, yy + bh, fill: rgb("#d9d9d9"), stroke: st(luma(130), 0.9pt))
    txt(385, yy + bh / 2, d, size: 10.4pt)
  }

  // ---------- 左右危险因素椭圆 ----------
  let left = ((98, 86, "饮食"), (98, 218, "应激"), (100, 357, "卫生"))
  let right = ((686, 86, "烟草"), (686, 226, "酒精"), (687, 368, "体力活动"))
  for (x, y, lab) in left {
    ellipse(x, y, 78, 43, fill: rgb("#e6e6e6"), stroke: st(luma(130), 0.9pt))
    txt(x, y, lab, size: 12.0pt)
  }
  for (x, y, lab) in right {
    ellipse(x, y, 78, 41, fill: rgb("#e6e6e6"), stroke: st(luma(130), 0.9pt))
    txt(x, y, lab, size: 12.0pt)
  }

  // 某危险因素连到的疾病行（0–7）
  let links-left = (
    (0, 7, (0, 1, 2, 3, 4, 5, 6, 7)),
    (1, 7, (0, 1, 3, 5, 6, 7)),
    (2, 7, (2, 4, 6, 7)),
  )
  let links-right = (
    (0, 7, (0, 1, 2, 3, 4, 5, 6, 7)),
    (1, 7, (2, 3, 4, 5, 6, 7)),
    (2, 7, (0, 1, 3, 5, 7)),
  )
  // 左侧：椭圆右缘 → 疾病框左缘
  for (li, _, rows) in links-left {
    let (ox, oy, _) = left.at(li)
    for r in rows {
      let yy = by0 + r * bstep + bh / 2
      // 起点在椭圆边缘附近
      let sx = ox + 60
      let sy = oy + (yy - oy) * 0.22
      arr((sx, sy), (242, yy), ink: luma(120), t: 0.7pt, scale: 0.32)
    }
  }
  // 右侧：椭圆左缘 → 疾病框右缘
  for (ri, _, rows) in links-right {
    let (ox, oy, _) = right.at(ri)
    for r in rows {
      let yy = by0 + r * bstep + bh / 2
      let sx = ox - 60
      let sy = oy + (yy - oy) * 0.22
      arr((sx, sy), (528, yy), ink: luma(120), t: 0.7pt, scale: 0.32)
    }
  }
}, length: 1cm))
