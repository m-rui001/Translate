// =====================================================================
// 图 5.12 —— 结核分枝杆菌(TB)经飞沫核传播、在肺泡内增殖并形成
//             结核性肉芽肿、破溃释放的发病过程(①—④)
// 原图：5.12.jpg（810×870）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 810
#let H = 870
#let k = kit(W, H, wcm: 12.6)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 12.6cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.2pt, lang: "zh")

#let skint = rgb("#e8c08a")
#let skint-d = rgb("#c09a60")
#let hairt = rgb("#3a3a3a")
#let lung = rgb("#b090c4")
#let lung-d = rgb("#7a5c96")
#let airway = rgb("#7ac4c8")
#let airway-d = rgb("#3a8a90")
#let zoombg = rgb("#d8ecf4")
#let tube = rgb("#e89898")
#let tube-d = rgb("#b05a5a")
#let sac = rgb("#f0a0a0")
#let sac-d = rgb("#b85858")
#let immune = rgb("#f4c060")
#let immune-d = rgb("#c08820")
#let bac = rgb("#b06030")
#let bac-d = rgb("#6a3410")
#let notebg = rgb("#fbeec8")
#let arrowc = rgb("#8a6040")
#let rod = rgb("#c04070")

// 结核杆菌（棕色短棒）helper
#let tb(x, y, len: 16, ang: 0deg) = {
  draw.line(P(x, y), P(x + len * calc.cos(ang), y + len * calc.sin(ang)),
            stroke: st(bac-d, 6pt), line-cap: "round")
  draw.line(P(x, y), P(x + len * calc.cos(ang), y + len * calc.sin(ang)),
            stroke: st(bac, 3.6pt), line-cap: "round")
}

