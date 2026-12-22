#import "../template.typ": *
#import "../figures.typ": *

#chead(7)[语义分析]

既然我们已经完成了 AST 的构造，就可以开始分析程序的*语义*（semantics），即程序的实际含义，而不仅仅是它的结构。

类型检查是语义分析的重要组成部分。广义地说，编程语言的类型系统为程序员提供了一种方式，使他们能够做出可由编译器自动检查的可验证断言，从而在*编译期*而非*运行期*发现错误。

不同的编程语言对类型检查采取不同的方式。有些语言（如 C）的类型系统相当弱，如果不小心就可能犯下严重错误；另一些语言（如 Ada）的类型系统非常强，但这会使写出能够通过编译的程序变得更加困难！

在进行类型检查之前，我们必须确定表达式中每个标识符的类型。然而，变量名与其实际存储位置之间的映射并不是显而易见的：表达式中的变量 `x` 可能指局部变量、函数参数、全局变量，或者完全不同的东西。我们通过*名字解析*（name resolution）来解决这个问题：每个变量的定义都被录入符号表，在整个语义分析阶段，每当需要判断某段代码是否正确时，就查询这张表。

名字解析完成后，我们就拥有了检查类型所需的全部信息。在这个阶段，我们按照标准的转换规则，结合每个值的基本类型，计算出复杂表达式的类型。如果某个类型的使用方式不被允许，编译器就会输出一条（理想情况下有帮助的）错误信息，帮助程序员解决问题。

语义分析还包括其他形式的程序正确性检查，例如检查数组界限、避免错误的指针遍历以及检查控制流。根据语言的设计，其中一些问题可以在编译期检测出来，另一些则可能必须等到运行期。

#sec("7.1")[类型系统概述]

大多数编程语言都为每个值（无论是字面量、常量还是变量）指定一种*类型*，它描述该变量中数据的解释方式。类型表明这个值是整数、浮点数、布尔值、字符串、指针还是其他东西。在大多数语言中，这些原子类型可以组合成高阶类型，如枚举、结构体和变体类型，以表达复杂的约束。

语言的类型系统有以下几个用途：

#bullets(
  [*正确性。* 如果程序试图做某种不恰当的事，编译器就利用程序员提供的类型信息发出警告或错误。例如，把整数值赋给指针变量几乎肯定是错误，尽管二者在内存中可能都实现为一个字。好的类型系统可以通过在编译期标记错误来帮助消除运行期错误。],
  [*性能。* 编译器可以利用类型信息为一段代码找到最高效的实现。例如，如果程序员告诉编译器某个变量是常量，那么就可以把同一个值装入寄存器并反复使用，而不必每次都从内存中加载。],
  [*表达力。* 如果语言允许程序员省略可从类型系统推断出的事实，程序就能更紧凑、更具表达力。例如，在 B-Minor 中，`print` 语句不需要被告知它打印的是整数、字符串还是布尔值：类型从表达式推断出来，值会自动以恰当的方式显示。],
)

一门编程语言（及其类型系统）通常按以下几条轴线分类：

#bullets([安全或不安全], [静态或动态], [显式或隐式])

在*不安全*（unsafe）的编程语言中，可能写出合法却有严重未定义行为的程序，从而破坏程序的基本结构。例如，在 C 语言中，程序可以构造任意指针来修改内存中的任何字，从而改变已编译程序的数据和代码。这种能力对实现操作系统或驱动程序这类底层代码也许是必要的，但在一般的应用代码中却容易出问题。

例如，下面这段 C 代码在语法上是合法的，能够通过编译，但它是不安全的，因为它把数据写到了数组 `a[]` 的边界之外。结果，程序几乎可能有任何表现，包括输出错误、静默的数据损坏或无限循环。

#raw("/* 这是一段 C 代码 */\nint i;\nint a[10];\nfor(i=0;i<100;i++) a[i] = i;", block: true)

在*安全*（safe）的编程语言中，不可能写出违反语言基本结构的程序。也就是说，无论给用安全语言编写的程序输入什么，它总会以定义良好的方式执行，保持语言的抽象。安全的语言会强制数组边界、指针使用和类型赋值，以防止未定义行为。大多数解释型语言，如 Perl、Python 和 Java，都是安全的语言。

例如，在 C\# 中，数组的边界在运行期检查，因此越界访问数组会产生可预测的效果——抛出 `IndexOutOfRangeException`：

