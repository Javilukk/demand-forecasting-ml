import pandas as pd
import numpy as np
from sqlalchemy import create_engine
from sklearn.metrics import root_mean_squared_error
from lightgbm import LGBMRegressor




engine = create_engine('postgresql+psycopg2://postgres:postgres_dev_password@localhost:5432/forecasting_db')
sql_read = pd.read_sql("SELECT * FROM features_baseline", engine)
date = "date"
if date in sql_read.columns:
    sql_read[date] = pd.to_datetime(sql_read[date])
category_columns = ["store_nbr", "family", "city", "state", "store_type", "cluster"]
for col in category_columns:
    sql_read[col] = sql_read[col].astype("category")

train_df = sql_read[sql_read["date"] <=  '2017-07-30']
val_df = sql_read[(sql_read["date"] >= '2017-07-31')]


y_val_log=np.log1p(val_df["sales"])
x_val_df = val_df.drop(columns=["sales", "date"])

x_train_df = train_df.drop(columns=["sales", "date"])
y_train_log = np.log1p(train_df["sales"])

print(x_train_df.shape, x_val_df.shape)

model= LGBMRegressor(random_state=42) 
model.fit(x_train_df, y_train_log)
preds_log = model.predict(x_val_df)
preds = np.clip(np.expm1(preds_log), 0, None)

rmsle=root_mean_squared_error(y_val_log, np.log1p(preds))
print(f"RMSLE: {rmsle:.4f}")