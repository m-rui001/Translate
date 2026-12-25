// ============================================================
// 练习题图(p120 第 1 题)-- 办公桌前的使用者(线稿)
// 人物背对画面坐在办公椅上,面前的桌上放着显示器与相框(照片),
// 用于说明工作场所/办公情境。全图为浅灰色细线稿。
// 原图:figures/fig_ex_p120_1.png(256×253 px);坐标系沿用原图像素(y 向下)
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 256
#let H = 253
#let wcm = 6
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#4a4a4a")
#let light = rgb("#efefef")
#let mid = rgb("#d9d9d9")
#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)

// 线稿折线
#let L(pts, th: 1.15pt, paint: ink, fill: none, close: false, r: 0) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: (paint: paint, thickness: th),
    fill: fill, close: close)
}
// 采样椭圆(可旋转)
#let E(cx, cy, rx, ry, rot: 0deg, fill: white, th: 1.15pt, paint: ink) = {
  let pts = range(0, 49).map(i => {
    let a = i / 48 * 2 * calc.pi
    let x = rx * calc.cos(a)
    let y = ry * calc.sin(a)
    let c = calc.cos(rot)
    let s = calc.sin(rot)
    (cx + x * c - y * s, cy + x * s + y * c)
  })
  draw.line(..pts.map(((x, y)) => P(x, y)), fill: fill,
    stroke: (paint: paint, thickness: th), close: true)
}
// 圆角矩形
#let R(x0, y0, x1, y1, r: 5, fill: white, th: 1.15pt) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: r * u, fill: fill,
    stroke: (paint: ink, thickness: th))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 显示器(右后方) ----------
  R(154, 20, 250, 112, r: 3, fill: mid)
  R(161, 27, 243, 100, r: 2, fill: light)
  // 显示器底座颈部(被桌面遮挡一部分)
  L(((196, 112), (196, 124), (214, 124), (214, 112)), th: 1.1pt, fill: mid, close: true)

  // ---------- 办公桌(透视) ----------
  // 桌面
  L(((8, 86), (150, 84), (250, 106), (112, 114)), fill: white, th: 1.15pt, close: true)
  // 桌沿厚度
  L(((112, 114), (250, 106), (250, 114), (112, 122)), fill: white, th: 1.15pt, close: true)
  // 左后桌腿
  R(20, 88, 31, 145, r: 2, fill: white)
  // 近侧左桌腿
  R(106, 122, 116, 213, r: 2, fill: white)
  // 右桌腿
  R(228, 114, 240, 202, r: 2, fill: white)

  // ---------- 桌面上的相框 ----------
  // 相框(略倾斜)
  L(((204, 82), (234, 74), (244, 104), (214, 113)), fill: white, th: 1.15pt, close: true)
  L(((208, 86), (231, 80), (239, 100), (216, 107)), fill: white, th: 0.9pt, close: true)
  // 照片里的简笔人物/花朵
  E(220, 92, 3.2, 3.2, fill: rgb("#e6e6e6"), th: 0.7pt)
  E(230, 91, 2.6, 2.6, fill: rgb("#e6e6e6"), th: 0.7pt)
  L(((216, 104), (220, 98), (226, 102), (234, 98), (238, 102)), th: 0.8pt)
  // 相框支架
  L(((233, 105), (240, 112), (235, 114)), th: 1.0pt)

  // ---------- 人物(背对) ----------
  // 头
  E(100, 45, 19, 27, rot: 14deg, fill: white, th: 1.2pt)
  // 肩背与上身
  L(((70, 84), (66, 74), (76, 63), (96, 60), (118, 63), (130, 72), (131, 86),
     (136, 106), (132, 124), (76, 124), (72, 106)), fill: white, th: 1.2pt, close: true)
  // 左臂
  L(((68, 76), (58, 92), (56, 112), (64, 128), (76, 134), (84, 128), (72, 116), (70, 100)), th: 1.15pt)
  // 右臂与手(伸向鼠标)
  L(((130, 76), (143, 92), (150, 108), (146, 120), (156, 124), (160, 114), (148, 100)), th: 1.15pt)
  // 手/鼠标
  E(163, 114, 6, 4, rot: 20deg, fill: white, th: 1.0pt)

  // ---------- 办公椅 ----------
  // 椅背(圆角)
  R(76, 104, 132, 184, r: 15, fill: light)
  // 坐垫
  R(73, 170, 138, 210, r: 12, fill: light)
  // 扶手
  L(((70, 140), (66, 152), (70, 164), (78, 168)), th: 1.1pt)
  L(((138, 138), (143, 152), (138, 165), (130, 168)), th: 1.1pt)
  // 气压杆
  R(99, 210, 111, 234, r: 2, fill: white)
  // 五星脚圆盘
  E(104, 238, 34, 9, fill: light, th: 1.1pt)
}, length: 1cm)
