// ============================================================
// ch45 体绘制插图共用矢量示意辅助（云数据集 / 脑数据集 / 传递函数图）
// 约定：px 坐标（左上原点、y 向下），通过 P(x,y) = (x, -y) 映射；
// 各页面 1pt = 原图 1px，坐标与 ch45_fig03..09 原图像素一一对应。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let P(x, y) = (x, -y)

// 椭圆
#let oval(cx, cy, rx, ry, fill, stroke: none, w: 0pt, rot: 0deg) = {
  let a = rot.rad()
  let pts = ()
  for i in range(24) {
    let t = i / 24 * 2 * calc.pi
    let x = rx * calc.cos(t)
    let y = ry * calc.sin(t)
    pts += (P(cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a)),)
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}
// 平滑闭合团块
#let blob(pts, fill, stroke: none, w: 0pt) = {
  let q = ()
  for p in pts { q += (P(p.at(0), p.at(1)),) }
  draw.catmull(..q, close: true, fill: fill, stroke: stroke)
}

// 灰白圆台基座（体数据下方的灰色圆盘/底座）
#let pedestal(cx, cy, rx, ry) = {
  oval(cx, cy + ry * 0.55, rx, ry, rgb(146, 146, 146))
  oval(cx, cy, rx, ry, rgb(212, 212, 212), stroke: 0.8pt + rgb(160, 160, 160))
  oval(cx - rx * 0.2, cy - ry * 0.25, rx * 0.5, ry * 0.3, rgb(238, 238, 238))
}

