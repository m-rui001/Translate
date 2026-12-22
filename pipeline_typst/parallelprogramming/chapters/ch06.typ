#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(6, "MPI 专题：数据类型", "MPI topic: Data types")

到目前为止，你见过的例子中，每次发送数据都是一个由单一类型元素组成的连续缓冲区。实践中，你可能需要发送不连续的数据或异构数据。

- 作为不连续数据的例子，传递复数数组的实部意味着隔一个数取一个。
- 当传递包含多种类型元素的 C 结构体或 Fortran 派生类型时，就需要异构数据。

到目前为止你用过的数据类型称为预定义数据类型；为了处理其他数据而创建的数据类型称为派生数据类型。

#sec("6.1", "MPI_Datatype 数据类型")

`MPI_INT` 这类数据类型是 `MPI_Datatype` 类型的值。这个类型在不同语言中的处理方式不同。

在 C 中可以这样声明变量：

```c
MPI_Datatype mytype;
```

#notebox("Fortran", [句柄的派生类型], [
  在 2008 之前的 Fortran 中，数据类型变量存储在 `Integer` 变量中。从 Fortran 2008 标准开始，数据类型是 Fortran 派生类型：

  ```fortran
!! vector.F90
  Type(MPI_Datatype) :: newvectortype
```

  从实现上说，这些类型恰好只有一个成员 `MPI_VAL`，它就是早期 Fortran 版本中用于该数据类型的同一个整数。
])

#notebox("Python", [数据类型], [
  有一个类 `mpi4py.MPI.Datatype`，其预定义值例如 `mpi4py.MPI.Datatype.DOUBLE`，它们本身是带有创建派生类型方法的对象；见第 6.3.1 节。
])

#notebox("MPL", [数据类型处理], [
  MPL 主要通过 `layout` 类的子类来处理数据类型。MPL 例程在数据类型上模板化。

  ```cpp
// sendlong.cxx
mpl::contiguous_layout<long long> v_layout(v.size());
  comm.send(v.data(), v_layout, 1); // send to rank 1
```

  对 float 和 double 的复数也适用。

  MPL 能推断其内部表示的数据类型包括：枚举类型、固定大小的 C 数组，以及 C++ 标准模板库的模板类 `std::array`、`std::pair` 和 `std::tuple`。唯一的限制是，C 数组和上述模板类所保存的数据元素类型必须能被 MPL 发送或接收。
])

#notebox("MPL", [原生 MPI 数据类型], [
  如果需要 MPL 布局中包含的 `MPI_Datatype` 对象，可以使用访问函数 `native_handle`。
])

#sec("6.2", "预定义数据类型")

MPI 有若干种不同类型的预定义数据类型：

- 首先是宿主语言简单数据类型对应的类型。名称设计得类似 C 和 Fortran 的类型，例如 `MPI_FLOAT` 和 `MPI_DOUBLE` 对应 C 中的 `float` 和 `double`，而 `MPI_REAL` 和 `MPI_DOUBLE_PRECISION` 对应 Fortran 中的 Real 和 Double precision。
- `MPI_PACKED` 和 `MPI_BYTE` 不对应语言类型。
- 类型 `MPI_Aint`（以及 Fortran kind `MPI_ADDRESS_KIND`）用于 RMA 窗口；见第 9.3.1 节。
- 类型 `MPI_Offset`（以及对应的 Fortran `MPI_OFFSET_KIND` kind）用于定义 `MPI_Offset` 量，用于文件 I/O；第 10.2.2 节。
- 类型 `MPI_Count` 描述缓冲区；见第 6.4 节。
- 类型 `MPI_CHAR` 对应一个字符，它不同于 C 的 `char`：它可以多于一个字节。此外，MPI 在不同体系结构之间通信时会转换本地字符表示。

#subsec("6.2.1", "C/C++")

这里以 C/C++ 为例，说明声明变量所用的类型与它在 MPI 通信例程中的对应关系：

```c
long int i;
MPI_Send(&i,1,MPI_LONG,target,tag,comm);
```

见表 6.1。

#tabbox("6.1", [C 中的预定义数据类型。],
  table(columns: (auto, auto), inset: 3.5pt, stroke: 0.35pt + luma(190), align: left,
    table.header[*C 类型*][*MPI 类型*],
    [`char`], [`MPI_CHAR`],
    [`unsigned char`], [`MPI_UNSIGNED_CHAR`],
    [`char`], [`MPI_SIGNED_CHAR`],
    [`short`], [`MPI_SHORT`],
    [`unsigned short`], [`MPI_UNSIGNED_SHORT`],
    [`int`], [`MPI_INT`],
    [`unsigned int`], [`MPI_UNSIGNED`],
    [`long int`], [`MPI_LONG`],
    [`unsigned long int`], [`MPI_UNSIGNED_LONG`],
    [`long long int`], [`MPI_LONG_LONG_INT`],
    [`float`], [`MPI_FLOAT`],
    [`double`], [`MPI_DOUBLE`],
    [`long double`], [`MPI_LONG_DOUBLE`],
    [`unsigned char`], [`MPI_BYTE`],
    [（不对应 C 类型）], [`MPI_PACKED`],
  ))

#tabbox("6.2", [C99 同义类型。],
  table(columns: (auto, auto), inset: 3.5pt, stroke: 0.35pt + luma(190), align: left,
    table.header[*C99 类型*][*MPI 类型*],
    [`_Bool`], [`MPI_C_BOOL`],
    [`float _Complex`], [`MPI_C_COMPLEX`],
    [], [`MPI_C_FLOAT_COMPLEX`],
    [`double _Complex`], [`MPI_C_DOUBLE_COMPLEX`],
    [`long double _Complex`], [`MPI_C_LONG_DOUBLE_COMPLEX`],
  ))

#tabbox("6.3", [C11 定宽整数类型。],
  table(columns: (auto, auto), inset: 3.5pt, stroke: 0.35pt + luma(190), align: left,
    table.header[*C11 类型*][*MPI 类型*],
    [`int8_t`], [`MPI_INT8_T`],
    [`int16_t`], [`MPI_INT16_T`],
    [`int32_t`], [`MPI_INT32_T`],
    [`int64_t`], [`MPI_INT64_T`],
    [`uint8_t`], [`MPI_UINT8_T`],
    [`uint16_t`], [`MPI_UINT16_T`],
    [`uint32_t`], [`MPI_UINT32_T`],
    [`uint64_t`], [`MPI_UINT64_T`],
  ))

- 对 C99 类型有一些支持，但不完整；见表 6.2。
- 支持 C11 定宽整数类型；见表 6.3。
- `MPI_LONG_INT` 不是整数类型，而是把 `long` 和 `int` 打包在一起；见第 3.10.1.1 节。
- 关于 `MPI_Aint` 和字节计数的更多内容，见第 6.2.4 节。

#subsec("6.2.2", "Fortran")

#tabbox("6.4", [标准 Fortran 类型（左）与常见扩展（右）。],
  grid(columns: (1fr, 1fr), column-gutter: 1.2em,
    table(columns: (auto, auto), inset: 3pt, stroke: 0.35pt + luma(190), align: left,
      table.header[*标准类型*][*Fortran 类型*],
      [`MPI_CHARACTER`], [`Character(Len=1)`],
      [`MPI_INTEGER`], [整数],
      [`MPI_REAL`], [实数],
      [`MPI_DOUBLE_PRECISION`], [双精度],
      [`MPI_COMPLEX`], [复数],
      [`MPI_LOGICAL`], [逻辑],
      [`MPI_BYTE`], [字节],
      [`MPI_PACKED`], [打包],
    ),
    table(columns: (auto,), inset: 3pt, stroke: 0.35pt + luma(190), align: left,
      table.header[*常见扩展*],
      [`MPI_INTEGER1`], [`MPI_INTEGER2`], [`MPI_INTEGER4`], [`MPI_INTEGER8`], [`MPI_INTEGER16`],
      [`MPI_REAL2`], [`MPI_REAL4`], [`MPI_REAL8`],
      [`MPI_DOUBLE_COMPLEX`],
    )
  ))

表 6.4 列出了标准 Fortran 类型和常见扩展。右表中的类型不必全部支持；例如 `MPI_INTEGER16` 可能不存在，此时它等同于 `MPI_DATATYPE_NULL`。

默认整数类型 `MPI_INTEGER` 等价于 `INTEGER(KIND=MPI_INTEGER_KIND)`。

#subsec("6.2.2.1", "Fortran90 kind 定义的类型")

如果 Fortran 90 代码使用 `KIND` 定义指定精度的标量类型，需要使用以下例程来建立*Fortran 标量类型的 MPI 等价物*：

- `MPI_Type_create_f90_integer`
- `MPI_Type_create_f90_real`
- `MPI_Type_create_f90_complex`

整数 kind 的例子：

```c
INTEGER ( KIND = SELECTED_INT_KIND(15) ) , &
    DIMENSION(100) :: array
INTEGER :: root , error
Type(MPI_Datatype) :: integertype

CALL MPI_Type_create_f90_integer( 15 , integertype , error )
CALL MPI_Bcast ( array , 100 , &
 integertype , root , MPI_COMM_WORLD , error )
! error parameter optional in f08, both routines.
```

```fortran
!! kindsend.F90
  Integer,parameter :: digits=16
  Integer,parameter :: ip = Selected_Int_Kind(digits)
  Integer (kind=ip) :: data
  Type(MPI_Datatype) :: mpi_ip
  Call MPI_Type_create_f90_integer(digits,mpi_ip)
  if (rank==0) then
     print *,"Fortran type has range",range(data)
     call MPI_Send( data,1,mpi_ip, 1,0,comm )
  else if (rank==1) then
     call MPI_Recv( data,1,mpi_ip, 0,0,comm, MPI_STATUS_IGNORE )
```

