// =====================================================================
// 图 18.1 —— 拦河堰/水闸（Wehrschwelle 6 / Pfeiler 6）纵剖面
// 原图：figures/fig18.1.png（1058×882 px）
// 语义：顶部为带窗与拱券的闸房墙体；左侧为闸门竖井与塔架；
//   中部为斜置闸门（Walze，内径 Ø=3.20 m）及钢制闸门筒；
//   下游为台阶式溢流面（Großpflastersteine）与钢筋混凝土地基；
//   图上布满高程（如 111,86 / 105,06 / 89,56）与尺寸标注。以下为
//   保留全部文字标注与结构层级的简化工程剖面矢量示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1058
#let H = 882
#let u = 15.0 / W
#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.5pt, lang: "de", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#2b2b2b")
#let gray = rgb("#9a9a9a")
#let lnc = (paint: ink, thickness: 0.8pt)
#let thn = (paint: ink, thickness: 0.45pt)
#let gnc = (paint: gray, thickness: 0.4pt)

#let ln(a, b, s: lnc) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: s)
#let txt(x, y, body, size: 7.5pt, anchor: "center", style: "normal", fill: ink, angle: 0deg) = {
  let c = text(font: ("Times New Roman", "Noto Serif SC"), size: size, fill: fill, style: style, body)
  if angle != 0deg { c = rotate(angle, origin: center, reflow: true, c) }
  draw.content(P(x, y), anchor: anchor, c)
}
// 文字下方细下划线（工程标注常见）
#let uline(x, y, w, s: thn) = ln((x - w / 2, y), (x + w / 2, y), s: s)
// 填充多边形
#let fence(pts, fill: none, s: none) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: s)
// 45° 剖面线填充：用裁剪函数实现（简化：在该区域按间隔画短斜线）
#let hatch(x0, y0, x1, y1, step: 12) = {
  // 对矩形区域画 45° 平行斜线（屏幕坐标中从左下到右上），端点限制在矩形内
  let c = x0 - y1
  while c < x1 - y0 {
    let ax = calc.max(x0, c + y0)
    let ay = ax - c
    let bx = calc.min(x1, c + y1)
    let by = bx - c
    draw.line(P(ax, ay), P(bx, by), stroke: (paint: ink, thickness: 0.35pt))
    c += step
  }
}
// 尺寸线（两端短斜杠/箭头简化）与尺寸文字
#let dim(a, b, label, off: (0, 0), size: 7pt) = {
  ln(a, b, s: thn)
  // 两端竖短刻线
  let dx = if b.at(0) == a.at(0) { 5 } else { 0 }
  let dy = if b.at(1) == a.at(1) { 5 } else { 0 }
  ln((a.at(0) - dx, a.at(1) - dy), (a.at(0) + dx, a.at(1) + dy), s: thn)
  ln((b.at(0) - dx, b.at(1) - dy), (b.at(0) + dx, b.at(1) + dy), s: thn)
  let mx = (a.at(0) + b.at(0)) / 2 + off.at(0)
  let my = (a.at(1) + b.at(1)) / 2 + off.at(1)
  txt(mx, my, label, size: size)
}
// 高程三角点 + 文字
#let elev(x, y, label, side: "east") = {
  draw.line(P(x, y), P(x - 4, y - 8), P(x + 4, y - 8), close: true, fill: ink, stroke: none)
  if side == "east" { txt(x + 6, y - 4, label, size: 7pt, anchor: "west") }
  else { txt(x - 6, y - 4, label, size: 7pt, anchor: "east") }
}
// 方形闸室小孔符号
#let hole(x, y) = {
  draw.rect(P(x - 14, y - 12), P(x + 14, y + 12), fill: white, stroke: thn)
  draw.line(P(x - 14, y - 12), P(x + 14, y + 12), stroke: thn)
  draw.line(P(x - 14, y + 12), P(x + 14, y - 12), stroke: thn)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 顶部标题 ----------
  txt(405, 72, [6 号堰槛], size: 11.5pt, style: "italic")
  txt(610, 72, [6 号桥墩], size: 11.5pt, style: "italic")
  // 剖面符号 a
  draw.line(P(520, 110), P(520, 155), stroke: (paint: ink, thickness: 0.4pt, dash: (4pt, 2pt)))
  txt(520, 128, [a], size: 11pt, style: "italic")

  // ---------- 闸房（顶部砖石墙体 + 拱券 + 窗） ----------
  // 顶板
  fence(((350, 158), (632, 158), (632, 174), (350, 174)), fill: rgb("#e8e8e8"), s: lnc)
  // 墙体轮廓
  fence(((360, 174), (632, 174), (632, 256), (360, 256)), fill: rgb("#f4f4f4"), s: lnc)
  // 墙面细砖缝（水平密线，靠顶部几条）
  for i in range(4) {
    ln((362, 180 + i * 5), (630, 180 + i * 5), s: (paint: gray, thickness: 0.35pt))
  }
  // 两扇小窗（左侧一扇、右侧一扇）
  for wx in (392, 598) {
    draw.rect(P(wx - 12, 205), P(wx + 12, 241), fill: white, stroke: lnc)
    ln((wx, 205), (wx, 241), s: thn)
    ln((wx - 12, 223), (wx + 12, 223), s: thn)
  }
  // 拱券（外弧、内弧、砌缝）
  let ac = (500, 256)
  let R1 = 58
  let R2 = 46
  draw.arc(P(ac.at(0) + R1, ac.at(1)), start: 0deg, stop: 180deg, radius: R1 * u, stroke: lnc)
  draw.arc(P(ac.at(0) + R2, ac.at(1)), start: 0deg, stop: 180deg, radius: R2 * u, stroke: lnc)
  for ang in range(15, 180, step: 15) {
    let a = ang * 1deg
    ln((ac.at(0) + R2 * calc.cos(a), ac.at(1) - R2 * calc.sin(a)),
       (ac.at(0) + R1 * calc.cos(a), ac.at(1) - R1 * calc.sin(a)),
       s: (paint: ink, thickness: 0.4pt))
  }
  ln((628, 240), (628, 256), s: thn)

  // ---------- 左侧闸门竖井 ----------
  fence(((290, 180), (360, 180), (360, 285), (290, 285)), fill: rgb("#fafafa"), s: lnc)
  fence(((298, 188), (352, 188), (352, 277), (298, 277)), fill: white, s: thn)
  for gx in range(302, step: 8, 350) { ln((gx, 270), (gx, 277), s: thn) }
  ln((304, 270), (348, 270), s: thn)
  // 井顶绞车/悬臂短线
  ln((290, 182), (270, 176), s: thn)
  ln((270, 176), (270, 186), s: thn)

  // ---------- 左侧塔架（砖砌竖井，内有方孔） ----------
  fence(((196, 258), (228, 258), (228, 812), (196, 812)), fill: rgb("#fafafa"), s: lnc)
  ln((209, 258), (209, 812), s: thn)
  // 塔顶小帽
  fence(((190, 252), (234, 252), (234, 260), (190, 260)), fill: rgb("#e0e0e0"), s: lnc)
  // 砖缝短横线
  for yy in range(300, step: 18, 800) { ln((196, yy), (228, yy), s: (paint: gray, thickness: 0.3pt)) }
  // 四个方孔（通向闸室）
  for hy in (440, 488, 530, 572) { hole(222, hy) }

  // ---------- 建筑与墩体下部轮廓 ----------
  // 闸房底到闸墩的竖墙
  ln((360, 256), (360, 285), s: lnc)
  // 右侧闸墩轮廓：从 (632,256) 向右下斜
  ln((632, 256), (700, 320), s: lnc)
  ln((700, 320), (750, 580), s: lnc)
  ln((750, 580), (610, 580), s: lnc)
  // 闸墩内部台阶轮廓（104,84 平台）
  fence(((640, 470), (676, 470), (700, 580), (640, 580)), fill: rgb("#f5f5f5"), s: lnc)
  // 斜向闸门筒示意（左侧斜线，靠近滚筒）
  ln((365, 285), (350, 400), s: lnc)
  ln((350, 400), (330, 470), s: lnc)
  ln((330, 470), (310, 560), s: lnc)
  // 闸门筒上端铰
  draw.circle(P(352, 392), radius: 7 * u, fill: white, stroke: lnc)
  ln((352, 392), (395, 370), s: thn)
  // 右侧斜向贴边（d 剖面）
  ln((632, 300), (690, 360), s: (paint: ink, thickness: 0.5pt, dash: (5pt, 2pt)))
  txt(676, 360, [d], size: 8pt, style: "italic", angle: -55deg)

  // ---------- 中部：滚轮闸门（Walze） ----------
  let wc = (425, 530)
  // 六边形外壳（斜置钢筒）
  let hex-pts = ()
  for k in range(6) {
    let a = (60 * k + 30) * 1deg
    hex-pts.push((wc.at(0) + 52 * calc.cos(a), wc.at(1) + 42 * calc.sin(a)))
  }
  fence(hex-pts, fill: rgb("#f0f0f0"), s: lnc)
  // 内圆（两条同心圆 + 轮辐）
  draw.circle(P(wc.at(0), wc.at(1)), radius: 30 * u, fill: white, stroke: lnc)
  draw.circle(P(wc.at(0), wc.at(1)), radius: 24 * u, fill: none, stroke: thn)
  // 人字/三角轮辐
  for ang in (90, 210, 330) {
    let a = ang * 1deg
    ln((wc.at(0) + 24 * calc.cos(a), wc.at(1) + 24 * calc.sin(a)),
       (wc.at(0), wc.at(1)), s: thn)
  }
  // 虚线下沉轮廓（闸门运动轨迹示意）
  draw.circle(P(wc.at(0), wc.at(1)), radius: 40 * u, stroke: (paint: ink, thickness: 0.4pt, dash: (3pt, 3pt)))
  // 闸门底部支承小块
  fence(((408, 575), (442, 575), (442, 588), (408, 588)), fill: rgb("#d8d8d8"), s: lnc)
  // 右侧花岗岩方块
  fence(((500, 590), (612, 590), (612, 612), (500, 612)), fill: rgb("#efefef"), s: lnc)
  txt(556, 602, [花岗岩块石], size: 7pt)

  // ---------- 水面线与高程 ----------
  // 上游水位线（Stau 105,06）
  ln((20, 456), (290, 456), s: (paint: ink, thickness: 0.6pt))
  for yy in (446, 452, 460, 466) {
    ln((24, yy), (150, yy), s: (paint: gray, thickness: 0.35pt))
  }
  txt(60, 438, [蓄水位 ▾ 105.06 m], size: 7.5pt, style: "italic")
  // 上游地面线 89,56
  ln((30, 612), (190, 612), s: lnc)
  elev(70, 612, [89,56], side: "east")
  // 右侧水位 100,76
  elev(760, 580, [100,76], side: "east")

  // ---------- 基础混凝土（带 45° 剖面线） ----------
  // 主体地基块：左段较低（至 758），右段至 720
  hatch(192, 612, 260, 758, step: 9)
  hatch(260, 612, 620, 720, step: 9)
  fence(((192, 612), (620, 612), (620, 720), (260, 720), (260, 758), (192, 758)), s: lnc)
  // 左侧台阶小块
  fence(((192, 700), (260, 700), (260, 758), (192, 758)), s: lnc)
  // 右侧大基础块（Pfeilerfundament）
  hatch(620, 612, 880, 720, step: 9)
  fence(((620, 612), (880, 612), (880, 720), (620, 720)), s: lnc)
  // 最右台阶块
  hatch(880, 620, 1020, 720, step: 9)
  fence(((880, 620), (1020, 620), (1020, 720), (880, 720)), s: lnc)
  // 右侧竖直挡墙
  fence(((1020, 455), (1034, 455), (1034, 812), (1020, 812)), fill: rgb("#eeeeee"), s: lnc)
  ln((1034, 455), (1050, 455), s: lnc)
  // 阶梯形压顶石（Großpflastersteine / 75x50x40）
  fence(((500, 612), (1020, 612), (1020, 632), (500, 632)), fill: rgb("#dcdcdc"), s: lnc)
  for sx in range(512, step: 34, 1010) {
    ln((sx, 612), (sx, 632), s: thn)
  }
  // 台阶护面斜坡（右端）
  ln((880, 620), (1020, 640), s: lnc)

  // ---------- 地基左缘、排水/止水细节 ----------
  ln((192, 612), (192, 812), s: lnc)
  ln((260, 758), (260, 812), s: thn)
  elev(200, 715, [96,96], side: "east")
  elev(250, 672, [98,56], side: "east")
  elev(200, 612, [89,56], side: "west")

  // ---------- 所有高程与说明标注 ----------
  // 顶部
  elev(228, 252, [111,86], side: "east")
  elev(490, 322, [109,87], side: "east")
  elev(640, 315, [110,06], side: "east")
  // 塔身与水位线
  txt(120, 378, [1824 年洪水位 ▾ 107.76 m], size: 7.5pt, style: "italic")
  ln((60, 382), (180, 382), s: (paint: gray, thickness: 0.35pt))
  elev(250, 528, [102,56], side: "east")
  elev(250, 570, [101,06], side: "east")
  elev(650, 530, [102,56], side: "east")
  elev(650, 572, [101,06], side: "east")
  elev(650, 465, [104,84], side: "east")
  // 滚轮闸门说明
  txt(495, 548, [拦河闸中的滚筒], size: 7pt, anchor: "west")
  txt(495, 560, [内径 Ø = 3.20 m], size: 7pt, anchor: "west")
  // 地基文字
  txt(325, 605, [斑岩饰面混凝土 1:4.5], size: 7pt)
  txt(600, 621, [大型铺路石 75×50×40], size: 7pt)
  txt(700, 688, [桥墩基础], size: 7.5pt, style: "italic")
  elev(720, 670, [96,26], side: "east")
  elev(870, 700, [98,56], side: "east")
  elev(870, 664, [97,56], side: "east")
  elev(900, 612, [89,56], side: "east")
  elev(880, 812, [91,56], side: "east")

  // ---------- 尺寸标注 ----------
  // 顶部横向
  dim((290, 302), (360, 302), [2,60], off: (0, -8))
  dim((300, 332), (310, 332), [0,20], off: (0, -7))
  dim((205, 360), (350, 360), [4,35], off: (0, -8))
  dim((400, 300), (445, 300), [2,84], off: (0, -8))
  dim((460, 300), (500, 300), [2,10], off: (0, -8))
  dim((510, 300), (550, 300), [2,10], off: (0, -8))
  dim((570, 300), (615, 300), [2,30], off: (0, -8))
  dim((420, 352), (470, 352), [2,015], off: (0, -6), )
  dim((500, 365), (545, 365), [1,85], off: (0, -6))
  dim((365, 408), (470, 408), [3,10], off: (0, -8))
  dim((470, 408), (560, 408), [2,74], off: (0, -8))
  // 左侧竖向 75
  dim((256, 240), (256, 285), [75], off: (10, 0))
  // 右下横向尺寸
  dim((500, 640), (880, 640), [2,70], off: (-120, -8))
  dim((880, 640), (1020, 640), [2,05], off: (0, -8))
  // 底部一排横向尺寸
  dim((192, 742), (260, 742), [1,80], off: (0, -8))
  dim((260, 742), (500, 742), [5,35], off: (0, -8))
  dim((500, 742), (880, 742), [7,80], off: (0, -8))
  dim((500, 742), (800, 742), [7,15], off: (0, 14))
  dim((800, 742), (880, 742), [1,80], off: (0, 14))
  dim((192, 760), (1020, 760), [23,70], off: (0, 10))
  // 竖向尺寸
  dim((160, 612), (160, 720), [4,50], off: (-18, 0))
  dim((270, 720), (270, 758), [1,50], off: (10, 0))
  dim((960, 640), (960, 720), [4,00], off: (12, 0))
  // 顶部右侧小尺寸 16 / 1,20
  dim((900, 590), (916, 590), [16], off: (0, -8))
  dim((916, 590), (976, 590), [1,20], off: (0, -8))
  // 1,62
  dim((628, 596), (668, 596), [1,62], off: (0, -8))
  // 底部符号 b
  ln((700, 740), (700, 800), s: (paint: ink, thickness: 0.4pt, dash: (4pt, 2pt)))
  txt(700, 782, [b], size: 11pt, style: "italic")
})
