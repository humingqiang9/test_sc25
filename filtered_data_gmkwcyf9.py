# Filtered DataFrame saved to this file

import pandas as pd

filtered_data = [
  {
    "Name":"Bob",
    "Age":30,
    "City":"London",
    "Salary":60000
  },
  {
    "Name":"Charlie",
    "Age":35,
    "City":"Paris",
    "Salary":70000
  },
  {
    "Name":"David",
    "Age":28,
    "City":"Tokyo",
    "Salary":55000
  }
]

df = pd.DataFrame(filtered_data)
print('Filtered DataFrame:')
print(df)
