// =====================================================================
// 图 7.6 —— 液体活检（血液）中循环肿瘤标志物检测流程与仪器
// 原图：fig_7.6.png（1247×906 px）
// 纯 CeTZ 手绘：左侧人体（肺、气道、肿瘤）、蓝色血管与肿瘤团、
// 循环标志物（CTC、cfDNA、细胞外囊泡）、采血管、NGS 测序；
// 底部电镜、分子排阻色谱（SEC）、Western blot、PCR 仪器与标签。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1247
#let H = 906
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.8pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 5.8pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

#let purple = rgb("#7a3a7a")

// 循环肿瘤细胞（紫色带刺圆）
#let ctc(cx, cy, r: 17) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#a85aa8"), stroke: rgb("#5a2a5a"))
  draw.circle(P(cx, cy), radius: r * 0.55 * u, fill: rgb("#5a2a5a"), stroke: none)
  for k in range(10) {
    let a = k * 36deg
    draw.circle(P(cx + r * calc.cos(a), cy + r * calc.sin(a)), radius: r * 0.32 * u, fill: rgb("#a85aa8"), stroke: none)
  }
}

// 细胞外囊泡（粉双圈）
#let ev(cx, cy, r: 15) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#f6dce8"), stroke: rgb("#d98ab0"))
  draw.circle(P(cx, cy), radius: r * 0.6 * u, fill: rgb("#e8a8c8"), stroke: rgb("#c07a9a"))
}

