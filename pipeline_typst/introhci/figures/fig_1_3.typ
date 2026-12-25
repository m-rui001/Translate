// ============================================================
// 图 1.3 -- 人在桌旁使用笔记本电脑的照片 + 9 个 HCI/UX 理论标注
// (Visual saliency models / The pragmatic and the hedonic /
// Self-determination theory / Multiple resources theory / Task analysis /
// Information foraging theory / Fitts' law / Social information processing
// theory / Coordination theory)。
// 原图:figures/fig_1_3.png(1183×1958 px,内容逆时针旋转 90°);
// 本图在横向坐标 (1958×1183) 绘图,再经 P 映射为竖版旋转版面;
// 照片以彩色矢量色块示意重绘。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let RW = 1958
#let RH = 1183
#let OW = 1183
#let OH = 1958
#let wcm = 11
#let u = wcm / OW
// 横向可读坐标 (x 向右, y 向下) → 竖版页面(逆时针旋转 90°)
#let P(x, y) = (y * u, -(OH - x) * u)
#let ink = rgb("#1a1a1a")
#let serif = ("Times New Roman", "Liberation Serif", "Noto Serif SC")
#set page(width: wcm * 1cm, height: wcm * OH / OW * 1cm, margin: 0pt)

#let L(pts, th: 1.2pt, paint: ink, fill: none, close: false, stroke: none) = {
  let st = if stroke == none { (paint: paint, thickness: th) } else { stroke }
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: st,
    fill: fill, close: close)
}
// 旋转文字(横向坐标中阅读)
#let RT(x, y, body, size: 6.4pt, bold: false, fill: ink, anchor: "center") = {
  draw.content(P(x, y), anchor: anchor, angle: 90deg,
    text(font: serif, size: size, fill: fill, weight: if bold { "bold" } else { "regular" }, body))
}
// 采样椭圆(横向坐标)
#let E(cx, cy, rx, ry, rot: 0deg, fill: white, th: 1.0pt, paint: ink) = {
  let pts = range(0, 33).map(i => {
    let a = i / 32 * 2 * calc.pi
    let x = rx * calc.cos(a)
    let y = ry * calc.sin(a)
    let c = calc.cos(rot)
    let s = calc.sin(rot)
    (cx + x * c - y * s, cy + x * s + y * c)
  })
  draw.line(..pts.map(((x, y)) => P(x, y)), fill: fill,
    stroke: (paint: paint, thickness: th), close: true)
}
// 标注框: (x0,y0)-(x1,y1), 黑色标题条 + 白底正文
#let callout(x0, y0, x1, y1, title, body-lines, tsize: 7.6pt, bsize: 6.3pt, lh: 32) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: 1.0pt))
  let hh = 60
  draw.rect(P(x0, y0), P(x1, y0 + hh), fill: rgb("#2a2a2a"), stroke: none)
  RT((x0 + x1) / 2, y0 + hh / 2, title, size: tsize, bold: true, fill: white)
  let n = body-lines.len()
  let total = (n - 1) * lh
  let ystart = (y0 + hh + y1) / 2 - total / 2
  for (i, s) in body-lines.enumerate() {
    RT((x0 + x1) / 2, ystart + i * lh, s, size: bsize)
  }
}
// 指向照片的细引线(末端带小箭头)
#let ptr(a, b) = {
  L((a, b), th: 1.1pt)
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let nx = -uy
  let ny = ux
  L((b, (b.at(0) - ux * 16 + nx * 5, b.at(1) - uy * 16 + ny * 5),
     (b.at(0) - ux * 16 - nx * 5, b.at(1) - uy * 16 - ny * 5)),
    fill: ink, th: 0pt, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(RW, RH), fill: white, stroke: none)

  // ======================= 照片区域(矢量示意) =======================
  let px0 = 428
  let px1 = 1469
  let py0 = 171
  let py1 = 979
  // 照片外框与背景(虚化的窗外/室内)
  draw.rect(P(px0, py0), P(px1, py1), fill: rgb("#cdd5d8"), stroke: none)
  // 左上背景亮斑(窗外光)
  draw.rect(P(px0 + 20, py0 + 10), P(px0 + 330, py0 + 330), fill: rgb("#eef1f0"), stroke: none)
  // 背景竖向窗框条纹
  for i in range(0, 6) {
    let x = px0 + 150 + i * 55
    L(((x, py0), (x + 40, py0 + 430)), th: 6pt, paint: rgb("#b9c2c6"))
  }
  // 桌面(浅木色大桌面)
  L(((px0 + 300, py1 - 12), (px0 + 620, py0 + 360), (px1 - 10, py0 + 350),
     (px1 - 10, py1 - 12)), fill: rgb("#d6b48a"), th: 0pt, close: true)
  // 桌面纹理/反光
  L(((px0 + 480, py1 - 90), (px0 + 760, py0 + 430), (px1 - 40, py0 + 420)), th: 10pt, paint: rgb("#e3c69f"))
  // 地面(桌面下方暗部)
  L(((px0, py1 - 12), (px0 + 300, py1 - 12), (px0 + 540, py0 + 560), (px0, py0 + 560)),
    fill: rgb("#8f9aa0"), th: 0pt, close: true)

  // ---------- 人物(左侧,侧脸朝右) ----------
  // 深色衣服/肩背
  L(((px0, py0 + 330), (px0 + 90, py0 + 210), (px0 + 200, py0 + 190), (px0 + 270, py0 + 250),
     (px0 + 260, py0 + 430), (px0 + 320, py0 + 560), (px0 + 300, py1 - 14),
     (px0, py1 - 14)), fill: rgb("#25262b"), th: 0pt, close: true)
  // 头发(深色发团)
  E(px0 + 200, py0 + 120, 120, 140, rot: -12deg, fill: rgb("#2e2018"), th: 0pt)
  E(px0 + 130, py0 + 250, 82, 105, rot: 10deg, fill: rgb("#2e2018"), th: 0pt)
  // 脸部侧面(肤色)
  E(px0 + 240, py0 + 190, 52, 72, rot: 8deg, fill: rgb("#e3b090"), th: 0pt)
  // 颈部
  L(((px0 + 190, py0 + 240), (px0 + 255, py0 + 270), (px0 + 245, py0 + 340),
     (px0 + 170, py0 + 310)), fill: rgb("#dba585"), th: 0pt, close: true)
  // 耳部阴影/发丝
  L(((px0 + 120, py0 + 120), (px0 + 200, py0 + 80), (px0 + 260, py0 + 110)), th: 8pt, paint: rgb("#3a2a1e"))
  // 手臂(伸向手机)
  L(((px0 + 210, py0 + 420), (px0 + 400, py0 + 500), (px0 + 440, py0 + 560),
     (px0 + 380, py0 + 600), (px0 + 250, py0 + 520)), fill: rgb("#2a2b31"), th: 0pt, close: true)
  // 手(浅肤色)
  E(px0 + 462, py0 + 470, 42, 28, rot: 20deg, fill: rgb("#e0ac8c"), th: 0pt)
  // 另一只手(放在键盘上)
  E(px0 + 470, py0 + 690, 46, 30, rot: -10deg, fill: rgb("#e0ac8c"), th: 0pt)

  // ---------- 手机(手持) ----------
  draw.rect(P(px0 + 400, py0 + 400), P(px0 + 478, py0 + 505), radius: 8 * u,
    fill: rgb("#1d1f22"), stroke: (paint: rgb("#444444"), thickness: 1.2pt))
  E(px0 + 440, py0 + 450, 24, 30, fill: rgb("#5a6068"), th: 0pt)

  // ---------- 咖啡杯 ----------
  let cx0 = 849
  let cy0 = 258
  L(((cx0, cy0 + 20), (cx0 + 70, cy0 + 20), (cx0 + 60, cy0 + 120), (cx0 + 10, cy0 + 120)),
    fill: rgb("#f2efe9"), th: 0pt, close: true)
  L(((cx0, cy0 + 40), (cx0 + 70, cy0 + 40), (cx0 + 64, cy0 + 86), (cx0 + 6, cy0 + 86)),
    fill: rgb("#2b2b2b"), th: 0pt, close: true)
  E(cx0 + 35, cy0 + 14, 37, 14, fill: rgb("#e2d6c3"), th: 0.8pt, paint: rgb("#b0a48e"))

  // ---------- 笔记本电脑 ----------
  // 屏幕(深色,带彩色代码条纹)
  L(((955, 188), (1338, 212), (1324, 424), (944, 398)), fill: rgb("#2d3033"),
    stroke: (paint: rgb("#55585c"), thickness: 2.0pt), close: true)
  // 屏幕内的代码行(白/绿/黄细条纹)
  for i in range(0, 16) {
    let yy = 218 + i * 11.5
    let x0 = 972 + calc.rem(i, 3) * 26
    let x1 = 1090 + calc.rem(i * 37, 190)
    let col = if calc.rem(i, 4) == 0 { rgb("#d8d8d8") } else if calc.rem(i, 4) == 1 { rgb("#8fbf6a") } else { rgb("#7a9fc4") }
    L(((x0, yy), (x1, yy + 4)), th: 2.6pt, paint: col)
  }
  // 机身键盘底座(银色)
  L(((944, 398), (1324, 424), (1338, 560), (914, 530)), fill: rgb("#d3d5d7"),
    stroke: (paint: rgb("#909396"), thickness: 1.6pt), close: true)
  // 键盘(深色方块阵列)
  L(((962, 420), (1262, 444), (1272, 492), (958, 468)), fill: rgb("#3a3c3f"), th: 0pt, close: true)
  for i in range(0, 5) {
    L(((970 + i * 16, 440), (1246 + i * 16, 460)), th: 1.4pt, paint: rgb("#5b5e62"))
  }
  // 触控板
  L(((1090, 492), (1232, 506), (1236, 534), (1088, 518)), fill: rgb("#a8acb0"),
    stroke: (paint: rgb("#8b8f92"), thickness: 1.0pt), close: true)

  // ---------- 眼镜(桌面右侧) ----------
  let gx = 1378
  let gy = 438
  L(((gx, gy), (gx + 52, gy + 14), (gx + 50, gy + 66), (gx + 4, gy + 52)),
    fill: rgb("#1c1c1e"), th: 2.4pt, close: true)
  L(((gx + 60, gy + 17), (gx + 110, gy + 34), (gx + 108, gy + 82), (gx + 60, gy + 68)),
    fill: rgb("#1c1c1e"), th: 2.4pt, close: true)
  L(((gx + 52, gy + 34), (gx + 60, gy + 42)), th: 3.0pt)

  // ======================= 标注框与文字 =======================
  // 左上: The pragmatic and the hedonic
  callout(14, 110, 420, 272, [务实与享乐],
    ([电脑体验既追求实用（务实），], [也追求愉悦（享乐）。]))
  ptr((420, 210), (565, 330))
  ptr((420, 250), (610, 372))

  // 左中: Self-determination theory
  callout(14, 352, 420, 574, [自我决定理论],
    ([用户行为受三种基本心理需要驱动：], [自主、胜任与归属。]))
  ptr((420, 430), (530, 420))
  ptr((420, 500), (600, 520))

  // 左下: Multiple resources theory
  callout(14, 684, 420, 864, [多重资源理论],
    ([多任务时，任务竞争有限的], [感觉、运动与中枢（认知）资源。]))
  ptr((420, 748), (880, 560))
  ptr((420, 790), (930, 620))
  ptr((420, 820), (1080, 640))

  // 顶部: Visual saliency models
  callout(718, 8, 1128, 182, [视觉显著性模型],
    ([在视觉基本特征上独特的对象], [会吸引用户的注意。]))
  ptr((1085, 182), (1070, 232))
  ptr((1110, 182), (1128, 270))

  // 右上: Task analysis
  callout(1610, 168, 1926, 372, [任务分析],
    ([即使看似复杂的活动], [也可分解为层次化、], [顺序化的关系。]), lh: 27)
  ptr((1610, 220), (1286, 296))
  ptr((1610, 262), (1112, 248))

  // 右中: Information foraging theory
  callout(1610, 490, 1926, 666, [信息觅食理论], tsize: 6.6pt,
    ([只有当显示内容包含], [有价值信息时，用户才会], [加以关注。]))
  ptr((1610, 560), (1208, 424))
  ptr((1610, 610), (1130, 410))

  // 右下: Coordination theory
  callout(1610, 982, 1926, 1168, [协调理论],
    ([协作者需要持续构建并], [维持对问题的共同理解。]))
  ptr((1610, 1040), (1436, 500))
  ptr((1610, 1100), (1338, 545))

  // 底部: Fitts' law
  callout(352, 986, 738, 1168, [费茨定律],
    ([用户向计算机输入的性能], [受速度—准确性权衡限制。]))
  ptr((560, 986), (816, 720))
  ptr((620, 986), (880, 686))

  // 底部中: Social information processing theory
  callout(915, 986, 1420, 1168, [社会信息加工理论],
    ([用户会不断调整自己的社会行为，], [以弥补计算机中介沟通中],
     [社会线索的不足。]), tsize: 6.6pt, bsize: 6.0pt)
  ptr((1000, 986), (980, 736))
  ptr((1120, 986), (1080, 700))
}, length: 1cm)
