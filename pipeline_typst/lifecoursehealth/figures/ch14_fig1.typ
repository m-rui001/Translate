// ============================================================
//  图 14.1（原 ch14_fig1.png） 国际功能、残疾与健康分类（ICF）视角下
//  个体“身体功能与结构—活动—参与”及其环境/个人因素的个案图。
//  原图 1305×754；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1305
#let H = 754
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let box-st = st(c-ink, 1.4pt)
  let link = st(c-ink, 2.4pt)

  // ---------- 上方三个功能领域框 ----------
  rect(8, 8, 358, 275, fill: white, stroke: box-st)
  rect(478, 6, 825, 273, fill: white, stroke: box-st)
  rect(948, 6, 1295, 273, fill: white, stroke: box-st)

  txt(183, 26, underline[身体功能与结构], size: 11.2pt)
  mtext(183, 56, ([三年级：被诊断], [言语学习障碍/ADHD], [— 运动诱发哮喘，], [吸入器控制良好], [— 针对 ADHD 的], [长效兴奋剂药物]), dy: 31, size: 10.0pt)

  txt(652, 26, underline[活动], size: 11.2pt)
  mtext(652, 56, ([— 学前期存在], [冲动控制困难], [— 小学低年级存在], [阅读与注意力困难], [— 数学表现优异]), dy: 32, size: 10.0pt)

  txt(1122, 26, underline[参与], size: 11.2pt)
  mtext(1122, 56, ([— 大学毕业，], [获数学学位], [— 将就读研究生], [计算机科学], [工程专业项目]), dy: 32, size: 10.0pt)

  // ---------- 顶部双箭头 ----------
  let darrow(x1, x2, y) = {
    ln((x1 + 14, y), (x2 - 14, y), stroke: link)
    pl(((x1, y), (x1 + 18, y - 8), (x1 + 18, y + 8)), fill: c-ink, stroke: none, close: true)
    pl(((x2, y), (x2 - 18, y - 8), (x2 - 18, y + 8)), fill: c-ink, stroke: none, close: true)
  }
  darrow(380, 452, 130)
  darrow(850, 930, 130)

  // ---------- 下方两个因素框 ----------
  rect(232, 478, 585, 745, fill: white, stroke: box-st)
  rect(702, 478, 1050, 745, fill: white, stroke: box-st)
  txt(408, 500, underline[环境因素], size: 11.2pt)
  mtext(408, 530, ([— 早期小学阅读的], [特殊教育抽离服务], [— 高中阶段的学科], [专项教育支持]), dy: 31, size: 10.0pt)
  txt(876, 500, underline[个人因素], size: 11.2pt)
  mtext(876, 530, ([— 出生时父母已婚，], [母亲拥有法学学位], [— 父母关注高中阶段的], [积极成绩]), dy: 31, size: 10.0pt)

  // ---------- 因素→功能的粗黑连接分支 ----------
  ln((173, 355), (1123, 355), stroke: link)
  // 向上三支
  ln((173, 355), (173, 302), stroke: link)
  ln((647, 355), (647, 302), stroke: link)
  ln((1123, 355), (1123, 302), stroke: link)
  arr((173, 330), (173, 285), ink: c-ink, t: 2.4pt, scale: 0.55)
  arr((647, 330), (647, 285), ink: c-ink, t: 2.4pt, scale: 0.55)
  arr((1123, 330), (1123, 285), ink: c-ink, t: 2.4pt, scale: 0.55)
  // 向下两支
  ln((647, 355), (647, 394), stroke: link)
  ln((395, 394), (887, 394), stroke: link)
  arr((395, 390), (395, 450), ink: c-ink, t: 2.4pt, scale: 0.55)
  arr((887, 390), (887, 450), ink: c-ink, t: 2.4pt, scale: 0.55)
}, length: 1cm))
