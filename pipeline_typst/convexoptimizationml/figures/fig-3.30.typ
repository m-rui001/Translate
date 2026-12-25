// 图 3.30 Ian Goodfellow 肖像照片的灰阶矢量示意近似。
// 原图为黑白半身照：深色走廊背景、皮夹克、眼镜与胡茬；
// 此处用灰阶色块分层表现，位置与画幅按原图像素坐标对齐，属示意近似。
#set page(width: 13cm, height: 15.5cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 368
#let Hpx = 439
#let u = 13cm / Wpx

#let c-bg = rgb("#2f2f32")
#let c-bg-lt = rgb("#5e5e62")
#let c-bg-dk = rgb("#1b1b1e")
#let c-hair = rgb("#262628")
#let c-hair-lt = rgb("#3c3c3f")
#let c-skin = rgb("#bab8b3")
#let c-skin-sh = rgb("#9c9a95")
#let c-skin-dk = rgb("#7f7d78")
#let c-jacket = rgb("#161618")
#let c-jacket-lt = rgb("#2a2a2d")
#let c-frame = rgb("#232325")

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 照片画幅底板（x 33..347，y 6..367）
  box-rect(33, 6, 314, 361, fill: c-bg, stroke-color: none)

  // 背景：右侧横向亮带（模糊的走廊灯带）
  for (by, bh, bc) in ((28, 16, c-bg-lt), (72, 26, rgb("#55555a")), (128, 14, rgb("#68686c")),
                       (180, 20, rgb("#4a4a4e")), (230, 26, rgb("#3e3e42"))) {
    box-rect(180, by, 167, bh, fill: bc, stroke-color: none)
  }
  // 背景左侧竖向暗柱与斜梁
  poly(((33, 6), (66, 6), (58, 367), (33, 367)), fill: c-bg-dk, stroke-color: none)
  poly(((62, 6), (76, 6), (96, 367), (80, 367)), fill: rgb("#202023"), stroke-color: none)
  poly(((92, 6), (104, 6), (128, 367), (116, 367)), fill: rgb("#242427"), stroke-color: none)
  // 顶部横梁
  box-rect(33, 6, 314, 22, fill: rgb("#222225"), stroke-color: none)
  box-rect(150, 20, 197, 10, fill: rgb("#4a4a4e"), stroke-color: none)

  // 皮夹克肩部与躯干（深色）
  poly(((33, 367), (33, 300), (58, 270), (95, 252), (130, 244), (250, 240),
        (290, 250), (325, 268), (347, 300), (347, 367)), fill: c-jacket, stroke-color: none)
  // 夹克高光褶皱
  poly(((33, 310), (52, 285), (86, 270), (70, 300), (48, 335), (33, 340)),
       fill: c-jacket-lt, stroke-color: none)
  poly(((300, 250), (330, 270), (347, 305), (347, 340), (320, 300), (296, 268)),
       fill: c-jacket-lt, stroke-color: none)
  // 大翻领
  poly(((130, 244), (170, 260), (196, 300), (205, 340), (188, 330), (160, 290),
        (132, 262)), fill: rgb("#26262a"), stroke-color: none)
  poly(((250, 240), (290, 250), (292, 292), (272, 330), (262, 288), (244, 260)),
       fill: rgb("#242428"), stroke-color: none)
  // 内搭深色上衣与拉链阴影
  poly(((170, 258), (190, 268), (212, 310), (230, 360), (200, 367), (188, 320)),
       fill: rgb("#111113"), stroke-color: none)
  seg(206, 300, 222, 367, color: rgb("#3a3a3e"), thick: 0.8pt)

  // 颈部
  poly(((132, 195), (132, 240), (150, 262), (185, 270), (215, 268), (236, 248),
        (244, 215), (232, 200), (190, 225)), fill: c-skin-sh, stroke-color: none)
  // 颈部胡茬阴影
  poly(((150, 240), (172, 255), (205, 260), (228, 246), (214, 266), (180, 268),
        (154, 258)), fill: c-skin-dk, stroke-color: none)

  // 脸部轮廓
  poly(((100, 135), (96, 170), (100, 205), (112, 235), (132, 258), (158, 276),
        (184, 282), (210, 274), (234, 256), (250, 230), (258, 196), (258, 155),
        (250, 120), (214, 104), (154, 108)), fill: c-skin, stroke-color: none)
  // 左侧脸部阴影
  poly(((100, 140), (96, 170), (100, 205), (112, 235), (132, 258), (128, 226),
        (118, 190), (114, 155)), fill: c-skin-sh, stroke-color: none)
  // 下巴与嘴周胡茬
  poly(((136, 244), (158, 262), (184, 268), (210, 260), (234, 242), (236, 262),
        (210, 278), (184, 284), (156, 276), (134, 258)), fill: rgb("#8e8c87"), stroke-color: none)
  // 嘴唇
  poly(((164, 232), (180, 228), (200, 230), (216, 236), (198, 238), (180, 238)),
       fill: rgb("#8a8883"), stroke-color: none)
  seg(168, 234, 212, 235, color: rgb("#4d4b48"), thick: 0.9pt)
  // 鼻梁与鼻翼
  poly(((180, 168), (176, 200), (180, 214), (190, 216), (198, 210), (190, 204),
        (190, 190), (192, 170)), fill: c-skin-sh, stroke-color: none)
  oval(198, 212, 8, 4.5, fill: c-skin-dk, stroke-color: none)
  oval(193, 213, 3, 2, fill: rgb("#4d4b48"), stroke-color: none)

  // 右耳
  oval(260, 186, 11, 20, fill: c-skin-sh, stroke-color: none)
  oval(262, 188, 5, 11, fill: c-skin-dk, stroke-color: none)

  // 头发（蓬松短发）
  poly(((96, 150), (92, 112), (104, 76), (126, 48), (156, 30), (190, 24),
        (220, 30), (244, 48), (258, 78), (262, 118), (260, 150), (252, 128),
        (238, 112), (214, 104), (180, 102), (148, 108), (124, 122), (110, 146)),
       fill: c-hair, stroke-color: none)
  // 刘海与发丝高光
  poly(((112, 108), (136, 78), (168, 62), (204, 58), (232, 68), (206, 70),
        (172, 78), (140, 96), (124, 122)), fill: c-hair-lt, stroke-color: none)
  poly(((128, 104), (150, 88), (178, 80), (200, 84), (172, 90), (150, 102)),
       fill: c-hair, stroke-color: none)

  // 眉毛
  poly(((112, 166), (128, 158), (150, 160), (154, 166), (128, 166)), fill: c-frame, stroke-color: none)
  poly(((178, 164), (196, 156), (220, 158), (222, 164), (198, 164)), fill: c-frame, stroke-color: none)
  // 眼睛
  oval(132, 175, 9, 4.2, fill: c-frame, stroke-color: none)
  oval(198, 172, 9, 4.2, fill: c-frame, stroke-color: none)

  // 眼镜（细框矩形镜片）
  let gl = (stroke: (paint: c-frame, thickness: 1.2pt), fill: none, radius: 2)
  draw.rect(P(108, 160), P(152, 186), ..gl)
  draw.rect(P(174, 157), P(220, 183), ..gl)
  seg(152, 168, 174, 166, color: c-frame, thick: 1.1pt)
  seg(220, 166, 250, 170, color: c-frame, thick: 1.1pt)
  seg(108, 168, 96, 172, color: c-frame, thick: 1.1pt)

  // 照片底边
  seg(33, 367, 347, 367, color: rgb("#111113"), thick: 0.5pt)

  // 原图下方姓名与年份标注
  draw.content(P(184, 419), text(font: ("Arial", "Noto Sans SC"), size: 31pt, fill: rgb("#111111"))[
    Ian Goodfellow 2014
  ], anchor: "center")
})
