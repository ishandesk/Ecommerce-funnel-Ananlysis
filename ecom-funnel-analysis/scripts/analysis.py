import pandas as pd

# Quick analysis script for E-commerce Funnel
users = pd.read_csv('data/users.csv')
products = pd.read_csv('data/products.csv')
events = pd.read_csv('data/events.csv')
orders = pd.read_csv('data/orders.csv', parse_dates=['order_time'])

# Funnel by session
session_flags = (events
                 .groupby('session_id')['event_type']
                 .apply(lambda x: pd.Series({
                     'viewed': int((x=='view').any()),
                     'added': int((x=='add_to_cart').any()),
                     'checkout': int((x=='checkout').any()),
                     'purchased': int((x=='purchase').any())
                 }))
                 .reset_index())

funnel_summary = {
    'Viewed Sessions': int(session_flags['viewed'].sum()),
    'Added to Cart Sessions': int(session_flags['added'].sum()),
    'Checkout Sessions': int(session_flags['checkout'].sum()),
    'Purchased Sessions': int(session_flags['purchased'].sum()),
}
print("Funnel Summary:", funnel_summary)

# Conversion by source
session_source = events.groupby('session_id')['source'].agg('first').reset_index()
sf = session_flags.merge(session_source, on='session_id', how='left')
conv_source = sf.groupby('source').agg(viewed=('viewed','sum'),
                                       purchased=('purchased','sum'))
conv_source['rate_%'] = (conv_source['purchased'] / conv_source['viewed'] * 100).round(2)
print("\nConversion by Source:\n", conv_source.sort_values('rate_%', ascending=False))