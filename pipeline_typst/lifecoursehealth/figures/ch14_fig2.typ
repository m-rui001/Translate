// ============================================================
//  图 14.2（原 ch14_fig2.png） 第二例个案：身体功能与结构—活动—参与
//  及环境/个人因素的 ICF 关系图。
//  原图 1305×772；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1305
#let H = 772
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let box-st = st(c-ink, 1.4pt)
  let link = st(c-ink, 2.4pt)

  // ---------- 上方三个功能领域框 ----------
  rect(6, 6, 367, 278, fill: white, stroke: box-st)
  rect(458, 6, 815, 278, fill: white, stroke: box-st)
  rect(936, 6, 1295, 278, fill: white, stroke: box-st)

  txt(186, 26, underline[身体功能与结构], size: 11.2pt)
  mtext(186, 62, ([— 2–4 岁：], [哮喘加重], [— 成年：肥胖、], [哮喘和抑郁], [—]), dy: 38, size: 10.2pt)

  txt(636, 26, underline[活动], size: 11.2pt)
  mtext(636, 58, ([— 2 岁：Bayley 运动与], [认知技能表现正常], [— 幼儿园复读：], [调节行为较差], [— 在校持续困难]), dy: 35, size: 10.0pt)

  txt(1115, 26, underline[参与], size: 11.2pt)
  mtext(1115, 58, ([— 高中二年级辍学], [— 失业], [— 成年：无医疗保险], [— 用酒精和街头毒品], [自我治疗]), dy: 35, size: 10.0pt)

  // ---------- 顶部双箭头 ----------
  let darrow(x1, x2, y) = {
    ln((x1 + 14, y), (x2 - 14, y), stroke: link)
    pl(((x1, y), (x1 + 18, y - 8), (x1 + 18, y + 8)), fill: c-ink, stroke: none, close: true)
    pl(((x2, y), (x2 - 18, y - 8), (x2 - 18, y + 8)), fill: c-ink, stroke: none, close: true)
  }
  darrow(360, 443, 133)
  darrow(816, 922, 133)

  // ---------- 下方两个因素框 ----------
  rect(206, 488, 565, 765, fill: white, stroke: box-st)
  rect(686, 488, 1052, 765, fill: white, stroke: box-st)
  txt(385, 505, underline[环境因素], size: 11.2pt)
  mtext(385, 535, ([— 家庭日托入学不稳定], [— 接触二手烟、室内霉菌、], [蟑螂：哮喘并发症], [— 5 岁才获得 IEP]), dy: 35, size: 10.0pt)
  txt(869, 505, underline[个人因素], size: 11.2pt)
  mtext(869, 535, ([— 出生时母亲未婚，], [未完成高中学业], [— 母亲打两份工], [抚养三个孩子], [— 家庭生活被电视主导]), dy: 35, size: 10.0pt)

  // ---------- 因素→功能的粗黑连接分支 ----------
  ln((147, 355), (1107, 355), stroke: link)
  ln((147, 355), (147, 305), stroke: link)
  ln((624, 355), (624, 305), stroke: link)
  ln((1107, 355), (1107, 305), stroke: link)
  arr((147, 333), (147, 288), ink: c-ink, t: 2.4pt, scale: 0.55)
  arr((624, 333), (624, 288), ink: c-ink, t: 2.4pt, scale: 0.55)
  arr((1107, 333), (1107, 288), ink: c-ink, t: 2.4pt, scale: 0.55)
  ln((624, 355), (624, 394), stroke: link)
  ln((384, 394), (885, 394), stroke: link)
  arr((384, 390), (384, 460), ink: c-ink, t: 2.4pt, scale: 0.55)
  arr((885, 390), (885, 460), ink: c-ink, t: 2.4pt, scale: 0.55)
}, length: 1cm))