#raw("/* 这是一段 C# 代码 */\na = new int[10];\nfor(int i=0;i<100;i++) a[i] = i;", block: true)

在*静态类型*（statically typed）语言中，所有类型检查都在编译期进行，远在程序运行之前。这意味着程序可以被翻译成基本机器码，而不保留任何类型信息，因为所有操作都已经过检查并确定为安全的。这会带来最高性能的代码，但也确实排除了一些方便的编程惯用法。

静态类型常用于区分整数运算和浮点运算。虽然加法和乘法之类的运算在源语言中通常用相同的符号表示，但它们是用根本不同的机器码实现的。例如，在 X86 机器的 C 语言中，对于整数 `(a+b)` 会被翻译成 `ADDL` 指令，而对于浮点值则会翻译成 `FADD` 指令。要知道该用哪条指令，我们必须先确定 `a` 和 `b` 的类型，并推断出 `+` 的意图。

在*动态类型*（dynamically typed）语言中，类型信息在运行期可用，并与它所描述的数据一起存储在内存中。程序执行时，通过比较每个操作数的类型来检查每一步操作的安全性。如果发现类型不兼容，程序就必须带着运行期类型错误而终止。这也允许代码显式地检查变量的类型。例如，Java 中的 `instanceof` 运算符可以显式地测试类型：

#raw("/* 这是一段 Java 代码 */\npublic void sit( Furniture f ) {\n  if (f instanceof Chair) {\n    System.out.println(\"Sit up straight!\");\n  } else if ( f instanceof Couch ) {\n    System.out.println(\"You may slouch.\");\n  } else {\n    System.out.println(\"You may sit normally.\");\n  }\n}", block: true)

在*显式类型*（explicitly typed）语言中，程序员负责在代码中显式地指明变量和其他元素的类型。这需要程序员付出更多努力，但减少了出现意外错误的可能性。例如，在 C 这样的显式类型语言中，下面这段代码可能因为把浮点数赋给整数时的精度损失而产生错误或警告：#footnote[并非所有 C 编译器都会生成警告，但它们应该生成！]

#raw("/* 这是一段 C 代码 */\nint x = 32.5;", block: true)

显式类型还可以用来防止在底层表示相同但含义不同的变量之间赋值。例如，在 C 和 C++ 中，指向不同类型的指针具有相同的实现（一个指针），但把它们互换毫无意义。下面的代码应当产生错误或至少是警告：

#raw("/* 这是一段 C 代码 */\nint *i;\nfloat *f = i;", block: true)

在*隐式类型*（implicitly typed）语言中，编译器会在（尽可能的程度上）无需程序员显式输入就推断出变量和表达式的类型。这使程序可以更紧凑，但也可能导致意外行为。例如，较新的 C++ 标准允许用自动类型 `auto` 声明变量，像这样：

#raw("/* 这是一段 C++11 代码 */\nauto x = 32.5;\ncout << x << endl;", block: true)

编译器判定 `32.5` 的类型是 `double`，因此 `x` 也必定是 `double` 类型。类似地，输出运算符 `<<` 对整数定义了一种行为，对字符串定义了另一种行为，等等。在这个例子中，编译器已经确定 `x` 的类型是 `double`，因此它选择了作用于 `double` 的那个 `<<` 变体。

#sec("7.2")[设计类型系统]

要描述一门语言的类型系统，我们必须说明它的原子类型、复合类型，以及类型之间赋值和转换的规则。

语言的*原子类型*（atomic type）是用来描述单个变量的简单类型，它们通常（但并非总是）存储在汇编语言的单个寄存器中：整数、浮点数、布尔值等等。对每种原子类型，都需要清楚地定义所支持的范围。例如，整数可以是有符号或无符号的，可以是 8、16、32 或 64 位；浮点数可以是 32、40 或 64 位；字符可以是 ASCII 或 Unicode。

许多语言允许*用户自定义类型*（user-defined type）：程序员定义一个新类型，它用原子类型实现，但通过限制范围赋予其新的含义。例如，在 Ada 中，你可以为日和月定义新类型：

#raw("-- 这是一段 Ada 代码\ntype Day is range 1..31;\ntype Month is range 1..12;", block: true)

这很有用，因为处理日和月的变量和函数现在被区分开了，可以防止你不小心把一种赋给另一种，或者给 `Month` 类型的变量赋值 13。

