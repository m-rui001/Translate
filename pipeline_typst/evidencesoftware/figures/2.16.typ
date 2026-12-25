// 图 2.16 —— 字体排印中的“外围/中央凹旁/中央凹”视锥示意
// 原图：figures/2.16.png（644×667）
// 说明：灰色为外围视野，salmon 色为中央凹旁，黄色为中央凹；
// 底部是一行等宽英文示例文本。
#import "hug13_kit.typ": *

#fig(644, 667, wcm: 10.0, (u, P) => {
  let grayc = rgb("#c8c8c8")
  let salm = rgb("#cd6b4f")
  let yel = rgb("#f5f000")
  // 外围（灰色）三角区域
  poly(u, ((183, 42), (15, 612), (42, 612)), fill: grayc, color: grayc, w: 0pt)
  poly(u, ((313, 38), (455, 612), (620, 612)), fill: grayc, color: grayc, w: 0pt)
  // 中央凹旁（鲑鱼色）
  poly(u, ((185, 115), (40, 612), (183, 612)), fill: salm, color: salm, w: 0pt)
  poly(u, ((315, 115), (305, 612), (455, 612)), fill: salm, color: salm, w: 0pt)
  // 中央凹（黄色）
  poly(u, ((255, 225), (207, 612), (303, 612)), fill: yel, color: yel, w: 0pt)

  // 顶部与中部标签
  txt(u, 253, 32, [外围], size: 11pt)
  txt(u, 255, 96, [中央凹旁], size: 11pt)
  txt(u, 256, 198, [中央凹], size: 11pt)
  // 底部示例文字（等宽粗体）
  txt(u, 270, 640, text(font: ("Courier New", "Noto Sans SC"), weight: "bold", size: 8.5pt)[敏捷的棕色狐狸跳过了懒狗], size: 8.5pt)
})
