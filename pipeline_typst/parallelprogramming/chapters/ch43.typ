#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(43, "Python 多进程", "Python multiprocessing")

Python 有多进程工具箱。它是依赖子进程而非线程的并行处理库。

== 软件与硬件

`multiprocessing` 工具箱自己做硬件检测；它使用单节点，以及系统告知的核心数。

```python
## pool.py
nprocs = mp.cpu_count()
print(f"I detect {nprocs} cores")
```

== 进程

进程是执行 Python 函数的对象：

```python
## quicksort.py
import multiprocessing as mp
import random
import os

def quicksort( numbers ) :
    if len(numbers)==1:
        return numbers
    else:
        median = numbers[0]
        left  = [ i for i in numbers if i<median ]
        right = [ i for i in numbers if i>=median ]
        with mp.Pool(2) as pool:
            [sortleft,sortright] = pool.map( quicksort,[left,right] )
        return sortleft.append( sortright )

if __name__ == '__main__':
    numbers = [ random.randint(1,50) for i in range(32) ]
    process = mp.Process(target=quicksort,args=[numbers])
    process.start()
    process.join()
```

创建进程不会启动它：用 `start` 函数启动。直到对其调用 `join` 函数才保证进程执行：

```python
if __name__ == '__main__':
    for p in processes:
        p.start()
    for p in processes:
        p.join()
```

通过让 start 和 join 调用不像循环中那么规则，可以产生任意复杂的代码。

=== 参数

可以用 `args` 关键字向进程函数传参。它接受参数列表（或元组），导致单参数语法有点奇怪：

```c
proc = Process(target=print_func, args=(name,))
```

=== 进程细节

注意对 `__main__` 的测试：启动的进程会读取当前文件以执行指定函数。没有该子句，导入会先执行更多进程启动调用，然后才到函数执行。

进程有名字，可通过 `current_process().name` 获取。默认是 `Process-5` 之类，但可以指定自定义名字：

```c
Process(name="Your name here")
```

进程的目标函数可以用 `current_process` 函数获取该进程。

当然也可以查询 `os.getpid()`，但那里没有更多能力。

```python
def say_name(iproc):
    print(f"Process {os.getpid()} has name: {mp.current_process().name}")
if __name__ == '__main__':
    processes = [ mp.Process(target=say_name,name=f"proc{iproc}",args=[iproc])
                  for iproc in range(nprocs) ]
```

== 进程池与映射

通常希望若干进程应用到若干参数，例如参数扫描。为此创建 `Pool` 对象并调用 `map` 方法：

```python
pool = mp.Pool( nprocs )
results = pool.map( print_value,range(1,2*nprocs) )
```

注意这也是从进程获得返回值的最简单方式，而直接用 `Process` 对象无法做到。其他方法是使用共享对象，或 `Queue` 或 `Pipe` 对象中的对象；见下文。

== 共享数据

处理共享数据的最佳方式是创建 `Value` 或 `Array` 对象，它们配备锁以安全更新。

```python
pi = mp.Value('d')
pi.value = 0
```

例如可以通过如下随机计算 $pi$：

+ 在 $[0,1)^2$ 中生成随机点；
+ 记录有多少落入单位圆；
+ 随后 $pi$ 是圆内点数与总点数之比的 4 倍。

```python
## pi.py
def calc_pi1(pi,n):
    for i in range(n):
        x = random.random()
        y = random.random()
        with pi.get_lock():
            if x*x+y*y<1:
                pi.value += 1.
```

#exercise-box("43.1", [
能找到改进此计算速度的方法吗？
])

=== 管道

管道对象类型 `Pipe` 对应旧并行编程系统中的 channel：一个 FIFO 对象，一个进程可放入项，另一个进程可取出。然而管道不关联到特定配对：创建管道得到入口和出口：

```python
q_entrance,q_exit = mp.Pipe()
```

它们可以传给任何进程：

```python
producer1 = mp.Process(target=add_to_pipe,args=([1,q_entrance]))
producer2 = mp.Process(target=add_to_pipe,args=([2,q_entrance]))
printer = mp.Process(target=print_from_pipe,args=(q_exit,))
```

进程随后可用 `send` 和 `recv` 命令放入和取出项。

```python
## pipemulti.py
def add_to_pipe(v,q):
    for i in range(10):
        print(f"put {v}")
        q.send(v)
        time.sleep(1)
    q.send("END")
```
```python
def print_from_pipe(q):
    ends = 0
    while True:
        v = q.recv()
        print(f"Got: {v}")
        if v=="END":
            ends += 1
        if ends==2:
            break
    print("pipe is empty")
```

=== 队列