// 黄色说明框（带圈序号）
#let notebox(x, y, w, h, num, lines) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: notebg, stroke: none)
  txt(x + 18, y + 18, [#num], size: 8.4pt, weight: "bold")
  for (i, ln) in lines.enumerate() {
    txt(x + 34, y + 12 + i * 13, ln, size: 7.4pt, anchor: "west")
  }
}

// 肺泡球（环状上皮细胞层）
#let alveolus(cx, cy, r: 70, n: 16, broken: false) = {
  // 外壁（粉红厚环）
  circle(cx, cy, r + 10, fill: sac, stroke: st(sac-d, 2pt))
  circle(cx, cy, r + 2, fill: rgb("#fbe0d8"), stroke: none)
  // 内腔
  circle(cx, cy, r - 12, fill: rgb("#fbe8e0"), stroke: none)
  // 黄色免疫细胞（围成屏障）
  for i in range(n) {
    let a = i / n * 360deg
    let skip = broken and i >= 13 and i <= 15
    if not skip {
      let x = cx + (r - 4) * calc.cos(a)
      let y = cy + (r - 4) * calc.sin(a)
      circle(x, y, 11, fill: immune, stroke: st(immune-d, 1.4pt))
      circle(x - 3, y - 3, 3.4, fill: rgb("#fbe4a8"), stroke: none)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上方：吸入者与肺 =================
  // 肩与躯干（背面观，略侧）
  let torso = ((30, 300), (50, 232), (100, 196), (160, 184), (206, 190), (250, 204),
               (320, 226), (350, 262), (356, 316), (330, 344), (230, 352), (110, 348), (56, 336))
  curve(torso, fill: skint, stroke: st(skint-d, 1.8pt), close: true)
  // 颈部
  curve(((214, 120), (236, 128), (246, 152), (240, 176), (214, 190), (186, 186), (170, 160), (182, 126)),
        fill: skint, stroke: st(skint-d, 1.8pt), close: true)
  // 头部（侧面，面朝右）
  curve(((170, 44), (196, 30), (228, 32), (246, 52), (250, 76), (264, 86), (254, 94), (252, 108),
         (240, 124), (214, 132), (188, 122), (170, 98), (164, 68)),
        fill: skint, stroke: st(skint-d, 1.8pt), close: true)
  // 头发（黑色）
  curve(((162, 64), (164, 32), (192, 16), (222, 18), (238, 34), (208, 34), (190, 52), (182, 82), (170, 96)),
        fill: hairt, stroke: st(rgb("#1a1a1a"), 1.6pt), close: true)
  // 眼睛
  draw.line(P(244, 72), P(250, 72), stroke: st(rgb("#2a1e16"), 1.6pt))
  // 耳
  circle(196, 82, 7, fill: rgb("#d8b078"), stroke: st(skint-d, 1.2pt))

  // 肺（紫色，左右两叶）
  let lungl = ((112, 216), (140, 202), (166, 210), (176, 240), (174, 290), (156, 318), (126, 322), (108, 296), (106, 250))
  curve(lungl, fill: lung, stroke: st(lung-d, 1.8pt), close: true)
  let lungr = ((212, 206), (246, 200), (274, 214), (290, 244), (288, 292), (268, 320), (236, 322), (212, 296), (208, 248))
  curve(lungr, fill: lung, stroke: st(lung-d, 1.8pt), close: true)
  // 支气管树（青色）
  draw.line(P(214, 158), P(206, 196), stroke: st(airway-d, 12pt))
  draw.line(P(214, 158), P(206, 196), stroke: st(airway, 8pt))
  draw.line(P(206, 196), P(196, 232), stroke: st(airway-d, 10pt))
  draw.line(P(206, 196), P(196, 232), stroke: st(airway, 6pt))
  draw.line(P(196, 232), P(150, 240), stroke: st(airway, 5pt))
  draw.line(P(196, 232), P(246, 242), stroke: st(airway, 5pt))
  draw.line(P(150, 240), P(132, 264), stroke: st(airway, 4pt))
  draw.line(P(150, 240), P(166, 272), stroke: st(airway, 4pt))
  draw.line(P(246, 242), P(228, 268), stroke: st(airway, 4pt))
  draw.line(P(246, 242), P(270, 264), stroke: st(airway, 4pt))
  // 鼻/口入路（青色）
  draw.line(P(258, 128), P(228, 146), stroke: st(airway, 5pt))

  // ================= 放大：飞沫核照片（深色方块）=================
  draw.rect(P(400, 8), P(480, 88), fill: rgb("#141018"), stroke: st(rgb("#5a5060"), 1.2pt))
  // 粉色杆菌团（在深底上）
  for (dx, dy, ang) in ((410, 22, 40deg), (424, 30, -30deg), (440, 24, 70deg), (454, 36, 20deg),
                        (466, 28, 110deg), (414, 46, 80deg), (430, 50, 10deg), (446, 56, 130deg),
                        (462, 52, 60deg), (472, 44, -20deg), (408, 64, 30deg), (424, 70, 90deg),
                        (440, 74, 40deg), (456, 68, 120deg), (470, 70, 20deg), (416, 80, 60deg),
                        (434, 82, 100deg), (450, 82, 30deg), (468, 82, 80deg), (444, 40, 90deg),
                        (422, 40, 150deg), (458, 20, 50deg), (438, 66, 0deg), (410, 36, 120deg)) {
    draw.line(P(400 + dx, 8 + dy), P(400 + dx + 11 * calc.cos(ang), 8 + dy + 11 * calc.sin(ang)),
              stroke: st(rod, 2.8pt), line-cap: "round")
  }

  // 棕色弧形箭头：口鼻 → 飞沫核方块
  draw.line(P(300, 112), P(392, 120), stroke: st(arrowc, 7pt), mark: (end: "triangle", fill: arrowc, scale: 2.2))

  // 棕色弧形箭头：肺/气道 → 放大面板
  draw.line(P(176, 226), P(396, 238), stroke: st(arrowc, 8pt), mark: (end: "triangle", fill: arrowc, scale: 2.4))

  // ① 说明框
  notebox(496, 14, 306, 88, 1,
    ([含结核分枝杆菌的飞沫核], [杆菌被吸入，进入肺部，], [并迁移至肺泡。]))

  // ================= 放大面板：细支气管与肺泡 =================
  draw.rect(P(404, 104), P(616, 366), fill: zoombg, stroke: st(ink, 1.6pt))
  // 细支气管（粉色管道，自上而下，右侧分支）
  let br = ((440, 104), (516, 104), (508, 190), (496, 244), (524, 262), (566, 282), (566, 306),
            (536, 302), (486, 276), (458, 242), (444, 186))
  curve(br, fill: tube, stroke: st(tube-d, 2pt), close: true)
  // 管壁高光
  curve(((460, 116), (456, 190), (470, 236)), stroke: st(rgb("#f8c8c8"), 8pt))
  // 分支末端肺泡（粉红小球）
  for (ax, ay, r) in ((452, 320, 22), (494, 336, 22), (536, 326, 22), (576, 300, 20),
                      (592, 262, 16), (506, 292, 20), (552, 286, 18)) {
    circle(ax, ay, r, fill: sac, stroke: st(sac-d, 1.8pt))
    circle(ax - r * 0.3, ay - r * 0.3, r * 0.3, fill: rgb("#fbe0e0"), stroke: none)
  }
  // 肺泡内结核杆菌（橙黄圆内棕棒）
  circle(536, 292, 19, fill: rgb("#f8d8a0"), stroke: st(immune-d, 2pt))
  // 杆菌小棒
  tb(528, 286, len: 12, ang: 30deg)
  tb(536, 296, len: 12, ang: -20deg)
  tb(544, 286, len: 10, ang: 70deg)

  // 标注
  txt(640, 186, [细支气管], size: 7.6pt, anchor: "west")
  draw.line(P(636, 194), P(520, 194), stroke: st(ink, 1.2pt))
  txt(640, 278, [结核分枝杆菌], size: 7.6pt, anchor: "west")
  draw.line(P(636, 286), P(556, 292), stroke: st(ink, 1.2pt))
  txt(640, 352, [肺泡], size: 7.6pt, anchor: "west")
  draw.line(P(636, 360), P(572, 332), stroke: st(ink, 1.2pt))

  // ② 说明框
  notebox(420, 396, 318, 42, 2, ([结核分枝杆菌增殖], [在肺泡中。]))
  // 向下棕色箭头
  draw.line(P(530, 446), P(530, 512), stroke: st(arrowc, 8pt), mark: (end: "triangle", fill: arrowc, scale: 2.6))

  // ================= 面板 ③（右下）：肉芽肿屏障 =================
  draw.rect(P(400, 520), P(632, 780), fill: zoombg, stroke: st(ink, 1.6pt))
  alveolus(516, 670, r: 70, n: 16, broken: false)
  // 肺泡颈部（顶部管道接入球）
  curve(((452, 520), (458, 580), (476, 618), (500, 640), (548, 634), (520, 610), (512, 572), (510, 520)),
        fill: tube, stroke: st(tube-d, 2pt), close: true)
  // 覆盖颈部与球交界（让颈部连通）
  curve(((474, 610), (500, 634), (546, 628), (548, 640), (516, 644), (494, 634), (470, 618)),
        fill: tube, stroke: none, close: true)
  // 中央杆菌（5 根）
  tb(498, 668, len: 20, ang: 30deg)
  tb(516, 660, len: 20, ang: -20deg)
  tb(530, 678, len: 20, ang: -50deg)
  tb(506, 684, len: 18, ang: 60deg)
  tb(522, 692, len: 16, ang: 10deg)

  // ================= 面板 ④（左下）：屏障破溃、杆菌播散 =================
  draw.rect(P(76, 520), P(296, 780), fill: zoombg, stroke: st(ink, 1.6pt))
  // 肺泡颈（顶部，通向球）
  curve(((90, 520), (98, 574), (118, 614), (140, 636), (196, 630), (166, 608), (156, 570), (154, 520)),
        fill: tube, stroke: st(tube-d, 2pt), close: true)
  // 球壁（右上破口）
  alveolus(146, 670, r: 70, n: 16, broken: true)
  // 破口处补画外翻的管壁（右上缺口）
  curve(((196, 610), (214, 626), (218, 646), (206, 640), (192, 626)),
        fill: tube, stroke: st(tube-d, 2pt), close: true)
  // 自中央向外逃逸的杆菌
  tb(126, 650, len: 18, ang: -60deg)
  tb(140, 690, len: 18, ang: 40deg)
  tb(166, 664, len: 18, ang: 10deg)
  tb(160, 706, len: 16, ang: -30deg)
  tb(116, 706, len: 16, ang: 70deg)
  // 沿颈部向上逃逸的杆菌（多根）
  tb(122, 620, len: 20, ang: -55deg)
  tb(140, 590, len: 20, ang: -70deg)
  tb(160, 568, len: 20, ang: -80deg)
  tb(128, 570, len: 16, ang: -40deg)
  tb(148, 604, len: 16, ang: -30deg)
  // 逃逸的免疫细胞（黄色圆，随破溃散出）
  for (ax, ay) in ((100, 570), (118, 552), (140, 548), (164, 546), (184, 560), (176, 588)) {
    circle(ax, ay, 10, fill: immune, stroke: st(immune-d, 1.4pt))
    circle(ax - 3, ay - 3, 3, fill: rgb("#fbe4a8"), stroke: none)
  }
  // 破口边缘外翻的碎片（粉红）
  curve(((186, 610), (204, 604), (212, 616), (198, 622)), fill: sac, stroke: st(sac-d, 1.6pt), close: true)

  // 面板之间向左的棕色箭头（③ → ④）
  draw.line(P(392, 654), P(306, 654), stroke: st(arrowc, 8pt), mark: (end: "triangle", fill: arrowc, scale: 2.6))

  // ③ 说明框
  notebox(410, 804, 392, 44, 3, ([免疫细胞形成屏障外壳], [围绕结核分枝杆菌，称为], [肉芽肿。]))
  // ④ 说明框
  notebox(0, 804, 380, 44, 4, ([肉芽肿包壳破裂，], [结核分枝杆菌逃逸并迅速], [增殖，形成更多结核结节。]))
})