// ===== 云数据集体渲染 =====
// cx, cy 为云团中心；w 云宽；mode: "path" (路径追踪，棕褐/灰蓝),
// "fg" (FG 梯度着色，亮黄/亮蓝), "ssg" (SSG 单点着色，暗阴影/高对比),
// "layered" 用于 ch45_fig03 的棕云蓝底
#let cloud(cx, cy, w, h, mode: "path", light: 1.0) = {
  let brown-hi = if mode == "fg" { rgb(250, 196, 74) } else if mode == "ssg" { rgb(198, 150, 86) } else { rgb(188, 146, 96) }
  let brown = if mode == "fg" { rgb(232, 164, 40) } else if mode == "ssg" { rgb(146, 108, 58) } else { rgb(150, 110, 66) }
  let brown-lo = if mode == "fg" { rgb(196, 130, 30) } else if mode == "ssg" { rgb(92, 64, 34) } else { rgb(108, 76, 44) }
  let blue-hi = if mode == "fg" { rgb(110, 170, 240) } else if mode == "ssg" { rgb(72, 120, 196) } else { rgb(96, 128, 178) }
  let blue = if mode == "fg" { rgb(54, 112, 206) } else if mode == "ssg" { rgb(34, 70, 140) } else { rgb(56, 84, 140) }
  let blue-lo = if mode == "fg" { rgb(26, 64, 150) } else if mode == "ssg" { rgb(18, 40, 88) } else { rgb(34, 52, 96) }

  // 基座
  pedestal(cx + w * 0.02, cy + h * 0.62, w * 0.44, h * 0.12)

  // 下层蓝色云团（横向铺展）
  for i in range(10) {
    let t = i / 9
    let x = cx - w * 0.42 + t * w * 0.84
    let yy = cy + h * 0.36 + 0.05 * h * calc.sin(i * 1.7)
    let rr = (0.15 + 0.07 * calc.sin(i * 1.3)) * w
    oval(x, yy, rr, rr * 0.42, blue, stroke: none)
    oval(x - rr * 0.2, yy - rr * 0.12, rr * 0.55, rr * 0.2, blue-hi)
  }
  // 蓝色云边缘细碎团块
  for i in range(14) {
    let a = i * 2.399963
    let rr = w * (0.34 + 0.10 * calc.sin(i * 1.9))
    let x = cx + rr * calc.cos(a) * 1.15
    let y = cy + h * 0.34 + rr * 0.28 * calc.sin(a)
    draw.circle(P(x, y), radius: w * (0.045 + 0.025 * calc.abs(calc.sin(i * 1.3))),
      fill: if calc.rem(i, 2) == 0 { blue } else { blue-lo }, stroke: none)
  }

  // 上层棕黄色云团（多团块堆叠）
  let blobs = (
    (-0.24, -0.06, 0.22, 0.26), (-0.08, -0.22, 0.24, 0.28), (0.10, -0.20, 0.25, 0.26),
    (0.26, -0.02, 0.22, 0.24), (0.02, 0.02, 0.26, 0.26), (-0.16, 0.08, 0.22, 0.22),
    (0.18, 0.10, 0.20, 0.20), (-0.02, -0.08, 0.30, 0.26),
  )
  for b in blobs {
    let bx = cx + b.at(0) * w
    let by = cy + b.at(1) * h
    let rx = b.at(2) * w
    let ry = b.at(3) * h
    oval(bx, by, rx, ry, brown, stroke: none)
    oval(bx - rx * 0.22, by - ry * 0.25, rx * 0.62, ry * 0.62, brown-hi)
    oval(bx + rx * 0.3, by + ry * 0.32, rx * 0.48, ry * 0.4, brown-lo)
  }
  // 云团表面的颗粒/蓬松小团
  for i in range(40) {
    let th = i * 2.399963
    let rr = 0.9 * calc.sqrt(calc.rem(i * 0.37 + 0.07, 1))
    let x = cx + w * 0.34 * rr * calc.cos(th) * 1.2
    let y = cy - h * 0.06 + h * 0.30 * rr * calc.sin(th)
    draw.circle(P(x, y), radius: w * (0.025 + 0.02 * calc.abs(calc.sin(i * 1.3))),
      fill: if calc.rem(i, 3) == 0 { brown-hi } else if calc.rem(i, 3) == 1 { brown } else { brown-lo },
      stroke: none)
  }
  // SSG：底部与背光侧显著加深的阴影
  if mode == "ssg" {
    oval(cx - w * 0.16, cy + h * 0.16, w * 0.34, h * 0.14, rgb(40, 48, 88, 150))
    oval(cx + w * 0.22, cy + h * 0.20, w * 0.22, h * 0.12, rgb(32, 36, 72, 150))
    oval(cx - w * 0.28, cy - h * 0.02, w * 0.12, h * 0.14, rgb(64, 44, 22, 150))
  }
  if mode == "fg" {
    // FG：高光更亮、蓝云更鲜亮
    oval(cx - w * 0.06, cy - h * 0.18, w * 0.2, h * 0.16, rgb(255, 232, 150, 150))
    oval(cx + w * 0.05, cy + h * 0.38, w * 0.28, h * 0.06, rgb(90, 150, 240, 140))
  }
}

