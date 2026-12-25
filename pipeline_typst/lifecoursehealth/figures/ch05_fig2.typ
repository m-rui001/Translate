// ============================================================
//  图 5.2（原 ch05_fig2.png） 发育转换的概念：基因、当前/过去环境
//  经调节机制（阈值与信号）整合，使轨迹走向替代表型 A 或 B；
//  下方展示阈值、信号强度与时机的变异。
//  原图 1305×985；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1305
#let H = 985
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  // S 形曲线点列：x0→x1，ybase（低）→ytop（高）
  let sig(x0, x1, ybase, ytop, xmid: 0.5, k: 9) = range(0, 51).map(i => {
    let t = i / 50
    let s = 1 / (1 + calc.exp(-k * (t - xmid)))
    (x0 + (x1 - x0) * t, ybase - (ybase - ytop) * s)
  })

  // ---------- 输入变量 ----------
  let inputs = ((55, 32, [基因]), (55, 160, [当前环境]), (55, 290, [过去环境]))
  for (x, y, lab) in inputs {
    txt(x, y, lab, size: 10.8pt)
  }
  // 灰箭头指向调节机制框
  for (x, y) in ((55, 60), (55, 190), (55, 320)) {
    // 汇入左侧竖线
  }
  ln((116, 60), (146, 60), stroke: st(c-mid, 1.2pt))
  ln((146, 60), (146, 285), stroke: st(c-mid, 1.2pt))
  ln((116, 160), (146, 160), stroke: st(c-mid, 1.2pt))
  ln((116, 285), (146, 285), stroke: st(c-mid, 1.2pt))
  arr((146, 110), (180, 110), ink: c-mid, t: 1.2pt, scale: 0.45)
  arr((146, 225), (180, 225), ink: c-mid, t: 1.2pt, scale: 0.45)

  // ---------- 调节机制框 ----------
  rect(180, 8, 655, 308, fill: rgb("#ededed"), stroke: st(c-mid, 1.0pt))
  txt(417, 46, [调节机制], size: 12.0pt, weight: "bold")
  // 轴
  ln((195, 270), (600, 270), stroke: st(c-ink, 1.0pt))
  arr((600, 270), (630, 270), t: 1.0pt, scale: 0.42)
  txt(410, 293, [时间], size: 10.4pt)
  // 阈值虚线
  ln((195, 155), (595, 155), stroke: st(c-ink, 1.2pt, dash: "dashed"))
  txt(205, 138, [阈值], size: 9.8pt, anchor: "west")
  // 调节信号曲线
  curve(sig(195, 585, 265, 110, xmid: 0.50, k: 11), stroke: st(rgb("#555555"), 2.0pt))
  txt(268, 222, [调节信号], size: 10.4pt, style: "italic")

  // ---------- 上方：基因表达柱与表型 A / B ----------
  // 两根表达柱
  rect(655, 108, 672, 160, fill: rgb("#777777"), stroke: none)
  rect(655, 185, 672, 240, fill: rgb("#555555"), stroke: none)
  txt(730, 146, [调控相关], size: 9.2pt, anchor: "west")
  txt(730, 170, [基因表达], size: 9.2pt, anchor: "west")
  // 表型 A、B 节点
  rect(820, 20, 1050, 76, fill: white, stroke: st(c-ink, 1.4pt))
  txt(935, 48, [表型 A], size: 12.0pt, weight: "bold")
  rect(820, 270, 1050, 326, fill: white, stroke: st(c-ink, 1.4pt))
  txt(935, 298, [表型 B], size: 12.0pt, weight: "bold")
  // 柱到表型的箭头
  arr((680, 130), (816, 55), ink: c-ink, t: 1.2pt, scale: 0.45)
  arr((680, 215), (816, 295), ink: c-ink, t: 1.2pt, scale: 0.45)
  // 基因表达说明
  mtext(945, 98, ([A 特异], [基因表达]), dy: 23, size: 9.0pt, style: "italic")
  mtext(945, 218, ([B 特异], [基因表达]), dy: 23, size: 9.0pt, style: "italic")
  // 右侧共享基因括号
  pl(((1120, 30), (1140, 30), (1140, 320), (1120, 320)), stroke: st(c-ink, 1.4pt))
  mtext(1195, 155, ([共享基因], [表达]), dy: 28, size: 10.4pt)

  // ---------- 虚线引导（自上而下）----------
  ln((438, 310), (438, 580), stroke: st(c-mid, 1.2pt, dash: "dotted"))
  ln((585, 310), (870, 580), stroke: st(c-mid, 1.2pt, dash: "dotted"))
  txt(700, 490, [遗传与环境变异的整合], size: 10.2pt)

  // ---------- 下方：时间变异框 ----------
  rect(420, 590, 870, 985, fill: rgb("#ededed"), stroke: st(c-mid, 1.0pt))
  // 轴
  ln((450, 935), (840, 935), stroke: st(c-ink, 1.0pt))
  arr((840, 935), (858, 935), t: 1.0pt, scale: 0.42)
  txt(645, 960, [时间], size: 10.0pt)
  // 两条阈值虚线
  ln((455, 705), (815, 705), stroke: st(rgb("#b0b0b0"), 1.3pt, dash: "dashed"))
  ln((455, 765), (815, 765), stroke: st(c-ink, 1.3pt, dash: "dashed"))
  // 三条 S 曲线：早、中、晚
  curve(sig(460, 640, 930, 660, xmid: 0.55, k: 11), stroke: st(rgb("#a8a8a8"), 1.8pt))
  curve(sig(460, 835, 930, 660, xmid: 0.55, k: 10), stroke: st(c-ink, 2.2pt))
  curve(sig(460, 835, 930, 790, xmid: 0.55, k: 10), stroke: st(rgb("#8a8a8a"), 1.8pt))
  // 双侧箭头（阈值变异、信号水平变异）
  arr((448, 708), (448, 762), ink: c-ink, t: 1.2pt, scale: 0.4)
  arr((448, 762), (448, 708), ink: c-ink, t: 1.2pt, scale: 0.4)
  arr((880, 692), (880, 805), ink: c-ink, t: 1.2pt, scale: 0.4)
  arr((880, 805), (880, 692), ink: c-ink, t: 1.2pt, scale: 0.4)
  mtext(330, 722, ([阈值的], [变异]), dy: 27, size: 9.8pt)
  mtext(965, 722, ([信号水平], [的变异]), dy: 27, size: 9.8pt)
  // 顶部双向箭头：时机变异
  arr((620, 578), (820, 578), ink: c-ink, t: 1.2pt, scale: 0.42)
  arr((820, 578), (620, 578), ink: c-ink, t: 1.2pt, scale: 0.42)
  txt(720, 552, [时机的变异], size: 9.8pt)
}, length: 1cm))