C 有类似的功能，但要弱得多：`typedef` 为一个类型声明新名字，但没有任何限制范围的手段，也不能阻止你在共享同一基本类型的类型之间赋值：

#raw("/* 这是一段 C 代码 */\ntypedef int Month;\ntypedef int Day;\n/* 在 C 中允许把 m 赋给 d，因为二者都是整数。 */\nMonth m = 10;\nDay d = m;", block: true)

*枚举*（enumeration）是另一种用户自定义类型：程序员指明一个变量可以包含的有限符号值集合。例如，如果你在 Rust 中处理不确定的布尔变量，可能会这样声明：

#raw("/* 这是一段 Rust 代码 */\nenum Fuzzy { True, False, Uncertain };", block: true)

在内部，枚举值只是一个整数，但它使源代码更易读，也允许编译器防止程序员赋非法值。同样，C 语言允许你声明枚举，却不能阻止你混用整数和枚举。

语言的*复合类型*（compound type）把已有的类型组合成更复杂的聚合。你肯定熟悉把若干个值组合成一个更大整体的*结构体类型*（structure type，或称记录类型）。例如，你可以把纬度和经度组合成一个 `coordinates` 结构：

#raw("/* 这是一段 Go 代码 */\ntype coordinates struct {\n  latitude float64\n  longitude float64\n}", block: true)

较少使用的是*联合类型*（union type）：多个符号占用同一块内存。例如，在 C 中，你可以声明一个 `number` 联合类型，其中包含重叠的 `float` 和 `int`：

#raw("/* 这是一段 C 代码 */\nunion number {\n  int i;\n  float f;\n};\nunion number n;\nn.i = 10;\nn.f = 3.14;", block: true)

在这种情况下，`n.i` 和 `n.f` 占用同一块内存。如果你把 10 赋给 `n.i` 再读回来，会如预期看到 10；但如果你把 10 赋给 `n.i` 再读回 `n.f`，很可能会看到一个垃圾值，具体取决于这两个值究竟如何映射到内存中。联合类型在实现设备驱动程序之类的操作系统特性时偶尔会很方便，因为硬件接口常常为多种用途复用同一批内存位置。

有些语言提供了*变体类型*（variant type），允许程序员显式地描述一个带有多个变体的类型，每个变体有不同的字段。这类似于联合类型的概念，但能防止程序员进行不安全的访问。例如，Rust 允许我们创建一个表示表达式树的变体类型：

#raw("/* 这是一段 Rust 代码 */\nenum Expression {\n  ADD{ left: Expression, right: Expression },\n  MULTIPLY{ left: Expression, right: Expression },\n  INTEGER{ value: i32 },\n  NAME{ name: string }\n}", block: true)

这个变体类型受到严格控制，很难被错误地使用：对于 `ADD` 类型的 `Expression`，它有可以按预期使用的 `left` 和 `right` 字段；对于 `NAME` 类型的 `Expression`，可以使用 `name` 字段；除非选中了相应的类型，否则其他字段根本不可用。

最后，我们必须定义当不同类型一起使用时会发生什么。假设把一个整数 `i` 赋给一个浮点数 `f`；当把一个整数传给期望浮点参数的函数时，也会出现类似的情况。对于这种情况，一门语言可能有以下几种做法：

#bullets(
  [*禁止赋值。* 非常严格的语言（如 B-Minor）可以只是发出错误，阻止程序编译！也许这个赋值根本没有意义，编译器是在把程序员从严重的错误中拯救出来。如果确实需要这个赋值，可以要求程序员调用一个内置的转换函数（例如 `IntToFloat`），它接受一种类型并返回另一种类型。],
  [*按位复制。* 如果两个变量具有相同的底层存储大小，那么不同类型之间的赋值可以只把其中一个变量的各位复制到另一个变量的位置。这通常是个糟糕的主意，因为无法保证一种数据类型在另一种上下文中具有任何意义。但在少数特定情况下确实会发生，例如在 C 中给不同的指针类型赋值。],
  [*转换为等价的值。* 对于某些类型，编译器可能内置了隐式地把值转换为所需类型的转换。例如，在整数与浮点数之间、有符号与无符号整数之间进行隐式转换是很常见的。但这并不意味着操作是安全的！隐式转换可能丢失信息，导致非常棘手的错误。],
  [*以不同方式解释该值。* 在某些情况下，把值转换成另一种不等价但对程序员仍然有用的值可能更可取。例如，在 Perl 中，把列表复制到标量上下文时，放入目标变量的是列表的长度，而不是列表的内容。],
)