```text
 Fortran type has range          18
  Sending:  729000000000000
 Received:  729000000000000
```

实数 kind 的例子：

```c
REAL ( KIND = SELECTED_REAL_KIND(15 ,300) ) , &
 DIMENSION(100) :: array
CALL MPI_Type_create_f90_real( 15 , 300 , realtype , error )
```

复数 kind 的例子：

```c
COMPLEX ( KIND = SELECTED_REAL_KIND(15 ,300) ) , &
 DIMENSION(100) :: array
CALL MPI_Type_create_f90_complex( 15 , 300 , complextype , error )
```

#remark-box([这样创建的 MPI 类型是预定义数据类型，因此不需要提交或释放它们。])

#subsec("6.2.3", "Python")

#notebox("Python", [预定义数据类型], [本节讨论 Python 中的预定义数据类型。])

在 Python 中，所有缓冲区数据都来自 NumPy。

#tabbox("6.5", [mpi4py 与 NumPy 类型对应关系。],
  table(columns: (auto, auto), inset: 3.5pt, stroke: 0.35pt + luma(190), align: left,
    table.header[*mpi4py 类型*][*NumPy 类型*],
    [`MPI.INT`], [`np.intc`],
    [], [`np.int32`],
    [`MPI.LONG`], [`np.int64`],
    [`MPI.FLOAT`], [`np.float32`],
    [`MPI.DOUBLE`], [`np.float64`],
  ))

从这个表可以看出，NumPy 有三种整数类型：一种对应 C 的 `int`，另外两种显式给出了位数。以前还有 `np.int` 类型，但从 NumPy 1.20 起已弃用。

例子：

```python
## inttype.py
sizeofint = np.dtype('int32').itemsize
print("Size of numpy int32: {}".format(sizeofint))
sizeofint = np.dtype('intc').itemsize
print("Size of C int: {}".format(sizeofint))
```

```text
Size of numpy int32: 4
Size of C int: 4
```

```python
## allgatherv.py
mycount = procid+1
my_array = np.empty(mycount,dtype=np.float64)
```

#subsec("6.2.3.1", "MPI 与 Python 的类型对应")

上面看到，NumPy 类型的字节数可以从下面的方式推得：

```c
sizeofint = np.dtype('intc').itemsize
```

也可以反推出 MPI 类型对应的 NumPy 类型：

```python
## typesize.py
datatype = MPI.FLOAT
typecode = MPI._typecode(datatype)
assert typecode is not None # check MPI datatype is built-in
dtype = np.dtype(typecode)
```

#subsec("6.2.4", "字节寻址类型")

到目前为止，我们讨论数据类型主要是在发送它们的语境中。`MPI_Aint` 类型与其说用于发送，不如说用于描述对象的大小，例如 `MPI_Win` 对象的大小（第 9.1 节），或者 `MPI_Type_create_hindexed` 中的字节位移。

地址的类型是 `MPI_Aint`。地址范围的起点由 `MPI_BOTTOM` 给出。另见 `MPI_Sizeof`（第 6.2.5 节）和 `MPI_Get_address`（第 6.3.6 节）例程。

`MPI_Aint` 类型的变量可以作为 `MPI_AINT` 发送：

```c
MPI_Aint address;
MPI_Send( address,1,MPI_AINT, ... );
```

例子见第 9.5.3 节。

为了防止字节计算中的溢出错误，有支持例程 `MPI_Aint_add`：

```c
MPI_Aint MPI_Aint_add(MPI_Aint base, MPI_Aint disp)
```

以及类似的 `MPI_Aint_diff`。

#notebox("Fortran", [Fortran 中的字节计数类型], [
  在 Fortran 中，`MPI_Aint` 的等价物是 kind 为 `MPI_ADDRESS_KIND` 的整数：

  ```c
integer(kind=MPI_ADDRESS_KIND) :: winsize
```

  用这种整数 kind 计算窗口大小时，还需要能够查询该窗口中数据类型的大小。详见第 6.2.5 节。

  在 `MPI_Win_create` 中的用法示例：

  ```c
call MPI_Sizeof(windowdata,window_element_size,ierr)
window_size = window_element_size*500
call MPI_Win_create( windowdata,window_size,window_element_size,... )
```
])

#notebox("Python", [NumPy 类型的大小], [
  下面是查找 NumPy 数据类型字节数的好办法：

  ```python
## putfence.py
intsize = np.dtype('int').itemsize
window_data = np.zeros(2,dtype=int)
win = MPI.Win.Create(window_data,intsize,comm=comm)
```
])

#subsec("6.2.5", "把语言类型匹配到 MPI 类型")

在某些情况下，你可能想找出与编程语言中某个类型对应的 MPI 类型。

- 在 C++ 中，函数和类可以被模板化，意味着类型并不完全已知：

  ```c
template<typename T> {
class something<T> {
public:
  void dosend(T input) {
    MPI_Send( &input,1,/* ????? */ );
  };
};
```

  （注意在 MPL 中几乎不需要这样做，因为那里的 MPI 调用是模板化的。）

- PETSc 安装使用通用标识符 `PetscScalar`（或 `PetscReal`），其具体实现取决于配置。

- 数据类型的大小并不总是静态已知的，例如使用 Fortran 的 `KIND` 关键字时。

下面是一些解决此问题的 MPI 机制。

#subsec("6.2.5.1", "C 中的类型匹配")

在 C 中，可以用 `MPI_Type_match_size` 把数据类型转换为 MPI 类型，其中 `typeclass` 参数是 `MPI_TYPECLASS_REAL`、`MPI_TYPECLASS_INTEGER` 或 `MPI_TYPECLASS_COMPLEX` 之一。

```c
// typematch.c
float x5;
double x10;
int s5,s10;
MPI_Datatype mpi_x5,mpi_x10;

MPI_Type_match_size
  (MPI_TYPECLASS_REAL,sizeof(x5),&mpi_x5);
MPI_Type_match_size
  (MPI_TYPECLASS_REAL,sizeof(x10),&mpi_x10);
MPI_Type_size(mpi_x5,&s5);
printf("float:  size=%d, mpi size=%d\n",
	 sizeof(x5),s5);
MPI_Type_size(mpi_x10,&s10);
printf("double: size=%d, mpi size=%d\n",
	 sizeof(x10),s10);
```

```text
mpiexec -n 1 ./typematch
float:  size=4, mpi size=4
double: size=8, mpi size=8
```

MPI 为结构类型占用的空间可以用多种方式查询。首先，`MPI_Type_size` 把*数据类型大小*计为类型中数据占用的字节数。这意味着在*MPI 向量数据类型*中，它不计算间隙。

```c
// typesize.c
MPI_Type_vector(count,bs,stride,MPI_DOUBLE,&newtype);
MPI_Type_commit(&newtype);
MPI_Type_size(newtype,&size);
ASSERT( size==(count*bs)*sizeof(double) );
```

#subsec("6.2.5.2", "Fortran 中的类型匹配")

在 Fortran 中，语言中数据类型的大小可以用 `MPI_Sizeof` 获得（注意错误参数不是可选的！）。该例程在 MPI 4 中已弃用：建议使用 `storage_size`（报告位数）和/或 `c_sizeof`（来自 `iso_c_binding` 模块，报告字节数）。

```fortran
!! matchkind.F90
     call MPI_Sizeof(x10,s10,ierr)
     call MPI_Type_match_size(MPI_TYPECLASS_REAL,s10,mpi_x10)
     call MPI_Type_size(mpi_x10,s10)
     print *,"10 positions supported, MPI type size is",s10
```

PETSc 有自己的转换机制；见第 38.2 节。

#sec("6.3", "派生数据类型")

MPI 允许你创建自己的数据类型，这有点（但不完全……）类似于在编程语言中定义结构。如果你想在一条消息中发送多个数据项，MPI 数据类型主要就有用了。

只使用目前见过的预定义数据类型有两个问题：

- MPI 通信例程只能发送单一数据类型的倍数：即使不同类型的数据项在内存中连续，也不能发送它们。可以使用 `MPI_BYTE`，但不建议这样做。
- 通常也不能发送内存中不连续的同类型数据项。当然可以发送包含所需数据项的连续内存区域，但这会浪费带宽和接收端内存。

使用 MPI 数据类型，可以通过几种方式解决这些问题：

- 可以创建一个新的连续数据类型，由另一种数据类型的元素数组组成。发送这种类型的一个元素与发送组成类型的多个元素没有本质区别。
- 可以创建向量数据类型，由按规则间隔排列的组成类型元素块组成。这是发送不连续数据的第一个解决方案。
- 对于间隔不规则的数据，可以使用索引数据类型：为组成类型的元素块指定索引位置数组，每块大小可以不同。
- 结构数据类型可以容纳多种数据类型。

还可以组合这些机制，得到间隔不规则、异构的数据，等等。

#subsec("6.3.1", "基本调用")

创建新数据类型的典型调用序列如下：

- 需要一个数据类型变量，类型为 `MPI_Datatype`。
- 有一个创建调用，随后是 `commit` 调用，MPI 在其中进行内部记录和优化；下面会详细讨论。
- 类型需要被提交（committed）。之后：
- 该数据类型可以被使用，可能使用多次；
- 当数据类型不再需要时，必须释放以防内存泄漏；见第 6.3.1.2 节。

