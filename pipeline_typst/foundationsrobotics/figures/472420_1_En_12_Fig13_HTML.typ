// 图 12.13  第一角投影与第三角投影的对比（上方为空间投影箱，下方为展开后的三视图）
// 原图 1181×1384
#import "_kit.typ": *
#fig(1181, 1384, wcm: 14, h => {
  let (P, rect, circle, ellipse, txt, ln, pl, arr) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let lw = st(blk, 2.2pt)
  let thin = st(blk, 1.4pt)
  let dash = st(blk, 1.4pt, dash: "dashed")
  // 右侧第三角面板的灰色底板
  rect(606, 38, 1174, 1308, fill: rgb("#9a9a9a"), stroke: none)
  // 左侧第一角面板的浅底
  rect(15, 38, 585, 1308, fill: rgb("#f4f4f4"), stroke: none)
  // 通用：绘制一个 L 形台阶块（轴测简化），s 为缩放，dark 控制着色
  let block(cx, cy, s: 1.0) = {
    let w = 70 * s
    let d = 44 * s
    let h = 80 * s
    // 正面（左前）
    pl(((cx - w, cy - 30 * s), (cx - w + d, cy - 10 * s), (cx - w + d, cy - 10 * s + h), (cx - w, cy - 30 * s + h)),
      fill: rgb("#6f6f6f"), stroke: thin, close: true)
    // 侧面（右前）
    pl(((cx - w + d, cy - 10 * s), (cx + w, cy - 40 * s), (cx + w, cy - 40 * s + h * 0.72), (cx - w + d, cy - 10 * s + h)),
      fill: rgb("#8f8f8f"), stroke: thin, close: true)
    // 顶面
    pl(((cx - w, cy - 30 * s), (cx + w - d, cy - 58 * s), (cx + w, cy - 40 * s), (cx - w + d, cy - 10 * s)),
      fill: rgb("#b5b5b5"), stroke: thin, close: true)
  }
  // 视图轮廓小图（A/B/C 投影，简化为二维轮廓）
  let shape-view(cx, cy, w, hh, kind, s: 1.0) = {
    if kind == "A" {
      // 竖直面: L 形
      pl(((cx - w * 0.55, cy + hh * 0.55), (cx - w * 0.55, cy - hh * 0.2), (cx - w * 0.2, cy - hh * 0.55),
          (cx + w * 0.25, cy - hh * 0.55), (cx + w * 0.25, cy - hh * 0.05), (cx + w * 0.55, cy - hh * 0.05),
          (cx + w * 0.55, cy + hh * 0.55)), stroke: lw, close: true)
    } else if kind == "C" {
      pl(((cx - w * 0.4, cy + hh * 0.5), (cx - w * 0.4, cy - hh * 0.45), (cx + w * 0.3, cy - hh * 0.45),
          (cx + w * 0.55, cy - hh * 0.15), (cx + w * 0.55, cy + hh * 0.5)), stroke: lw, close: true)
      ln((cx - w * 0.4, cy + hh * 0.1), (cx + w * 0.55, cy + hh * 0.1), stroke: thin)
    } else {
      // B: 俯视 U 形
      pl(((cx - w * 0.55, cy - hh * 0.4), (cx + w * 0.55, cy - hh * 0.4), (cx + w * 0.55, cy + hh * 0.4),
          (cx + w * 0.3, cy + hh * 0.4), (cx + w * 0.3, cy), (cx - w * 0.3, cy), (cx - w * 0.3, cy + hh * 0.4),
          (cx - w * 0.55, cy + hh * 0.4)), stroke: lw, close: true)
    }
  }
  // ================= 第一角投影（左）=================
  // --- 上方空间箱 ---
  // 三投影面：左侧竖直面、右侧侧平面、下方水平面（斜四边形）
  pl(((90, 214), (346, 68), (346, 474), (90, 620)), fill: white, stroke: lw, close: true)
  pl(((346, 68), (558, 146), (558, 432), (346, 474)), fill: white, stroke: lw, close: true)
  pl(((90, 620), (346, 474), (558, 432), (302, 590)), fill: white, stroke: lw, close: true)
  // 平面名称
  txt(180, 156, "垂直面", size: 16pt, anchor: "center", angle: -27deg)
  txt(460, 128, "RIGHT PROFILE PLANE", size: 16pt, anchor: "center", angle: 19deg)
  txt(336, 592, "水平面", size: 16pt, anchor: "center", angle: -26deg)
  // A、C、B 投影视图
  shape-view(160, 300, 78, 116, "A")
  txt(168, 360, "A", size: 17pt)
  shape-view(470, 290, 62, 88, "C")
  txt(470, 322, "C", size: 17pt)
  shape-view(310, 574, 92, 58, "B")
  txt(330, 592, "B", size: 17pt)
  // 中央物体
  block(290, 390, s: 0.9)
  // 投影连线（细虚线箭头）
  for (a, b) in (((250, 300), (120, 270)), ((250, 250), (120, 180)), ((330, 400), (430, 360)), ((320, 500), (280, 560)), ((360, 470), (430, 520))) {
    arr(a, b, col: blk, t: 1.1pt, scale: 0.42)
  }
  // 向下箭头
  arr((302, 656), (302, 716), col: blk, t: 5pt, scale: 0.75)
  // --- 下方展开图 ---
  // 三个展开平面（带点状底纹）
  pl(((60, 900), (320, 736), (556, 810), (300, 1000)), fill: rgb("#e2e2e2"), stroke: dash, close: true)
  pl(((60, 900), (60, 1180), (300, 1240), (320, 1000)), fill: rgb("#dedede"), stroke: dash, close: true)
  pl(((556, 810), (556, 1060), (300, 1240), (320, 1000)), fill: rgb("#e6e6e6"), stroke: dash, close: true)
  // 展开后的投影视图
  shape-view(140, 1030, 86, 120, "A")
  shape-view(500, 900, 62, 130, "C")
  shape-view(248, 960, 124, 78, "B")
  // 展开后中央虚线物体
  let block-dash = {
    let cx = 300
    let cy = 850
    let s = 0.72
    let w = 70 * s
    let d = 44 * s
    let h = 80 * s
    pl(((cx - w, cy - 30 * s), (cx - w + d, cy - 10 * s), (cx - w + d, cy - 10 * s + h), (cx - w, cy - 30 * s + h)), stroke: dash, close: true)
    pl(((cx - w + d, cy - 10 * s), (cx + w, cy - 40 * s), (cx + w, cy - 40 * s + h * 0.72), (cx - w + d, cy - 10 * s + h)), stroke: dash, close: true)
    pl(((cx - w, cy - 30 * s), (cx + w - d, cy - 58 * s), (cx + w, cy - 40 * s), (cx - w + d, cy - 10 * s)), stroke: dash, close: true)
  }
  block-dash
  // 旋转圆弧箭头
  let rarc(cx, cy, r, a0, a1) = {
    let n = 16
    let last = none
    for i in range(0, n + 1) {
      let a = (a0 + (a1 - a0) * i / n) * 1deg
      let pt = (cx + r * calc.cos(a), cy + r * calc.sin(a))
      if last != none { ln(last, pt, stroke: st(blk, 1.6pt)) }
      last = pt
    }
  }
  rarc(360, 800, 150, 12, -48)
  arr((360 + 150 * calc.cos(-48deg), 800 + 150 * calc.sin(-48deg)), (360 + 150 * calc.cos(-56deg), 800 + 150 * calc.sin(-56deg)), col: blk, t: 1.6pt, scale: 0.5)
  rarc(330, 1040, 130, 70, 120)
  // 底部标题
  txt(318, 1364, "第一角投影", size: 24pt, anchor: "center")
  // ================= 第三角投影（右）=================
  // --- 上方空间箱 ---
  pl(((650, 240), (886, 92), (886, 510), (650, 664)), fill: white, stroke: lw, close: true)
  pl(((650, 240), (450, 320), (450, 560), (650, 664)), fill: white, stroke: lw, close: true)
  pl(((886, 92), (1088, 172), (1088, 420), (886, 510)), fill: white, stroke: lw, close: true)
  pl(((650, 240), (886, 92), (1088, 172), (850, 300)), fill: rgb("#e8e8e8"), stroke: lw, close: true)
  // 平面名称
  txt(762, 146, "水平面", size: 16pt, anchor: "center", angle: -26deg)
  txt(1124, 480, "垂直面", size: 16pt, anchor: "center", angle: -26deg)
  txt(556, 470, "RIGHT PROFILE PLANE", size: 16pt, anchor: "center", angle: 44deg)
  // 物体：中央台阶块
  let block2(cx, cy, s: 1.0) = {
    let w = 68 * s
    let d = 42 * s
    let h = 76 * s
    pl(((cx - w, cy - 30 * s), (cx - w + d, cy - 10 * s), (cx - w + d, cy - 10 * s + h), (cx - w, cy - 30 * s + h)),
      fill: rgb("#d8d8d8"), stroke: thin, close: true)
    pl(((cx - w + d, cy - 10 * s), (cx + w, cy - 40 * s), (cx + w, cy - 40 * s + h * 0.72), (cx - w + d, cy - 10 * s + h)),
      fill: rgb("#f2f2f2"), stroke: thin, close: true)
    pl(((cx - w, cy - 30 * s), (cx + w - d, cy - 58 * s), (cx + w, cy - 40 * s), (cx - w + d, cy - 10 * s)),
      fill: rgb("#ffffff"), stroke: thin, close: true)
  }
  block2(760, 420, s: 0.95)
  // 三个投影视图（位于物体与观察者之间的投影面上）
  shape-view(672, 366, 42, 58, "B")
  txt(672, 380, "B", size: 15pt)
  shape-view(930, 330, 60, 84, "A")
  txt(948, 366, "A", size: 15pt)
  shape-view(600, 452, 58, 82, "C")
  txt(596, 474, "C", size: 15pt)
  // 投影射线箭头
  for (a, b) in (((710, 330), (710, 230)), ((890, 400), (1020, 400)), ((790, 460), (720, 520)), ((720, 300), (660, 150)), ((840, 400), (950, 330))) {
    arr(a, b, col: blk, t: 1.1pt, scale: 0.42)
  }
  // 向下箭头
  arr((858, 692), (858, 752), col: blk, t: 5pt, scale: 0.75)
  // --- 下方展开图 ---
  // 三个展开平面（浅灰底 + 点纹）
  pl(((640, 900), (930, 738), (1140, 900), (850, 1090)), fill: rgb("#e7e7e7"), stroke: st(blk, 1.4pt), close: true)
  pl(((640, 900), (850, 1090), (850, 1280), (640, 1100)), fill: rgb("#ececec"), stroke: st(blk, 1.4pt), close: true)
  pl(((850, 1090), (1140, 900), (1140, 1100), (850, 1280)), fill: rgb("#e2e2e2"), stroke: st(blk, 1.4pt), close: true)
  // 各面上的投影轮廓
  shape-view(880, 850, 86, 62, "B")
  shape-view(760, 1090, 56, 88, "C")
  shape-view(1010, 1090, 62, 100, "A")
  // 中央虚线物体
  let block3(cx, cy, s: 0.8) = {
    let w = 64 * s
    let d = 40 * s
    let h = 74 * s
    pl(((cx - w, cy - 30 * s), (cx - w + d, cy - 10 * s), (cx - w + d, cy - 10 * s + h), (cx - w, cy - 30 * s + h)), stroke: dash, close: true)
    pl(((cx - w + d, cy - 10 * s), (cx + w, cy - 40 * s), (cx + w, cy - 40 * s + h * 0.72), (cx - w + d, cy - 10 * s + h)), stroke: dash, close: true)
    pl(((cx - w, cy - 30 * s), (cx + w - d, cy - 58 * s), (cx + w, cy - 40 * s), (cx - w + d, cy - 10 * s)), stroke: dash, close: true)
  }
  block3(860, 990, s: 0.78)
  // 展开旋转圆弧
  rarc(760, 930, 130, 24, -12)
  rarc(900, 1010, 150, 118, 170)
  txt(890, 1364, "第三角投影", size: 24pt, anchor: "center")
})