// ===== 脑数据集体渲染（俯视/后视，双半球） =====
// mode: "path"（暗噪声蓝）, "denoise"（平滑亮蓝）, "fg"（亮青蓝）,
// "ssg"（深蓝、强遮蔽）, "blueplain"（ch45_fig03 基础蓝）
#let brain(cx, cy, w, h, mode: "blueplain", pedestal-on: true) = {
  if pedestal-on {
    pedestal(cx + 4, cy + h * 0.48, w * 0.66, h * 0.10)
  }
  let base-hi = if mode == "ssg" { rgb(46, 118, 190) } else if mode == "path" { rgb(64, 110, 176) } else if mode == "fg" { rgb(90, 196, 244) } else if mode == "denoise" { rgb(122, 190, 238) } else { rgb(128, 172, 220) }
  let base = if mode == "ssg" { rgb(22, 66, 128) } else if mode == "path" { rgb(34, 74, 136) } else if mode == "fg" { rgb(48, 148, 226) } else if mode == "denoise" { rgb(82, 152, 222) } else { rgb(96, 142, 198) }
  let base-lo = if mode == "ssg" { rgb(12, 34, 78) } else if mode == "path" { rgb(18, 42, 90) } else if mode == "fg" { rgb(26, 96, 180) } else if mode == "denoise" { rgb(48, 112, 190) } else { rgb(60, 102, 160) }
  let bone = if mode == "ssg" { rgb(212, 196, 130) } else if mode == "fg" { rgb(226, 198, 120) } else { rgb(196, 176, 112) }

  // 背景噪声（仅 path 模式）
  if mode == "path" {
    for i in range(90) {
      let fx = calc.rem(i * 0.6180339887, 1)
      let fy = calc.rem(i * 0.7548776662, 1)
      let x = cx - w * 0.62 + fx * w * 1.24
      let y = cy - h * 0.52 + fy * h * 1.02
      draw.circle(P(x, y), radius: 1.2 + 1.2 * calc.abs(calc.sin(i * 1.7)),
        fill: if calc.rem(i, 2) == 0 { rgb(96, 112, 134) } else { rgb(130, 144, 160) }, stroke: none)
    }
  }

  // 顶部脑干/小脑小结构
  oval(cx - 2, cy - h * 0.47, w * 0.14, h * 0.11, base-lo)
  oval(cx - 4, cy - h * 0.47, w * 0.08, h * 0.07, bone)
  // 左侧半球
  blob(((cx - 2, cy - h * 0.34), (cx - w * 0.30, cy - h * 0.38), (cx - w * 0.52, cy - h * 0.16),
    (cx - w * 0.54, cy + h * 0.10), (cx - w * 0.40, cy + h * 0.38), (cx - w * 0.14, cy + h * 0.46),
    (cx - 2, cy + h * 0.40)), base, stroke: 0.8pt + base-lo)
  // 右侧半球
  blob(((cx + 2, cy - h * 0.34), (cx + w * 0.32, cy - h * 0.38), (cx + w * 0.54, cy - h * 0.14),
    (cx + w * 0.54, cy + h * 0.12), (cx + w * 0.38, cy + h * 0.38), (cx + w * 0.12, cy + h * 0.46),
    (cx + 2, cy + h * 0.40)), base, stroke: 0.8pt + base-lo)
  // 半球亮区（顶面）
  oval(cx - w * 0.26, cy - h * 0.10, w * 0.22, h * 0.22, base-hi)
  oval(cx + w * 0.24, cy - h * 0.08, w * 0.22, h * 0.22, base-hi)
  // 半球暗区（底部）
  oval(cx - w * 0.20, cy + h * 0.28, w * 0.24, h * 0.14, base-lo)
  oval(cx + w * 0.22, cy + h * 0.28, w * 0.24, h * 0.14, base-lo)
  // 中央纵裂（暗线）
  draw.line(P(cx, cy - h * 0.34), P(cx + 2, cy + h * 0.38), stroke: 2.4pt + base-lo)
  // 脑回纹理（曲线）
  let n = if mode == "denoise" or mode == "blueplain" { 8 } else { 12 }
  for i in range(n) {
    let t = i / (n - 1)
    let yy = cy - h * 0.30 + t * h * 0.66
    let wl = w * (0.20 + 0.10 * calc.sin(i * 1.7))
    draw.catmull(P(cx - w * 0.10 - wl, yy + h * 0.05 * calc.sin(i)), P(cx - w * 0.10, yy - h * 0.04 * calc.cos(i)),
      P(cx - w * 0.06, yy + h * 0.03 * calc.sin(i * 2.1)),
      stroke: (paint: base-lo, thickness: 2.0pt, cap: "round"))
    draw.catmull(P(cx + w * 0.10, yy + h * 0.04 * calc.cos(i)), P(cx + w * 0.10 + wl, yy - h * 0.05 * calc.sin(i)),
      P(cx + w * 0.06 + wl * 0.8, yy + h * 0.02 * calc.sin(i * 1.9)),
      stroke: (paint: base-lo, thickness: 2.0pt, cap: "round"))
  }
  // 中部白色高光（脑梁/脑室）
  oval(cx, cy, w * 0.10, h * 0.16, base-hi)
  // FG/SSG 额外明暗
  if mode == "fg" {
    oval(cx - w * 0.08, cy - h * 0.04, w * 0.12, h * 0.18, rgb(196, 236, 252, 150))
    oval(cx + w * 0.10, cy + h * 0.06, w * 0.12, h * 0.18, rgb(160, 224, 250, 140))
  }
  if mode == "ssg" {
    oval(cx - w * 0.08, cy + h * 0.16, w * 0.34, h * 0.2, rgb(10, 24, 60, 140))
    oval(cx + w * 0.08, cy - h * 0.18, w * 0.3, h * 0.16, rgb(10, 24, 60, 120))
  }
}