代码：

```c
MPI_Datatype newtype;
MPI_Type_something( < oldtype specifications >, &newtype );
MPI_Type_commit( &newtype );
/* code that uses your new type */
MPI_Type_free( &newtype );
```

Fortran 2008 中：

```c
Type(MPI_Datatype) :: newvectortype
call MPI_Type_something( <oldtype specification>, &
          newvectortype)
call MPI_Type_commit(newvectortype)
!! code that uses your type
call MPI_Type_free(newvectortype)
```

#notebox("Python", [派生类型的处理], [
  各种类型创建例程是数据类型类的方法，之后 commit 和 free 是新类型上的方法。

  ```python
## vector.py
source = np.empty(stride*count,dtype=np.float64)
target = np.empty(count,dtype=np.float64)
if procid==sender:
    newvectortype = MPI.DOUBLE.Create_vector(count,1,stride)
    newvectortype.Commit()
    comm.Send([source,1,newvectortype],dest=the_other)
    newvectortype.Free()
elif procid==receiver:
    comm.Recv([target,count,MPI.DOUBLE],source=the_other)
```
])

#notebox("MPL", [派生类型的处理], [
  在 MPL 中，类型创建例程位于主命名空间，在数据类型上模板化。

  ```cpp
// vector.cxx
vector<double>
  source(stride*count);
if (procno==sender) {
  mpl::strided_vector_layout<double>
    newvectortype(count,1,stride);
  comm_world.send
    (source.data(),newvectortype,the_other);
}
```

  commit 调用是类型创建的一部分，释放由析构函数完成。
])

#notebox("MPL", [布局], [
  ```c
namespace mpl {
  template <typename T> class layout; // Basisklasse
  template <typename T> class null_layout; // MPI_DATATYPE_NULL
  template <typename T> class empty_layout; // leere Nachricht
  template <typename T> class contiguous_layout; // MPI_Type_contiguous
  template <typename T> class vector_layout; // MPI_Type_contiguous
  template <typename T> class strided_vector_layout; // MPI_Type_vector
  template <typename T> class indexed_layout; // MPI_Type_indexed
  template <typename T> class hindexed_layout; // MPI_Type_create_hindexed
  template <typename T> class indexed_block_layout; // MPI_Type_create_indexed_block
  template <typename T> class hindexed_block_layout;  // MPI_Type_create_hindexed_block
  template <typename T> class iterator_layout; // MPI_Type_create_hindexed_block
  template <typename T> subarray_layout; // MPI_Type_create_subarray
  class heterogeneous_layout; // MPI_Type_create_struct
}
```
])

#subsec("6.3.1.1", "创建调用")

`MPI_Datatype` 变量通过以下例程之一获得值：

- `MPI_Type_contiguous`：连续数据块；第 6.3.2 节；
- `MPI_Type_vector`：规则步长的数据；第 6.3.3 节；
- `MPI_Type_create_subarray`：高维块中的子集；第 6.3.4 节；
- `MPI_Type_create_struct`：异构不规则数据；第 6.3.7 节；
- `MPI_Type_indexed` 和 `MPI_Type_hindexed`：不规则步长数据；第 6.3.6 节。

这些调用接受一个已有的类型（预定义或派生的），并产生一个新类型。

#subsec("6.3.1.2", "提交与释放")

必须对新数据类型调用 `MPI_Type_commit`，让 MPI 为该数据类型做索引计算。

不再需要该数据类型时，调用 `MPI_Type_free`。（在面向对象 API 中通常不需要。）这有以下效果：

- 数据类型标识符的定义改为 `MPI_DATATYPE_NULL`；
- 任何已经开始的使用该数据类型的通信都会成功完成；
- 以该数据类型为基础定义的数据类型仍然可用。

#subsec("6.3.2", "连续类型")

最简单的派生类型是连续类型（contiguous），用 `MPI_Type_contiguous` 构造。

连续类型描述一个由预定义类型或先前定义类型的元素组成的数组。发送一个连续类型的元素与发送组成类型的多个元素没有区别。

#figbox("6.1", image("../figures/img/data-contiguous.png", width: 82%), [由组成类型元素构成的连续数据类型。])

如图 6.1 所示。

```c
// contiguous.c
MPI_Datatype newvectortype;
if (procno==sender) {
  MPI_Type_contiguous(count,MPI_DOUBLE,&newvectortype);
  MPI_Type_commit(&newvectortype);
  MPI_Send(source,1,newvectortype,receiver,0,comm);
  MPI_Type_free(&newvectortype);
} else if (procno==receiver) {
  MPI_Status recv_status;
  int recv_count;
  MPI_Recv(target,count,MPI_DOUBLE,sender,0,comm,
    &recv_status);
  MPI_Get_count(&recv_status,MPI_DOUBLE,&recv_count);
  ASSERT(count==recv_count);
}
```

```fortran
!! contiguous.F90
  integer :: newvectortype
  if (mytid==sender) then
     call MPI_Type_contiguous(count,MPI_DOUBLE_PRECISION,newvectortype)
     call MPI_Type_commit(newvectortype)
     call MPI_Send(source,1,newvectortype,receiver,0,comm)
     call MPI_Type_free(newvectortype)
  else if (mytid==receiver) then
     call MPI_Recv(target,count,MPI_DOUBLE_PRECISION,sender,0,comm,&
          recv_status)
     call MPI_Get_count(recv_status,MPI_DOUBLE_PRECISION,recv_count)
     !ASSERT(count==recv_count);
  end if
```

```python
## contiguous.py
source = np.empty(count,dtype=np.float64)
target = np.empty(count,dtype=np.float64)
if procid==sender:
    newcontiguoustype = MPI.DOUBLE.Create_contiguous(count)
    newcontiguoustype.Commit()
    comm.Send([source,1,newcontiguoustype],dest=the_other)
    newcontiguoustype.Free()
elif procid==receiver:
    comm.Recv([target,count,MPI.DOUBLE],source=the_other)
```

#notebox("MPL", [连续类型], [MPL 接口大量使用 `contiguous_layout`，因为它是声明非标量缓冲区的主要方式。])

#notebox("MPL", [连续类型的组合], [
  连续布局只能使用预定义类型或其他连续布局作为其“旧”类型。要为其他布局构造连续类型，应使用 `vector_layout`：

  ```cpp
// contiguous.cxx
mpl::contiguous_layout<int> type1(7);
mpl::vector_layout<int> type2(8,type1);
```
])

#subsec("6.3.3", "向量类型")

最简单的非连续数据类型是向量类型（vector），用 `MPI_Type_vector` 构造。

向量类型描述一系列大小相同的块，块之间以恒定步长间隔。

#figbox("6.2", image("../figures/img/data-vector.png", width: 82%), [由组成类型的带步长元素块构成的向量数据类型。])

如图 6.2 所示。

向量数据类型给出了第一个非平凡的例子，说明数据类型在*发送者和接收者上可以不同*。如果发送者发送 `b` 个长度各为 `l` 的块，接收者可以把它们作为 `bl` 个连续元素接收——无论是作为连续数据类型，还是作为预定义类型的连续缓冲区；见图 6.3。接收者不知道发送者上数据类型的步长。

#figbox("6.3", image("../figures/img/data-vector-to-contiguous.png", width: 82%), [以向量数据类型发送，并以预定义或连续方式接收。])

在这个例子中，只在发送者上创建向量类型，以发送数组的带步长子集；接收者以连续块接收数据。

```c
// vector.c
source = (double*) malloc(stride*count*sizeof(double));
target = (double*) malloc(count*sizeof(double));
MPI_Datatype newvectortype;
if (procno==sender) {
  MPI_Type_vector(count,1,stride,MPI_DOUBLE,&newvectortype);
  MPI_Type_commit(&newvectortype);
  MPI_Send(source,1,newvectortype,the_other,0,comm);
  MPI_Type_free(&newvectortype);
} else if (procno==receiver) {
  MPI_Status recv_status;
  int recv_count;
  MPI_Recv(target,count,MPI_DOUBLE,the_other,0,comm,
    &recv_status);
  MPI_Get_count(&recv_status,MPI_DOUBLE,&recv_count);
  ASSERT(recv_count==count);
}
```

Fortran 2008：

```fortran
if (mytid==sender) then
   call MPI_Type_vector(count,1,stride,MPI_DOUBLE_PRECISION,&
        newvectortype)
   call MPI_Type_commit(newvectortype)
   call MPI_Send(source,1,newvectortype,receiver,0,comm)
   call MPI_Type_free(newvectortype)
   if ( .not. newvectortype==MPI_DATATYPE_NULL) then
      print *,"Trouble freeing datatype"
   else
      print *,"Datatype successfully freed"
   end if
else if (mytid==receiver) then
   call MPI_Recv(target,count,MPI_DOUBLE_PRECISION,sender,0,comm,&
        recv_status)
   call MPI_Get_count(recv_status,MPI_DOUBLE_PRECISION,recv_count)
end if
```

在旧式 Fortran 90 模式下，代码相同，只是类型声明为 `Integer`：

```fortran
!! vector.F90
  integer :: newvectortype
  integer :: recv_count
     call MPI_Type_vector(count,1,stride,MPI_DOUBLE_PRECISION,&
          newvectortype,err)
     call MPI_Type_commit(newvectortype,err)
```

#notebox("Python", [向量类型], [向量创建例程是数据类型类的方法。一般讨论见第 6.3.1 节。])

