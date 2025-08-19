import pandas as pd
import matplotlib.pyplot as plt

customers = pd.read_csv("../data/customers.csv", parse_dates=["signup_date"])
orders = pd.read_csv("../data/orders.csv", parse_dates=["order_date"])

df = orders.merge(customers[["id","is_prime"]], left_on="customer_id", right_on="id", how="left")
df = df[df["status"]=="completed"].copy()
df["segment"] = df["is_prime"].map({1:"Prime", 0:"Non-Prime"})
df["date"] = df["order_date"].dt.date
daily = df.groupby(["date","segment"], as_index=False)["total_amount"].sum()

# Daily revenue lines
pivot = daily.pivot(index="date", columns="segment", values="total_amount").fillna(0)
plt.figure()
pivot.plot()
plt.title("Daily Revenue — Prime vs Non-Prime")
plt.xlabel("Date"); plt.ylabel("Revenue")
plt.tight_layout(); plt.savefig("outputs/daily_revenue.png")

# AOV by segment
aov = df.groupby("segment", as_index=False)["total_amount"].mean()
plt.figure()
plt.bar(aov["segment"], aov["total_amount"])
plt.title("AOV by Segment")
plt.xlabel("Segment"); plt.ylabel("Average Order Value")
plt.tight_layout(); plt.savefig("outputs/aov_by_segment.png")

print("Charts saved to python/outputs/.")
