# ph_json_load

SSIS package for loading partitioned patient health JSON files 
into SQL Server staging and DW tables.

## Setup

1. Clone the repo
2. Open `ph_json_load.sln` in Visual Studio with SSDT
3. Update the following package parameters to match your environment:
   - `ProjectRoot` — path to your synthetic_health_data\etl_pipeline\ folder
   - `SSISRoot` — path to this project folder
   - `PythonExePath` — path to your Python executable
4. Ensure `flatten_json.py` exists in the ProjectRoot folder
5. Pre-populate `ADMIN.json_load_control` with PENDING rows before running
6. Right-click `json_load.dtsx` and select 'View Code'
7. Find & Replace `YOUR_COMPUTERNAME` with the correct machine name

## Dependencies

- SQL Server with the following schemas: ADMIN, DW, patients, health
- Python 3.x with pandas installed
- Stored procedures: dbo.sp_DIM_patient_load, dbo.sp_FACT_health_load