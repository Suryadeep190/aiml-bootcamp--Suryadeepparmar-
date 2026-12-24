# Hotel Booking Cancellation Analysis

## Project Overview
An exploratory data analysis project investigating hotel booking cancellations to identify patterns in customer behaviour, booking characteristics, and reservation outcomes.

## Business Question
Which booking characteristics and customer-related factors are associated with hotel reservation cancellations, and how can hotels use these insights to improve booking management?

The analysis found that 37.04% of bookings were cancelled or resulted in no-shows. Longer booking lead times, City Hotel reservations, and certain market segments showed higher cancellation rates.

## Key Findings
- Overall cancellation/no-show rate: **37.04%**.
- Bookings made more than 180 days in advance had a **57.01%** cancellation rate.
- City Hotels had a higher cancellation rate (**41.73%**) than Resort Hotels (**27.76%**).
- Non-Refundable bookings showed an exceptionally high cancellation/no-show rate (**99.36%**).
- Repeated guests had a lower cancellation rate (**14.49%**) than non-repeated guests (**37.79%**).

## Dataset
- **Name:** Hotel Booking Demand Dataset
- **Source:** [Hugging Face — aki-008/hotel_data](https://huggingface.co/datasets/aki-008/hotel_data)
- **Records:** 119,390
- **Original columns:** 32
- **Coverage:** City Hotel and Resort Hotel bookings.

The dataset contains booking details, customer information, deposit policies, market segments, arrival dates, and reservation outcomes.

## Project Structure

```text
Day20/
│
├── Hotel_Booking_Cancellation_Analysis.ipynb
├── hotel_bookings.csv
├── Hotel_Booking_Cancellation_Analysis_Report.pdf
├── README.md
│
└── figures/
    ├── 01_cancellation_distribution.png
    ├── 02_booking_lead_time_distribution.png
    ├── 03_cancellation_by_lead_time.png
    ├── 04_cancellation_by_hotel_type.png
    ├── 05_cancellation_by_deposit_type.png
    ├── 06_lead_time_by_hotel_type.png
    ├── 07_cancellation_by_guest_type.png
    └── 08_cancellation_by_market_segment.png
```

## Tools and Libraries
- Python
- Jupyter Notebook
- Pandas
- NumPy
- Matplotlib
- Seaborn
- SciPy

## How to Run the Project

1. Clone or download the repository.
2. Install the required libraries:

```bash
pip install pandas numpy matplotlib seaborn scipy jupyter
```

3. Open Jupyter Notebook:

```bash
jupyter notebook
```

4. Open `Hotel_Booking_Cancellation_Analysis.ipynb`.
5. Ensure `hotel_bookings.csv` is in the same project folder.
6. Run all notebook cells from top to bottom.

## Data Cleaning Decisions
- Removed the `company` column because approximately 94.31% of its values were missing.
- Retained missing values in other columns where replacing them could introduce incorrect information.
- Retained duplicate records because the dataset does not provide a unique booking identifier.
- Investigated unusual values and outliers without automatically removing them.
- Converted appropriate columns to suitable data types.
- No booking rows were removed during cleaning.

## Limitations
- Duplicate records were retained and may influence the results.
- Actual payment transactions, refund details, and cancellation reasons were unavailable.
- Some categories had very small sample sizes.
- The dataset covers historical bookings from 2015 to 2017.
- The analysis identifies associations, not causal relationships.

## Project Scope
This project focuses on data cleaning, exploratory data analysis, visualisation, and statistical hypothesis testing. It does not include machine learning or predictive modelling.