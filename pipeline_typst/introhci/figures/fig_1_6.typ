// ============================================================
// 图 1.6 -- "HCI/UXD: Large Economic Impact" 时间线(原图旋转 90° 存储)
// 7 个领域(E-commerce / Mobile Devices / Social Web / Web Search /
// Social Media / VR/AR / Social Games)在 1960–2010 年间:
// 橙色=大学研究、蓝色=产业研究、黑点线=产品、细绿条=$1B 市场、
// 粗绿条=$10B+ 市场;各领域代表事件与里程碑以白底标签标注。
// 原图:figures/fig_1_6.png(1023×1851 px,内容逆时针旋转);
// 本图先在横向坐标 (1851×1023) 绘图,再经 P 映射为竖版旋转排版。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let RW = 1851   // 横向可读宽度(原图高度)
#let RH = 1023   // 横向可读高度(原图宽度)
#let OW = 1023
#let OH = 1851
#let wcm = 11
#let u = wcm / OW
// 横向坐标 (x 向右, y 向下) → 竖版页面(逆时针旋转 90°)
#let P(x, y) = (y * u, -(OH - x) * u)
#let ink = rgb("#1a1a1a")
#let serif = ("Times New Roman", "Liberation Serif", "Noto Serif SC")
#let band = rgb("#fdf2cc")
#let orange = rgb("#e0662a")
#let blue = rgb("#2a9cd8")
#let green = rgb("#7ac143")
#let green2 = rgb("#5fae32")
#let grayline = rgb("#9a9a9a")
#set page(width: wcm * 1cm, height: wcm * OH / OW * 1cm, margin: 0pt)

// 旋转文字(在横向坐标中阅读, angle: 90deg 使竖版页面中可读)
#let RT(x, y, body, size: 10pt, bold: false, fill: ink, anchor: "center") = {
  draw.content(P(x, y), anchor: anchor, angle: 90deg,
    text(font: serif, size: size, fill: fill, weight: if bold { "bold" } else { "regular" }, body))
}
// 普通折线(横向坐标)
#let L(pts, th: 1.5pt, paint: ink, fill: none, close: false) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: (paint: paint, thickness: th),
    fill: fill, close: close)
}
#let R(x0, y0, x1, y1, fill: none, stroke: none, th: 1.0pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke + th)
}
// 年份 → y 像素
#let Y(year) = 282 + (2010 - year) * 9.5

