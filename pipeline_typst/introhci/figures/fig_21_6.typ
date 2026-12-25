// ============================================================
// 图 21.6 —— (a) Safari“Test”菜单（清晰）；
//             (b) 以 New Window 为起点的视线/操作路径标注；
//             (c) 以 Close Window 为起点的视线/操作路径标注
// 原图：figures/fig_21_6.png（1541×708 px）；坐标系沿用原图像素（y 向下）
// (b)(c) 中原菜单作模糊（浅灰）处理，红箭头与 a1..a7 标签为标注层
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1541
#let H = 708
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let red = rgb("#cc2222")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Arial", "Segoe UI Symbol", "Noto Sans SC"), lang: "en", size: 8.6pt)

// 三次贝塞尔折线
#let bez(p0, p1, p2, p3, n: 28) = {
  let pts = ()
  for i in range(n + 1) {
    let t = i / n
    let s = 1 - t
    let x = s * s * s * p0.at(0) + 3 * s * s * t * p1.at(0) + 3 * s * t * t * p2.at(0) + t * t * t * p3.at(0)
    let y = s * s * s * p0.at(1) + 3 * s * s * t * p1.at(1) + 3 * s * t * t * p2.at(1) + t * t * t * p3.at(1)
    pts.push(P(x, y))
  }
  pts
}

// 红色弧形箭头
#let rarr(p0, c1, c2, p3) = {
  draw.line(..bez(p0, c1, c2, p3),
    stroke: (paint: red, thickness: 1.3pt), mark: (end: "stealth", size: 3.4pt))
}

// 眼睛图标（杏核形眼眶 + 黑色虹膜 + 高光），中心 (cx, cy)，半宽 rx
#let eye(cx, cy, rx: 38) = {
  let up = ()
  let dn = ()
  for i in range(13) {
    let t = -1 + i / 6
    let xx = cx + rx * t
    let h = 30 * calc.sqrt(calc.max(0, 1 - t * t))
    up.push(P(xx, cy - h))
    dn.push(P(xx, cy + h))
  }
  // 眼眶：上弧正向、下弧反向闭合
  let pts = up + dn.rev()
  draw.line(..pts, fill: white, stroke: (paint: ink, thickness: 2.2pt), close: true)
  draw.circle(P(cx, cy), radius: 21 * u, fill: ink, stroke: none)
  draw.circle(P(cx - 8, cy - 8), radius: 5 * u, fill: white, stroke: none)
}

// 手绘椭圆圈注（采样椭圆）
#let ring(cx, cy, rx, ry) = {
  let pts = ()
  for i in range(33) {
    let a = i / 32 * 360deg
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, stroke: (paint: ink, thickness: 1.4pt), close: false)
}

// 菜单面板（x0 为左边缘；fade 控制是否模糊成浅灰）
#let menu(x0, fade: false) = {
  let col = if fade { rgb("#a8a8a8") } else { rgb("#1c1c1c") }
  let scol = if fade { rgb("#b4b4b4") } else { rgb("#3a3a3a") }
  let sep = if fade { rgb("#dcdcdc") } else { rgb("#cccccc") }
  let bgc = if fade { rgb("#f6f6f6") } else { rgb("#fbfbfb") }
  let y0 = 140
  draw.rect(P(x0, y0), P(x0 + 340, 702), radius: 8 * u, fill: bgc,
    stroke: (paint: rgb("#d0d0d0"), thickness: 1pt))
  let xx = x0 + 22
  let xr = x0 + 322
  // 菜单项：(文字, 快捷键, 是否置灰)
  let items = (
    ("新建窗口", "⌘ N", false),
    ("新建隐私窗口", "⇧⌘ N", false),
    ("新建标签页", "⌘ T", false),
    ("新建空标签页组", "⌃⌘ N", false),
    ("新建含 5 个标签页的组", "", false),
    ("打开文件…", "⌘ O", false),
    ("打开位置…", "⌘ L", false),
    ("sep", "", false),
    ("关闭窗口", "⇧⌘ W", false),
    ("关闭所有窗口", "⌥⇧⌘ W", false),
    ("关闭标签页", "⌘ W", false),
    ("删除标签页组", "⌃⌘ W", true),
    ("另存为…", "⌘ S", false),
    ("sep", "", false),
    ("共享", "▸", false),
    ("导出为 PDF…", "", false),
    ("sep", "", false),
    ("从…导入", "▸", false),
    ("导出", "▸", false),
    ("sep", "", false),
    ("打印…", "⌘ P", false),
  )
  let yy = 160
  for (name, sc, dim) in items {
    if name == "sep" {
      draw.line(P(x0 + 10, yy - 4), P(x0 + 330, yy - 4), stroke: (paint: sep, thickness: 0.8pt))
      yy += 16
    } else {
      let c = if dim { scol } else { col }
      draw.content(P(xx, yy), anchor: "west", text(size: 7.1pt, fill: c)[#name])
      if sc != "" {
        draw.content(P(xr, yy), anchor: "east", text(size: 6.9pt, fill: c)[#sc])
      }
      yy += 27.5
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 三幅子图编号 ----------
  draw.content(P(22, 120), anchor: "west", text(size: 11pt)[(a)])
  draw.content(P(505, 120), anchor: "west", text(size: 11pt)[(b)])
  draw.content(P(1065, 120), anchor: "west", text(size: 11pt)[(c)])

  // ================= (a) 清晰菜单 =================
  menu(72)

  // ================= (b) New Window 路径 =================
  eye(575, 150)
  menu(690, fade: true)
  ring(710, 160, 48, 28)

  // 红色路径箭头（a1..a6）
  rarr((760, 148), (820, 108), (890, 112), (938, 148))
  rarr((758, 165), (790, 160), (812, 168), (830, 190))
  rarr((745, 182), (742, 198), (738, 208), (734, 224))
  rarr((780, 250), (760, 290), (735, 318), (706, 352))
  rarr((700, 350), (692, 362), (688, 374), (684, 392))
  rarr((770, 268), (760, 420), (742, 560), (732, 660))

  let alab(x, y, s) = draw.content(P(x, y), anchor: "center", text(size: 7.4pt, fill: red)[#s])
  alab(820, 130, [a1])
  alab(790, 160, [a2])
  alab(702, 205, [a3])
  alab(724, 268, [a4])
  alab(694, 342, [a5])
  alab(724, 580, [a6])

  // ================= (c) Close Window 路径 =================
  eye(1030, 375)
  menu(1135, fade: true)
  ring(1190, 395, 52, 28)

  rarr((1168, 372), (1142, 320), (1146, 262), (1178, 226))
  rarr((1188, 368), (1200, 340), (1212, 318), (1222, 290))
  rarr((1238, 358), (1300, 332), (1350, 332), (1398, 356))
  rarr((1244, 380), (1262, 366), (1280, 368), (1292, 382))
  rarr((1166, 420), (1160, 432), (1158, 442), (1158, 454))
  rarr((1170, 452), (1150, 490), (1136, 530), (1132, 572))
  rarr((1222, 430), (1245, 500), (1238, 570), (1212, 644))

  alab(1140, 265, [a1])
  alab(1196, 302, [a2])
  alab(1312, 344, [a3])
  alab(1264, 396, [a4])
  alab(1150, 450, [a5])
  alab(1126, 548, [a6])
  alab(1232, 470, [a7])
}, length: 1cm)