```python
## vector.py
source = np.empty(stride*count,dtype=np.float64)
target = np.empty(count,dtype=np.float64)
if procid==sender:
    newvectortype = MPI.DOUBLE.Create_vector(count,1,stride)
    newvectortype.Commit()
    comm.Send([source,1,newvectortype],dest=the_other)
    newvectortype.Free()
elif procid==receiver:
    comm.Recv([target,count,MPI.DOUBLE],source=the_other)
```

#notebox("MPL", [向量类型], [
  MPL 用 `strided_vector_layout` 类作为向量类型的等价物：

  ```cpp
// vector.cxx
vector<double>
  source(stride*count);
if (procno==sender) {
  mpl::strided_vector_layout<double>
    newvectortype(count,1,stride);
  comm_world.send
    (source.data(),newvectortype,the_other);
}
```

  （非跨步向量见后面的注释。）
])

#subsec("6.3.3.1", "二维数组")

图 6.4 指出了一种不规则数据的来源：

#figbox("6.4", image("../figures/img/blasmatrix.png", width: 82%), [列主序存储中矩阵的一行和一列的内存布局。])

对于列主序存储的矩阵，一列存储在连续内存中；但这种矩阵的一行不连续，其元素之间相隔的步长等于列长度。

#exercise-box("6.1", [
  如果整个矩阵大小为 $M times N$，子矩阵大小为 $m times n$，如何描述子矩阵的内存布局？
])

作为这种数据类型的一个例子，考虑矩阵转置，例如在 C 和 Fortran 数组之间转换。假设处理器上有一个按 C 行主序存储的矩阵，需要把一列发送给另一个处理器。如果矩阵声明为

```c
  int M,N; double mat[M][N]
```

那么一列有 $M$ 个单元素块，间隔 $N$ 个位置。也就是说：

```c
MPI_Datatype MPI_column;
MPI_Type_vector(
    /* count= */ M, /* blocklength= */ 1, /* stride= */ N,
    MPI_DOUBLE, &MPI_column );
```

发送第一列很简单：

```c
MPI_Send( mat, 1,MPI_column, ... );
```

第二列稍麻烦：需要选取相同步长的元素，但从 `A[0][1]` 开始。

```c
MPI_Send( &(mat[0][1]), 1,MPI_column, ... );
```

把索引表达式换成 `mat+1` 可以略微提高效率（也更难读）。

#exercise-box("6.2", [
  假设有一个 $4N times 4N$ 的矩阵，想发送元素 `A[4*i][4*j]`，其中 $i, j = 0, dots, N-1$。如何用一次传输发送这些元素？
])

#exercise-box("6.3", [
  在处理器 0 上分配一个按 Fortran 列主序存储的矩阵。用 $P$ 次 sendrecv 调用把该矩阵的行分发给各处理器。
])

#notebox("Python", [从矩阵中间发送], [
  在 C 和 Fortran 中，很容易把派生类型应用到数组中间的数据，例如从 C 矩阵中提取任意一列，或从 Fortran 矩阵中提取一行。Python 描述数组切片没有问题，但通常会复制它们而不是取地址。因此需要把矩阵转换为缓冲区，并计算显式的字节偏移：

  ```python
## rowcol.py
rowsize = 4; colsize = 5
coltype = MPI.INT.Create_vector(4, 1, 5)
coltype.Commit()
columntosend = 2
    comm.Send\
        ( [np.frombuffer(matrix.data, intc,
                         offset=columntosend*np.dtype('intc').itemsize),
           1,coltype],
          receiver)
```
])

#figbox("6.5", image("../figures/img/stridesend.png", width: 82%), [从进程 0 向所有其他进程发送带步长的数据。])

#exercise-box("6.4", [
  让处理器 0 拥有一个长度为 $10P$ 的数组 $x$，其中 $P$ 是处理器数。元素 $0, P, 2P, dots, 9P$ 应发送给处理器 0，$1, P+1, 2P+1, dots$ 发送给处理器 1，依此类推。

  - 用一系列 send/recv 调用实现，发送端使用向量数据类型，接收端使用连续缓冲区。
  - 为简单起见，先跳过与进程 0 的发送/接收。如果想包含这种情况，最优雅的解决方案是什么？
  - 为测试，定义数组为 $x[i] = i$。

  （本练习的骨架代码见 `stridesend`。）
])

#exercise-box("6.5", [
  编写代码比较从数组中发送带步长子集的耗时：是手工把元素复制到较小的缓冲区，还是使用向量数据类型。你发现了什么？可能需要在相当大的数组上测试。
])

#subsec("6.3.4", "子数组类型")

通过递归使用向量数据类型，可以处理二维以上数组中的块。但这会变得繁琐。取而代之，有一个显式的子数组类型 `MPI_Type_create_subarray`。它描述数组的维数和范围，以及子数组的起点（“左上角”）和范围。

#notebox("MPL", [子数组布局], [
  模板化的 `subarray_layout` 类由“全局大小/子块大小/起始坐标”三元组构成的向量构造：

  ```c
mpl::subarray_layout<int>(
 { {ny, ny_l, ny_0}, {nx, nx_l, nx_0} }
);
```
])

#exercise-box("6.6", [
  假设处理器数 $P = Q^3$，每个进程有相同大小的数组。用 `MPI_Type_create_subarray` 把所有数据收集到根进程上。使用一系列发送和接收调用；`MPI_Gather` 在这里不适用。

  （本练习的骨架代码见 `cubegather`。）

  如果没有以正确的进程数启动 `idev`，使用

  ```text
ibrun -np 27 cubegather
```

  通常使用 `ibrun` 时不带进程数参数。
])

#notebox("Fortran", [子数组], [
  Fortran 通过数组段天然支持子数组。

  ```fortran
!! section.F90
  integer,parameter :: siz=20
  real,dimension(siz,siz) :: matrix = [ ((j+(i-1)*siz,i=1,siz),j=1,siz) ]
  real,dimension(2,2) :: submatrix
  if (procno==0) then
     call MPI_Send(matrix(1:2,1:2),4,MPI_REAL,1,0,comm)
  else if (procno==1) then
     call MPI_Recv(submatrix,4,MPI_REAL,0,0,comm,MPI_STATUS_IGNORE)
     if (submatrix(2,2)==22) then
        print *,"Yay"
     else
        print *,"nay...."
     end if
  end if
```

  不过，非阻塞操作有一个微妙之处：对于非连续缓冲区，会创建一个临时对象，它在 MPI 调用之后被释放。这对阻塞发送是正确的，但对非阻塞发送，临时对象必须保留到等待调用之后。

  ```fortran
!! sectionisend.F90
  integer :: siz
  real,dimension(:,:),allocatable :: matrix
  real,dimension(2,2) :: submatrix
     siz = 20
     allocate( matrix(siz,siz) )
     matrix = reshape( [ ((j+(i-1)*siz,i=1,siz),j=1,siz) ], (/siz,siz/) )
     call MPI_Isend(matrix(1:2,1:2),4,MPI_REAL,1,0,comm,request)
     call MPI_Wait(request,MPI_STATUS_IGNORE)
     deallocate(matrix)
```

  在 MPI 3 中，变量 `MPI_SUBARRAYS_SUPPORTED` 表示是否支持这种机制：

  ```fortran
if ( .not. MPI_SUBARRAYS_SUPPORTED ) then
   print *,"This code will not work"
   call MPI_Abort(comm,0)
end if
```
])

`order` 参数的可能取值是 `MPI_ORDER_C` 和 `MPI_ORDER_FORTRAN`。不过，这与元素的遍历顺序无关；它决定如何解释子数组的边界。作为一个例子，我们按 C 顺序把 $0 dots.c 15$ 填入一个 $4 times 4$ 数组，并分别以两种方式发送 $[0,1] times [0 dots.c 4]$ 切片：先 C 顺序，后 Fortran 顺序。

```c
// row2col.c
#define SIZE 4
  int
    sizes[2], subsizes[2], starts[2];
  sizes[0] = SIZE; sizes[1] = SIZE;
  subsizes[0] = SIZE/2;  subsizes[1] = SIZE;
  starts[0] = starts[1] = 0;
    MPI_Type_create_subarray
      (2,sizes,subsizes,starts,
       MPI_ORDER_C,MPI_DOUBLE,&rowtype);
    MPI_Type_create_subarray
      (2,sizes,subsizes,starts,
       MPI_ORDER_FORTRAN,MPI_DOUBLE,&coltype);
```

接收方收到的内容如下（格式化以便看出数字来源）：

```text
Received C order:
 0.000 1.000 2.000 3.000
 4.000 5.000 6.000 7.000
Received F order:
 0.000 1.000
 4.000 5.000
 8.000 9.000
 12.000 13.000
```

#subsec("6.3.5", "分布式数组类型")

每个维度都可以独立地分布为 `MPI_DISTRIBUTE_BLOCK`、`MPI_DISTRIBUTE_CYCLIC` 或 `MPI_DISTRIBUTE_NONE`。

对于循环分布，可以通过把 `dargs[id]` 设为某个数来指定循环次数。

对于块分布，可以在 `dargs[id]` 中显式设置块大小，但 `MPI_DISTRIBUTE_DFLT_DARG` 会寻找均匀分布。

顺序可以是 `MPI_ORDER_C` 或 `MPI_ORDER_FORTRAN`。

#subsec("6.3.6", "索引类型")

用 `MPI_Type_indexed` 构造的索引数据类型可以从单一数据类型的数组中发送任意位置上的元素。需要提供一个索引位置数组，以及一个块长度数组，每个索引对应一个单独的块长度。发送的元素总数是各块长度之和。

#figbox("6.6", image("../figures/img/data-indexed.png", width: 82%), [MPI 索引数据类型的元素。])

