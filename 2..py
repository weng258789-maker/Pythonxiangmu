import pack_01
# class StaffSystem:
#     def __init__(self, name, id):
#         self.name = name
#         self.id = id
#     def print_info(self):
#         print(f"员工的名字是{self.name},员工的工号是{self.id}")
#
# class FullTimeEmployee(StaffSystem):
#     def __init__(self,name,id,monthly_salary):
#         super().__init__(name,id)
#         self.monthly_salary = monthly_salary
#     def monthly_payment(self):
#         return self.monthly_salary
#
# class DailyTimeEmployee(StaffSystem):
#     def __init__(self,name,id,daily_salary,work_days):
#         super().__init__(name,id)
#         self.daily_salary = daily_salary
#         self.work_days = work_days
#     def daily_payment(self):
#         return self.work_days * self.daily_salary
#
#
# zs=FullTimeEmployee("aaa","123",3000)
# ls=DailyTimeEmployee("bbb","1234",200,34)
# zs.print_info()
# ls.print_info()
# print(zs.monthly_payment())
# print(ls.daily_payment())

# with open("./data.txt","r",encoding="utf-8") as f:
#  lines=f.readlines()
#  for line in lines:
#   print(line)

# with open("./poem.txt","w",encoding="utf-8") as f:
#  f.write("aaaa\n")
#  f.write("bbbb\n")
#  f.write("cccc\n")
#
# with open("./poem.txt","a",encoding="utf-8") as f:
#  f.write("dddd\n")
#  f.write("eeee")
#  f.write("gggg\n")

# f=lambda a,b:a-b
# print(f(5,4))