#raw("@days = (\"Monday\", \"Tuesday\", \"Wednesday\", ... );\n@a = @days;  # 把数组复制到数组 a\n$b = @days;  # 把数组的长度放入 b", block: true)

#sec("7.3")[B-Minor 的类型系统]

B-Minor 的类型系统是*安全的、静态的、显式的*。因此，它描述起来相当紧凑，实现起来直截了当，并能消除大量编程错误。不过，它可能比某些语言更严格，所以我们必须检测大量错误。

B-Minor 有以下原子类型：

#bullets(
  [`integer` —— 64 位有符号整数。],
  [`boolean` —— 仅限于符号 `true` 或 `false`。],
  [`char` —— 仅限于 ASCII 值。],
  [`string` —— ASCII 值，以空字符结尾。],
  [`void` —— 仅用于不返回值的函数。],
)

以及以下复合类型：

#bullets(
  [`array [size] type`],
  [`function type ( a: type, b: type, ... )`],
)

以下是必须强制执行的类型规则：

#bullets(
  [值只能赋给相同类型的变量。],
  [函数参数只能接受相同类型的值。],
  [`return` 语句的类型必须与函数返回类型匹配。],
  [所有二元运算符左右两边的类型必须相同。],
  [相等运算符 `!=` 和 `==` 可以作用于除 `void`、`array` 或 `function` 之外的任何类型，且总是返回 `boolean`。],
  [比较运算符 `<`、`<=`、`>=`、`>` 只能作用于整数值，且总是返回 `boolean`。],
  [布尔运算符 `!`、`&&`、`||` 只能作用于布尔值，且总是返回 `boolean`。],
  [算术运算符 `+`、`-`、`*`、`/`、`%`、`^`、`++`、`--` 只能作用于整数值，且总是返回 `integer`。],
)

#sec("7.4")[符号表]

符号表记录了程序中每个已声明变量（以及其他有名字的元素，如函数）我们需要知道的一切信息。表中的每个条目都是一个 `struct symbol`，如图 7.1 所示。

#fig("图 7.1", [符号结构。], {
  raw("struct symbol {\n  symbol_t kind;\n  struct type *type;\n  char *name;\n  int which;\n};\n\ntypedef enum {\n  SYMBOL_LOCAL,\n  SYMBOL_PARAM,\n  SYMBOL_GLOBAL\n} symbol_t;", block: true)
}, width: 58%)

`kind` 字段表明该符号是局部变量、全局变量还是函数参数；`type` 字段指向一个类型结构，表明变量的类型；`name` 字段给出名字（显然）；`which` 字段给出局部变量和参数的序号位置（后面会详细说明）。

和我们迄今为止创建的所有其他数据结构一样，我们也需要一个像下面这样的工厂函数：

#raw("struct symbol * symbol_create( symbol_t kind,\n                               struct type *type,\n                               char *name ) {\n  struct symbol *s = malloc(sizeof(*s));\n  s->kind = kind;\n  s->type = type;\n  s->name = name;\n  return s;\n}", block: true)

要开始语义分析，我们必须为每个变量声明创建一个合适的符号结构，并把它录入符号表。

从概念上讲，符号表只是每个变量名与描述它的符号结构之间的一个映射：

#diagram({
  canvas(length: 0.9cm, {
    import draw: *
    boxnode((1.4, 1.3), [变量名], width: 2.0cm, bg: boxfill)
    boxnode((4.2, 1.3), [符号表], width: 2.2cm)
    boxnode((7.3, 1.3), [符号结构], width: 2.2cm, bg: boxfill)
    arrow((2.4, 1.3), (3.1, 1.3)); arrow((5.3, 1.3), (6.2, 1.3))
    arrow((8.4, 1.3), (5.3, 1.3)); content((6.9, 1.75), text(size: 7pt)[映射])
  })
})

不过，事情并没有那么简单，因为大多数编程语言允许同一个变量名多次使用，只要每个定义处在不同的*作用域*（scope）中。在类 C 语言（包括 B-Minor）中，有一个全局作用域，一个用于函数参数和局部变量的作用域，然后是每出现一对花括号就产生一个的嵌套作用域。

例如，下面的 B-Minor 程序三次定义了符号 `x`，每次的类型和存储类别都不同。运行时，程序应打印 `10 hello false`。

