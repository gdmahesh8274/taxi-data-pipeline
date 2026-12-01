# NYC Taxi Data Pipeline

## Purpose
Analyze January 2024 green taxi trips to find busy pickup areas.

## Tools
Python, PyArrow, DuckDB, SQL, and Git.

## Workflow
1. Download trip data and taxi zone names.
2. Inspect data and flag unusual distances.
3. Join trips with zone names using SQL.
4. Export the top five pickup zones to CSV.

## Data quality
Flag trips with zero distance or distance above 100 miles.
These are review flags, not confirmed errors.
Original data is preserved.

## Run locally

Install dependencies:
```powershell
python -m pip install -r requirements.txt
```

Run these scripts in order:
```powershell
python run_pipeline.py 
```
The runner downloads data, validates it, and creates the report.
Progress and failures are recorded in pipeline.log.
The pipeline stops if a script fails.

Output: `data/top_pickup_zones.csv`

## Google Cloud setup

- Cloud Storage holds the original trip and zone files.
- We manually loaded those files into BigQuery. The `top_pickup_zones` view ranks the five busiest pickup zones.
- Cloud Build packages the Python pipeline and publishes the image to Artifact Registry.
- When started manually, the Cloud Run job runs the Python pipeline and uploads its CSV to the reports bucket.

The Cloud Run CSV and BigQuery view both ranked East Harlem North first, with 12,141 trips.

## Refresh the BigQuery reports

In Google Cloud Shell, open the repo and activate the dbt environment.
With the BigQuery profile configured, run:

```bash
bash run_warehouse.sh
```

The script reloads January and February 2024 green taxi trips and the
zone lookup from Cloud Storage. Each load replaces its target table,
so reruns do not add duplicate rows.

dbt builds two views and runs three data checks. The monthly view
shows the five busiest pickup zones for each source month.
