#show "…": it => text(font: "Noto Serif SC", it)
// 理想化的心智：从基于模型的科学到认知科学
// Michael D. Kirchhoff 著，坟头草 译
#import "template.typ": *
#import "figures.typ": *
#show: book

#include "frontmatter.typ"
#include "chapters/preface.typ"
#include "chapters/introduction.typ"

#part(1, [科学实在论与理想化的非字面观])
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"

#include "chapters/part2.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"
#include "chapters/concluding.typ"
#include "references.typ"
