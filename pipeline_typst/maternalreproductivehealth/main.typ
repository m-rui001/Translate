#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "cover_b2.typ": b2cover-page
#show: book

#b2cover-page()
#title-page()
#copyright-page()
#frontis-page()
#series-page()

#set page(numbering: "i")
#counter(page).update(1)
#toc-page()

#include "chapters/00_front.typ"

#pagebreak(weak: true)
#set page(numbering: "1")
#counter(page).update(1)

// 第 1 章　导论
#include "chapters/ch01.typ"

// 第一编　实施脱节与政策修辞
#partpage([第一编　实施脱节与政策修辞], en: "Part I: Implementation Disconnects and Policy Rhetoric", sub: [第 2—5 章　从塞尔维亚到坦桑尼亚的政策落地])

#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"

// 第二编　政策矛盾心理
#partpage([第二编　政策矛盾心理], en: "Part II: Policy Ambivalence", sub: [第 6—7 章　传统接生员与印度计划生育政策的摇摆])

#include "chapters/ch06.typ"
#include "chapters/ch07.typ"

// 第三编　争夺权威知识与实践
#partpage([第三编　争夺权威知识与实践], en: "Part III: Contesting Authoritative Knowledge and Practice", sub: [第 8—9 章　助产士规制与定性证据的空间])

#include "chapters/ch08.typ"
#include "chapters/ch09.typ"

// 第四编　证据的兴起及其用途
#partpage([第四编　证据的兴起及其用途], en: "Part IV: The Rise of Evidence and Its Uses", sub: [第 10—11 章　全球指南与巴西人性化分娩运动])

#include "chapters/ch10.typ"
#include "chapters/ch11.typ"

#include "chapters/ch12_index.typ"
