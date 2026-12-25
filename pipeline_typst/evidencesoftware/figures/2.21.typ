// 图 2.21 —— 巴德利工作记忆模型四组件框图
// 原图：figures/2.21.png（595×620）
// 说明：黄色为中央行政人员与两个缓冲区，橙色为视觉语义、片段式长期记忆与语言；
// 黑色双向箭头表示双向交互。
#import "hug13_kit.typ": *

#fig(595, 620, wcm: 9.0, (u, P) => {
  let yel = rgb("#fff200")
  let org = rgb("#ff8c00")
  // 左上角残留数字（原图中的页码）
  txt(u, 22, 36, [26], size: 8.5pt, color: rgb("#e00060"), anchor: "west")
  txt(u, 22, 76, [12], size: 8.5pt, color: rgb("#e00060"), anchor: "west")

  // 顶部中央行政人员（椭圆）
  let ell(cx, cy, rx, ry, fill) = {
    let pts = ()
    for i in range(49) {
      let a = i / 48 * 2 * calc.pi
      pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
    }
    poly(u, pts, fill: fill, color: ink, w: 2.2pt)
  }
  ell(290, 100, 95, 48, yel)
  txt(u, 290, 82, [中央], size: 11pt)
  txt(u, 290, 120, [行政人员], size: 11pt)

  // 两侧黄色缓冲区（矩形）
  rect(u, 58, 265, 235, 372, fill: yel, color: ink, w: 2.2pt)
  txt(u, 146, 302, [视觉空间], size: 10.38pt)
  txt(u, 146, 342, [写字板], size: 10.38pt)
  rect(u, 338, 265, 515, 372, fill: yel, color: ink, w: 2.2pt)
  txt(u, 426, 302, [语音学], size: 10.38pt)
  txt(u, 426, 342, [循环], size: 10.38pt)

  // 底部三个橙色组件
  ell(95, 490, 92, 56, org)
  txt(u, 95, 478, [视觉], size: 11pt)
  txt(u, 95, 520, [语义], size: 11pt)
  ell(290, 505, 80, 48, org)
  txt(u, 290, 492, [片段式], size: 9.75pt)
  txt(u, 290, 530, [长期记忆], size: 9.12pt)
  ell(475, 490, 82, 52, org)
  txt(u, 475, 490, [语言], size: 11pt)

  // 双向箭头
  arr(u, 246, 148, 190, 260, both: true, head: 14, w: 2.6pt)
  arr(u, 334, 148, 390, 260, both: true, head: 14, w: 2.6pt)
  arr(u, 158, 375, 128, 440, both: true, head: 14, w: 2.6pt)
  arr(u, 410, 375, 440, 440, both: true, head: 14, w: 2.6pt)
  arr(u, 184, 500, 214, 507, both: true, head: 13, w: 2.6pt)
  arr(u, 366, 507, 396, 500, both: true, head: 13, w: 2.6pt)
})