下面的例子选取素数下标位置上的元素。

```c
// indexed.c
displacements = (int*) malloc(count*sizeof(int));
blocklengths = (int*) malloc(count*sizeof(int));
source = (int*) malloc(totalcount*sizeof(int));
target = (int*) malloc(targetbuffersize*sizeof(int));
MPI_Datatype newvectortype;
if (procno==sender) {
  MPI_Type_indexed(count,blocklengths,displacements,MPI_INT,&newvectortype);
  MPI_Type_commit(&newvectortype);
  MPI_Send(source,1,newvectortype,the_other,0,comm);
  MPI_Type_free(&newvectortype);
} else if (procno==receiver) {
  MPI_Status recv_status;
  int recv_count;
  MPI_Recv(target,targetbuffersize,MPI_INT,the_other,0,comm,
    &recv_status);
  MPI_Get_count(&recv_status,MPI_INT,&recv_count);
  ASSERT(recv_count==count);
}
```

Fortran 这里只展示一次旧式语法：

```fortran
!! indexed.F90
  integer :: newvectortype;
  ALLOCATE(indices(count))
  ALLOCATE(blocklengths(count))
  ALLOCATE(source(totalcount))
  ALLOCATE(targt(count))
  if (mytid==sender) then
     call MPI_Type_indexed(count,blocklengths,indices,MPI_INT,&
          newvectortype,err)
     call MPI_Type_commit(newvectortype,err)
     call MPI_Send(source,1,newvectortype,receiver,0,comm,err)
     call MPI_Type_free(newvectortype,err)
  else if (mytid==receiver) then
    call MPI_Recv(targt,count,MPI_INT,sender,0,comm,&
         recv_status,err)
    call MPI_Get_count(recv_status,MPI_INT,recv_count,err)
    !    ASSERT(recv_count==count);
 end if
```

```python
## indexed.py
displacements = np.empty(count,dtype=int)
blocklengths = np.empty(count,dtype=int)
source = np.empty(totalcount,dtype=np.float64)
target = np.empty(count,dtype=np.float64)
if procid==sender:
    newindextype = MPI.DOUBLE.Create_indexed(blocklengths,displacements)
    newindextype.Commit()
    comm.Send([source,1,newindextype],dest=the_other)
    newindextype.Free()
elif procid==receiver:
    comm.Recv([target,count,MPI.DOUBLE],source=the_other)
```

#notebox("MPL", [索引类型], [
  在 MPL 中，`indexed_layout` 基于一个二元组向量，表示块长度/块位置。

  ```cpp
// indexed.cxx
const int count = 5;
mpl::contiguous_layout<int>
  fiveints(count);
mpl::indexed_layout<int>
  indexed_where{ { {1,2}, {1,3}, {1,5}, {1,7}, {1,11} } };

if (procno==sender) {
  comm_world.send( source_buffer.data(),indexed_where, receiver );
} else if (procno==receiver) {
  auto recv_status =
    comm_world.recv( target_buffer.data(),fiveints, sender );
  int recv_count = recv_status.get_count<int>();
  assert(recv_count==count);
}
```
])

#notebox("MPL", [用于 gatherv 的布局], [
  `MPI_Gatherv`/`MPI_Alltoallv` 的大小/位移数组通过 `layouts` 对象处理，它基本上是一个 `layout` 对象的向量。

  ```cpp
mpl::layouts<int> receive_layout;
for ( int iproc=0,loc=0; iproc<nprocs; iproc++ ) {
  auto siz = size_buffer.at(iproc);
  receive_layout.push_back
	( mpl::indexed_layout<int>( {{ siz,loc }} ) );
  loc += siz;
}
```
])

#notebox("MPL", [索引块类型], [
  当所有块长度相同时，使用 `indexed_block_layout`：

  ```cpp
// indexedblock.cxx
mpl::indexed_block_layout<int>
  indexed_where(  1, {2,3,5,7,11} );
comm_world.send( source_buffer.data(),indexed_where, receiver );
```
])

还可以使用 `MPI_Type_create_hindexed`，它描述单一旧类型的块，但索引位置以字节为单位，而不是旧类型的倍数：

```c
int MPI_Type_create_hindexed
 (int count, int blocklens[], MPI_Aint indices[],
  MPI_Datatype old_type,MPI_Datatype *newtype)
```

稍微简单一点的 `MPI_Type_create_hindexed_block` 假定块长度恒定。

`hindexed` 与上面的 `MPI_Type_indexed` 有一个重要区别：后者描述相对于基址的偏移；这些例程描述绝对内存地址。可以用它发送例如链表的元素：遍历链表，用 `MPI_Get_address` 记录各元素的地址。（例程 `MPI_Address` 已弃用。）

在 C++ 中，如果组成类型是指针，可以用它来发送 `std::vector` 对象。

#subsec("6.3.7", "结构类型")

用 `MPI_Type_create_struct` 创建的结构类型可以包含多种数据类型。（例程 `MPI_Type_struct` 在 MPI 3 中已弃用。）

#figbox("6.7", image("../figures/img/data-struct.png", width: 82%), [MPI 结构数据类型的元素。])

规范包含一个 `count` 参数，指定单个结构中有多少个块。例如，

```c
struct {
 int i;
 float x,y;
} point;
```

有两个块：一个单个整数块和一个包含两个 float 的块。如图 6.7 所示。

- *`count`*：此数据类型中的块数。`blocklengths`、`displacements`、`types` 参数的长度至少为此值。
- *`blocklengths`*：包含每种数据类型的块长度的数组。
- *`displacements`*：描述各数据类型块的相对位置的数组。
- *`types`*：包含数据类型的数组；新类型中的每个块属于单一数据类型；可以有多个块使用同一类型。

在这个例子中，与前面的例子不同，发送者和接收者都创建结构类型。使用结构时，不再可能以派生类型发送，并以简单类型的数组接收。（可以以一种结构类型发送、以另一种结构类型接收，只要它们具有相同的数据类型签名。）

```c
// struct.c
struct object {
  char c;
  double x[2];
  int i;
};
MPI_Datatype newstructuretype;
int structlen = 3;
int blocklengths[structlen]; MPI_Datatype types[structlen];
MPI_Aint displacements[structlen];

/*
 * where are the components relative to the structure?
 */
MPI_Aint current_displacement=0;

// one character
blocklengths[0] = 1; types[0] = MPI_CHAR;
displacements[0] = (size_t)&(myobject.c) - (size_t)&myobject;

// two doubles
blocklengths[1] = 2; types[1] = MPI_DOUBLE;
displacements[1] = (size_t)&(myobject.x) - (size_t)&myobject;

// one int
blocklengths[2] = 1; types[2] = MPI_INT;
displacements[2] = (size_t)&(myobject.i) - (size_t)&myobject;

MPI_Type_create_struct(structlen,blocklengths,displacements,types,&newstructuretype);
MPI_Type_commit(&newstructuretype);
if (procno==sender) {
  MPI_Send(&myobject,1,newstructuretype,the_other,0,comm);
} else if (procno==receiver) {
  MPI_Recv(&myobject,1,newstructuretype,the_other,0,comm,MPI_STATUS_IGNORE);
}
MPI_Type_free(&newstructuretype);
```

注意这个例子中的 `displacement` 计算涉及一些不太优雅的指针运算。下面的 Fortran 代码使用 `MPI_Get_address`，更优雅，事实上也是 Fortran 中进行地址计算的唯一方式。

```fortran
!! struct.F90
  Type object
     character :: c
     real*8,dimension(2) :: x
     integer :: i
  end type object
  type(object) :: myobject
  integer,parameter :: structlen = 3
  type(MPI_Datatype) :: newstructuretype
  integer,dimension(structlen) :: blocklengths
  type(MPI_Datatype),dimension(structlen) :: types;
  MPI_Aint,dimension(structlen) :: displacements
  MPI_Aint :: base_displacement, next_displacement
  if (procno==sender) then
     myobject%c = 'x'
     myobject%x(0) = 2.7; myobject%x(1) = 1.5
     myobject%i = 37

  !! component 1: one character
  blocklengths(1) = 1; types(1) = MPI_CHAR
  call MPI_Get_address(myobject,base_displacement)
  call MPI_Get_address(myobject%c,next_displacement)
  displacements(1) = next_displacement-base_displacement

  !! component 2: two doubles
  blocklengths(2) = 2; types(2) = MPI_DOUBLE
  call MPI_Get_address(myobject%x,next_displacement)
  displacements(2) = next_displacement-base_displacement

  !! component 3: one int
  blocklengths(3) = 1; types(3) = MPI_INT
  call MPI_Get_address(myobject%i,next_displacement)
  displacements(3) = next_displacement-base_displacement

  if (procno==sender) then
     call MPI_Send(myobject,1,newstructuretype,receiver,0,comm)
  else if (procno==receiver) then
     call MPI_Recv(myobject,1,newstructuretype,sender,0,comm,MPI_STATUS_IGNORE)
  end if
  call MPI_Type_free(newstructuretype)
```

写成下面这样是错误的：

```c
displacement[0] = 0;
displacement[1] = displacement[0] + sizeof(char);
```

因为你不知道编译器如何把结构布局在内存中#footnote[作业题：语言标准对此是怎么说的？]。

如果想发送多个结构，还需要更多考虑结构中的填充。可以添加一个额外类型 `MPI_UB` 作为结构的“上界”来解决：

```c
displacements[3] = sizeof(myobject); types[3] = MPI_UB;
MPI_Type_create_struct(struclen+1,.....);
```