#raw("x: integer = 10;\n\nf: function void ( x: string ) =\n{\n  print x, \"\\n\";\n  {\n    x: boolean = false;\n    print x, \"\\n\";\n  }\n}\n\nmain: function void () =\n{\n  print x, \"\\n\";\n  f(\"hello\");\n}", block: true)

为了容纳这些多重定义，我们将把符号表组织成一个*哈希表栈*，如图 7.2 所示。每个哈希表把某个作用域中的名字映射到相应的符号。这使一个符号（如 `x`）可以存在于多个作用域中而不冲突。在程序中进行时，每次进入一个作用域就压入一张新表，每次离开一个作用域就弹出一张表。

#fig("图 7.2", [嵌套的符号表。], fig7_2())

#fig("图 7.3", [符号表 API。], {
  raw("void scope_enter();\nvoid scope_exit();\nint  scope_level();\nvoid scope_bind( const char *name, struct symbol *sym );\nstruct symbol *scope_lookup( const char *name );\nstruct symbol *scope_lookup_current( const char *name );", block: true)
}, width: 86%)

为了操作符号表，我们在图 7.3 给出的 API 中定义了六个操作，它们的含义如下：

#bullets(
  [`scope_enter()` 使一张新的哈希表压入栈顶，表示一个新作用域。],
  [`scope_exit()` 使最顶上的哈希表被移除。],
  [`scope_level()` 返回当前栈中哈希表的数量。（这有助于判断我们是否处在全局作用域。）],
  [`scope_bind(name, sym)` 向栈顶哈希表添加一个条目，把 `name` 映射到符号结构 `sym`。],
  [`scope_lookup(name)` 从上到下搜索哈希表栈，寻找第一个与 `name` 完全匹配的条目；若找不到匹配，则返回空。],
  [`scope_lookup_current(name)` 与 `scope_lookup` 类似，但只搜索最顶上的那张表。它用于判断某个符号是否已经在当前作用域中定义过。],
)

#sec("7.5")[名字解析]

有了符号表，我们就可以把每个变量名的使用与它的定义匹配起来。这个过程称为*名字解析*（name resolution）。

为了实现名字解析，我们将为 AST 中的每个结构编写一个 `resolve` 方法，包括 `decl_resolve()`、`stmt_resolve()` 等。这些方法合起来必须遍历整棵 AST，寻找变量的声明和使用。凡是声明变量的地方，都必须把它录入符号表，并把符号结构链接到 AST 中；凡是使用变量的地方，都必须在符号表中查找它，并把符号结构链接到 AST 中。当然，如果同一个符号在同一作用域中被声明两次，或者使用了一个未声明的符号，就必须发出合适的错误信息。

我们从声明开始，如图 7.4 所示。每个 `decl` 都表示某种变量声明，因此 `decl_resolve` 会创建一个新符号，然后把它绑定到当前作用域中该声明的名字上。如果该声明表示一个表达式（`d->value` 非空），那么该表达式应被解析；如果该声明表示一个函数（`d->code` 非空），那么我们必须创建一个新作用域，并解析参数和函数体。

图 7.4 给出了用于解析声明的一些示例代码。和本书一贯的做法一样，把这些入门代码看作给你基本思路的起点，你需要做一些修改才能容纳语言的所有特性、干净地处理错误，等等。

#fig("图 7.4", [声明的名字解析。], {
  raw("void decl_resolve( struct decl *d )\n{\n  if(!d) return;\n  symbol_t kind = scope_level() > 1 ?\n      SYMBOL_LOCAL : SYMBOL_GLOBAL;\n  d->symbol = symbol_create(kind,d->type,d->name);\n  expr_resolve(d->value);\n  scope_bind(d->name,d->symbol);\n  if(d->code) {\n    scope_enter();\n    param_list_resolve(d->type->params);\n    stmt_resolve(d->code);\n    scope_exit();\n  }\n  decl_resolve(d->next);\n}", block: true)
}, width: 88%)

类似地，我们必须为 AST 中的每个结构编写 `resolve` 方法。`stmt_resolve()`（未展示）只需对它的每个子组件调用相应的 `resolve` 方法；对于 `STMT_BLOCK`，它还必须进入并离开一个新的作用域。`param_list_resolve()`（也未展示）必须为函数的每个参数录入一个新的变量声明，使得这些定义对函数代码可用。

要对整棵 AST 进行名字解析，只需对 AST 的根节点调用一次 `decl_resolve()`。这个函数会通过调用必要的子函数遍历整棵树。

