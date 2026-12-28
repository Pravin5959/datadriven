def final_health(initial_health, changes):
  final_value = initial_health
  for chg in changes:
    stg_value = final_value + (chg)
    final_value = 0 if stg_value < 0 else 100 if stg_value > 100 else stg_value
  return final_value