#notebox("MPL", [结构类型：标量], [
  MPI 结构类型可以描述为位移的集合，作用于符合规范的一组数据项。而 MPL 的 `heterogeneous_layout` 则包含实际数据。因此可以写：

  ```cpp
// structscalar.cxx
char c; double x; int i;
if (procno==sender) {
  c = 'x'; x = 2.4; i = 37; }
mpl::heterogeneous_layout object( c,x,i );
if (procno==sender)
  comm_world.send( mpl::absolute,object,receiver );
else if (procno==receiver)
  comm_world.recv( mpl::absolute,object,sender );
```

  这里的 `absolute` 表示没有隐式缓冲区：布局是绝对的，而不是相对描述。
])

#notebox("MPL", [结构类型：一般情形], [
  比标量更复杂的数据需要更多工作：

  ```cpp
// struct.cxx
char c; vector<double> x(2); int i;
if (procno==sender) {
  c = 'x'; x[0] = 2.7; x[1] = 1.5; i = 37; }
mpl::heterogeneous_layout object
  ( c,
    mpl::make_absolute(x.data(),mpl::vector_layout<double>(2)),
    i );
if (procno==sender) {
  comm_world.send( mpl::absolute,object,receiver );
} else if (procno==receiver) {
  comm_world.recv( mpl::absolute,object,sender );
}
```

  注意上面提到的 `absolute` 之外还使用了 `make_absolute`。
])

#sec("6.4", "大数据类型")

MPI 发送和接收调用中的 `size` 参数是整数类型，意味着最大值为（取决于平台，但通常）$2^(31) - 1$。如今计算机已经足够大，这成了一个限制。从 MPI 4 标准开始，通过允许使用 `MPI_Count` 类型的更大计数参数解决了这个问题。其实现方式在一定程度上取决于语言。

#notebox("MPI-4", [MPI Count 类型], [
  #notebox("MPL", [大计数], [
    支持大缓冲区通信：

    ```cpp
// bigint.cxx
size_t s;
  vector<char> buffer(s);
  mpl::contiguous_layout<char> buffersize(s);
    comm_world.send( buffer.data(),buffersize,processB );
```
  ])
])

#subsec("6.4.1", "C")

对于每个带有整数计数的例程（如 `MPI_Send`），都有一个对应的 `MPI_Send_c`，其计数类型为 `MPI_Count`。

```c
MPI_Count buffersize = 1000;
double *indata,*outdata;
indata = (double*) malloc( buffersize*sizeof(double) );
outdata = (double*) malloc( buffersize*sizeof(double) );
MPI_Allreduce_c(indata,outdata,buffersize,
                MPI_DOUBLE,MPI_SUM,MPI_COMM_WORLD);
```

```c
// pingpongbig.c
assert( sizeof(MPI_Count)>4 );
for ( int power=3; power<=10; power++) {
  MPI_Count length=pow(10,power);
    buffer = (double*)malloc( length*sizeof(double) );
      MPI_Ssend_c
        (buffer,length,MPI_DOUBLE,
         processB,0,comm);
      MPI_Recv_c
        (buffer,length,MPI_DOUBLE,
         processB,0,comm,MPI_STATUS_IGNORE);
```

```text
make[3]: `pingpongbig' is up to date.
Ping-pong between ranks 0--1, repeated 10 times
MPI Count has 8 bytes
Size: 10^3, (repeats=10000)
Time 1.399211e-05 for size 10^3: 1.1435 Gb/sec
Size: 10^4, (repeats=10000)
Time 4.077882e-05 for size 10^4: 3.9236 Gb/sec
Size: 10^5, (repeats=1000)
Time 1.532863e-04 for size 10^5: 10.4380 Gb/sec
Size: 10^6, (repeats=1000)
Time 1.418844e-03 for size 10^6: 11.2768 Gb/sec
Size: 10^7, (repeats=100)
Time 1.443470e-02 for size 10^7: 11.0844 Gb/sec
Size: 10^8, (repeats=100)
Time 1.540918e-01 for size 10^8: 10.3834 Gb/sec
Size: 10^9, (repeats=10)
Time 1.813220e+00 for size 10^9: 8.8241 Gb/sec
Size: 10^10, (repeats=10)
Time 1.846741e+01 for size 10^10: 8.6639 Gb/sec
```

#subsec("6.4.2", "Fortran")

计数参数可以声明为：

```c
use mpi_f08
Integer(kind=MPI_COUNT_KIND) :: count
```

由于 Fortran 有多态性，可以使用相同的例程名。

合法写法：

```fortran
!! typecheckkind.F90
  integer(8) :: source,n=1
  call MPI_Init()
  call MPI_Send(source,n,MPI_INTEGER8, &
       1,0,MPI_COMM_WORLD)
```

……但可以看到底层发生了什么：

```fortran
!! typecheck8.F90
  integer(8) :: source,n=1
  call MPI_Init()
  call MPI_Send(source,n,MPI_INTEGER8, &
       1,0,MPI_COMM_WORLD)
```

除非使用 `mpi_f08` 模块，否则使用该类型的例程不可用。

```fortran
!! pingpongbig.F90
  integer :: power,countbytes
  Integer(KIND=MPI_COUNT_KIND) :: length
  call MPI_Sizeof(length,countbytes,ierr)
  if (procno==0) &
       print *,"Bytes in count:",countbytes
        length = 10**power
        allocate( senddata(length),recvdata(length) )
           call MPI_Send(senddata,length,MPI_DOUBLE_PRECISION, &
                processB,0, comm)
           call MPI_Recv(recvdata,length,MPI_DOUBLE_PRECISION, &
                processB,0, comm,MPI_STATUS_IGNORE)
