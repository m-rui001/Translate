// =====================================================================
// 图 6.37 —— 三件牙科模型/牙冠（矢量示意）
// 原图：figures/fig6.37.jpg（677×285）。左：白色基座上的蓝色牙冠
// 模型；中：灰色圆柱底座（印有 NANOHYBRID）上的白色牙冠；右：白色
// 基座上的半透明蓝色牙冠。照片以灰阶/色块矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 677
#let H = 285
#let kit = kit(W, H, wcm: 12.5)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let blue1 = rgb("#3a5a9a")
#let blue2 = rgb("#6a8ac8")
#let blue3 = rgb("#9ab4e0")
#let white1 = rgb("#f4f4f2")
#let white2 = rgb("#e0e0dc")
#let grey1 = rgb("#a0a0a0")
#let grey2 = rgb("#c8c8c8")
#let bg = rgb("#f2f2f0")

// 牙冠轮廓（一组圆钝的尖牙形）
#let crown(cx, cy, s, fill, stroke) = {
  pl((
    (cx - 26 * s, cy + 40 * s), (cx - 30 * s, cy + 4 * s), (cx - 22 * s, cy - 30 * s),
    (cx - 10 * s, cy - 52 * s), (cx + 2 * s, cy - 58 * s), (cx + 16 * s, cy - 46 * s),
    (cx + 26 * s, cy - 16 * s), (cx + 30 * s, cy + 14 * s), (cx + 22 * s, cy + 40 * s),
  ), close: true, fill: fill, stroke: stroke)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: bg, stroke: none)

  // ---------- 左：白色基座 + 蓝色牙冠 ----------
  // 基座
  pl(((18, 208), (178, 208), (190, 236), (172, 262), (36, 262), (14, 238)), close: true, fill: white2, stroke: st(rgb("#b8b8b4"), 0.7pt))
  pl(((18, 208), (178, 208), (166, 226), (30, 226)), close: true, fill: white1, stroke: none)
  // 蓝色牙冠（多颗）
  pl(((34, 208), (42, 142), (66, 112), (92, 104), (112, 126), (118, 168), (110, 208)), close: true, fill: blue1, stroke: st(rgb("#2a3a5a"), 0.7pt))
  pl(((86, 208), (88, 154), (108, 128), (138, 122), (160, 146), (164, 178), (160, 208)), close: true, fill: blue2, stroke: st(rgb("#2a3a5a"), 0.7pt))
  pl(((46, 142), (64, 118), (84, 112), (78, 150), (62, 170)), close: true, fill: blue3, stroke: none)
  pl(((100, 150), (118, 132), (140, 130), (134, 162), (118, 180)), close: true, fill: blue3, stroke: none)
  // 牙冠顶部高光
  ell(66, 128, 12, 5, ang: -20, fill: rgb("#c0d4f0"), stroke: none)

  // ---------- 中：灰色圆柱底座 + 白色牙冠 + NANOHYBRID ----------
  // 白色牙冠
  pl(((262, 142), (268, 82), (284, 52), (304, 42), (326, 56), (338, 92), (340, 142)), close: true, fill: white1, stroke: st(rgb("#b0b0ac"), 0.7pt))
  pl(((318, 142), (322, 90), (340, 64), (364, 60), (386, 78), (394, 112), (394, 142)), close: true, fill: white2, stroke: st(rgb("#b0b0ac"), 0.7pt))
  ell(292, 62, 12, 5, ang: -10, fill: white, stroke: none)
  // 灰色圆柱底座
  pl(((238, 140), (238, 236), (252, 262), (398, 262), (414, 236), (414, 140)), close: true, fill: grey1, stroke: st(rgb("#6a6a6a"), 0.8pt))
  ell(326, 140, 88, 26, fill: grey2, stroke: st(rgb("#6a6a6a"), 0.8pt))
  // 底座亮面
  pl(((262, 150), (302, 140), (302, 250), (262, 240)), close: true, fill: rgb("#b4b4b4"), stroke: none)
  // 底座上的文字（沿圆柱弧面，略倾斜）
  txt(326, 182, [NANOHYBRID], size: 13pt, fill: rgb("#3a3a3a"), weight: "bold")

  // ---------- 右：白色基座 + 半透明蓝冠 ----------
  pl(((470, 208), (648, 208), (660, 236), (640, 262), (488, 262), (462, 238)), close: true, fill: white2, stroke: st(rgb("#b8b8b4"), 0.7pt))
  pl(((470, 208), (648, 208), (636, 226), (482, 226)), close: true, fill: white1, stroke: none)
  // 半透明蓝色牙冠（浅）
  pl(((486, 208), (492, 152), (512, 118), (540, 106), (562, 124), (572, 164), (568, 208)), close: true, fill: blue3, stroke: st(rgb("#5a7ab8"), 0.7pt))
  pl(((544, 208), (548, 156), (566, 126), (596, 120), (622, 140), (632, 178), (630, 208)), close: true, fill: blue2, stroke: st(rgb("#5a7ab8"), 0.7pt))
  // 半透明内部结构（白色/浅色）
  pl(((500, 180), (506, 140), (526, 122), (542, 140), (546, 180)), close: true, fill: rgb("#d8e4f4"), stroke: none)
  pl(((556, 182), (560, 146), (580, 132), (604, 144), (612, 182)), close: true, fill: rgb("#c8d8f0"), stroke: none)
})
