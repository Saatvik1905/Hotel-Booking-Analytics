# Data Dictionary — Hotel Booking Demand

**Project:** Hotel Booking Demand and Pricing Analysis  
**Dataset:** Hotel Booking Demand (Jesse Mostipak)  
**Source:** https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand  
**Original dataset size:** 119,390 rows and 32 columns  
**Target variable:** `adr` (Average Daily Rate)

This dictionary describes the 32 columns in the original `hotel_bookings.csv` file used in the project. Data types below reflect the imported pandas data types observed in the notebook; some integer-coded columns represent categories or flags rather than continuous measurements.

| Column | Observed pandas type | Description |
|---|---|---|
| `hotel` | object | Type of hotel: City Hotel or Resort Hotel. |
| `is_canceled` | int64 | Booking status flag: 1 indicates the booking was canceled; 0 indicates it was not canceled. |
| `lead_time` | int64 | Number of days between the booking date and the scheduled arrival date. |
| `arrival_date_year` | int64 | Year of the scheduled arrival. |
| `arrival_date_month` | object | Month of the scheduled arrival. |
| `arrival_date_week_number` | int64 | Calendar week number of the scheduled arrival. |
| `arrival_date_day_of_month` | int64 | Day of the month of the scheduled arrival. |
| `stays_in_weekend_nights` | int64 | Number of weekend nights (Saturday or Sunday) included in the booking. |
| `stays_in_week_nights` | int64 | Number of weekday nights (Monday to Friday) included in the booking. |
| `adults` | int64 | Number of adults included in the booking. |
| `children` | float64 | Number of children included in the booking. The source data contains a small number of missing values. |
| `babies` | int64 | Number of babies included in the booking. |
| `meal` | object | Meal package associated with the booking. |
| `country` | object | Country of origin of the guest. |
| `market_segment` | object | Market segment through which the booking was made. |
| `distribution_channel` | object | Booking distribution channel, such as direct or a travel-agent/tour-operator channel. |
| `is_repeated_guest` | int64 | Repeat-guest flag: 1 indicates a returning guest; 0 indicates a first-time guest. |
| `previous_cancellations` | int64 | Number of previous bookings canceled by the customer before the current booking. |
| `previous_bookings_not_canceled` | int64 | Number of previous bookings by the customer that were not canceled. |
| `reserved_room_type` | object | Code for the room type originally reserved. |
| `assigned_room_type` | object | Code for the room type ultimately assigned. |
| `booking_changes` | int64 | Number of changes made to the booking between entry and arrival/check-in. |
| `deposit_type` | object | Deposit arrangement for the booking, such as No Deposit, Non Refund, or Refundable. |
| `agent` | float64 | Identifier of the travel agency that made the booking, where applicable. Missing values indicate no recorded agent identifier. |
| `company` | float64 | Identifier of the company/entity that made the booking, where applicable. Missing values indicate no recorded company identifier. |
| `days_in_waiting_list` | int64 | Number of days the booking was on the waiting list before it was confirmed. |
| `customer_type` | object | Booking customer category, such as Contract, Group, Transient, or Transient-Party. |
| `adr` | float64 | Average Daily Rate; the numerical outcome variable used in the regression analysis. |
| `required_car_parking_spaces` | int64 | Number of car-parking spaces requested by the customer. |
| `total_of_special_requests` | int64 | Number of special requests made by the customer, such as a room preference or other request. |
| `reservation_status` | object | Final reservation status, such as Canceled, Check-Out, or No-Show. |
| `reservation_status_date` | object | Date on which the reservation status was last updated, imported as text in the notebook. |

## Notes for this analysis

- `adr` is the dependent (target) variable in the regression models.
- The regression uses booking, hotel, room, channel, customer and deposit characteristics as explanatory variables.
- `hotel`, `meal`, `market_segment`, `distribution_channel`, `reserved_room_type`, `customer_type` and `deposit_type` are categorical fields, even though some other flag/count fields are stored as integers.
- `agent` and `company` are identifiers, not amounts. Their missing values should not be interpreted as numeric zero without a documented data-cleaning decision.
- The notebook reports 119,390 original rows, 31,994 exact duplicate rows removed, one negative-ADR record excluded, and 87,395 rows available for the regression analysis. Use the notebook's executed outputs as the source of truth for the cleaning summary.
- Check the Kaggle dataset page for the licence and terms that apply to redistribution before sharing the raw or cleaned data publicly.
