import pandas as pd

def transform():
    df = pd.read_csv("data/funnel_data_4000.csv")

    df['is_converted'] = df['stage'] == 'Closed Won'

    df.to_csv("data/processed.csv", index=False)

if __name__ == "__main__":
    transform()