#fig("图 7.5", [表达式的名字解析。], {
  raw("void expr_resolve( struct expr *e )\n{\n  if(!e) return;\n  if( e->kind==EXPR_NAME ) {\n    e->symbol = scope_lookup(e->name);\n  } else {\n    expr_resolve( e->left );\n    expr_resolve( e->right );\n  }\n}", block: true)
}, width: 76%)

#sec("7.6")[实现类型检查]

在检查表达式之前，我们需要一些辅助函数来检查和操作类型结构。下面是比较、复制和删除类型的伪代码：

#raw("boolean type_equals( struct type *a, struct type *b )\n{\n  if( a->kind == b->kind ) {\n    if( a and b are atomic types ) {\n      返回 true\n    } else if ( both are array ) {\n      若 subtype 递归相等则返回 true\n    } else if ( both are function ) {\n      若 subtype 与 params 均递归相等则返回 true\n    }\n  } else {\n    返回 false\n  }\n}\n\nstruct type * type_copy( struct type *t )\n{\n  返回 t 的副本，确保递归复制 subtype 与 params。\n}\n\nvoid type_delete( struct type *t )\n{\n  递归释放 t 的所有元素。\n}", block: true)

接下来，我们构造一个函数 `expr_typecheck`，它会计算并返回表达式的正确类型。为了简化代码，我们约定：如果对非空表达式调用 `expr_typecheck`，它总是返回一个新分配的类型结构。如果表达式中包含无效的类型组合，`expr_typecheck` 会打印错误，但仍返回一个合法的类型，这样编译器就能继续运行，尽可能多地找出错误。

一般的做法是对表达式树做递归的后序遍历。在树的叶子处，节点的类型直接对应于表达式节点的种类：整数字面量是整数类型，字符串字面量是字符串类型，等等。如果遇到变量名，则可以通过跟随指向符号结构的指针确定其类型，符号结构中包含类型；复制这个类型并返回给父节点。

对于表达式树的内部节点，我们必须比较左右子树的类型，并判断它们是否符合 7.3 节规定的规则。如果不符合，就发出错误信息并递增全局错误计数器。无论哪种情况，都为该运算符返回相应的类型。左右分支的类型不再需要，可以在返回前删除。

下面是基本的代码结构：

#raw("struct type * expr_typecheck( struct expr *e )\n{\n  if(!e) return 0;\n  struct type *lt = expr_typecheck(e->left);\n  struct type *rt = expr_typecheck(e->right);\n  struct type *result;\n  switch(e->kind) {\n  case EXPR_INTEGER_LITERAL:\n    result = type_create(TYPE_INTEGER,0,0);\n    break;\n  case EXPR_STRING_LITERAL:\n    result = type_create(TYPE_STRING,0,0);\n    break;\n  /* 这里还有更多情况 */\n  }\n  type_delete(lt);\n  type_delete(rt);\n  return result;\n}", block: true)

下面详细考虑几种运算符的情况。算术运算符只能作用于整数，并且总是返回整数类型：

#raw("case EXPR_ADD:\n  if( lt->kind!=TYPE_INTEGER || rt->kind!=TYPE_INTEGER ) {\n    /* 显示错误 */\n  }\n  result = type_create(TYPE_INTEGER,0,0);\n  break;", block: true)

相等运算符可以作用于大多数类型，只要两边的类型相等；它们总是返回布尔类型。

#raw("case EXPR_EQ:\ncase EXPR_NE:\n  if(!type_equals(lt,rt)) {\n    /* 显示错误 */\n  }\n  if(lt->kind==TYPE_VOID || lt->kind==TYPE_ARRAY ||\n     lt->kind==TYPE_FUNCTION) {\n    /* 显示错误 */\n  }\n  result = type_create(TYPE_BOOLEAN,0,0);\n  break;", block: true)

像 `a[i]` 这样的数组解引用要求 `a` 是数组、`i` 是整数，并返回数组的子类型：

#raw("case EXPR_DEREF:\n  if(lt->kind==TYPE_ARRAY) {\n    if(rt->kind!=TYPE_INTEGER) {\n      /* 错误：下标不是整数 */\n    }\n    result = type_copy(lt->subtype);\n  } else {\n    /* 错误：不是数组 */\n    /* 但我们需要返回一个合法类型 */\n    result = type_copy(lt);\n  }\n  break;", block: true)

