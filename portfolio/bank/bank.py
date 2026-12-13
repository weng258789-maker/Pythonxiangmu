from decimal import Decimal, InvalidOperation


class Account:
    def __init__(self, number, name, password):
        self.number = number
        self.name = name
        self.password = password
        self.balance = Decimal('0.00')
        self.locked = False


class Bank:
    def __init__(self):
        self.accounts = {}

    def open_account(self):
        number = input('请输入账号：').strip()
        if not number or number in self.accounts:
            print('账号为空或已存在，开户失败。')
            return
        name = input('请输入姓名：').strip()
        password = input('请设置密码：').strip()
        if not name or not password:
            print('姓名和密码不能为空，开户失败。')
            return
        self.accounts[number] = Account(number, name, password)
        print('开户成功！')

    def verify(self, allow_locked=False):
        number = input('请输入账号：').strip()
        account = self.accounts.get(number)
        if account is None:
            print('账号不存在。')
            return None
        if account.locked and not allow_locked:
            print('账户已锁定，请先解锁。')
            return None
        if input('请输入密码：') != account.password:
            print('密码错误。')
            return None
        return account

    def amount(self):
        try:
            value = Decimal(input('请输入金额：').strip())
            if not value.is_finite() or value <= 0 or value.as_tuple().exponent < -2:
                raise ValueError
            return value
        except (InvalidOperation, ValueError):
            print('金额须大于0，且最多保留两位小数。')
            return None

    def query(self):
        account = self.verify()
        if account:
            print(f'账号：{account.number}  姓名：{account.name}  余额：{account.balance:.2f}元')

    def deposit(self):
        account = self.verify()
        if account:
            money = self.amount()
            if money is not None:
                account.balance += money
                print(f'存款成功，余额：{account.balance:.2f}元')

    def withdraw(self):
        account = self.verify()
        if account:
            money = self.amount()
            if money is None:
                return
            if money > account.balance:
                print('余额不足，取款失败。')
            else:
                account.balance -= money
                print(f'取款成功，余额：{account.balance:.2f}元')

    def transfer(self):
        account = self.verify()
        if not account:
            return
        number = input('请输入收款账号：').strip()
        target = self.accounts.get(number)
        if target is None or target is account:
            print('收款账号不存在或与付款账号相同。')
            return
        if target.locked:
            print('收款账户已锁定，转账失败。')
            return
        money = self.amount()
        if money is None:
            return
        if money > account.balance:
            print('余额不足，转账失败。')
        else:
            account.balance -= money
            target.balance += money
            print(f'转账成功，余额：{account.balance:.2f}元')

    def change_lock(self, locked):
        account = self.verify(allow_locked=True)
        if account:
            account.locked = locked
            print('账户锁定成功。' if locked else '账户解锁成功。')

    def run(self):
        while True:
            print('\n1.开户  2.查询  3.取款  4.存款  5.转账  6.锁定  7.解锁  0.退出')
            choice = input('请选择操作：').strip()
            if choice == '0':
                print('感谢使用，再见！')
                break
            actions = {'1': self.open_account, '2': self.query,
                       '3': self.withdraw, '4': self.deposit,
                       '5': self.transfer, '6': lambda: self.change_lock(True),
                       '7': lambda: self.change_lock(False)}
            action = actions.get(choice)
            if action:
                action()
            else:
                print('输入有误，请重新选择。')


if __name__ == '__main__':
    Bank().run()
