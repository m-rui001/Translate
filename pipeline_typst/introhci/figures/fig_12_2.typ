// ============================================================
// 图 12.2 —— 拉力赛指挥中心（WRC / 警医调度）房间布局示意
// 原图：figures/fig_12_2.png（1514×1081 px）；坐标系沿用原图像素（y 向下）
// 含：灰色 U 形区域、工位设备、人员标签、摄像头位置、射击角度标注
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1514
#let H = 1081
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let frame-st = (paint: rgb("#444444"), thickness: 1pt)

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 8pt)

// 通用小工具：以 (cx, cy) 为中心、旋转 ang 度后的多边形顶点
#let rotpt(cx, cy, x, y, ang) = {
  let a = ang
  let ca = calc.cos(a)
  let sa = calc.sin(a)
  P(cx + x * ca - y * sa, cy + x * sa + y * ca)
}

#context canvas({
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 房间外框 ----------
  draw.rect(P(8, 8), P(1506, 1072), stroke: frame-st)

  // ---------- 灰色 U 形区域（上方、右侧、下方三面带） ----------
  draw.rect(P(195, 145), P(1082, 895), fill: rgb("#d9d9d9"), stroke: none)
  draw.rect(P(195, 296), P(860, 728), fill: white, stroke: none)

  // ---------- 小设备盒 ----------
  let dev(x0, y0, x1, y1, body, size: 7.6pt) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: 1.1pt))
    draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center", text(size: size, body))
  }
  // 上排三台
  dev(228, 170, 420, 264, [WRC 计时系统\ 笔记本电脑], size: 7.2pt)
  dev(480, 170, 566, 264, [笔记本电脑], size: 7.6pt)
  dev(614, 170, 810, 264, [WRC 计时系统\ 笔记本电脑], size: 7.2pt)
  // 右列：上两台、中两台、下一台
  dev(880, 200, 946, 392, [WRC 计时系统\ 笔记本电脑], size: 6.2pt)
  dev(964, 200, 1055, 392, [笔记本电脑], size: 7.4pt)
  dev(880, 440, 946, 612, [WRC-GPS\ 地图\ 笔记本电脑], size: 6.2pt)
  dev(964, 440, 1055, 612, [带时刻表的\ 笔记本电脑], size: 6.2pt)
  dev(964, 655, 1055, 845, [WRC 计时系统\ 笔记本电脑], size: 6.2pt)
  // 底部四台
  dev(228, 770, 362, 864, [Virve 终端], size: 7.2pt)
  dev(386, 770, 566, 864, [REC-GPS 地图\ 笔记本电脑], size: 7.0pt)
  dev(586, 770, 668, 864, [笔记本电脑], size: 7.6pt)
  dev(690, 770, 832, 864, [Virve 终端], size: 7.2pt)

  // ---------- 左侧竖放设备（文字旋转 -90°，即自下而上阅读） ----------
  let vdev(x0, y0, x1, y1, body, size: 7.4pt, ang: -90deg) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: 1.1pt))
    draw.content(
      P((x0 + x1) / 2, (y0 + y1) / 2),
      anchor: "center",
      text(size: size, rotate(ang, reflow: true, body)),
    )
  }
  vdev(58, 226, 126, 300, [电视], size: 8.0pt)
  vdev(52, 318, 122, 446, [官方时钟], size: 7.4pt)
  vdev(56, 456, 128, 636, [WRC-GPS 地图], size: 7.4pt)
  vdev(58, 654, 134, 838, [REC-GPS 地图], size: 7.4pt)

  // ---------- 人员与区域文字标签 ----------
  let lbl(x, y, body, size: 8.4pt) = {
    draw.content(P(x, y), anchor: "center", text(size: size, weight: "bold", body))
  }
  lbl(300, 92, [警察])
  lbl(520, 92, [医生 1])
  lbl(716, 92, [医生 2])
  lbl(990, 86, [拉力车队])
  lbl(990, 118, [联系人])
  lbl(1170, 310, [经理])
  lbl(1170, 530, [副经理])
  lbl(1162, 700, [特殊赛段])
  lbl(1162, 733, [联系人])
  lbl(280, 945, [调度员 1])
  lbl(535, 942, [安全经理])
  lbl(770, 945, [调度员 2])

  // 底部“Wall maps”标注框
  draw.rect(P(310, 1008), P(790, 1052), fill: white, stroke: (paint: ink, thickness: 1.1pt))
  draw.content(P(550, 1030), anchor: "center", text(size: 8.0pt)[挂图])
  // 底墙门（Door）：外框在门口断开，画门扇斜线与文字
  draw.rect(P(14, 1064), P(196, 1080), fill: white, stroke: none)
  draw.line(P(14, 1072), P(65, 1072), stroke: frame-st)
  draw.line(P(65, 1068), P(185, 982), stroke: (paint: rgb("#444444"), thickness: 1.1pt))
  draw.content(P(160, 1062), anchor: "center", text(size: 8.4pt)[门])

  // ---------- 摄像头图标 ----------
  // 以 (cx, cy) 为中心：机身矩形 + 镜头方向箭头 + “Cam” 文字（随角度旋转）
  let cam(cx, cy, ang: 0deg, textang: -90deg) = {
    // 机身矩形四角（局部坐标 ±32 × ±34）
    let body = ((-32, -34), (32, -34), (32, 34), (-32, 34))
    draw.line(
      ..body.map(((x, y)) => rotpt(cx, cy, x, y, ang)),
      fill: white,
      stroke: (paint: ink, thickness: 1.4pt),
      close: true,
    )
    // 镜头方向箭头（在机身右侧伸出的小三角）
    let ar = ((32, 10), (54, 0), (32, -10))
    draw.line(
      ..ar.map(((x, y)) => rotpt(cx, cy, x, y, ang)),
      fill: ink,
      stroke: none,
      close: true,
    )
    draw.content(
      P(cx, cy),
      anchor: "center",
      text(size: 7.6pt, rotate(textang, reflow: true)[摄像头]),
    )
  }
  cam(60, 74, ang: 45deg, textang: 0deg)
  cam(813, 497, ang: -30deg, textang: 0deg)
  cam(1145, 72, ang: -30deg, textang: 0deg)
  cam(1466, 1032, ang: 180deg, textang: 90deg)

  // ---------- 右上角 Figure 2 Shooting angle（文字 + 折线引线） ----------
  draw.content(P(1338, 68), anchor: "west", text(size: 8.8pt, weight: "bold")[图 2])
  draw.content(P(1338, 105), anchor: "west", text(size: 8.8pt, weight: "bold")[拍摄])
  draw.content(P(1338, 142), anchor: "west", text(size: 8.8pt, weight: "bold")[角度])
  draw.line(P(1345, 40), P(1470, 40), P(1425, 152),
    stroke: (paint: ink, thickness: 1.2pt))
}, length: 1cm)
