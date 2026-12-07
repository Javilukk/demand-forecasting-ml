import pandas as pd
from sqlalchemy import create_engine, Date, text

engine = create_engine('postgresql+psycopg2://postgres:postgres_dev_password@localhost:5432/forecasting_db')
tables=["stores","oil", "holidays_events","transactions"]
date = "date"
for table in tables:
    df = pd.read_csv(f'data/raw/{table}.csv')
    if date in df.columns:
        df[date] = pd.to_datetime(df[date])
        df.to_sql(table, engine, if_exists='replace', index=False, dtype={date: Date()}, chunksize=5000, method='multi')
    else:
        df.to_sql(table, engine, if_exists='replace', index=False, dtype=None, chunksize=5000, method='multi')
    print(f"{table}: {len(df)} filas")

train= pd.read_csv("data/raw/train.csv", parse_dates=["date"], chunksize=100_000)
for i , chunk in enumerate(train):
    mode='replace' if i == 0 else 'append'
    chunk.to_sql("train", engine, if_exists=mode, index=False, dtype={"date": Date()}, chunksize=5000, method='multi')
    print(f"train: {len(chunk)} filas del chunk {i+1}")

with engine.begin() as conn:
    conn.execute(text("CREATE INDEX IF NOT EXISTS idx_train_store_date ON train (store_nbr, date)"))
    conn.execute(text("CREATE INDEX IF NOT EXISTS idx_transactions ON transactions (store_nbr, date)"))
    conn.execute(text("CREATE INDEX IF NOT EXISTS idx_oil ON oil (date)"))
    conn.execute(text("CREATE INDEX IF NOT EXISTS idx_holidays_events ON holidays_events (date)"))
    conn.execute(text("CREATE INDEX IF NOT EXISTS idx_stores ON stores (store_nbr)"))

    