// DNA 片段（小双螺旋）
#let cfDNA(cx, cy, w: 42, h: 14, ang: 0deg) = {
  for k in range(2) {
    let ph = if k == 0 { 0deg } else { 180deg }
    let pts = ()
    for i in range(14) {
      let t = i / 13
      let x = w * (t - 0.5)
      let y = h * 0.5 * calc.sin(t * 540deg + ph)
      pts.push(P(cx + x * calc.cos(ang) - y * calc.sin(ang), cy + x * calc.sin(ang) + y * calc.cos(ang)))
    }
    draw.line(..pts, stroke: (paint: rgb("#2a3a8a"), thickness: 2.4pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 人体（左侧） =================
  // 头
  draw.circle(P(168, 116), radius: 52 * u, fill: rgb("#e8f4fb"), stroke: (paint: rgb("#8ab8d8"), thickness: 2pt))
  // 五官
  draw.line(P(148, 112), P(158, 112), stroke: (paint: rgb("#4a7a9a"), thickness: 2.4pt))
  draw.line(P(178, 112), P(188, 112), stroke: (paint: rgb("#4a7a9a"), thickness: 2.4pt))
  draw.line(P(168, 116), P(166, 134), stroke: (paint: rgb("#4a7a9a"), thickness: 2pt))
  draw.line(P(156, 148), P(180, 148), stroke: (paint: rgb("#4a7a9a"), thickness: 2pt))
  // 颈与躯干
  let torso = (
    P(120, 176), P(216, 176), P(260, 220), P(300, 300), P(310, 430), P(280, 470),
    P(232, 470), P(240, 570), P(150, 570), P(120, 450), P(86, 420), P(70, 300),
    P(84, 220), P(140, 180),
  )
  draw.line(..torso, close: true, fill: rgb("#eaf6fc"), stroke: (paint: rgb("#8ab8d8"), thickness: 2pt))
  // 气管与肺
  draw.line(P(168, 176), P(168, 300), stroke: (paint: rgb("#bcdff2"), thickness: 12pt))
  for k in range(7) {
    draw.line(P(163, 200 + k * 14), P(173, 200 + k * 14), stroke: (paint: rgb("#8ab8d8"), thickness: 2pt))
  }
  for sx in (-1, 1) {
    let cx = 168 + sx * 44
    let pts = ()
    for i in range(32) {
      let a = i / 32 * 360deg
      pts.push(P(cx + 32 * calc.cos(a), 280 + 62 * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: rgb("#cfe8f6"), stroke: (paint: rgb("#8ab8d8"), thickness: 2pt))
  }
  // 肿瘤（紫色团）
  for (x, y, r) in ((112, 292, 26), (86, 292, 20), (128, 272, 16), (232, 400, 30), (210, 386, 20), (248, 420, 18)) {
    draw.circle(P(x, y), radius: r * u, fill: rgb("#a85aa8"), stroke: rgb("#5a2a5a"))
  }
  // 血管（蓝色粗线）
  draw.line(P(168, 380), P(240, 380), P(300, 300), P(352, 300), stroke: (paint: rgb("#cfe8f6"), thickness: 22pt, cap: "round"))
  draw.line(P(168, 380), P(240, 380), P(300, 300), P(352, 300), stroke: (paint: rgb("#5a9ac8"), thickness: 10pt, cap: "round"))

  // ================= 中央血管（放大） =================
  let bp = ()
  for i in range(30) {
    let t = i / 29
    bp.push(P(330 + t * 740, 280 + 190 * calc.sin(t * 260deg)))
  }
  // 宽蓝色管道（用两层粗线）
  for i in range(bp.len() - 1) {
    draw.line(bp.at(i), bp.at(i + 1), stroke: (paint: rgb("#9fd0ec"), thickness: 70pt, cap: "round"))
  }
  for i in range(bp.len() - 1) {
    draw.line(bp.at(i), bp.at(i + 1), stroke: (paint: rgb("#cfe8f6"), thickness: 48pt, cap: "round"))
  }
  // 血管内标志物
  ctc(498, 258, r: 20)
  ctc(650, 370, r: 22)
  ev(632, 302, r: 18)
  ev(508, 382, r: 17)
  cfDNA(548, 340, w: 52, h: 16, ang: -30deg)
  cfDNA(688, 334, w: 44, h: 14, ang: 25deg)
  cfDNA(444, 318, w: 36, h: 12, ang: 60deg)
  ctc(740, 292, r: 17)
  // 肿瘤团块与血管相连
  for (x, y, r) in ((382, 176, 40), (352, 150, 28), (412, 150, 28), (378, 214, 26), (348, 190, 20), (414, 196, 20)) {
    draw.circle(P(x, y), radius: r * u, fill: rgb("#a85aa8"), stroke: rgb("#5a2a5a"))
  }
  cfDNA(378, 172, w: 44, h: 14, ang: 20deg)
  ev(398, 188, r: 12)
  // 注射器（采血）
  draw.line(P(520, 60), P(600, 152), stroke: (paint: rgb("#8aa8c8"), thickness: 12pt))
  draw.line(P(600, 152), P(630, 184), stroke: (paint: rgb("#5a5a8a"), thickness: 6pt))
  draw.line(P(506, 44), P(540, 68), stroke: (paint: rgb("#5a5a8a"), thickness: 12pt))

  // 箭头 → 采血管
  draw.line(P(1100, 320), P(1152, 320), stroke: (paint: rgb("#5a7ab0"), thickness: 8pt))
  draw.line(P(1152, 320), P(1130, 306), stroke: (paint: rgb("#5a7ab0"), thickness: 8pt))
  draw.line(P(1152, 320), P(1130, 334), stroke: (paint: rgb("#5a7ab0"), thickness: 8pt))

  // ================= 右上：图例 =================
  ctc(1002, 44, r: 16)
  T(1030, 44, [循环肿瘤], size: 6.38pt, anchor: "west")
  T(1030, 64, [细胞], size: 6.38pt, anchor: "west")
  cfDNA(1150, 48, w: 48, h: 16)
  T(1196, 44, [循环], size: 6.38pt, anchor: "west")
  T(1196, 64, [游离 DNA], size: 6.38pt, anchor: "west")
  ev(1002, 98, r: 17)
  T(1030, 92, [细胞外], size: 6.38pt, anchor: "west")
  T(1030, 112, [囊泡], size: 6.38pt, anchor: "west")

  // 采血管
  draw.rect(P(1110, 248), P(1160, 460), fill: rgb("#e8d8ec"), stroke: (paint: rgb("#5a2a5a"), thickness: 2.4pt), radius: 10pt)
  draw.rect(P(1110, 384), P(1160, 460), fill: rgb("#7a2a6a"), stroke: none)
  draw.rect(P(1108, 270), P(1162, 330), fill: rgb("#f6e8f6"), stroke: rgb("#5a2a5a"))
  T(1135, 300, [采血], size: 6.38pt)
  T(1135, 318, [管], size: 6.38pt)
  // 放大镜
  draw.circle(P(1168, 344), radius: 30 * u, fill: none, stroke: (paint: rgb("#6a4a7a"), thickness: 8pt))
  draw.line(P(1192, 366), P(1224, 402), stroke: (paint: rgb("#6a4a7a"), thickness: 10pt))
  // 向下箭头
  draw.line(P(1135, 480), P(1135, 620), stroke: (paint: rgb("#5a7ab0"), thickness: 8pt))
  draw.line(P(1135, 620), P(1120, 594), stroke: (paint: rgb("#5a7ab0"), thickness: 8pt))
  draw.line(P(1135, 620), P(1150, 594), stroke: (paint: rgb("#5a7ab0"), thickness: 8pt))

  // NGS 测序图标
  T(1236, 414, [下一代], size: 6.38pt, anchor: "east")
  T(1236, 434, [测序], size: 6.38pt, anchor: "east")
  // 圆圈内的测序峰
  draw.circle(P(1052, 548), radius: 80 * u, fill: white, stroke: (paint: black, thickness: 2.4pt))
  for k in range(5) {
    let col = (rgb("#3a6ab5"), rgb("#3a9a5a"), rgb("#c93a3a"), rgb("#c94a9a"), rgb("#8a5ac8")).at(k)
    let pts = ()
    for i in range(30) {
      let t = i / 29
      let x = 1006 + t * 92
      let y = 566 - 50 * calc.exp(-((t * 8 - k * 1.8 - 1.6) * (t * 8 - k * 1.8 - 1.6))) * 0.9
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: (paint: col, thickness: 1.8pt))
  }
  T(1052, 608, [核苷酸], size: 5.8pt)
  // 测序仪（紫色）
  draw.rect(P(1124, 486), P(1224, 600), fill: rgb("#e8d8ec"), stroke: (paint: rgb("#5a2a5a"), thickness: 2pt), radius: 6pt)
  draw.rect(P(1134, 496), P(1190, 532), fill: rgb("#7a2a6a"), stroke: none)
  draw.rect(P(1194, 496), P(1214, 546), fill: rgb("#c9a0c9"), stroke: rgb("#7a3a7a"))
  draw.rect(P(1124, 560), P(1224, 600), fill: rgb("#7a2a6a"), stroke: none, radius: 4pt)

  // ================= 底部：四类检测仪器 =================
  // 1 透射电镜
  draw.rect(P(82, 588), P(140, 690), fill: rgb("#8a9ab0"), stroke: rgb("#4a5a70"))
  draw.rect(P(96, 620), P(126, 700), fill: rgb("#b8c4d0"), stroke: rgb("#4a5a70"))
  draw.rect(P(20, 700), P(210, 748), fill: rgb("#2a3a5a"), stroke: rgb("#1a2a3a"))
  draw.rect(P(20, 748), P(190, 802), fill: rgb("#3a4a6a"), stroke: rgb("#1a2a3a"))
  draw.rect(P(150, 690), P(200, 736), fill: rgb("#c8d4e0"), stroke: rgb("#4a5a70"))
  draw.line(P(160, 690), P(160, 660), stroke: (paint: rgb("#8a9ab0"), thickness: 6pt))
  T(110, 878, [透射电子], size: 6.38pt)
  T(110, 898, [显微镜], size: 6.38pt)

  // 2 SEC 色谱
  draw.rect(P(262, 700), P(380, 790), fill: rgb("#b48ab4"), stroke: rgb("#6a2a6a"), radius: 4pt)
  draw.rect(P(270, 712), P(320, 760), fill: rgb("#e8d8ec"), stroke: rgb("#6a2a6a"))
  for k in range(4) {
    draw.rect(P(326 + k * 12, 712), P(334 + k * 12, 740), fill: rgb("#8a4a8a"), stroke: none)
  }
  draw.line(P(290, 700), P(290, 640), stroke: (paint: rgb("#6a2a6a"), thickness: 8pt))
  draw.line(P(350, 700), P(350, 640), stroke: (paint: rgb("#6a2a6a"), thickness: 8pt))
  // 柱子
  draw.rect(P(420, 612), P(450, 752), fill: rgb("#d8cfe8"), stroke: rgb("#4a2a6a"), radius: 12pt)
  draw.rect(P(420, 700), P(450, 752), fill: rgb("#8a5ac8"), stroke: none, radius: 10pt)
  // 分子量分布（小蓝、紫、大蓝）
  for (dy, r, col) in ((-46, 6, "#4a8ad0"), (-36, 7, "#4a8ad0"), (-26, 5, "#4a8ad0"), (-6, 9, "#8a4a9a"), (8, 10, "#8a4a9a"), (28, 14, "#3a5ab5"), (50, 16, "#3a5ab5")) {
    draw.circle(P(500, 650 + dy), radius: r * u, fill: rgb(col), stroke: rgb(col).darken(20%))
  }
  T(520, 614, [低], size: 6.38pt)
  T(540, 684, [分子量], size: 6.38pt)
  T(520, 760, [高], size: 6.38pt)
  T(340, 878, [分子排阻], size: 6.38pt)
  T(340, 898, [色谱], size: 6.38pt)

  // 3 Western blot
  for k in range(7) {
    let x = 670 + k * 26
    draw.rect(P(x, 630), P(x + 16, 700), fill: white, stroke: (paint: rgb("#5a5a9a"), thickness: 1.6pt))
  }
  draw.rect(P(664, 700), P(852, 824), fill: rgb("#dce4f0"), stroke: (paint: rgb("#5a5a9a"), thickness: 2pt))
  // 条带
  for row in range(7) {
    let yy = 716 + row * 14
    for c in range(7) {
      if calc.rem(c * 3 + row * 5, 4) != 0 {
        draw.rect(P(686 + c * 24, yy), P(698 + c * 24, yy + 7), fill: rgb("#5a2a6a"), stroke: none)
      }
    }
  }
  T(760, 878, [Western 印迹], size: 6.38pt)

  // 4 PCR 仪
  draw.line(P(916, 690), P(1040, 636), P(1190, 680), P(1200, 720), P(1060, 776), P(916, 730), close: true, fill: rgb("#5a8ac8"), stroke: rgb("#2a4a8a"))
  draw.line(P(916, 730), P(1060, 776), P(1200, 720), stroke: (paint: rgb("#2a4a8a"), thickness: 2pt))
  draw.rect(P(998, 700), P(1110, 736), fill: rgb("#2a3a6a"), stroke: rgb("#1a2a4a"), radius: 4pt)
  T(1054, 718, [PCR], size: 8.12pt, fill: white)
  T(1050, 878, [聚合酶链], size: 6.38pt)
  T(1050, 898, [反应], size: 6.38pt)
})
