# Agri Analytics Dataset

**Case Study:** Explore how crop yields, rainfall, irrigation, and fertilizer use interact to shape agricultural performance and sustainability in India.

---

## Data Files

### 1. `crop_production` (104 records)
- **Description:** Multi-year crop production, area, and yield data (2020–21 to 2024–25) across seasons (Kharif, Rabi, Summer, Total).
- **Key Columns:**
  - `Crop` → Name of the crop (e.g., Rice, Wheat).
  - `Season` → Agricultural season (Kharif, Rabi, Summer, Total).
  - `Area-YYYY` → Cultivated area in hectares for each year.
  - `Production-YYYY` → Crop output in metric tonnes for each year.
  - `Yield-YYYY` → Productivity (tonnes per hectare) for each year.

---

### 2. `precipitation` (85 records)
- **Description:** Annual precipitation values for India from 1940 onwards.
- **Key Columns:**
- `country` → Country name.
- `Code` → Country code (IND).
- `year` → Year of measurement.
- `Annual precipitation` → Rainfall in millimeters.

---

### 3. `faostat` (5659 records)
- **Description:** FAO statistics on crop area harvested, production, and yield for India across multiple crops and years.
- **Key Columns:**
- `Domain` → Dataset domain (Crops and livestock products).
- `Area` → Country (India).
- `Element` → Metric type (Area harvested, Production, Yield).
- `Item` → Crop name.
- `Year` → Year of record.
- `Unit` → Measurement unit (ha, t, kg/ha).
- `Value` → Recorded value.

---

### 4. `fertilizer` (62 records)
- **Description:** Placeholder dataset intended to represent fertilizer efficiency and resource allocation.  
*Note: Current sample shows restaurant data; replace with actual fertilizer dataset when available.*
- **Key Columns (current sample):**
- `Restaurant_ID`, `City`, `Avg_Preparation_Time_Minutes`, `Avg_Rating`, `Order_Capacity_Per_Day`, `Restaurant_Name`, `Cuisine_Type`.

---

### 5. `irrigation` (16 records)
- **Description:** State-wise irrigation project statistics (2016–23), including total projects, completed projects by year, and balance projects.
- **Key Columns:**
- `State/UT` → State or Union Territory.
- `Total Number of Projects` → Total irrigation projects sanctioned.
- `Number of projects completed - YYYY` → Projects completed in each year.
- `Balance projects` → Remaining projects not yet completed.

---

### 6. `rainfall` (63 records)
- **Description:** Crop yield data linked with annual precipitation (1961 onwards) for multiple crops (Wheat, Rice, Bananas, Maize, Soybeans, Potatoes, etc.).
- **Key Columns:**
- `year` → Year of record.
- Crop-specific yield columns → Yield in tonnes per hectare for each crop.
- `Annual precipitation` → Rainfall in millimeters.

---

##  Suggested Use
- Perform **yield trend analysis** across crops and seasons.  
- Correlate **rainfall and irrigation** with productivity.  
- Evaluate **fertilizer efficiency** and input use.  
- Explore **regional resilience** to climate variability.  
- Extend with **market price data** for profitability analysis.