```

#subsec("6.4.3", "Count 数据类型")

`MPI_Count` 数据类型被定义为足够大，能容纳以下类型的值：

- 普通的 4 字节整数类型；
- `MPI_Aint` 类型（第 6.2.4 节）；
- `MPI_Offset` 类型（第 10.2.2 节）。

C/C++ 中的 `size_t` 类型定义为足以容纳 `sizeof` 的输出，即足以测量任何对象。

#subsec("6.4.4", "MPI 3 的临时方案")

使用派生类型早就可以发送大消息：要发送包含 $10^(40)$ 个元素的*大数据类型*，可以：

- 创建一个包含 $10^(20)$ 个元素的连续类型；
- 发送该类型的 $10^(20)$ 个元素。

这通常有效，但并不完美。例如，`MPI_Get_elements` 返回发送的基本元素总数（而 `MPI_Get_count` 返回派生类型元素的数量）。由于它的输出参数是整数类型，无法存储正确的值。

MPI 3 标准通过引入 `MPI_Count` 数据类型的带 `_x` 扩展的新例程解决了这个问题，这些例程返回该类型的计数。

#notebox("MPI-4", [不再需要 x 例程], [鉴于“扩大化”的例程，这个方案不再需要，并且在 MPI 4.1 中已弃用。])

考虑一个例子。

分配超过 4GB 的缓冲区并不难：

```c
// vectorx.c
float *source=NULL,*target=NULL;
int mediumsize = 1<<30;
int nblocks = 8;
size_t datasize = (size_t)mediumsize * nblocks * sizeof(float);
if (procno==sender) {
  source = (float*) malloc(datasize);
```

我们利用发送派生类型元素的技巧：

```c
MPI_Datatype blocktype;
MPI_Type_contiguous(mediumsize,MPI_FLOAT,&blocktype);
MPI_Type_commit(&blocktype);
if (procno==sender) {
  MPI_Send(source,nblocks,blocktype,receiver,0,comm);
```

接收调用也使用同样的技巧，但现在保存状态参数，之后它会告诉我们发送了多少个基本类型元素：

```c
} else if (procno==receiver) {
  MPI_Status recv_status;
  MPI_Recv(target,nblocks,blocktype,sender,0,comm,
    &recv_status);
```

当我们查询缓冲区中有多少个基本元素时（记住，在接收调用中缓冲区长度是接收元素数的上界），需要一个大于整数的计数器。MPI 为此引入了类型 `MPI_Count`，以及返回这种计数的 `MPI_Get_elements_x` 等新例程：

```c
MPI_Count recv_count;
MPI_Get_elements_x(&recv_status,MPI_FLOAT,&recv_count);
```

#remark-box([计算一个用来分配的大数并不完全简单。

```c
// getx.c
int gig = 1<<30;
int nblocks = 8;
size_t big1 = gig * nblocks * sizeof(double);
size_t big2 = (size_t)1 * gig * nblocks * sizeof(double);
size_t big3 = (size_t) gig * nblocks * sizeof(double);
size_t big4 = gig * nblocks * (size_t) ( sizeof(double) );
size_t big5 = sizeof(double) * gig * nblocks;
;
```

输出为：

```text
size of size_t = 8
0 68719476736 68719476736 0 68719476736
```

显然，不仅运算从左向右进行，强制转换也是如此：只有存在一个 `size_t` 操作数时，子表达式才被转换为 `size_t`。])

上面我们实际上没有创建大于 2G 的数据类型；但如果这样做，可以用 `MPI_Type_get_extent_x` 和 `MPI_Type_get_true_extent_x` 查询其 extent。

#notebox("Python", [大数据], [
  由于 Python 的整数大小不受限制，不需要显式使用例程的 `x` 变体。在内部，`MPI.Status.Get_elements` 是基于 `MPI_Get_elements_x` 实现的。
])

#sec("6.5", "类型映射与类型匹配")

使用派生类型时，你已经看到发送者和接收者的类型不必相同。不过，在构造发送缓冲区和解包接收缓冲区时，缓冲区中相继的类型必须匹配。

发送和接收缓冲区中的类型还需要与底层体系结构的类型匹配，有两个例外：`MPI_PACKED` 和 `MPI_BYTE` 可以匹配任何底层类型。不过，这仍然不意味着只在发送者或接收者一方使用这些类型、另一方使用具体类型是个好主意。

#sec("6.6", "类型范围（extent）")

关于类型大小的相关问题，见第 6.2.5 节。

#subsec("6.6.1", "Extent 与真实 extent")

*数据类型 extent* 用 `MPI_Type_get_extent` 测量，严格来说是从类型的第一个数据项到最后一个数据项的距离，即包含类型中的间隙。它以字节为单位，因此输出参数类型是 `MPI_Aint`。

#figbox("6.8", image("../figures/img/extentvector.png", width: 82%), [向量数据类型的 extent。])

在下面的例子中（另见图 6.8），我们测量向量类型的 extent。注意 extent 不是步长乘以块数，因为那会计算一个“尾部间隙”。

```c
MPI_Aint lb,asize;
MPI_Type_vector(count,bs,stride,MPI_DOUBLE,&newtype);
MPI_Type_commit(&newtype);
MPI_Type_get_extent(newtype,&lb,&asize);
ASSERT( lb==0 );
ASSERT( asize==((count-1)*stride+bs)*sizeof(double) );
MPI_Type_free(&newtype);
```

类似地，用 `MPI_Type_get_extent` 可以计算由对齐问题在 `struct` 中引入的间隙。

```c
size_t size_of_struct = sizeof(struct object);
MPI_Aint typesize,typelb;
MPI_Type_get_extent(newstructuretype,&typelb,&typesize);
assert( typesize==size_of_struct );
```

结构类型的定义代码见第 6.3.7 节。

#remark-box([例程 `MPI_Type_get_extent` 取代了已弃用的函数 `MPI_Type_extent`、`MPI_Type_lb`、`MPI_Type_ub`。])

#figbox("6.9", image("../figures/img/subarraytrueextent.png", width: 82%), [子数组数据类型的真实下界与 extent。])

*子数组数据类型*不一定从缓冲区的第一个元素开始，因此 extent 夸大了实际涉及的数据量。事实上，下界为 0，而 extent 等于取子数组的那个块的大小。例程 `MPI_Type_get_true_extent` 返回下界（数据从哪里开始）以及从该点算起的 extent。如图 6.9 所示。

```c
// trueextent.c
int sender = 0, receiver = 1, the_other = 1-procno;
int sizes[2] = {4,6},subsizes[2] = {2,3},starts[2] = {1,2};
  MPI_Datatype subarraytype;
  MPI_Type_create_subarray
    (2,sizes,subsizes,starts,
     MPI_ORDER_C,MPI_DOUBLE,&subarraytype);
  MPI_Type_commit(&subarraytype);

  MPI_Aint true_lb,true_extent,extent;
   MPI_Type_get_true_extent
    (subarraytype,&true_lb,&true_extent);
  MPI_Aint
    comp_lb = sizeof(double) *
        ( starts[0]*sizes[1]+starts[1] ),
    comp_extent = sizeof(double) *
        ( sizes[1]-starts[1] // first row
          + starts[1]+subsizes[1] // last row
          + ( subsizes[0]>1 ? subsizes[0]-2 : 0 )*sizes[1] );
  ASSERT(true_lb==comp_lb);
  ASSERT(true_extent==comp_extent);
  MPI_Send(source,1,subarraytype,the_other,0,comm);
  MPI_Type_free(&subarraytype);
```

```text
In basic array of 192 bytes
find sub array of 48 bytes
Found lb=64, extent=72
Computing lb=64 extent=72
Non-true lb=0, extent=192, computed=192
Finished
received:  8.500  9.500 10.500 14.500 15.500 16.500
1,2
1,3
1,4
2,2
2,3
2,4
```

还有“大数据”例程 `MPI_Type_get_extent_x` 和 `MPI_Type_get_true_extent_x`，输出 `MPI_Count`。

#notebox("MPI-4", [Extent 结果作为 count], [
  C 例程 `MPI_Type_get_extent_c` 和 `MPI_Type_get_true_extent_c` 也输出 `MPI_Count`。
])

#subsec("6.6.2", "调整 extent")

类型的部分特征由它的下界和 extent（等价地，下界和上界）描述。相当神奇的是，你实际上可以改变它们来实现特殊效果。这用于：

- 收集/散发操作的某些情况；见第 6.6.2.2 节的例子。
- 缓冲区中派生数据项的数量大于 1 时；见第 6.6.2.1 节的例子。

解决方案所依赖的技术细节是：可以用 `MPI_Type_create_resized` “调整”类型的大小，给它一个不同的 extent，而不影响其中实际有多少数据。

可以把数据类型占用的空间（`真实 extent`）和 `extent` 描述如下。如果发送计数大于 1，或者散发某种数据类型：

1. 指针指向第一个数据项；然后
2. 对要发送的每个数据类型实例：
   1. 按数据类型描述发送数据；
   2. 指针按数据类型的 extent 前进。

（接收和收集的行为类似，只是数据方向相反。）

#subsec("6.6.2.1", "例 1")

到目前为止的派生类型例子中，发送计数总是 1。如果使用更大的计数会发生什么？

考虑一个向量类型，发送计数为 2：

```c
MPI_Type_vector( count,bs,stride,oldtype,&one_n_type );
MPI_Type_contiguous( 2,&one_n_type,&two_n_type );
```

与两倍大的向量类型对比：

```c
MPI_Type_vector( 2*count,bs,stride,oldtype,&two_n_type );
```

两者有区别，如图 6.10 所示：上面的图说明发送计数为 2 的结果，下面图说明期望的效果。

#figbox("6.10", image("../figures/img/extentpad.png", width: 82%), [两个向量的连续类型，在调整 extent 前后。])

为了说明如何通过调整 extent 解决这个问题，看一个具体例子，考虑从一个包含连续整数的缓冲区发送多个派生类型：

```c
// vectorpadsend.c
int count = 3, stride = 2, blocklength = 1, ntypes = 2;
  for (int i=0; i<max_elements; i++) sendbuffer[i] = i;
  MPI_Type_vector(count,blocklength,stride,MPI_INT,&stridetype);
  MPI_Type_commit(&stridetype);
  MPI_Send( sendbuffer,ntypes,stridetype, receiver,0, comm );
```

接收到一个连续缓冲区：

```c
MPI_Recv( recvbuffer,max_elements,MPI_INT, sender,0, comm,&status );
int count; MPI_Get_count(&status,MPI_INT,&count);
printf("Receive %d elements:",count);
for (int i=0; i<count; i++) printf(" %d",recvbuffer[i]);
printf("\n");
```

输出为：

```text
Receive 6 elements: 0 2 4 5 7 9
```

接着调整类型大小，把间隙加在末尾。如图 6.10 所示。

调整类型大小看起来像：

```c
MPI_Type_get_extent(stridetype,&l,&e);
printf("Stride type l=%ld e=%ld\n",l,e);
e += ( stride-blocklength) * sizeof(int);
MPI_Type_create_resized(stridetype,l,e,&paddedtype);
MPI_Type_get_extent(paddedtype,&l,&e);
printf("Padded type l=%ld e=%ld\n",l,e);
MPI_Type_commit(&paddedtype);
MPI_Send( sendbuffer,ntypes,paddedtype, receiver,0, comm );
```

输出（包括查询 extent）：

```text
Strided type l=0 e=20
Padded  type l=0 e=24
Receive 6 elements: 0 2 4 6 8 10
```

关于 extent 例程有两点说明：

1. 下界和 extent 参数类型是 `MPI_Aint`，意味着以字节为单位；
2. 下界通常保持不变；本书没有改变它的例子。

#subsec("6.6.2.2", "例 2")

另一个例子：重访习题 6.4（和图 6.5），每个进程创建一个整数缓冲区，将在收集调用中交错排列。带步长的数据是逐个事务发送的。能否在一次收集或散发调用中处理所有这些交错的包？

问题在于，MPI 在散发中使用发送类型的 extent，在收集使用接收类型的 extent：如果该类型从第一个到最后一个元素占 20 字节，那么在散发中数据将间隔 20 字节读出，在收集中间隔 20 字节写入。这忽略了类型中的“间隙”！（见习题 6.4。）

```c
int *mydata = (int*) malloc( localsize*sizeof(int) );
for (int i=0; i<localsize; i++)
  mydata[i] = i*nprocs+procno;
MPI_Gather( mydata,localsize,MPI_INT,
    /* rest to be determined */ );
```

普通的收集调用当然不会交错，而是把数据首尾相接：

```c
MPI_Gather( mydata,localsize,MPI_INT,
            gathered,localsize,MPI_INT, // abutting
            root,comm );
```

```text
gather 4 elements from 3 procs:
 0 3 6 9 1 4 7 10 2 5 8 11
```

#figbox("6.11", image("../figures/img/stridegather.png", width: 82%), [收集带步长类型的放置位置。])

使用带步长的类型仍然把数据首尾相接，但现在收集缓冲区中出现未写入的间隙：

```c
MPI_Gather( mydata,localsize,MPI_INT,
            gathered,1,stridetype, // abut with gaps
            root,comm );
```

如图 6.11 所示。示例输出可能是：

```text
 0 1879048192 1100361260 3 3 0 6 0 0 9 1 198654
```

#figbox("6.12", image("../figures/img/stride-extent.png", width: 82%), [调整 extent 后的交错收集。])

技巧是用 `MPI_Type_create_resized` 让类型的 extent 只有一个 int 长：

```c
// interleavegather.c
MPI_Datatype interleavetype;
MPI_Type_create_resized(stridetype,0,sizeof(int),&interleavetype);
MPI_Type_commit(&interleavetype);
MPI_Gather( mydata,localsize,MPI_INT,
	      gathered,1,interleavetype, // shrunk extent
	      root,comm );
```

现在数据以相同步长写入，但起始点等于缩小后的 extent：

```text
 0 1 2 3 4 5 6 7 8 9 10 11
```

如图 6.12 所示。

#notebox("Fortran", [Extent 作为 Aint], [
  下界和 extent 参数类型是 `Integer(kind=MPI_Address_kind)`：

  ```fortran
!! stridescatter.F90
  integer(kind=MPI_Address_kind) :: l,e
     call MPI_Type_get_extent(scattertype,l,e)
     e = c_sizeof(i)
     call MPI_Type_create_resized(scattertype,l,e,interleavetype)
     call MPI_Type_commit(interleavetype)
```
])

#exercise-box("6.7", [
  重写习题 6.4，使用收集而不是逐条消息。
])

#notebox("MPL", [Extent 调整], [
  调整数据类型大小并不产生新类型，而是原地调整：

  ```c
void layout::resize(ssize_t lb, ssize_t extent);
```
])

#subsec("6.6.2.3", "例：动态向量")

在向量类型中必须显式指定有多少块，这会不会（稍微）让你困扰？如果能创建一个“带填充的块”，然后发送任意多个，那就好了。

其实可以通过调整类型大小引入这种填充，使它稍微变大：

```c
// stridestretch.c
MPI_Datatype oneblock;
MPI_Type_vector(1,1,stride,MPI_DOUBLE,&oneblock);
MPI_Type_commit(&oneblock);
MPI_Aint block_lb,block_x;
MPI_Type_get_extent(oneblock,&block_lb,&block_x);
printf("One block has extent: %ld\n",block_x);

MPI_Datatype paddedblock;
MPI_Type_create_resized(oneblock,0,stride*sizeof(double),&paddedblock);
MPI_Type_commit(&paddedblock);
MPI_Type_get_extent(paddedblock,&block_lb,&block_x);
printf("Padded block has extent: %ld\n",block_x);

// now send a bunch of these padded blocks
MPI_Send(source,count,paddedblock,the_other,0,comm);
```

这个问题还有第二种解决方案：使用结构类型。它不使用调整大小，而是指示一个位移到达结构末尾，即在该位移处放置一个 `MPI_UB` 类型：

```c
int blens[2]; MPI_Aint displs[2];
MPI_Datatype types[2], paddedblock;
blens[0] = 1; blens[1] = 1;
displs[0] = 0; displs[1] = 2 * sizeof(double);
types[0] = MPI_DOUBLE; types[1] = MPI_UB;
MPI_Type_struct(2, blens, displs, types, &paddedblock);
MPI_Type_commit(&paddedblock);
MPI_Status recv_status;
MPI_Recv(target,count,paddedblock,the_other,0,comm,&recv_status);
```

#subsec("6.6.2.4", "例：转置")

转置数据是 FFT 等操作的重要组成部分。我们分步展开。参见图 6.13。

#figbox("6.13", image("../figures/img/transposetype.png", width: 82%), [转置一维分布数组。])

源数据可以描述为如下向量类型：

- 有 $b$ 个块；
- 每块大小为 $b$；
- 块之间按数组的全局 $i$ 大小间隔。

```c
## transposeblock.py
MPI_Datatype sourceblock;
MPI_Type_vector( blocksize_j,blocksize_i,isize,MPI_INT,&sourceblock);
MPI_Type_commit( &sourceblock);
```

目标类型更难描述。首先注意，源类型中的每个连续块可以描述为向量类型：

- $b$ 个块；
- 每块大小为 1；
- 以矩阵的全局 $j$ 大小为步长。

```c
MPI_Datatype targetcolumn;
MPI_Type_vector( blocksize_i,1,jsize, MPI_INT,&targetcolumn);
MPI_Type_commit( &targetcolumn );
```

对于接收进程上的完整类型，现在需要把 $b$ 条这样的线打包在一起。

#exercise-box("6.8", [
  完成代码。

  - `targetcolumn` 类型的 extent 是多少？
  - 各块第一个元素的间距是多少？因此应如何调整 `targetcolumn` 类型的大小？
])

#sec("6.7", "重建类型")

可以从数据类型找出它是如何构造的。这使用例程 `MPI_Type_get_envelope` 和 `MPI_Type_get_contents`。前者返回组合器（取值如 `MPI_COMBINER_VECTOR`）和参数个数；后者用于取出实际参数。

#sec("6.8", "打包")

派生数据类型的原因之一是处理不连续数据。在较早的通信库中，这只能通过把数据从其原始容器打包到缓冲区，并在接收端解包到目标数据结构来实现。

MPI 提供了这种打包设施，部分是为了与这类库兼容，也出于灵活性。与原子地传输数据的派生类型不同，打包例程把数据顺序加入缓冲区，解包则顺序取出。

这意味着，可以先打包一个整数，说明剩余打包消息中有多少个浮点数；相应地，解包例程可以先检查第一个整数，再据此解包正确数量的浮点数。

MPI 提供：

- `MPI_Pack` 命令把数据加入发送缓冲区；
- `MPI_Unpack` 命令从接收缓冲区取出数据；
- 缓冲区以 `MPI_PACKED` 数据类型发送。

用 `MPI_Pack` 可以一次一个地把数据元素加入缓冲区。`position` 参数每次由打包例程更新。

反过来，`MPI_Unpack` 一次从缓冲区取出一个元素。需要指定 MPI 数据类型。

打包缓冲区用 `MPI_PACKED` 数据类型发送或接收。发送例程用 `position` 参数指定发送多少数据，但接收例程事先不知道这个值，因此必须指定一个上界。

```c
if (procno==sender) {
  position = 0;
  MPI_Pack(&nsends,1,MPI_INT,
           buffer,buflen,&position,comm);
  for (int i=0; i<nsends; i++) {
    double value = rand()/(double)RAND_MAX;
    printf("[%d] pack %e\n",procno,value);
    MPI_Pack(&value,1,MPI_DOUBLE,
             buffer,buflen,&position,comm);
  }
  MPI_Pack(&nsends,1,MPI_INT,
           buffer,buflen,&position,comm);
  MPI_Send(buffer,position,MPI_PACKED,other,0,comm);
} else if (procno==receiver) {
  int irecv_value;
  double xrecv_value;
  MPI_Recv(buffer,buflen,MPI_PACKED,other,0,
           comm,MPI_STATUS_IGNORE);
  position = 0;
  MPI_Unpack(buffer,buflen,&position,
             &nsends,1,MPI_INT,comm);
  for (int i=0; i<nsends; i++) {
    MPI_Unpack(buffer,buflen,
               &position,&xrecv_value,1,MPI_DOUBLE,comm);
    printf("[%d] unpack %e\n",procno,xrecv_value);
  }
  MPI_Unpack(buffer,buflen,&position,
             &irecv_value,1,MPI_INT,comm);
  ASSERT(irecv_value==nsends);
}
```

```text
[0] pack 8.401877e-01
[0] pack 3.943829e-01
[0] pack 7.830992e-01
[0] pack 7.984400e-01
[0] pack 9.116474e-01
[0] pack 1.975514e-01
```

可以用 `MPI_Pack_size` 预先计算所需缓冲区大小。

```c
// pack.c
for (int i=1; i<=4; i++) {
  MPI_Pack_size(i,MPI_CHAR,comm,&s);
  printf("%d chars: %d\n",i,s);
}
for (int i=1; i<=4; i++) {
  MPI_Pack_size(i,MPI_UNSIGNED_SHORT,comm,&s);
  printf("%d unsigned shorts: %d\n",i,s);
}
for (int i=1; i<=4; i++) {
  MPI_Pack_size(i,MPI_INT,comm,&s);
  printf("%d ints: %d\n",i,s);
}
```

```text
1 chars: 1
2 chars: 2
3 chars: 3
4 chars: 4
1 unsigned shorts: 2
2 unsigned shorts: 4
3 unsigned shorts: 6
4 unsigned shorts: 8
1 ints: 4
2 ints: 8
3 ints: 12
4 ints: 16
```

#exercise-box("6.9", [
  假设有一个“结构体数组”：

  ```c
struct aos {
  int length;
  double *reals;
  double *imags;
};
```

  其中数组动态创建。编写代码发送和接收这个结构。
])

#sec("6.9", "复习题")

对于所有判断题，如果回答“错误”，请给出一行理由。

1. 给出两个 MPI 派生数据类型的例子。描述它们用到哪些参数？
2. 给出一个实际例子：发送者使用一种类型发送，而接收者在对应接收调用中使用另一种类型。指出涉及的类型。
3. 仅 Fortran。判断正误：
   - 发送和接收缓冲区数组中的数组下标可以不同；
   - 允许发送数组段；
   - 发送多维数组前需要把它 `Reshape` 成线性形状；
   - 可分配数组在设定维数并分配后，用作发送缓冲区时 MPI 把它当作普通静态数组处理；
   - 可分配数组用作接收缓冲区时会被分配：它会被填入传入的数据。
4. 仅 Fortran：如果想用可分配数组作为接收缓冲区，但它尚未分配，而且不知道传入数据的大小，该如何处理？
