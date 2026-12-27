from pathlib import Path
import pandas as pd
p = Path(__file__).resolve().parent
df = pd.read_csv(p / 'data.csv')
assert len(df) == 240
assert df['claim_id'].is_unique
assert not df.isna().any().any()
df['date'] = pd.to_datetime(df['date'], errors='raise')
assert (df[['claim_amount','paid_amount']] >= 0).all().all()
assert (df.paid_amount <= df.claim_amount).all()
assert df.status.isin(['Approved','Rejected']).all()
print(df.groupby('policy_type')[['claim_amount','paid_amount']].sum())
print(df[['claim_amount','paid_amount']].sum())
