// =====================================================================
// 图 2.7 —— 三种地震/振动测量仪器照片（CeTZ 灰阶矢量示意近似）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_7.png（1118×729 px）
//
// 左：早期机械式地震仪（三脚架、长摆杆与大型鼓形记录器）；
// 中：压电加速度计内部结构特写（圆柱壳体、窗口内可见压电元件）；
// 右：Scanlab dynAXIS-L 扫描振镜电机。照片类子图用灰阶色块示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1118
#let H = 729
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let dark = rgb("#3a3a3a")
#let mid = rgb("#7a7a7a")
#let light = rgb("#c8c8c8")
#let pale = rgb("#e8e8e8")
#let st = stroke(paint: ink, thickness: 1.2pt)

// 灰阶渐变矩形：在 rgb 通道上线性插值，用 n 条色带模拟照片明暗
#let grad-rect(x0, y0, x1, y1, c0, c1, dir: "h", n: 22) = {
  let r0 = c0.components().at(0); let g0 = c0.components().at(1); let b0 = c0.components().at(2)
  let r1 = c1.components().at(0); let g1 = c1.components().at(1); let b1 = c1.components().at(2)
  for i in range(n) {
    let t = i / (n - 1)
    let c = rgb(r0 + (r1 - r0) * t, g0 + (g1 - g0) * t, b0 + (b1 - b0) * t)
    if dir == "h" {
      let xa = x0 + (x1 - x0) * i / n
      let xb = x0 + (x1 - x0) * (i + 1) / n + 0.5
      draw.rect(P(xa, y0), P(xb, y1), fill: c, stroke: none)
    } else {
      let ya = y0 + (y1 - y0) * i / n
      let yb = y0 + (y1 - y0) * (i + 1) / n + 0.5
      draw.rect(P(x0, ya), P(x1, yb), fill: c, stroke: none)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：机械式地震仪 =================
  // 顶部竖杆与记录臂
  draw.line(P(196, 12), P(196, 300), stroke: stroke(paint: dark, thickness: 5pt))
  draw.line(P(196, 20), P(196, 250), stroke: stroke(paint: ink, thickness: 2pt))
  // 交叉横杆（弯曲的配重横梁）
  draw.line(P(70, 200), P(196, 150), P(330, 195), stroke: stroke(paint: dark, thickness: 4pt))
  // 中央小齿轮/调节盘与立柱
  draw.rect(P(140, 290), P(230, 350), fill: mid, stroke: stroke(paint: ink, thickness: 1.5pt))
  draw.line(P(196, 340), P(196, 610), stroke: stroke(paint: dark, thickness: 6pt))
  // 大型鼓形记录器
  draw.circle(P(205, 410), radius: 92 * u, fill: pale, stroke: stroke(paint: ink, thickness: 2pt))
  draw.circle(P(205, 410), radius: 75 * u, fill: light, stroke: stroke(paint: ink, thickness: 1.5pt))
  draw.circle(P(205, 410), radius: 42 * u, fill: white, stroke: stroke(paint: ink, thickness: 1.5pt))
  draw.circle(P(205, 410), radius: 14 * u, fill: dark, stroke: stroke(paint: ink, thickness: 1pt))
  // 鼓面刻度小孔/螺钉
  for i in range(8) {
    let a = i * 45deg
    draw.circle(P(205 + 60 * calc.cos(a), 410 + 60 * calc.sin(a)), radius: 4 * u, fill: white, stroke: stroke(paint: dark, thickness: 1pt))
  }
  // 鼓面指针/刻度线
  draw.line(P(205, 410), P(250, 385), stroke: stroke(paint: dark, thickness: 2pt))
  draw.line(P(205, 410), P(160, 435), stroke: stroke(paint: dark, thickness: 2pt))
  // 三脚架
  draw.line(P(160, 600), P(28, 718), stroke: stroke(paint: dark, thickness: 5pt))
  draw.line(P(205, 600), P(200, 700), stroke: stroke(paint: dark, thickness: 5pt))
  draw.line(P(245, 600), P(335, 690), stroke: stroke(paint: dark, thickness: 5pt))
  draw.line(P(120, 640), P(250, 640), stroke: stroke(paint: dark, thickness: 1.5pt))
  // 底部调节旋钮
  draw.rect(P(20, 712), P(55, 729), fill: mid, stroke: stroke(paint: ink, thickness: 1pt))
  draw.rect(P(300, 684), P(335, 705), fill: mid, stroke: stroke(paint: ink, thickness: 1pt))
  draw.rect(P(180, 690), P(220, 712), fill: mid, stroke: stroke(paint: ink, thickness: 1pt))

  // ================= 中：压电加速度计特写 =================
  // 背景（照片灰色台面）
  grad-rect(385, 75, 800, 725, rgb("#8c8c8c"), rgb("#d8d8d8"), dir: "v")
  // 圆柱壳体（左右暗、中间亮）
  grad-rect(415, 78, 700, 650, rgb("#2e2e2e"), rgb("#5a5a5a"))
  grad-rect(455, 78, 495, 650, rgb("#545454"), rgb("#242424"))
  // 顶部与底部端面
  draw.rect(P(415, 78), P(700, 110), fill: rgb("#1c1c1c"), stroke: none)
  draw.rect(P(415, 618), P(700, 650), fill: rgb("#1c1c1c"), stroke: none)
  // 壳体观察窗（圆角矩形，内有浅色压电组件）
  draw.rect(P(492, 238), P(648, 532), radius: 8 * u, fill: rgb("#2a2a2a"), stroke: stroke(paint: rgb("#151515"), thickness: 2pt))
  draw.rect(P(506, 252), P(634, 518), radius: 6 * u, fill: rgb("#b8b8b8"), stroke: stroke(paint: rgb("#333333"), thickness: 1.2pt))
  draw.rect(P(518, 268), P(620, 360), radius: 4 * u, fill: rgb("#dddddd"), stroke: stroke(paint: rgb("#444444"), thickness: 1pt))
  draw.rect(P(530, 390), P(610, 480), radius: 4 * u, fill: rgb("#cfcfcf"), stroke: stroke(paint: rgb("#444444"), thickness: 1pt))
  // 四角固定螺钉
  for (bx, by) in ((505, 245), (635, 245), (505, 525), (635, 525)) {
    draw.circle(P(bx, by), radius: 8 * u, fill: rgb("#9a9a9a"), stroke: stroke(paint: rgb("#222222"), thickness: 1pt))
  }
  // 壳体下缘可见的滚花滚轮（左右）与底座
  draw.rect(P(392, 600), P(468, 680), radius: 10 * u, fill: rgb("#6e6e6e"), stroke: stroke(paint: rgb("#222222"), thickness: 1.5pt))
  draw.rect(P(690, 560), P(742, 642), radius: 8 * u, fill: rgb("#6e6e6e"), stroke: stroke(paint: rgb("#222222"), thickness: 1.5pt))
  draw.rect(P(500, 630), P(690, 700), radius: 12 * u, fill: rgb("#c4c4c4"), stroke: stroke(paint: rgb("#222222"), thickness: 1.5pt))
  draw.rect(P(535, 655), P(660, 702), radius: 8 * u, fill: rgb("#8e8e8e"), stroke: stroke(paint: rgb("#222222"), thickness: 1pt))

  // ================= 右：Scanlab dynAXIS-L 扫描振镜 =================
  // 顶部反射镜外框（多边形细线）
  let poly = ((880, 38), (950, 5), (1050, 5), (1080, 45), (1080, 175), (1010, 228), (940, 228), (880, 172), (880, 38))
  draw.line(..poly.map(p => P(p.at(0), p.at(1))), stroke: stroke(paint: rgb("#555555"), thickness: 1.2pt))
  // 顶部安装座与转轴
  draw.rect(P(950, 228), P(1020, 280), fill: rgb("#d0d0d0"), stroke: stroke(paint: rgb("#444444"), thickness: 1.2pt))
  draw.circle(P(962, 268), radius: 10 * u, fill: white, stroke: stroke(paint: rgb("#444444"), thickness: 1.2pt))
  draw.circle(P(1002, 275), radius: 9 * u, fill: white, stroke: stroke(paint: rgb("#444444"), thickness: 1.2pt))
  draw.line(P(895, 258), P(1015, 258), stroke: stroke(paint: rgb("#555555"), thickness: 1.2pt))
  // 电机主体圆柱（灰度横向渐变）
  grad-rect(890, 290, 1085, 620, rgb("#606060"), rgb("#d4d4d4"))
  grad-rect(1010, 290, 1085, 620, rgb("#d4d4d4"), rgb("#7a7a7a"))
  draw.rect(P(885, 285), P(1085, 310), radius: 10 * u, fill: rgb("#bdbdbd"), stroke: stroke(paint: rgb("#444444"), thickness: 1.2pt))
  draw.rect(P(885, 600), P(1085, 635), radius: 8 * u, fill: rgb("#9c9c9c"), stroke: stroke(paint: rgb("#444444"), thickness: 1.2pt))
  // 底部黑色铭牌
  draw.rect(P(895, 622), P(1078, 700), radius: 6 * u, fill: rgb("#1f1f1f"), stroke: stroke(paint: ink, thickness: 1.2pt))
  draw.content(P(985, 652), text(size: 10pt, fill: white, weight: "bold", font: "Arial")[SCANLAB], anchor: "center")
  draw.content(P(985, 678), text(size: 9pt, fill: white, style: "italic", font: "Arial")[dynAXIS-L], anchor: "center")
  // 左下电缆接头
  draw.rect(P(835, 655), P(895, 705), radius: 6 * u, fill: rgb("#333333"), stroke: stroke(paint: ink, thickness: 1.2pt))
})