类型检查的大部分繁重工作都在 `expr_typecheck` 中完成，但我们仍然需要对声明、语句以及 AST 的其他元素实现类型检查。`decl_typecheck`、`stmt_typecheck` 和其他类型检查方法只是遍历 AST，计算表达式的类型，然后根据需要将它们与声明及其他约束进行核对。

例如，`decl_typecheck` 只是确认变量声明与其初始化式匹配，此外对函数声明的函数体做类型检查：

#raw("void decl_typecheck( struct decl *d )\n{\n  if(d->value) {\n    struct type *t;\n    t = expr_typecheck(d->value);\n    if(!type_equals(t,d->symbol->type)) {\n      /* 显示错误 */\n    }\n  }\n  if(d->code) {\n    stmt_typecheck(d->code);\n  }\n}", block: true)

语句的类型检查必须对语句的各个组成部分求值，然后验证类型在需要的地方是否匹配。类型检查完毕后，类型不再需要，可以删除。例如，if-then 语句要求控制表达式具有布尔类型：

#raw("void stmt_typecheck( struct stmt *s )\n{\n  struct type *t;\n  switch(s->kind) {\n  case STMT_EXPR:\n    t = expr_typecheck(s->expr);\n    type_delete(t);\n    break;\n  case STMT_IF_THEN:\n    t = expr_typecheck(s->expr);\n    if(t->kind!=TYPE_BOOLEAN) {\n      /* 显示错误 */\n    }\n    type_delete(t);\n    stmt_typecheck(s->body);\n    stmt_typecheck(s->else_body);\n    break;\n  /* 这里还有更多情况 */\n  }\n}", block: true)

#sec("7.7")[错误信息]

编译器总体上以显示糟糕的错误信息而臭名昭著。幸运的是，我们已经建立了足够的代码结构，能够直截了当地显示出信息丰富的错误信息，准确说明发现了哪些类型以及问题是什么。

例如，下面这段 B-Minor 代码有一大堆类型问题：

#raw("s: string = \"hello\";\nb: boolean = false;\ni: integer = s + (b<5);", block: true)

大多数编译器会发出类似下面这样毫无帮助的信息：

#raw("error: type compatibility in expression", block: true)

但是，你的项目编译器可以非常容易地给出详细得多的错误信息，像这样：

#raw("error: cannot compare a boolean (b) to an integer (5)\nerror: cannot add a boolean (b<5) to a string (s)", block: true)

这只需要在发现问题时，多花点心思把涉及的每个表达式和类型打印出来：

#raw("printf(\"error: cannot add a \");\ntype_print(lt);\nprintf(\" (\");\nexpr_print(e->left);\nprintf(\") to a \");\ntype_print(rt);\nprintf(\" (\");\nexpr_print(e->right);\nprintf(\")\\n\");", block: true)

#sec("7.8")[习题]

#numbers(
  [使用现有的哈希表实现作为起点，在 `symbol.c` 和 `scope.c` 中实现符号与作用域函数。],
  [补全名字解析代码，编写 `stmt_resolve()`、`param_list_resolve()` 以及所需的其他支持代码。],
  [修改 `decl_resolve()` 和 `expr_resolve()`，当同一个名字被声明两次，或变量在使用时未经声明，就显示错误。],
  [完成 `expr_typecheck` 的实现，使其检查并返回所有种类表达式的类型。],
  [完成 `stmt_typecheck` 的实现，针对每种语句强制执行相应的约束。],
  [编写一个函数 `myprintf`，它显示 printf 风格的格式字符串，但支持诸如 `%T` 表示类型、`%E` 表示表达式等符号。这将使发出错误信息更加容易，例如：\
    #raw("myprintf(\n  \"error: cannot add a %T (%E) to a %T (%E)\\n\",\n  lt,e->left,rt,e->right\n);", block: true)\
    查阅标准 C 手册，学习 `stdarg.h` 头文件中用于创建可变参数函数的函数。],
)

#sec("7.9")[延伸阅读]

#numbers(
  [H. Abelson、G. Sussman 和 J. Sussman，《Structure and Interpretation of Computer Programs》（《计算机程序的构造和解释》），MIT Press，1996 年。],
  [B. Pierce，《Types and Programming Languages》（《类型与程序设计语言》），MIT Press，2002 年。],
  [D. Friedman 和 D. Christiansen，《The Little Typer》（《小类型检查器》），MIT Press，2018 年。],
)
