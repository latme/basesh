# bash基本语法

## 函数

> 参考：https://www.runoob.com/linux/linux-shell-func.html

### 函数定义

```sh
[function] funname [()]
{
    action
    [return int]
}
```

参数 | 说明
-----|----
`$0` | 执行文件名
`$1` | 第一个参数
`$*` | 以一个单字符串显示所有向脚本传递的参数。<br>如"$*"用「"」括起来的情况、以"$1 $2 … $n"的形式输出所有参数。
`$@` | 与`$*`相同，但是使用时加引号，并在引号中返回每个参数。<br>如"$@"用「"」括起来的情况、以"$1" "$2" … "$n" 的形式输出所有参数。
`$#` | 传递到脚本的参数个数
`$$` | 脚本运行的当前进程ID号
`$!` | 后台运行的最后一个进程的ID号
`$-` | 显示Shell使用的当前选项，与set命令功能相同。
`$?` | 显示最后命令的退出状态。0表示没有错误，其他任何值表明有错误。

### 函数引用

```sh
funcname [arg1, ...]
```

### 函数示例

```sh
demofunc()
{
    echo \$#: $#
    echo \$0: $0
    echo \$1: $1
    echo \$2: $2
    echo \$3: $3

    for arg in "$@"; do
        echo \$@: $arg
    done

    for arg in $*; do
        echo \$*: $arg
    done

    return $#
}

demofunc 1 "arg2" "arg 3"
echo retval: $?
```

输出结果如下：
```
$#: 3
$0: ./shell_arg.sh
$1: 1
$2: arg2
$3: arg 3

$@: 1
$@: arg2
$@: arg 3

$*: 1
$*: arg2
$*: arg
$*: 3

retval: 3
```

## 数组

> 参考：https://www.runoob.com/linux/linux-shell-array.html

shell数组，只支持一维数组（不支持多维数组），初始化时不需要定义数组大小

### 数组定义

```sh
# shell 数组用括号来表示，元素用"空格"符号分割开，语法格式如下：
array_name=(value0 value1 value2 ...)

# 也可以使用下标来定义数组:
array_name[0]=value0
array_name[1]=value1
array_name[2]=value2
```

### 数组元素引用

```sh
# 获取数组元素值的一般格式是：
${array_name[index]}

# 获取数组所有元素值：
${array_name[*]}
${array_name[@]}
```

### 数组的长度

```sh
# 获取数组长度的方法与获取字符串长度的方法相同
# 以下两种方法结果完全相同：
${#array_name[*]}
${#array_name[@]}
```

### 数组索引列表

```sh
# 获取数组索引列表，n个参数的结果为(0, 1, 2, .., n-1)
${!array_name[*]}
${!array_name[@]}
```

### 数组示例

```sh
# 定义数组
users=(usr1 usr2 usr3 "usr x")

# 遍历数组
# 推荐写法（使用数组索引列表）
echo \${!users[@]} is ${!users[@]}
for idx in ${!users[@]}; do
    echo !@$idx: ${users[$idx]}
done

# 一般写法（使用数组长度）
echo \${#users[@]} is ${#users[@]}
for idx in $(seq 0 1 $((${#users[@]} - 1))); do
    echo @$idx: ${users[$idx]}
done

echo \${#users[*]} is ${#users[*]}
for idx in $(seq 0 1 $((${#users[*]} - 1))); do
    echo *$idx: ${users[$idx]}
done

# 不推荐写法（使用数组所有元素）：数组元素包含空格时出错
echo \${#users[@]} is ${#users[@]}
for user in ${users[@]}; do
    echo @: $user
done

echo \${#users[*]} is ${#users[*]}
for user in ${users[*]}; do
    echo *: $user
done
```

