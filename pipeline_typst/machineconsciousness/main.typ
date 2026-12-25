#show "…": it => text(font: "Noto Serif SC", it)
// 人与机器意识（Human and Machine Consciousness）
// David Gamez 著，坟头草译
#import "template.typ": *
#import "figs.typ": *
#import "captions.typ": *

#show: book

#include "frontmatter.typ"

#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"

#include "chapters/appendix.typ"

#include "endnotes.typ"

#include "bibliography.typ"

#include "index.typ"
