import unittest
from decimal import Decimal
from unittest.mock import patch

from bank import Bank


class BankTest(unittest.TestCase):
    def setUp(self):
        self.bank = Bank()
        for key in ('A', 'B'):
            self.run_action(self.bank.open_account, key, 'demo', key)
        self.run_action(self.bank.deposit, 'A', 'A', '10.10')

    def run_action(self, action, *answers):
        with patch('builtins.input', side_effect=answers), patch('builtins.print'):
            action()

    def balances(self):
        return tuple(self.bank.accounts[k].balance for k in ('A', 'B'))

    def test_transfer(self):
        self.run_action(self.bank.transfer, 'A', 'A', 'B', '2.05')
        self.assertEqual(self.balances(), (Decimal('8.05'), Decimal('2.05')))

    def test_invalid_amount(self):
        for value in ('0', '-1', 'NaN', '0.001', '11.00'):
            with self.subTest(amount=value):
                self.run_action(self.bank.withdraw, 'A', 'A', value)
                self.assertEqual(self.balances()[0], Decimal('10.10'))

    def test_locked_payee(self):
        self.run_action(lambda: self.bank.change_lock(True), 'B', 'B')
        self.run_action(self.bank.transfer, 'A', 'A', 'B')
        self.assertEqual(self.balances(), (Decimal('10.10'), Decimal('0.00')))

    def test_wrong_password(self):
        self.run_action(self.bank.withdraw, 'A', 'incorrect')
        self.assertEqual(self.balances()[0], Decimal('10.10'))