#context canvas({
  // 白色底
  draw.rect(P(0, 0), P(RW, RH), fill: white, stroke: none)
  // 外框
  draw.rect(P(6, 8), P(RW - 6, RH - 8), fill: none, stroke: (paint: ink, thickness: 1.6pt))

  // ================= 顶部标题条 =================
  draw.rect(P(16, 14), P(RW - 16, 74), fill: rgb("#6a6a6a"), stroke: (paint: ink, thickness: 1.4pt))
  RT(RW / 2, 44, [人机交互/用户体验设计：巨大的经济影响], size: 14pt, bold: true, fill: white)

  // ================= 领域黄色条带 =================
  let centers = (154, 457, 763, 1010, 1233, 1462, 1709)
  let strips = ((34, 274), (337, 577), (643, 883), (890, 1130), (1113, 1353),
                (1342, 1582), (1589, 1829))
  for (x0, x1) in strips {
    draw.rect(P(x0, 130), P(x1, 820), fill: band, stroke: none)
  }

  // ================= 公司名 / 领域名 =================
  let comps = ((200, "AMAZON"), (152, "EBAY"), (445, "SAMSUNG"), (575, "APPLE"),
               (760, "MICROSOFT"), (925, "YAHOO"), (1080, "GOOGLE"),
               (1268, "TWITTER"), (1462, "FACEBOOK"), (1630, "NINTENDO"),
               (1756, "ELECTRONIC ARTS"))
  for (cx, name) in comps {
    RT(cx, 112, name, size: 8.4pt, bold: true)
  }
  let cats = ((154, "电子商务"), (457, "移动设备"), (763, "社交网络"),
              (1010, "网络搜索"), (1233, "社交媒体"), (1462, "虚拟现实/增强现实"),
              (1709, "社交游戏"))
  for (cx, name) in cats {
    RT(cx, 162, name, size: 9.5pt)
  }

  // ================= 年份刻度 =================
  for (yr, yy) in ((2010, 282), (2000, 377), (1990, 472), (1980, 567),
                   (1970, 662), (1960, 757)) {
    RT(46, yy, str(yr), size: 9.5pt)
  }
  // 时间轴分隔细线
  for yr in (2010, 2000, 1990, 1980, 1970, 1960) {
    L(((64, Y(yr) - 28), (RW - 20, Y(yr) - 28)), th: 0.5pt, paint: rgb("#cccccc"))
  }

  // ================= 各领域时间线元素 =================
  // 辅助: 向上箭头(橙/蓝)
  let uparrow(x, y0, y1, col, hw: 11) = {
    L(((x, y0), (x, y1 + 22)), th: 4.6pt, paint: col)
    L(((x, y1), (x - hw, y1 + 26), (x + hw, y1 + 26)), fill: col, th: 0pt, close: true)
  }
  // 竖直点线(产品)
  let dotted(x, y0, y1, col: ink) = {
    let yy = y0
    while yy < y1 {
      L(((x, yy), (x, yy + 5)), th: 3.2pt, paint: col)
      yy = yy + 11
    }
  }
  // 绿色市场条(宽度 18 / 34,顶部 2010)
  let gbar(x, ytop, ybot, col, w) = {
    draw.rect(P(x - w / 2, ytop), P(x + w / 2, ybot), fill: col, stroke: none)
  }
  // 事件标签(白底半透明衬底按常见宽度绘制)
  let tag(x, y, s, size: 9.5pt) = {
    RT(x, y, s, size: size)
  }

  // ---- 1. E-commerce ----
  uparrow(105, 320, 300, orange)
  uparrow(142, 340, 300, blue)
  gbar(175, 290, 460, green, 16)
  gbar(196, 290, 500, green2, 30)
  dotted(206, 470, 580)
  tag(162, 332, [一键点击])
  tag(162, 362, [分面菜单])
  tag(162, 448, [万维网])
  tag(162, 562, [电子书])

  // ---- 2. Mobile Devices ----
  uparrow(360, 660, 300, orange)
  uparrow(398, 470, 300, blue)
  gbar(436, 290, 470, green, 16)
  gbar(458, 290, 500, green2, 30)
  dotted(464, 560, 700)
  tag(458, 344, [实体用户界面])
  tag(458, 430, [触摸屏])
  tag(430, 540, [个人电脑])
  tag(430, 585, [图形用户界面])
  tag(430, 740, [空中交通管制])

  // ---- 3. Social Web ----
  uparrow(700, 490, 300, orange)
  uparrow(738, 400, 300, blue)
  gbar(776, 290, 430, green, 16)
  gbar(798, 290, 470, green2, 30)
  dotted(790, 430, 530)
  tag(766, 338, [维基百科])
  tag(766, 410, [博客])
  tag(766, 482, [维基站点])

  // ---- 4. Web Search ----
  uparrow(990, 470, 300, blue)
  gbar(1028, 290, 520, green, 16)
  gbar(1050, 290, 460, green2, 30)
  tag(1000, 384, [Google])
  tag(985, 620, [图书馆])
  tag(985, 652, [目录])

  // ---- 5. Social Media ----
  uparrow(1210, 690, 290, orange)
  uparrow(1250, 470, 290, blue)
  gbar(1290, 290, 450, green, 16)
  gbar(1312, 290, 400, green2, 30)
  dotted(1270, 480, 570)
  tag(1245, 340, [短信])
  tag(1238, 480, [协同计算])
  tag(1238, 556, [电子邮件])
  tag(1225, 622, [PLATO 笔记])
  tag(1225, 668, [EIES])

  // ---- 6. VR/AR ----
  uparrow(1440, 560, 300, orange)
  uparrow(1478, 500, 300, blue)
  gbar(1516, 290, 450, green, 16)
  gbar(1538, 290, 500, green2, 30)
  dotted(1500, 500, 600)
  tag(1452, 300, [视频])
  tag(1452, 400, [照片])
  tag(1452, 468, [音乐])

  // ---- 7. Social Games ----
  uparrow(1680, 680, 270, orange)
  uparrow(1718, 660, 270, blue)
  gbar(1756, 290, 470, green, 16)
  gbar(1778, 290, 500, green2, 30)
  dotted(1730, 560, 660)
  tag(1690, 278, [精灵宝可梦 GO])
  tag(1690, 318, [我的世界])
  tag(1690, 384, [光环/魔兽世界])
  tag(1690, 452, [另类实境/第一人称射击])
  tag(1682, 545, [电脑游戏])
  tag(1665, 690, [模拟])
  tag(1665, 724, [教育游戏])

  // ================= 领域底部学科名 =================
  let bottoms = ((122, "超文本"), (380, "直接操纵"), (688, "电子公告板"),
                 (990, "DR/IR"), (1205, "远程会议"), (1440, "多媒体"),
                 (1710, "电子游戏"))
  for (cx, name) in bottoms {
    RT(cx, 860, name, size: 10pt)
  }

  // ================= 跨领域细箭头(示意) =================
  let xarrow(a, b) = {
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let len = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / len
    let uy = dy / len
    let nx = -uy
    let ny = ux
    L((a, b), th: 1.1pt, paint: grayline)
    L((b, (b.at(0) - ux * 13 + nx * 6, b.at(1) - uy * 13 + ny * 6),
       (b.at(0) - ux * 13 - nx * 6, b.at(1) - uy * 13 - ny * 6)),
      fill: grayline, th: 0pt, close: true)
  }
  xarrow((190, 470), (330, 430))
  xarrow((300, 470), (500, 430))
  xarrow((600, 470), (700, 470))
  xarrow((820, 480), (900, 400))
  xarrow((840, 540), (900, 560))
  xarrow((1050, 490), (1180, 470))
  xarrow((1300, 480), (1420, 460))
  xarrow((1500, 480), (1640, 530))
  xarrow((1640, 630), (1780, 600))

  // ================= 图例 =================
  let ly = 952
  // 橙箭头
  L(((208, ly + 20), (208, ly - 20)), th: 4.6pt, paint: orange)
  L(((208, ly - 26), (196, ly - 2), (220, ly - 2)), fill: orange, th: 0pt, close: true)
  RT(390, ly, [大学研究], size: 10pt)
  // 蓝箭头
  L(((506, ly + 20), (506, ly - 20)), th: 4.6pt, paint: blue)
  L(((506, ly - 26), (494, ly - 2), (518, ly - 2)), fill: blue, th: 0pt, close: true)
  RT(690, ly, [产业研究], size: 10pt)
  // 点线(产品)
  dotted(822, ly - 22, ly + 22)
  RT(920, ly, [产品], size: 10pt)
  // 细绿条
  gbar(1010, ly - 24, ly + 24, green, 14)
  RT(1088, ly, [10 亿美元市场], size: 10pt)
  // 粗绿条
  gbar(1196, ly - 24, ly + 24, green2, 34)
  RT(1290, ly, [100 亿美元以上市场], size: 10pt)
}, length: 1cm)
