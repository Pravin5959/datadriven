class BankAccount:
  def __init__(self, initial_balance):
    self.current_amount = initial_balance
    self.transactions = []
  def deposit(self, amount):
    self.transactions.append(['deposit', amount])
    self.current_amount += amount
    return self.current_amount
  def withdraw(self, amount):
    if amount > self.current_amount:
      raise ValueError("ValueError")
    self.transactions.append(['withdraw', amount])
    self.current_amount -= amount
    return self.current_amount
  def undo(self):
    if len(self.transactions) == 0:
      self.transactions.append(['undo']) 
      pass
    else:
      operation_value = self.transactions.pop()
      operation = operation_value[0]
      if operation == 'withdraw':
        self.current_amount += operation_value[1]
      elif operation == 'deposit':
        self.current_amount -= operation_value[1]
      else:
        self.transactions.append([operation]) 
        pass
  @property
  def balance(self):
    self.transactions.append(['balance'])
    return self.current_amount

def bank_account_simulator(initial_balance, ops):
  account = BankAccount(initial_balance)
  try:
    for operation in ops:
      if operation[0] == 'undo':
        account.undo()
      elif operation[0] == 'deposit':
        account.deposit(operation[1])
      elif operation[0] == 'withdraw':
        account.withdraw(operation[1])
  
    return account.balance
  except ValueError:
    return "ValueError"
