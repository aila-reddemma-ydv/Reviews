from fastapi import FastAPI
import pandas as pd

app=FastAPI()
df=pd.read_csv("data.csv")

@app.get("/")
def home():

    return {
            "welcome home"}

@app.get("/data")
def get_all_data():
    return df
    