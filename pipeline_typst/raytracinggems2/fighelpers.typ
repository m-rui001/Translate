// ============================================================
// raytracinggems2 矢量图共用辅助（兔子、茶壶、BLAS 图标、命中组表）
// 仅在 figures/*.typ 中 import；不参与 audit（无同名原图）。
// 坐标约定：P(x,y)=(x,-y)，1pt = 原图 1 像素。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let P(x, y) = (x, -y)

// 兔子轮廓（归一化坐标 0..100，中心约 (35,42)）
#let bunny(cx, cy, s, col, outline: 1.4pt) = {
  let pts = ((20, 2), (25, 16), (30, 24), (34, 8), (40, 24), (46, 32), (43, 42),
             (54, 40), (64, 50), (68, 64), (64, 78), (52, 86), (32, 84), (16, 76),
             (8, 60), (6, 44), (14, 38), (20, 28), (16, 16))
  let pp = ()
  for q in pts { pp += (P(cx + (q.at(0) - 35) * s, cy + (q.at(1) - 42) * s),) }
  draw.line(..pp, close: true, fill: col, stroke: outline + black)
}

// 茶壶轮廓
#let teapot(cx, cy, s, col, outline: 1.4pt) = {
  let body = ()
  for i in range(25) {
    let a = 2 * calc.pi * i / 24
    body += (P(cx + 30 * s * calc.cos(a), cy + 22 * s * calc.sin(a) + 8 * s),)
  }
  draw.line(..body, close: true, fill: col, stroke: outline + black)
  draw.line(..(P(cx - 28 * s, cy - 2 * s), P(cx - 42 * s, cy - 18 * s), P(cx - 36 * s, cy - 20 * s), P(cx - 24 * s, cy - 10 * s)),
    close: true, fill: col, stroke: outline + black)
  draw.line(..(P(cx - 14 * s, cy - 16 * s), P(cx + 14 * s, cy - 16 * s), P(cx + 10 * s, cy - 24 * s), P(cx - 10 * s, cy - 24 * s)),
    close: true, fill: col, stroke: outline + black)
  draw.circle(P(cx, cy - 27 * s), radius: 3.5 * s, fill: col, stroke: outline + black)
  draw.line(..(P(cx + 28 * s, cy - 8 * s), P(cx + 42 * s, cy - 2 * s), P(cx + 42 * s, cy + 14 * s), P(cx + 28 * s, cy + 14 * s)),
    stroke: outline + black)
}

// BLAS 小图标
#let blas-box(x, y, w, h) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: white, stroke: 1.2pt + black)
  draw.rect(P(x + 8, y + 10), P(x + w - 8, y + h - 12), fill: white, stroke: 0.9pt + black)
  draw.content(P(x + w - 8, y + 10), anchor: "north-east", text(size: 12pt)[BLAS])
}

// 顶部 BLAS 结构区（三个几何：兔子、茶壶、兔子）
#let blas-top() = {
  draw.content(P(15, 22), anchor: "west", text(size: 16pt, weight: "bold")[Bottom-Level Acceleration Structures:])
  blas-box(35, 38, 58, 62)
  draw.content(P(108, 44), anchor: "west", text(size: 14pt)[Geometries:])
  bunny(150, 86, 0.78, white)
  draw.content(P(150, 136), anchor: "center", text(size: 13pt)[$G_("ID") = 0$])
  blas-box(258, 48, 58, 62)
  draw.content(P(332, 52), anchor: "west", text(size: 14pt)[Geometries:])
  teapot(378, 88, 0.66, white)
  draw.content(P(378, 136), anchor: "center", text(size: 13pt)[$G_("ID") = 0$])
  bunny(486, 60, 0.68, white)
  draw.content(P(486, 136), anchor: "center", text(size: 13pt)[$G_("ID") = 1$])
}

