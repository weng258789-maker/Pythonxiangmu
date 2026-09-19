
# from pack_01 import  register
# register.register()
#闭包条件：1.函数嵌套 2.内层函数使用外层函数的局部变量 3.外层函数返回值是内层函数
# def outer():
#     n=10
#     def inner():
#         print(n)
#     return inner

# print(outer())#返回内函数的地址

#outer()()#第一种调用内涵数的方法
# otr=outer()#第二种
# otr()

# def outer(m):
#     n=10
#     def inner(o):
#         print("计算结果:",m+n+o)
#     return inner
# ot=outer(20)
# ot(50)

#修饰器：不修改源程序或函数代码，不改变原来的调用方式
#作用：不修改的情况下添加新功能
#本质闭包函数

#标准版
# def send():
#     print("发送消息")
#
# def outer(fn):
#     def inner():
#         fn()
#     return inner
# print(outer(send))
# outer(send)()#也等于 ot=outer(send) ot()

#语法糖
#格式：@装饰器名称
# def outer(fn):
#     def inner():
#         print("登录")
#         fn()
#     return inner
# @outer
# def send():
#      print("发送消息")
# send()

#被装饰的函数有参数
# def outer(fn):
#     def inner(name):#name是内函数的形参
#         print(f"{name}是inner函数中的形参")
#         fn(name)
#     return inner
#
# @outer
# def func(name):
#     print("被装饰的函数")
# func('aaaa')

#被装饰函数有可变参数*args **kwargs
#被装饰的函数
# def func(*args, **kwargs):
#     print(args)
#     print(kwargs)
# #func(name='aaaanbbb')
# #装饰器函数
# def outer(fn):
#     def inner(*args, **kwargs):
#         print("aaaabbeee")
#         fn(*args, **kwargs)
#     return inner
#
# ot=outer(func)
# ot('susu',19,name="小人")

#多个装饰器
#1.
def deco1(fn):
    def inner():
        return "hello"+fn()+"永远永远"
    return inner
#2.
def deco2(fn):
    def inner():
        return "aaaa"+fn()+"bbbb"
    return inner
#被装饰的函数1
@deco1
@deco2
def text1():
    return "学习"
print(text1())
#装饰过程:就近原则 离函数近的装饰器先装饰