// 第 2 章插图 —— “Turtles all the way down”叠罗汉乌龟线描（原图 1800×1200）
// 原图为绿色钢笔手绘：五只大小不一的乌龟自下而上叠放，龟壳分别带有环纹、条纹、螺旋、鳞片等纹理。
// 此处用绿色贝塞尔/椭圆线条做矢量示意近似（保留叠放关系、朝向与主要纹理特征）。
#import "/figures/_vec_common.typ": *
#let W = 1800
#let H = 1200
#let u = 11 / W
#let green = rgb("#2E8B57")
#let gpale = rgb("#8FC9A8")

// 椭圆采样
#let ell(cx, cy, rx, ry, n: 40) = {
  let pts = ()
  for k in range(n) {
    let a = 2 * calc.pi * k / n
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  pts
}

// 画一只乌龟：cx,cy 为壳底中心，w 壳宽，h 壳高，pat 纹理编号，flip 头朝向（1 向右，-1 向左）
#let turtle(P, cx, cy, w, h, pat: 0, flip: -1, sw: 2.4pt) = {
  let hw = w / 2
  // 壳底水平线
  seg(P, cx - hw, cy, cx + hw, cy, paint: green, sw: sw)
  // 壳顶半椭圆
  let dome = ()
  for k in range(31) {
    let a = calc.pi - k * calc.pi / 30
    dome.push((cx + hw * calc.cos(a), cy - h * calc.sin(a)))
  }
  ln(P, dome, paint: green, sw: sw)
  // 头（在 flip 方向）
  let hx = cx + flip * (hw + w * 0.08)
  ln(P, ell(hx, cy - h * 0.30, w * 0.12, h * 0.14), closed: true, paint: green, sw: sw)
  // 眼睛
  cr(P, hx + flip * w * 0.04, cy - h * 0.34, w * 0.012, fill: green)
  // 颈
  ln(P, ((cx + flip * hw * 0.85, cy - h * 0.12), (hx - flip * w * 0.06, cy - h * 0.24)), paint: green, sw: sw)
  // 前腿与后腿
  ln(P, ((cx - flip * hw * 0.55, cy), (cx - flip * hw * 0.62, cy + h * 0.22)), paint: green, sw: sw)
  ln(P, ((cx - flip * hw * 0.62, cy + h * 0.22), (cx - flip * hw * 0.72, cy + h * 0.22)), paint: green, sw: sw)
  ln(P, ((cx + flip * hw * 0.18, cy), (cx + flip * hw * 0.12, cy + h * 0.20)), paint: green, sw: sw)
  ln(P, ((cx + flip * hw * 0.12, cy + h * 0.20), (cx + flip * hw * 0.02, cy + h * 0.20)), paint: green, sw: sw)
  // 尾巴
  ln(P, ((cx - flip * hw * 0.96, cy - h * 0.04), (cx - flip * hw * 1.14, cy - h * 0.02)), paint: green, sw: sw)
  // 壳面纹理
  if pat == 0 {
    // 小龟：鳞片格纹
    for r in range(1, 4) {
      let yy = cy - h * r / 4
      let half = hw * calc.sqrt(calc.max(0.0, 1 - (r / 4) * (r / 4)))
      seg(P, cx - half, yy, cx + half, yy, paint: green, sw: 1.4pt)
    }
    for i in range(-6, 7) {
      seg(P, cx + i * hw * 0.16, cy, cx + i * hw * 0.13, cy - h * 0.92, paint: green, sw: 1.2pt)
    }
  } else if pat == 1 {
    // 同心圆/年轮花纹
    for (dx, dy, rr) in ((-0.25, 0.45, 0.20), (0.10, 0.55, 0.22), (0.42, 0.40, 0.18), (0.55, 0.0, 0.16), (-0.6, 0.05, 0.15)) {
      for rr2 in (1.0, 0.65, 0.32) {
        ln(P, ell(cx + dx * hw, cy - dy * h, rr * hw * rr2, rr * h * rr2, n: 20), closed: true, paint: green, sw: 1.4pt)
      }
    }
  } else if pat == 2 {
    // 大块折线/条纹
    for k in range(6) {
      let fx = -0.75 + k * 0.3
      ln(P, ((cx + fx * hw, cy), (cx + (fx + 0.15) * hw, cy - h * 0.82), (cx + (fx + 0.32) * hw, cy)), paint: green, sw: 1.6pt)
    }
    for k in range(5) {
      seg(P, cx - hw * 0.75, cy - h * (0.2 + k * 0.14), cx + hw * 0.75, cy - h * (0.2 + k * 0.14), paint: green, sw: 1.2pt)
    }
  } else if pat == 3 {
    // 螺旋/卷曲纹
    for dx in (-0.55, -0.2, 0.15, 0.45) {
      let sx = cx + dx * hw
      let sy = cy - h * 0.45
      let sp = ()
      for k in range(26) {
        let a = k * 0.55
        let rr = (k * 0.045) * h * 0.55
        sp.push((sx + rr * calc.cos(a), sy + rr * calc.sin(a) * 0.7))
      }
      ln(P, sp, paint: green, sw: 2pt)
    }
  } else {
    // 底部大龟：粗环状斑块
    let blobs = ((-0.45, 0.35, 0.16, 0.26), (-0.05, 0.48, 0.18, 0.26), (0.36, 0.40, 0.15, 0.24), (0.60, 0.12, 0.12, 0.18), (-0.68, 0.08, 0.12, 0.20), (-0.12, 0.10, 0.16, 0.16), (0.22, 0.08, 0.14, 0.14))
    for (dx, dy, rx, ry) in blobs {
      ln(P, ell(cx + dx * hw, cy - dy * h, rx * hw, ry * h, n: 28), closed: true, paint: green, sw: 9pt)
      ln(P, ell(cx + dx * hw, cy - dy * h, rx * hw * 0.7, ry * h * 0.7, n: 28), closed: true, paint: gpale, sw: 4pt)
    }
  }
}

#fig(W, H, u, P => {
  // 自下而上（由大到小）叠放：先画底层大龟，再画上面的小龟
  turtle(P, 760, 1110, 1120, 300, pat: 4, flip: -1, sw: 3pt)
  turtle(P, 700, 840, 470, 200, pat: 3, flip: 1, sw: 2.5pt)
  turtle(P, 790, 665, 440, 190, pat: 2, flip: -1, sw: 2.5pt)
  turtle(P, 810, 490, 410, 190, pat: 1, flip: 1, sw: 2.5pt)
  turtle(P, 760, 345, 260, 130, pat: 0, flip: -1, sw: 2.2pt)
  // 顶部小龟下的“最后一只更小的龟”暗示
  turtle(P, 745, 250, 120, 60, pat: 0, flip: -1, sw: 1.8pt)
}, size: 8pt)