输出结果如下：
```
# 推荐写法（使用数组索引列表）
${!users[@]} is 0 1 2 3
!@0: usr1
!@1: usr2
!@2: usr3
!@3: usr x

# 一般写法（使用数组长度）
${#users[@]} is 4
@0: usr1
@1: usr2
@2: usr3
@3: usr x

${#users[*]} is 4
*0: usr1
*1: usr2
*2: usr3
*3: usr x

# 不推荐写法（使用数组所有元素）：带空格的参数，被拆为多个参数。
${#users[@]} is 4
usr1
usr2
usr3
usr
x

${#users[*]} is 4
usr1
usr2
usr3
usr
x
```

## 括号

参考：https://www.runoob.com/w3cnote/linux-shell-brackets-features.html


### 小括号

**单小括号()，$(x)等同于`x`**

- 命令组：新建一个进程顺序执行括号中的命令，命令之间用分号分开。部分shell返回括号内命令的标准输出。
- 定义数组：例如 array_name=(a b c d)

**双小括号(())，$((x))等同于`expr x`**

- ((exp))结构扩展并计算一个算术表达式的值，双括号中的变量可以不使用$符号前缀。括号内多个表达式用逗号分开。


### 中括号

**单中括号[]**

- shell内部命令：[与test等同。例如 if [ -d ~/xx ]; then
- 字符范围：例如 [a-f0-9]
- 数组索引：例如 array_name[0]

**双中括号[[]]**

- shell关键字：相比[]，[[]]内的字符都不会发生文件名扩展或单词分隔，但是会发生参数扩展和命令替换（例如 $(ls)）。
- 作为判断结构：相比[]，能够防止许多逻辑错误。可用&&, ||, <, >等，例如 if [[ $a != 1 && $a != 2 ]]，等效于if [ $a -ne 1 ] && [ $a != 2 ]，或者if [ $a -ne 1 -a $a != 2 ]

### 大括号

**单大括号{}**

1. 常规用法
- 大括号扩展：将对大括号中的文件名做扩展，大括号中不允许有空白。
            以逗号分隔文件列表进行拓展，例如 touch {a,b}.txt等同于touch a.txt b.txt
            以点点分隔文件列表进行拓展，例如 touch {a..c}.txt等同于touch a.txt b.txt c.txt

- 代码块（内部组）：与小括号不同的是，不会新建一个进程执行括号内的命令。且第一调命令前必须有空格，最后一条命令后必须有分号。

2. 四种特殊的替换结构
`${var:-string}` 如果var非空 结果为var；为空 结果为string；
`${var:=string}` 如果var非空 结果为var；为空 结果为string，且var赋值为string；
`${var:?string}` 如果var非空 结果为var；为空 把string输出到stderr，并从退出脚本；
`${var:+string}` 如果var非空 结果为string；为空 结果为空；

3. 四种模式匹配替换结构。例如 var=testcase
`${var%pattern}`  去掉var中右边最短的匹配模式，`${var%s*e}`结果为testca
`${var%%pattern}` 去掉var中右边最长的匹配模式，`${var%%s*e}`结果为te
`${var#pattern}`  去掉var中左边最短的匹配模式，`${var#*s}`结果为tcase
`${var##pattern}` 去掉var中左边最长的匹配模式，`${var##*s}`结果为e

4. 字符串提取和替换
`${#var}`                   获取字符串的长度
`${var:num}`                提取第num个字符到末尾的字符。num为正，从左边0处开始；num为负，从右边开始提取，但必须空格分开或括号包围。
`${var:num1:num2}`          从num1位置开始，提取num2个字符，不能为负数。
`${var/pattern1/pattern2}`  把第一个匹配的pattern1替换为pattern2
`${var//pattern1/pattern2}` 把所有匹配的pattern1替换为pattern2
`${var/#pattern1/pattern2}` 把头部匹配的pattern1替换为pattern2
`${var/%pattern1/pattern2}` 把尾部匹配的pattern1替换为pattern2

5. 匹配变量
`${!var_prefix*}`           匹配所有以var_prefix为前缀的变量；
`${!var_prefix@}`           同上；
示例：
skillAA='AA'
skillBB='BB'
testAA='test'
`${!skill*}`或`${!skill@}`的结果为：skillAA skillBB

## 运算符
参考：https://www.runoob.com/linux/linux-shell-basic-operators.html

bash支持的运算符类型：
- 算数运算符
- 关系运算符
- 布尔运算符（对等于C语言逻辑运算符）
- 字符串运算符
- 文件测试运算符


### 算术运算符

下表列出了常用的算术运算符，假定变量 a 为 10，变量 b 为 20：

运算符 | 含义 | 示例
------|------|-----
`+`     | 加法 | `expr $a + $b` 结果为 30。
`-`     | 减法 | `expr $a - $b` 结果为 -10。
`*`     | 乘法 | `expr $a \* $b` 结果为  200。
`/`     | 除法 | `expr $b / $a` 结果为 2。
`%`     | 取余 | `expr $b % $a` 结果为 0。
`=`   | 赋值 | a=$b 将把变量 b 的值赋给 a。
`==`    | 相等。用于比较两个数字，相同则返回 true。 | [ $a == $b ] 返回 false。
`!=`    | 不相等。用于比较两个数字，不相同则返回 true。 | [ $a != $b ] 返回 true。

### 字符串运算符

下表列出了常用的字符串运算符，假定变量 a 为 "abc"，变量 b 为 "efg"：

运算符 | 含义 | 示例
------|------|-----
`=`   | 检测两个字符串是否相等，相等返回 true。      | [ $a = $b ] 返回 false。
`!=` | 检测两个字符串是否相等，不相等返回 true。     | [ $a != $b ] 返回 true。
`-z` | 检测字符串长度是否为0，为0返回 true。         | [ -z $a ] 返回 false。
`-n` | 检测字符串长度是否不为 0，不为 0 返回 true。  | [ -n "$a" ] 返回 true。
`$`  | 检测字符串是否为空，不为空返回 true。         | [ $a ] 返回 true。

### 布尔运算符

下表列出了常用的布尔运算符，假定变量 a 为 10，变量 b 为 20：

运算符 | 含义 | 示例
------|------|-----
`!`   | 非运算，表达式为 true 则返回 false，否则返回 true。 | [ ! false ] 返回 true。
`-o` | 或运算，有一个表达式为 true 则返回 true。           | [ $a -lt 20 -o $b -gt 100 ] 返回 true。
`-a` | 与运算，两个表达式都为 true 才返回 true。           | [ $a -lt 20 -a $b -gt 100 ] 返回 false。

### 关系运算符

注：关系运算符只支持数字，不支持字符串，除非字符串的值是数字。

下表列出了常用的关系运算符，假定变量 a 为 10，变量 b 为 20：

运算符 | 含义 | 示例
------|------|-----
`-eq` | 检测两个数是否相等，相等返回 true。                  | [ $a -eq $b ] 返回 false。
`-ne` | 检测两个数是否不相等，不相等返回 true。               | [ $a -ne $b ] 返回 true。
`-gt` | 检测左边的数是否大于右边的，如果是，则返回 true。     | [ $a -gt $b ] 返回 false。
`-lt` | 检测左边的数是否小于右边的，如果是，则返回 true。     | [ $a -lt $b ] 返回 true。
`-ge` | 检测左边的数是否大于等于右边的，如果是，则返回 true。 | [ $a -ge $b ] 返回 false。
`-le` | 检测左边的数是否小于等于右边的，如果是，则返回 true。 | [ $a -le $b ] 返回 true。

### 文件测试运算符

文件测试运算符用于检测 Unix 文件的各种属性。属性检测描述如下：

运算符 | 含义 | 示例
------|------|-----
`-f file` | 检测文件是否是普通文件    | [ -f $file ] 返回 true
`-d file` | 检测文件是否是目录文件    | [ -d $file ] 返回 false
`-b file` | 检测文件是否是块设备文件
`-c file` | 检测文件是否是字符设备文件
`-L file` | 检测文件是否是符号链接文件
`-S file` | 检测文件是否是套接字文件
`-p file` | 检测文件是否是有名管道文件
`-r file` | 检测文件是否可读
`-w file` | 检测文件是否可写
`-x file` | 检测文件是否可执行
`-e file` | 检测文件是否存在（包括目录）
`-s file` | 检测文件是否非空（文件大小大于0）
`-u file` | 检测文件是否设置了SUID位
`-g file` | 检测文件是否设置了SGID位
`-k file` | 检测文件是否设置了粘着位(Sticky Bit)

## 循环

`break`和`continue`可用于for/while/until循环控制。

### while循环定义

while循环，直到条件为false时停止

```sh
while condition
do
    command
done
```

### until循环定义
until循环，直至条件为 true 时停止

```sh
until condition
do
    command
done
```

### for循环定义

```sh
# C语言风格：
for((初始化语句; 判断条件; 自增或自减))
do
    statements
done

# Python语言风格：
for variable in value_list
do
    statements
done

# value_list形式：
# 1. 直接给出具体值，多个值之间以空格分隔。例如 1 2 3 4、"abc" "123" "efg"
# 2. 给出取值范围：{start..end}
# 3. 使用命令执行结果。例如 $(seq 0 1 10), $(ls)

# shell for用法，以下三种循环结果完全一致：
for ((i=0; i<=10; i++));

for i in $(seq 0 1 10);    # 0为最小值，1为间隔，100为结束值
for i in $(seq 0   10);    # 等同于$(seq 0 1 10);
for i in $(seq     10);    # 等同于$(seq 1 1 10);

for i in {0..10};          # 起始和结束值必须是常数
```

### for循环示例

```sh
# C语言风格
for((i=0; i<=4; i++)); do
    echo '(()): '$i
done

# python风格：seq命令序列
for i in $(seq 0 1 4); do
    echo 'in seq: '$i
done

# python风格：常数范围
for i in {0..4}; do
    echo 'in {}: '$i
done
```

输出结果如下：
```
# C语言风格
(()): 0
(()): 1
(()): 2
(()): 3
(()): 4

# python风格：seq命令序列
in seq: 0
in seq: 1
in seq: 2
in seq: 3
in seq: 4

# python风格：常数范围
in {}: 0
in {}: 1
in {}: 2
in {}: 3
in {}: 4
```

## 条件控制

### if条件

```sh
if condition; then
    command1
elif condition2; then
    command2
else
    command3
fi
```

### case语句

```sh
case val in
pattern1)
    command1
    ;;
pattern2）
    command2
    ;;
*)
    command3
    ;;
esac
```

## 用户输入

### 获取用户输入

```sh
# -e选项使用Readline获取行，以支持退格键修改输入内容
# -p选项输出提示信息，提示信息不会加入到输入内容
# -i选项输出提示信息，且提示信息会加入到输入内容
# -s选项不显示输入内容
# -a选项指定变量是数组
# 默认会忽略输入内容前后的空白
read -e var
read -ep  "select a function: " var
read -sep "input your password: " var

read -ep  "options: " -a var
for v in "$var"; do
    echo "$v"
done
```

## 输出控制

### 输出转义字符

```sh
echo [SHORT-OPTION]... [STRING]...

-n     do not output the trailing newline
-e     enable  interpretation of backslash escapes
-E     disable interpretation of backslash escapes (default)

If -e is in effect, the following sequences are recognized:
\\           backslash
\a  \x07     alert (BEL)
\b  \x7f     backspace
\c           produce no further output
\e  \x1b     escape
\f  \x0c     form feed
\n  \x0a     new line
\r  \x0d     carriage return
\t  \x09     horizontal tab
\v \x0b     vertical tab
\0NNN        byte with octal value NNN (1 to 3 digits)
\xHH         byte with hexadecimal value HH (1 to 2 digits)
```

### 输出字体格式和颜色

- `\e[`      开始转义序列，m 终止转义序列。
- `\e[XXXm`  XXX定义属性，多个属性用分号间隔，无顺序要求。

```sh
值  格式
----------
0   默认
1 粗体
4 下划线
5 闪烁
7 反色

前景 背景 颜色 （前景色即字体颜色）
----------------------------------
30   40   黑色Black
31   41   红色Red
32   42   绿色Green
33   43   黄色Yellow
34   44   蓝色Blue
35   45   紫红色Magenta
36   46   青色Cyan
37   47   白色White
```

### 常用颜色常量定义

```sh
CRST='\e[0m'
CBLA='\e[30m'
CRED='\e[31m'
CGRN='\e[32m'
CYEL='\e[33m'
CBLU='\e[34m'
CMAG='\e[35m'
CCYA='\e[36m'
CWHI='\e[37m'
echo -e "$CRED红色$CYEL黄色$CBLU蓝色$CRST默认"
```

### 输出字体格式和颜色遍历代码

```sh
for STYLE in 0 1 4 5 7; do
    for FG in 30 31 32 33 34 35 36 37; do
    for BG in 40 41 42 43 44 45 46 47; do
        CTRL="\033[${STYLE};${FG};${BG}m"
        echo -en "${CTRL}"
        echo -n "${STYLE};${FG};${BG}"
        echo -en "\033[0m"
    done
    echo
    done
    echo
done

# Reset
echo -e "\033[0m"
```

# 常用代码片段

## 日期时间

### 获取日期时间

```sh
# 19901231
echo $(date "+%Y%m%d")

# 19901231_235859
echo $(date "+%Y%m%d_%H%M%S")


# 1990/12/31 23:58:59
echo $(date "+%Y/%m/%d %H:%M:%S")

# 1990#07.1
echo $(date "+%Y#%U.%w")
```

### 日期时间格式字符定义

格式字符 | 定义
--------|---------
 `%Y`   | year
 `%m`   | month (01..12)
 `%d`   | day of month (e.g., 01)
 `%H`   | hour (00..23)
 `%M`   | minute (00..59)
 `%S`   | second (00..60)
 `%N`   | nanoseconds (000000000..999999999)
|
 `%w`   |day of week (0..6); 0 is Sunday
 `%U`   |week number of year, with Sunday as first day of week (00..53)
 `%u`   |day of week (1..7); 1 is Monday
 `%W`   |week number of year, with Monday as first day of week (00..53)`
 |
 `%b`   |locale's abbreviated month name (e.g., Jan)
 `%a`   |locale's abbreviated weekday name (e.g., Sun)
 `%B`   |locale's full month name (e.g., January)
 `%A`   |locale's full weekday name (e.g., Sunday)`
 |
 `%j`   |day of year (001..366)
 `%q`   |quarter of year (1..4)
 `%T`   |time; same as %H:%M:%S
 `%s`   |seconds since 1970-01-01 00:00:00 UTC

## 文件目录

### 获取脚本所在目录

```sh
SELF_DIR=$(dirname $(realpath $0))
SELF_DIR=$(cd $(dirname $0); pwd)
```

### 遍历目录

```sh
# 遍历普通目录（子文件或目录名不带空格）
filelist=$(ls -A .)
for file in $filelist; do
    echo \"$file\"
done


# 遍历特殊目录（子文件或目录名带空格）
# 因为输入默认分隔符IFS默认为空格、制表符、换行符，带空格的文件名会被当作多个文件。
ian@LAPTOP:~$ set | grep ^IFS
IFS=$' \t\n'

# 方法一：临时修改IFS
# 在遍历时，临时修改IFS为换行符。
oldIFS=$IFS
IFS=$'\n'
filelist=$(ls -A .)
for file in $filelist; do
    echo "file:\"$file\""
done
IFS=$oldIFS

# 方法二：临时替换空格为其他不可能出现的字符，使用的时候再替换回空格
filelist=$(ls -A . | tr ' ' '|')
for f in $filelist; do
    file=${f//|/ }
    echo "file:\"$f -> $file\""
done
```