// ===== 传递函数图（不透明度曲线下的多色渐变填充） =====
// x0,y0 左上；w,h 为绘图区尺寸；kind: "brain" / "cloud"
#let transfer(x0, y0, w, h, kind: "brain") = {
  // 绘图区浅色面板
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: rgb(255, 255, 252), stroke: 0.8pt + rgb(190, 186, 176))
  // 不透明度曲线控制点（归一化高度 0..1）
  let pts = if kind == "brain" {
    ((0, 0.10), (0.04, 0.46), (0.07, 0.14), (0.12, 0.84), (0.15, 0.28), (0.21, 0.42),
     (0.27, 0.32), (0.35, 0.38), (0.44, 0.42), (0.52, 0.48), (0.60, 0.60), (0.68, 0.74),
     (0.78, 0.66), (0.87, 0.42), (0.93, 0.28), (0.97, 0.40), (1, 0.34))
  } else {
    ((0, 0.08), (0.08, 0.20), (0.16, 0.07), (0.24, 0.26), (0.30, 0.11), (0.40, 0.20),
     (0.50, 0.09), (0.60, 0.18), (0.68, 0.09), (0.74, 0.16), (0.80, 0.72), (0.84, 0.90),
     (0.88, 0.46), (0.94, 0.30), (1, 0.36))
  }
  let cols = if kind == "brain" {
    (rgb(36, 60, 190), rgb(40, 130, 236), rgb(70, 210, 230), rgb(150, 224, 140), rgb(244, 224, 96), rgb(246, 160, 40), rgb(226, 44, 30))
  } else {
    (rgb(40, 70, 170), rgb(110, 150, 200), rgb(190, 190, 180), rgb(220, 170, 90), rgb(230, 140, 40), rgb(200, 80, 30), rgb(140, 40, 20))
  }
  let n = 180
  let baseline = y0 + h - 8
  // 按控制点线性插值求某 x 处的曲线高度
  let hgt(t) = {
    let v = pts.at(0).at(1)
    for k in range(pts.len() - 1) {
      let (xa, ya) = pts.at(k)
      let (xb, yb) = pts.at(k + 1)
      if t >= xa and t <= xb and xb > xa {
        v = ya + (yb - ya) * (t - xa) / (xb - xa)
      }
    }
    v
  }
  // 逐列填充曲线下方区域（横向颜色渐变）
  for i in range(n) {
    let t0 = i / n
    let t1 = (i + 1) / n
    let tm = (t0 + t1) / 2
    let ci = int(tm * (cols.len() - 1))
    let f = tm * (cols.len() - 1) - ci
    let c = color.mix((cols.at(ci), 100% * (1 - f)), (cols.at(ci + 1), 100% * f))
    let yy = y0 + h * (1 - hgt(tm))
    draw.rect(P(x0 + w * t0, yy), P(x0 + w * t1 + 0.4, baseline), fill: c, stroke: none)
  }
  // 曲线轮廓
  let q = ()
  for i in range(n + 1) {
    let t = i / n
    q += (P(x0 + w * t, y0 + h * (1 - hgt(t))),)
  }
  draw.line(..q, stroke: (paint: rgb(50, 50, 50, 200), thickness: 1.1pt, join: "round"))
  // 基线
  draw.line(P(x0, baseline), P(x0 + w, baseline), stroke: 0.8pt + rgb(90, 86, 80))
}
