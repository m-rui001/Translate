// ============================================================
// 图 5.6 -- 人机交互的人类处理器模型(Card, Moran, Newell)
// 上部: LONG-TERM MEMORY(黑条标题 + δ/μ/κ 公式);
// 中部: WORKING MEMORY(黑条标题 + VISUAL/AUDITORY IMAGE STORE 与参数);
// 三个半黑椭圆处理器(Perceptual / Cognitive / Motor)与眼、耳、手;
// 下部: 侧脸人物、桌面与键盘、手部操作线稿。
// 原图:figures/fig_5_6.png(1267×1616 px);坐标系沿用原图像素(y 向下)
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1267
#let H = 1616
#let wcm = 14
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1c1c1c")
#let dark = rgb("#2a2a2a")
#let serif = ("Times New Roman", "Liberation Serif", "Noto Serif SC")
#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: serif, lang: "en", size: 8pt)

#let L(pts, th: 2.6pt, paint: ink, fill: none, close: false) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: (paint: paint, thickness: th),
    fill: fill, close: close)
}
#let E(cx, cy, rx, ry, fill: white, th: 2.4pt, paint: ink) = {
  let pts = range(0, 49).map(i => {
    let a = i / 48 * 2 * calc.pi
    (cx + rx * calc.cos(a), cy + ry * calc.sin(a))
  })
  draw.line(..pts.map(((x, y)) => P(x, y)), fill: fill,
    stroke: (paint: paint, thickness: th), close: true)
}
// 带下标的公式文字(左对齐)
#let eq(x, y, base, sb, rest, size: 7.6pt) = {
  draw.content(P(x, y), anchor: "west",
    text(font: serif, size: size)[#base#sub[#sb]#rest])
}
// 半黑椭圆处理器
#let proc(cx, cy, rx, ry, l1, l2, tau) = {
  E(cx, cy, rx, ry, fill: white, th: 2.4pt)
  let pts = range(0, 25).map(i => {
    let a = i / 24 * calc.pi
    (cx + rx * calc.cos(a), cy - ry * calc.sin(a))
  })
  draw.line(..pts.map(((x, y)) => P(x, y)), fill: dark, stroke: none, close: true)
  draw.content(P(cx, cy - ry * 0.42), anchor: "center", text(size: 8pt, fill: white, weight: "bold", l1))
  draw.content(P(cx, cy - ry * 0.10), anchor: "center", text(size: 8pt, fill: white, weight: "bold", l2))
  draw.content(P(cx, cy + ry * 0.34), anchor: "center", text(size: 6.8pt, fill: ink, tau))
}
// 黑边白心粗带状路径 + 箭头
#let ribbon(pts, th: 11pt, head: 26) = {
  let mapped = pts.map(((x, y)) => P(x, y))
  draw.line(..mapped, stroke: (paint: ink, thickness: th + 5pt))
  draw.line(..mapped, stroke: (paint: white, thickness: th))
  // 末端箭头(实心白三角 + 描边)
  let a = pts.at(pts.len() - 2)
  let b = pts.at(pts.len() - 1)
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let nx = -uy
  let ny = ux
  let base = (b.at(0) - ux * head, b.at(1) - uy * head)
  let p1 = (base.at(0) + nx * head * 0.72, base.at(1) + ny * head * 0.72)
  let p2 = (base.at(0) - nx * head * 0.72, base.at(1) - ny * head * 0.72)
  draw.line(P(..b), P(..p1), P(..p2), fill: white,
    stroke: (paint: ink, thickness: 2.6pt), close: true)
}
// 黑边白心小箭头(直段)
#let arrow(a, b, sw: 24, hw: 30) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let nx = -uy
  let ny = ux
  let shaftend = (b.at(0) - ux * hw, b.at(1) - uy * hw)
  let pts = ((a.at(0) + nx * sw, a.at(1) + ny * sw),
             (shaftend.at(0) + nx * sw, shaftend.at(1) + ny * sw),
             (shaftend.at(0) + nx * hw * 0.8, shaftend.at(1) + ny * hw * 0.8),
             (b.at(0), b.at(1)),
             (shaftend.at(0) - nx * hw * 0.8, shaftend.at(1) - ny * hw * 0.8),
             (shaftend.at(0) - nx * sw, shaftend.at(1) - ny * sw),
             (a.at(0) - nx * sw, a.at(1) - ny * sw))
  draw.line(..pts.map(((x, y)) => P(x, y)), fill: white,
    stroke: (paint: ink, thickness: 2.4pt), close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外边框
  draw.rect(P(14, 16), P(1253, 1600), fill: none, stroke: (paint: ink, thickness: 3.0pt))

  // ================= LONG-TERM MEMORY =================
  draw.rect(P(26, 30), P(1240, 96), fill: dark, stroke: none)
  draw.content(P(633, 63), anchor: "center",
    text(size: 12pt, fill: white, weight: "bold")[长时记忆])
  // 三行公式
  let mf(y, body) = draw.content(P(633, y), anchor: "center", text(size: 9pt, body))
  mf(140, [δ#sub[LTM] = ∞])
  mf(190, [μ#sub[LTM] = ∞])
  mf(240, [κ#sub[LTM] = 语义的])

  // ================= WORKING MEMORY =================
  draw.rect(P(68, 260), P(1190, 322), fill: dark, stroke: none)
  draw.content(P(629, 291), anchor: "center",
    text(size: 12pt, fill: white, weight: "bold")[工作记忆])
  draw.rect(P(68, 322), P(1190, 556), fill: white, stroke: (paint: ink, thickness: 2.4pt))

  // ---- VISUAL IMAGE STORE ----
  draw.rect(P(96, 336), P(392, 400), fill: dark, stroke: none)
  draw.content(P(244, 355), anchor: "center", text(size: 8.2pt, fill: white, weight: "bold")[视觉图像])
  draw.content(P(244, 381), anchor: "center", text(size: 8.2pt, fill: white, weight: "bold")[存储])
  draw.rect(P(96, 400), P(392, 504), fill: white, stroke: (paint: ink, thickness: 2.0pt))
  eq(106, 424, "δ", "视觉", " = 200 [70~1000] 毫秒")
  eq(106, 454, "μ", "视觉", " = 17 [7~17] 字母")
  eq(106, 484, "κ", "视觉", " = 物理的")

  // ---- AUDITORY IMAGE STORE ----
  draw.rect(P(410, 336), P(704, 400), fill: dark, stroke: none)
  draw.content(P(557, 355), anchor: "center", text(size: 8.2pt, fill: white, weight: "bold")[听觉图像])
  draw.content(P(557, 381), anchor: "center", text(size: 8.2pt, fill: white, weight: "bold")[存储])
  draw.rect(P(410, 400), P(704, 504), fill: white, stroke: (paint: ink, thickness: 2.0pt))
  eq(420, 424, "δ", "听觉", " = 1500 [900~3500] 毫秒")
  eq(420, 454, "μ", "听觉", " = 5 [4.4~6.2] 字母")
  eq(420, 484, "κ", "听觉", " = 物理的")

  // ---- 右侧工作记忆参数 ----
  let rq(y, base, sb, rest) = draw.content(P(1180, y), anchor: "east",
    text(font: serif, size: 7.8pt)[#base#sub[#sb]#rest])
  rq(348, "μ", "WM", " = 3 [2.5~4.1] 组块")
  rq(382, "μ", "WM", "* = 7 [5~9] 组块")
  rq(414, "δ", "WM", " = 7 [5~226] 秒")
  rq(440, "δ", "WM", "（1 组块）= 73 [73~226] 秒")
  rq(470, "δ", "WM", "（3 组块）= 7 [5~34] 秒")
  rq(500, "κ", "WM", " = 声学或视觉")

  // ================= 人物侧脸线稿(先画,避免遮挡眼与信息流) =================
  // 头部轮廓(面向左)
  let head = ((352, 606), (250, 640), (176, 700), (150, 780), (150, 810),
              (112, 848), (138, 872), (128, 898), (160, 920), (176, 956),
              (240, 980), (300, 1000), (350, 1040), (380, 1110), (430, 1160),
              (520, 1130), (560, 1040), (560, 900), (540, 760), (480, 650), (410, 608))
  L(head, th: 3.0pt, close: true, fill: white)
  // 头发/后脑内部线
  L(((352, 606), (300, 650), (286, 730), (320, 800), (380, 850), (470, 860),
     (520, 800), (480, 680), (410, 610)), th: 2.6pt)
  // 肩膀与身体
  L(((300, 1000), (250, 1080), (240, 1200), (300, 1340), (420, 1440), (640, 1520)), th: 3.0pt)
  L(((560, 1040), (640, 1120), (700, 1260), (740, 1380), (820, 1470), (880, 1600)), th: 3.0pt)
  // 椅子靠背弧线(右)
  L(((880, 1180), (960, 1300), (990, 1460), (1010, 1600)), th: 3.2pt)
  L(((850, 1270), (900, 1400), (930, 1540), (940, 1600)), th: 3.0pt)
  // 桌子边缘(左下)
  L(((14, 1300), (180, 1348), (420, 1400)), th: 3.0pt)
  L(((14, 1430), (200, 1480), (460, 1530)), th: 3.0pt)
  // 键盘(左下角)
  L(((120, 1500), (260, 1436), (330, 1490), (190, 1560)), fill: white, th: 2.8pt, close: true)
  L(((126, 1516), (262, 1452)), th: 2.2pt)
  L(((148, 1536), (286, 1470)), th: 2.2pt)
  // 手部(压下键盘的手指)
  L(((150, 1470), (130, 1420), (150, 1380), (190, 1370), (214, 1392), (206, 1420),
     (246, 1400), (270, 1412), (264, 1440), (300, 1430), (316, 1450), (290, 1478),
     (240, 1490), (190, 1502)), fill: white, th: 2.8pt, close: true)
  L(((160, 1402), (196, 1426)), th: 2.2pt)
  L(((190, 1384), (216, 1412)), th: 2.2pt)
  L(((232, 1412), (250, 1436)), th: 2.2pt)
  L(((270, 1440), (282, 1460)), th: 2.2pt)

  // ================= 三个处理器椭圆 =================
  proc(665, 724, 96, 50, "知觉", "处理器", [τ#sub[P] = 100 [50~200] ms])
  proc(895, 578, 88, 46, "认知", "处理器", [τ#sub[C] = 70 [25~170] ms])
  proc(1024, 700, 86, 46, "运动", "处理器", [τ#sub[M] = 70 [30~100] ms])

  // ================= 眼与耳 =================
  // 眼睛
  E(418, 706, 30, 50, fill: white, th: 3.2pt)
  // 瞳孔(黑色楔形)
  L(((418, 680), (392, 700), (392, 712), (418, 732)), fill: ink, th: 0pt, close: true)
  // 眼睑弧线
  L(((374, 680), (410, 652), (446, 660), (462, 684)), th: 2.6pt)
  // 耳朵
  L(((880, 700), (852, 672), (824, 672), (812, 694), (816, 724), (838, 736), (854, 720)), th: 7.0pt)
  L(((846, 690), (830, 704), (836, 722)), th: 4.0pt)

  // 眼→知觉 与 耳→知觉 的空心箭头
  arrow((460, 706), (562, 706), sw: 12, hw: 26)
  arrow((808, 706), (758, 706), sw: 12, hw: 26)
  // 眼动说明文字(位于头右侧空白处)
  draw.content(P(700, 892), anchor: "center",
    text(size: 8.2pt)[眼动 = 230 [70~700] 毫秒])

  // ================= 粗带状箭头(信息流) =================
  // 视觉存储 → 眼/知觉(左侧回流)
  ribbon(((330, 506), (330, 580), (390, 610), (408, 628)), th: 10pt, head: 24)
  // 听觉存储 → 耳
  ribbon(((557, 506), (557, 580), (700, 610), (756, 626)), th: 10pt, head: 24)
  // 工作记忆 ↔ 认知处理器(三条小箭头)
  ribbon(((858, 556), (846, 528)), th: 8pt, head: 20)
  ribbon(((905, 534), (905, 512)), th: 8pt, head: 20)
  ribbon(((956, 556), (984, 528)), th: 8pt, head: 20)
  // 认知 ↔ 知觉
  arrow((800, 606), (760, 664), sw: 10, hw: 24)
  arrow((760, 674), (798, 616), sw: 10, hw: 24)
  // 认知 → 运动
  arrow((958, 604), (990, 652), sw: 10, hw: 24)
  // 工作记忆(右侧) → 运动处理器
  ribbon(((1030, 506), (1030, 560), (1054, 600), (1056, 640)), th: 10pt, head: 24)
  // 运动处理器 → 手(大回路)
  ribbon(((1018, 748), (1000, 830), (900, 960), (720, 1130), (520, 1260),
          (400, 1330), (330, 1372)), th: 11pt, head: 28)
  // 左侧: 视觉感知 → 工作记忆(顶部回路,经眼上方)
  ribbon(((360, 650), (300, 610), (330, 568), (346, 522)), th: 10pt, head: 24)
}, length: 1cm)
