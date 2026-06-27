import pandas as pd
import numpy as np
import warnings
warnings.filterwarnings('ignore')
import os

print('Loading datasets...')
DATA_PATH = '../datasets/'
EXPORT_PATH = '../csv_exports/'

# Make sure export path exists
os.makedirs(EXPORT_PATH, exist_ok=True)

print('Loading orders...')
orders = pd.read_csv(DATA_PATH + 'orders.csv')

print('Loading order_products__prior...')
prior = pd.read_csv(DATA_PATH + 'order_products__prior.csv')

print('Loading reference files...')
products    = pd.read_csv(DATA_PATH + 'products.csv')
aisles      = pd.read_csv(DATA_PATH + 'aisles.csv')
departments = pd.read_csv(DATA_PATH + 'departments.csv')

print('Filtering to prior orders...')
orders_prior = orders[orders['eval_set'] == 'prior'].copy()

print('Merging tables (this may take a moment)...')
df = prior.merge(orders_prior[['order_id','user_id','order_number',
                                'order_dow','order_hour_of_day',
                                'days_since_prior_order']],
                 on='order_id', how='left')
df = df.merge(products, on='product_id', how='left')
df = df.merge(aisles, on='aisle_id', how='left')
df = df.merge(departments, on='department_id', how='left')

print('Aggregating product demand...')
product_demand = df.groupby(['product_id','product_name','aisle','department']).agg(
    total_orders      = ('order_id',  'count'),
    reorder_count     = ('reordered', 'sum'),
    avg_cart_position = ('add_to_cart_order', 'mean')
).reset_index()

product_demand['reorder_rate'] = (
    product_demand['reorder_count'] / product_demand['total_orders'] * 100
).round(2)

print('Aggregating department demand...')
dept_demand = df.groupby('department').agg(
    total_orders  = ('order_id',  'count'),
    reorder_count = ('reordered', 'sum'),
    unique_products = ('product_id', 'nunique')
).reset_index()

dept_demand['reorder_rate'] = (
    dept_demand['reorder_count'] / dept_demand['total_orders'] * 100
).round(2)
dept_demand = dept_demand.sort_values('total_orders', ascending=False)

print('Analyzing day-of-week and hour-of-day patterns...')
dow_map = {0:'Saturday',1:'Sunday',2:'Monday',3:'Tuesday',
           4:'Wednesday',5:'Thursday',6:'Friday'}

df['day_name'] = df['order_dow'].map(dow_map)

overall_dow = df.groupby(['day_name','order_dow']).agg(
    order_count = ('order_id','count')
).reset_index().sort_values('order_dow')

hour_pattern = df.groupby('order_hour_of_day').agg(
    order_count = ('order_id','count')
).reset_index()

print('Calculating demand variance...')
df_with_days = df[df['days_since_prior_order'].notnull()].copy()

demand_variance = df_with_days.groupby(['product_id','product_name','aisle','department']).agg(
    mean_days = ('days_since_prior_order', 'mean'),
    std_days  = ('days_since_prior_order', 'std'),
    n_orders  = ('days_since_prior_order', 'count')
).reset_index()

demand_variance['cv'] = (demand_variance['std_days'] / demand_variance['mean_days']).round(4)
demand_variance = demand_variance[demand_variance['n_orders'] >= 100].copy()

print('Generating synthetic stock data...')
np.random.seed(42)

stock_df = product_demand[['product_id','product_name','aisle','department','total_orders']].copy()
stock_df['avg_daily_demand']  = (stock_df['total_orders'] / 365).round(2)
stock_df['lead_time_days']    = 2
stock_df['safety_factor']     = 1.5
stock_df['reorder_point']     = (
    stock_df['avg_daily_demand'] * stock_df['lead_time_days'] * stock_df['safety_factor']
).round(2)

stock_df['stock_level'] = (
    stock_df['reorder_point'] * np.random.uniform(0.5, 2.5, size=len(stock_df))
).round(2)

stock_df['stockout_flag'] = (stock_df['stock_level'] < stock_df['reorder_point']).astype(int)

print('Calculating SMA & EWM forecasts...')
df['time_bucket'] = pd.qcut(df['order_number'], q=10, labels=False)
weekly_dept = df.groupby(['department','time_bucket']).agg(
    order_count = ('order_id','count')
).reset_index()

forecast_df = weekly_dept.pivot(index='time_bucket', columns='department', values='order_count').fillna(0)
sma = forecast_df.rolling(window=3).mean()
ewm = forecast_df.ewm(alpha=0.4, adjust=False).mean()

print('Exporting all data to CSVs...')
product_demand.to_csv(EXPORT_PATH + 'product_demand.csv', index=False)
dept_demand.to_csv(EXPORT_PATH + 'dept_demand.csv', index=False)
demand_variance.to_csv(EXPORT_PATH + 'demand_variance.csv', index=False)
stock_df.to_csv(EXPORT_PATH + 'synthetic_stock.csv', index=False)
overall_dow.to_csv(EXPORT_PATH + 'dow_pattern.csv', index=False)
hour_pattern.to_csv(EXPORT_PATH + 'hour_pattern.csv', index=False)
weekly_dept.to_csv(EXPORT_PATH + 'weekly_dept_demand.csv', index=False)
sma.reset_index().to_csv(EXPORT_PATH + 'sma_forecast.csv', index=False)
ewm.reset_index().to_csv(EXPORT_PATH + 'ewm_forecast.csv', index=False)

print('Preprocessing complete! CSV exports are ready in csv_exports/')
