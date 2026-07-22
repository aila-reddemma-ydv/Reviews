
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as snr

#Task-2
df = pd.read_csv("Sample.csv",encoding="latin1")

print(df.head())

print(df.tail())

print(df.columns)

print(df.info())

print(df.describe())

sales_series = pd.Series(df["Sales"])
print(sales_series.head())

sales_profit=df[["Sales","Profit"]]
print(sales_profit.head())

print(df.dtypes)

#Task-1

sales_array = np.array(df["Sales"])
print("\n1D Array")
print(sales_array[:10])

sales_profit_array = np.array(df[["Sales","Profit"]])
print("\n2D Array")
print(sales_profit_array[:5])

print("\nSlicing")
print(sales_array[5:15])

arr = np.arange(1,13)
reshape_array = arr.reshape(3,4)

print("\nReshaped Array")
print(reshape_array)

split_array = np.array_split(arr,3)
print("\nSplit Arrays")
for i in split_array:
    print(i)

print("Mean :", np.mean(sales_array))
print("Max :", np.max(sales_array))
print("Min :", np.min(sales_array))
print("Sum :", np.sum(sales_array))
print(np.square(sales_array[:5]))

#Task-3

print(df.isnull().sum())

#df.fillna(method = "ffill" , inplace = True)
df.ffill(inplace=True)

print("duplicates:\n",df.duplicated().sum())

df.drop_duplicates(inplace=True)

df.rename(columns={
    "Order ID":"Order_ID",
    "Order Date":"Order_Date",
    "Ship Date":"Ship_Date",
    "Customer ID":"Customer_ID",
    "Customer Name":"Customer_Name",
    "Postal Code":"Postal_Code",
    "Product ID":"Product_ID",
    "Product Name":"Product_Name",
    "Sub-Category":"Sub_Category"
}, inplace=True)

print("\nRenamed colums:\n")
print(df.columns)

df["Order_Date"] = pd.to_datetime(df["Order_Date"])
df["Ship_Date"] = pd.to_datetime(df["Ship_Date"])

print("\nConverted Data Types")
print(df.dtypes)

#Task-4

high_sales = df[df["Sales"] > 500]
print("\nProducts with Sales > 500")
print(high_sales.head())

sorted_profit = df.sort_values(by="Profit", ascending=False)
print("\nHighest Profit Products")
print(sorted_profit.head())

df["Profit_Percentage"] = (df["Profit"]/df["Sales"])*100

df["Discounted_Price"] = df["Sales"]-(df["Sales"]*df["Discount"])

print("\nDerived Columns")
print(df[["Sales","Profit","Profit_Percentage","Discounted_Price"]].head())

#Task-5

print("\nRegion Wise Sales")
print(df.groupby("Region")["Sales"].sum())

print("\nCategory Wise Profit")
print(df.groupby("Category")["Profit"].sum())

print("\nTop 10 States by Sales")
print(df.groupby("State")["Sales"].sum().sort_values(ascending=False).head(10))

print("\nSegment Wise Sales")
print(df.groupby("Segment")["Sales"].sum())

print("\nBusiness Insights")
print("- Highest Sales Region:",
      df.groupby("Region")["Sales"].sum().idxmax())

print("- Highest Profit Category:",
      df.groupby("Category")["Profit"].sum().idxmax())

print("- Highest Sales Segment:",
      df.groupby("Segment")["Sales"].sum().idxmax())

#Task-6

print("\nMean")
print(df["Sales"].mean())

print("\nMedian")
print(df["Sales"].median())

print("\nMode")
print(df["Sales"].mode())

print("\nStandard Deviation")
print(df["Sales"].std())

print("\nDescribe")
print(df.describe())

print("\nCorrelation")
print(df[["Sales","Profit","Discount","Quantity"]].corr())

#Task-7

df.groupby("Category")['Sales'].sum().plot(kind="bar")
plt.title("sales across categories")
plt.xlabel("catogories")
plt.ylabel("sales")
plt.show()


monthly_sales = df.groupby(df["Order_Date"].dt.month)["Sales"].sum()

plt.figure(figsize=(8,5))
plt.plot(monthly_sales.index, monthly_sales.values, marker="o")
plt.title("Monthly Sales")
plt.xlabel("Month")
plt.ylabel("Sales")
plt.show()

print("Insight: Sales fluctuate across different months.")


plt.figure(figsize=(8,5))
plt.hist(df["Sales"], bins=30)
plt.title("Sales Distribution")
plt.xlabel("Sales")
plt.ylabel("Frequency")
plt.show()

print("Insight: Most orders have relatively small sales.")

plt.figure(figsize=(7,7))
df.groupby("Segment")["Sales"].sum().plot(kind="pie", autopct="%1.1f%%")
plt.ylabel("")
plt.title("Sales by Segment")
plt.show()

print("Insight: Consumer segment contributes the largest share.")

plt.figure(figsize=(8,5))
plt.scatter(df["Sales"],df["Profit"])
plt.title("Sales vs Profit")
plt.xlabel("Sales")
plt.ylabel("Profit")
plt.show()

print("Insight: Higher sales generally lead to higher profits, with some loss-making orders.")


plt.figure(figsize=(8,5))
snr.boxplot(y=df["Sales"])
plt.title("Sales Boxplot")
plt.show()

print("Insight: Sales contain several outliers.")

plt.figure(figsize=(7,5))
snr.heatmap(
    df[["Sales","Profit","Discount","Quantity"]].corr(),
    annot=True,
    cmap="coolwarm"
)
plt.title("Correlation Heatmap")
plt.show()

print("Insight: Sales and Profit show positive correlation while Discount negatively affects Profit.")

