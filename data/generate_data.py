import pandas as pd
import numpy as np

np.random.seed(42)

# Date range for one year
dates = pd.date_range(start="2024-01-01", end="2024-12-31")

# Power plant units and capacities
units = {
    "Unit-1": 250,
    "Unit-2": 250,
    "Unit-3": 500
}

rows = []

for date in dates:
    for unit, capacity in units.items():

        # Simulated generation (60%–95% utilization)
        energy_generated = np.random.uniform(0.6, 0.95) * capacity * 24

        # Fuel consumption proportional to generation
        fuel_consumed = energy_generated * np.random.uniform(0.45, 0.55)

        # Downtime simulation
        downtime = np.random.choice([0, 0, 1, 2, 3])

        # Fuel cost variation
        fuel_cost = np.random.uniform(3000, 4500)

        # CO2 emissions estimation
        co2_emission = fuel_consumed * 2.3

        rows.append([
            date,
            unit,
            capacity,
            round(energy_generated, 2),
            round(fuel_consumed, 2),
            downtime,
            round(fuel_cost, 2),
            round(co2_emission, 2)
        ])

# Create DataFrame
df = pd.DataFrame(rows, columns=[
    "date",
    "unit_id",
    "capacity_mw",
    "energy_generated_mwh",
    "fuel_consumed_ton",
    "downtime_hours",
    "fuel_cost_per_ton",
    "co2_emission_ton"
])

# Save dataset
df.to_csv("data/power_plant_raw_data.csv", index=False)

print("✅ Power plant dataset generated successfully!")