// 普通命中组表（仅 HG Record k）
#let hg-simple(x, y, n, cols) = {
  draw.content(P(x - 4, y - 10), anchor: "west", text(size: 14pt, weight: "bold")[Hit Group Records:])
  let cw = 76
  for k in range(n) {
    let fill = cols.at(k)
    draw.rect(P(x + k * cw, y), P(x + (k + 1) * cw, y + 62), fill: fill, stroke: 1.2pt + black)
    draw.content(P(x + (k + 0.5) * cw, y + 18), anchor: "center", text(size: 11pt, weight: "bold")[HG])
    draw.content(P(x + (k + 0.5) * cw, y + 32), anchor: "center", text(size: 11pt, weight: "bold")[Record])
    draw.content(P(x + (k + 0.5) * cw, y + 50), anchor: "center", text(size: 12pt, weight: "bold")[#k])
  }
}

// 复杂命中组表：entries 为 (fill, kind[Primary/Shadow], reff[0/1])
#let hg-detailed(x, y, entries, cw: 58) = {
  draw.content(P(x - 4, y - 10), anchor: "west", text(size: 14pt, weight: "bold")[Hit Group Records:])
  for k in range(entries.len()) {
    let (fill, kind, reff) = entries.at(k)
    draw.rect(P(x + k * cw, y), P(x + (k + 1) * cw, y + 62), fill: fill, stroke: 1.1pt + black)
    draw.content(P(x + (k + 0.5) * cw, y + 15), anchor: "center", text(size: 10.5pt, weight: "bold")[HG #k])
    draw.content(P(x + (k + 0.5) * cw, y + 31), anchor: "center", text(size: 10.5pt, weight: "bold")[#kind])
    draw.content(P(x + (k + 0.5) * cw, y + 48), anchor: "center", text(size: 9.5pt)[$R_("effect") = #reff$])
  }
}

// 平滑并集轮廓（blobby 等值线近似）：从中心沿 160 条射线二分求隐式场零点。
// cs 为各球心（像素坐标，y 向下），R 为各球半径，k 为平滑融合宽度。
#let blob-path(cx, cy, cs, R, k: 28) = {
  let pts = ()
  let n = 160
  for i in range(n) {
    let a = 2 * calc.pi * i / n
    let dx = calc.cos(a)
    let dy = calc.sin(a)
    let lo = 0.0
    let hi = 340.0
    for _ in range(18) {
      let mid = (lo + hi) / 2
      let x = cx + mid * dx
      let y = cy + mid * dy
      let sm = 1e9
      for c in cs {
        let d = calc.sqrt((x - c.at(0)) * (x - c.at(0)) + (y - c.at(1)) * (y - c.at(1))) - R
        if sm > 1e8 {
          sm = d
        } else {
          let h = calc.max(0.0, calc.min(1.0, 0.5 + 0.5 * (d - sm) / k))
          sm = d * (1 - h) + sm * h - k * h * (1 - h)
        }
      }
      if sm < 0 { lo = mid } else { hi = mid }
    }
    pts.push(P(cx + lo * dx, cy + lo * dy))
  }
  pts
}


// 图 35-6/35-8/35-10 共用的 blobby 平滑并集外形点集（像素坐标，已由隐式场提取）
#let blob-outer-pts = ((264.0, 17.9), (245.0, 22.4), (228.0, 30.3), (212.0, 42.0), (199.0, 56.3), (189.1, 73.0), (182.8, 91.0), (180.1, 110.0), (181.3, 130.0), (185.4, 146.0), (192.0, 160.7), (200.8, 174.0), (212.0, 186.0), (224.0, 195.2), (237.0, 202.4), (251.0, 207.5), (270.0, 211.4), (275.3, 215.0), (277.0, 222.0), (275.1, 239.0), (275.4, 253.0), (281.2, 278.0), (287.1, 291.0), (295.0, 303.0), (304.0, 313.2), (315.0, 322.5), (337.0, 334.5), (362.0, 340.5), (387.0, 339.8), (411.0, 332.8), (432.0, 320.2), (449.0, 303.0), (459.9, 285.0), (472.0, 254.2), (475.0, 257.3), (487.6, 290.0), (501.9, 310.0), (523.0, 327.1), (536.0, 333.7), (549.0, 338.0), (563.0, 340.5), (578.0, 340.9), (592.0, 339.1), (606.0, 335.2), (619.0, 329.4), (631.0, 321.7), (642.0, 312.2), (651.5, 301.0), (663.5, 279.0), (669.5, 254.0), (668.7, 228.0), (661.4, 204.0), (647.6, 182.0), (628.0, 164.1), (608.0, 153.5), (578.0, 146.5), (572.6, 143.0), (570.6, 136.0), (571.4, 106.0), (565.5, 82.0), (552.0, 58.0), (543.0, 47.8), (532.0, 38.5), (512.0, 27.3), (489.0, 21.0), (465.0, 20.5), (442.0, 25.8), (422.0, 35.8), (404.9, 50.0), (393.1, 65.0), (380.0, 92.0), (376.0, 95.5), (373.0, 92.4), (363.9, 71.0), (356.0, 57.7), (345.0, 44.8), (332.0, 34.1), (317.0, 25.6), (300.0, 19.8), (282.0, 17.1),)
#let blob-green-pts = ((265.0, 40.0), (250.0, 44.0), (236.0, 51.2), (224.0, 60.9), (214.2, 73.0), (207.4, 86.0), (203.1, 101.0), (202.1, 117.0), (204.2, 132.0), (208.7, 145.0), (215.6, 157.0), (224.0, 167.1), (234.8, 176.0), (254.0, 185.4), (290.0, 191.9), (299.3, 197.0), (301.4, 202.0), (301.7, 208.0), (297.0, 245.0), (300.0, 265.0), (305.0, 277.7), (312.0, 289.0), (321.0, 299.0), (331.0, 306.8), (342.0, 312.7), (354.0, 316.8), (378.0, 318.8), (401.4, 313.0), (421.9, 300.0), (436.7, 282.0), (445.3, 260.0), (447.0, 242.0), (442.7, 210.0), (443.5, 200.0), (448.7, 195.0), (460.0, 192.9), (486.0, 194.0), (494.0, 196.2), (499.0, 200.0), (501.3, 209.0), (498.0, 246.0), (502.3, 269.0), (508.3, 282.0), (516.2, 293.0), (526.0, 302.4), (538.0, 310.3), (551.0, 315.7), (564.0, 318.5), (578.0, 318.8), (592.0, 316.6), (605.0, 311.8), (617.0, 304.7), (627.0, 296.0), (635.8, 285.0), (644.4, 267.0), (647.9, 247.0), (646.0, 227.0), (639.3, 209.0), (626.0, 190.9), (608.0, 177.7), (590.0, 171.0), (557.6, 166.0), (549.0, 161.0), (546.6, 150.0), (549.9, 114.0), (546.7, 95.0), (541.9, 83.0), (535.0, 72.0), (526.0, 62.0), (516.0, 54.2), (495.0, 44.7), (473.0, 42.0), (450.0, 46.3), (430.0, 57.0), (421.0, 65.0), (412.9, 75.0), (406.7, 86.0), (402.4, 98.0), (400.0, 118.0), (404.3, 152.0), (403.0, 162.0), (400.0, 165.1), (394.0, 166.7), (365.0, 165.7), (353.0, 163.6), (348.0, 157.8), (347.5, 148.0), (351.8, 119.0), (351.3, 104.0), (345.7, 84.0), (335.4, 67.0), (321.0, 53.3), (304.0, 44.0), (285.0, 39.4),)

// 将像素点集移位并转为 CeTZ 坐标
#let blob-poly(pts, dx: 0, dy: 0) = {
  let out = ()
  for p in pts { out.push(P(p.at(0) + dx, p.at(1) + dy)) }
  out
}

// 两圆交集透镜区域的边界点列（像素坐标，y 向下）
#let lens-path(x1, y1, r1, x2, y2, r2, n: 24) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let d = calc.sqrt(dx * dx + dy * dy)
  let a = (r1 * r1 - r2 * r2 + d * d) / (2 * d)
  let phi = calc.atan2(dx, dy) / 1rad
  let d1 = calc.acos(calc.max(-1.0, calc.min(1.0, a / r1))) / 1rad
  let d2 = calc.acos(calc.max(-1.0, calc.min(1.0, (d - a) / r2))) / 1rad
  let pts = ()
  // 圆 1 上朝向圆 2 的弧
  for i in range(n + 1) {
    let t = -d1 + 2 * d1 * i / n
    pts.push(P(x1 + r1 * calc.cos(phi + t), y1 + r1 * calc.sin(phi + t)))
  }
  // 圆 2 上朝向圆 1 的弧（反向连接）
  for i in range(n + 1) {
    let t = -d2 + 2 * d2 * i / n
    pts.push(P(x2 + r2 * calc.cos(phi + calc.pi + t), y2 + r2 * calc.sin(phi + calc.pi + t)))
  }
  pts
}

// 镜头/传感器光学几何底图（849×496，zh_ch31 系列共用）
#let optical-bench() = {
  let yel = rgb(255, 240, 150).transparentize(35%)
  draw.rect(P(0, 0), P(849, 496), fill: white, stroke: none)
  // 光轴
  draw.line(P(0, 244), P(820, 244), stroke: 1.2pt + rgb(120, 120, 120))
  // 黄色光束锥（传感器 → 镜片 → 像面）
  draw.line(..(P(86, 146), P(326, 210), P(326, 278), P(86, 386)), close: true, fill: yel, stroke: none)
  draw.line(..(P(350, 210), P(700, 146), P(700, 386), P(350, 278)), close: true, fill: yel, stroke: none)
  // 传感器绿色竖条
  draw.line(P(86, 140), P(86, 390), stroke: 5pt + rgb(90, 170, 90))
  // 竖直参考虚线（传感器平面、像平面）
  draw.line(P(84, 110), P(84, 420), stroke: (paint: black, thickness: 1.1pt, dash: (6pt, 5pt)))
  draw.line(P(694, 110), P(694, 420), stroke: (paint: black, thickness: 1.1pt, dash: (6pt, 5pt)))
  // 镜头（双凸透镜轮廓，灰色）
  let lpts = ()
  for i in range(16) {
    let t = -1 + 2 * i / 15
    lpts.push(P(326 + 9 * (1 - t * t), 244 + 48 * t))
  }
  for i in range(16) {
    let t = 1 - 2 * i / 15
    lpts.push(P(350 - 9 * (1 - t * t), 244 + 48 * t))
  }
  draw.line(..lpts, close: true, fill: rgb(210, 210, 210).transparentize(30%), stroke: 1.2pt + rgb(100, 100, 100))
  // 镜头面虚线
  draw.line(P(338, 190), P(338, 420), stroke: (paint: rgb(120, 120, 120), thickness: 1pt, dash: (5pt, 4pt)))
  // 底部绿色分隔线
  draw.line(P(14, 475), P(836, 475), stroke: 5pt + rgb(0, 71, 49))
}
