// =====================================================================
// 图 5.8 —— 拓扑优化建议的设计与设计空间边界重合的区域
// 原图：figures/fig5.8.jpg（510×437）
// 结构：灰色沙漏形设计空间，内部深灰有机桁架；两个红色圆圈标出
//       优化结果贴到设计空间竖壁的区域（受限处）；顶部红色载荷箭头，
//       底部红蓝约束标记，左下角小坐标轴。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 437
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let bgcol = rgb("#3a3a3a")
#let light = rgb("#8a8a8a")
#let dark = rgb("#5a5a5a")
#let darker = rgb("#4a4a4a")
#let red = rgb("#d02a1a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 设计空间外形（灰色沙漏：上宽下宽中间收）=================
  // 顶部横梁/平台
  draw.rect(P(82, 16), P(436, 26), fill: bgcol, stroke: none)
  // 沙漏主体轮廓（浅灰）
  let outer = (
    (96, 26), (436, 26), (432, 92), (398, 146), (356, 186), (330, 214),
    (310, 252), (314, 330), (330, 380), (352, 398), (350, 422), (60, 422),
    (58, 392), (88, 372), (106, 330), (112, 252), (100, 214), (78, 178),
    (54, 128), (78, 70),
  )
  pl(outer, close: true, fill: light, stroke: 0.7pt + rgb("#6a6a6a"))
  // 左下斜坡（浅灰边）
  pl(((6, 382), (60, 382), (60, 422), (6, 422)), close: true, fill: rgb("#c0c0c0"), stroke: none)
  pl(((6, 382), (60, 382), (60, 392), (6, 392)), close: true, fill: rgb("#9a9a9a"), stroke: none)

  // ================= 内部深灰桁架（有机分支）=================
  // 左侧支腿与大弧
  pl(((112, 208), (144, 200), (150, 236), (140, 300), (150, 362), (196, 420), (140, 420), (108, 360), (102, 290), (108, 248)), close: true, fill: dark, stroke: none)
  // 右侧支腿
  pl(((318, 228), (348, 228), (346, 290), (322, 348), (348, 388), (352, 420), (310, 420), (308, 370), (298, 330), (306, 274)), close: true, fill: dark, stroke: none)
  // 顶部中央交叉分支（X 形）
  pl(((196, 26), (246, 26), (252, 72), (236, 110), (214, 130), (196, 100), (190, 62)), close: true, fill: darker, stroke: none)
  pl(((292, 26), (340, 26), (328, 78), (306, 112), (282, 128), (268, 102), (282, 60)), close: true, fill: darker, stroke: none)
  // 中部斜向连接
  pl(((250, 70), (286, 78), (310, 150), (300, 196), (270, 190), (264, 140)), close: true, fill: dark, stroke: none)
  pl(((236, 98), (262, 108), (252, 170), (230, 220), (206, 226), (224, 166)), close: true, fill: dark, stroke: none)
  // 中央孔洞保留（浅灰）：三个镂空区域
  pl(((168, 104), (208, 92), (224, 140), (206, 190), (176, 196), (152, 170), (150, 128)), close: true, fill: light, stroke: none)
  pl(((240, 122), (272, 118), (286, 160), (268, 196), (236, 190), (228, 158)), close: true, fill: light, stroke: none)
  pl(((304, 118), (338, 106), (356, 138), (340, 172), (306, 172), (290, 148)), close: true, fill: light, stroke: none)
  // 中下部镂空（大）
  pl(((132, 240), (164, 232), (176, 290), (166, 360), (140, 380), (120, 330), (120, 276)), close: true, fill: light, stroke: none)
  pl(((222, 258), (270, 250), (288, 310), (270, 380), (226, 390), (204, 330)), close: true, fill: light, stroke: none)

  // ================= 红色手绘圈 =================
  // 左圈（贴到左壁处）
  let ell_pts(cx, cy, rx, ry, rot: 0deg) = {
    let pts = ()
    for i in range(36) {
      let a = i * 10deg
      let x0 = rx * calc.cos(a)
      let y0 = ry * calc.sin(a)
      let r = rot
      pts.push((cx + x0 * calc.cos(r) - y0 * calc.sin(r), cy + x0 * calc.sin(r) + y0 * calc.cos(r)))
    }
    pts
  }
  pl(ell_pts(152, 244, 66, 84, rot: 8deg), close: true, fill: none, stroke: 3.2pt + red)
  pl(ell_pts(386, 318, 52, 86, rot: -4deg), close: true, fill: none, stroke: 3.2pt + red)

  // ================= 载荷与约束 =================
  // 顶部中央红色向下箭头
  ln((258, 0), (258, 12), stroke: st(red, 1.6pt))
  pl(((252, 6), (264, 6), (258, 16)), close: true, fill: red, stroke: none)
  // 底部中央红色向上三角
  pl(((258, 436), (250, 422), (266, 422)), close: true, fill: red, stroke: none)
  // 底部左侧红蓝约束标记
  ln((22, 400), (22, 410), stroke: st(red, 2.0pt))
  ln((30, 400), (30, 410), stroke: st(rgb("#2a3ac8"), 2.0pt))
  ln((24, 406), (28, 406), stroke: st(rgb("#2a3ac8"), 1.6pt))
  // 左下小坐标轴
  draw.line(P(8, 400), P(24, 400), stroke: st(rgb("#c83a2a"), 1.4pt))
  draw.line(P(8, 400), P(8, 380), stroke: st(rgb("#3a9a3a"), 1.4pt))
  draw.line(P(8, 400), P(0, 408), stroke: st(rgb("#3a5ac8"), 1.4pt))
})

#let bgcol = rgb("#3a3a3a")
