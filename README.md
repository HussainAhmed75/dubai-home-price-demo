# What is a Dubai home worth? — live demo

The web app and price API from [dubai-price-mlops](https://github.com/HussainAhmed75/dubai-price-mlops),
for a free public demo. It runs two ways:

* **Streamlit Community Cloud** (the live link): `streamlit_app.py` starts the app and runs the same FastAPI
  price API inside the process, so every estimate still goes through the API code.
* **Docker** (one container: API + app): `docker build -t dubai-demo . && docker run -p 7860:7860 dubai-demo`.

* Pick an area, size, bedrooms and off-plan/ready; you get a price and an 80% range.
* This demo is a **frozen copy**: the model and its market history are fixed as of 2026-11-03, so prices reflect
  the market on that date. In the full system the history is refreshed daily and the model retrained monthly;
  the main repo shows what happens to accuracy when that is not done.
* On the free plan the app sleeps when nobody uses it, so the first visit can take a little while.

Data: CC BY 4.0, Dubai Real Estate Data (dubairealestatedata.com), based on Dubai Land Department open data.
Code: MIT. Built by Hussain Ahmed.
