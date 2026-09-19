import math
print("dad")
greet="Hello"
greet2="李四"
greet3=1
print(greet+greet2)
print(greet+greet2)
print(greet+greet2)

a=math.log2(8)
print(a)
s="hello world !"
print(s[0])
print(s[12])
print(len(s))
print(s[len(s)-2])
#a=float(input("输入你的身高:"))
#b=float(input("请输入你的体重:"))
#c=b/a**2
#print("你的BMI是:"+str(c))
#a=float(input("你的身高:"))
#if 0<a<=175:
 #   print("你身高不够")
#elif a>175 and  not a > 15:
 #   print("你是高个子")
#else:
 #   print("输入错误")


#list=["aaaa","bbbb","cccc","dddd"]
#list.append("eeee")
#list.remove("aaaa")
#print(list)
#print(list[2])
#print(len(list))
#print(sorted(list))


slang_dict={"a":"123456","b":"234567","c":"345678"}
slang_dict["d"] = "44546677"
slang_dict["e"]="6546677"
print(slang_dict)

#f=input("请输入你想要的字母:")
#if not f== 0 :
 #   print(slang_dict[f])
  #  print("查询成功")
#else:
 #   print("查询失败")
  #print("当前长度："+str(len(slang_dict)))
#for key in slang_dict.items():
 #  name=key[0]
  # id=key[1]
   #print(name,id)
#n=0
#for i in range(1,101):
 #  n=n+i
#print(n)

#print("一个求平均值的程序")

#total=0
#count=0
#while True:
 #   user_input = input("请输入一个数（输入 q 结束）: ")
  #  if user_input == "q":
   #     break
    #num = float(user_input)
    #total += num
    #count += 1

#if count > 0:
 #   print("平均值:", total / count)
#else:
 #   print("没有输入数字")

#def calculate_sector(a,b):
   # sector_area=a/360*3.14*b**2
    #print("此扇形的面积:"+str(sector_area))

#calculate_sector(160,4)


# def calculate_BMI(a,b):
#
#  BMI=b/a**2
#  if BMI<=18.5:
#      cat="偏瘦"
#  elif BMI>18.5 and BMI<=25:
#      cat="正常"
#  elif BMI>25 and BMI<=30:
#       cat="偏胖"
#  else :
#      cat="肥胖"
#  print(f"你的类型是:{cat}")
#  return BMI
#
# height=float(input("你的身高:"))
# weight=float(input("你的体重:"))
# calculate_BMI(height,weight)


# class cute_cat:
#     def __init__(self,name,age):
#         self.name=name
#         self.age=age
#
#
# cat1=cute_cat("aaa",18)
# print(f"小猫的名字:{cat1.name}，年龄:{cat1.age}")
#
#
# class student:
#     def __init__(self,name,sname):
#         self.name=name
#         self.sname=sname
#         self.grades={"语文":0,"数学":0,"英语":0}
#     def set_score(self,course,grades):
#         if course in self.grades:
#             self.grades[course]=grades
#     def print_score(self):
#         print(self.name,self.sname)
#         for coures in self.grades:
#             print(f"{coures}"+str(self.grades[coures]))
#
#
# student1=student("aaa","123")
# print(student1.name+student1.sname)
# student1.set_score("数学",80)
# student1.set_score("语文",89)
# student1.print_score()


