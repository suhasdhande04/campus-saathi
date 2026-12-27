# CampusSaathi

A campus facility finder for students and visitors. Select drinking water or a washroom, choose a building and read the floor and landmark directions.

**Prototype with fictional locations.** The sample directory does not describe IIT Patna. Verify each entry before using this for real directions.

## Run in VS Code

Open the project folder and run these commands in its terminal.

```sh
python -m pip install -r requirements.txt
python -m streamlit run app.py
```

## How it works

- `data/facilities.csv` holds six sample places. Each has a stable ID for future issue reports.
- `app.py` reads the rows, filters them by facility and building and displays the matches.
- Streamlit reruns the Python script when a visitor changes a selection.

Try **Water filter** and **Library**. The first-floor filter W02 should appear. Switch to **Washroom** to find R02 on the ground floor. Select **Student Centre** to test the empty result.

## Planned next step

Allow a visitor to flag a leaking tap or a faulty filter by its ID and show alternative locations. This first version only supports finding facilities.
