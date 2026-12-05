from pathlib import Path
import pandas as pd

ROOT=Path(__file__).resolve().parents[1]
df=pd.read_csv(ROOT/"data/raw/loan_portfolio.csv")
out=ROOT/"data/processed"; out.mkdir(parents=True,exist_ok=True)
df=df.drop_duplicates("loan_id")
df["default_flag"]=(df["loan_status"]=="Default").astype(int)
df["loan_to_income"]=df["loan_amount"]/df["annual_income"]
df["credit_band"]=pd.cut(df["credit_score"],bins=[0,579,669,739,799,900],
                         labels=["Poor","Fair","Good","Very Good","Excellent"])
summary=df.groupby("credit_band",observed=False,as_index=False).agg(
    loans=("loan_id","nunique"), defaults=("default_flag","sum"),
    principal=("loan_amount","sum"))
summary["default_rate"]=summary["defaults"]/summary["loans"]
purpose=df.groupby("loan_purpose",as_index=False).agg(
    loans=("loan_id","nunique"), principal=("loan_amount","sum"),
    defaults=("default_flag","sum"))
purpose["default_rate"]=purpose["defaults"]/purpose["loans"]
df.to_csv(out/"loans_clean.csv",index=False)
summary.to_csv(out/"credit_band_summary.csv",index=False)
purpose.to_csv(out/"purpose_summary.csv",index=False)
print("Loans:",len(df))
print("Principal issued:",round(df.loan_amount.sum(),2))
print("Default rate:",round(df.default_flag.mean()*100,2),"%")
print("Processed outputs:",out)
