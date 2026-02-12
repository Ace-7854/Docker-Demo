import requests

city = "London"
# Using a free public API for the demo
response = requests.get(f"https://wttr.in/{city}?format=3")

if response.status_code == 200:
    print(f"Weather Update: {response.text}")
else:
    print("Failed to fetch weather data.")