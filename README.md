# CampusSaathi

A student visiting a campus finds a water filter, flags a leak and sees alternative locations. Someone else can confirm the same problem. The demo desk closes the ticket after a simulated repair.

## Start

Open the folder containing app.py in VS Code and run the following in the terminal.

```sh
python -m pip install -r requirements.txt
python -m streamlit run app.py
```

## Try a two-window demo

1. Open Pulse. Report a leaking tap at W01. The default 0.5 L/min is an editable assumption.
2. In another tab, open the same URL. Select **I see this too**. Watch the confirmation count in the first window. Pulse refreshes every three seconds.
3. Open Facilities. W01 now has a warning and other water filters are listed as alternatives. No open report does not guarantee availability.
4. Choose Demo desk, mark the issue fixed, then expand Resolved issues. The estimate stops at closure.

## Explain the code

- **app.py** uses Streamlit to draw the views. Each visitor session gets a random ID. A small fragment refreshes the board.
- **reports.py** uses Python's built-in SQLite support to share one database across sessions on the same server. A unique index allows one open report per facility and issue type. A session can only confirm a given issue once and cannot confirm its own report. A new tab can create a new session.
- **data/facilities.csv** stores the fictional directory. The ID connects a facility to its tickets.
- **style.css**, **header.html** and **.streamlit/config.toml** control presentation.

Priority is rule-based. Leaks and water outages start high. Other reports turn high at three additional confirmations or one hour. Estimated litres lost equals the entered flow rate in litres per minute multiplied by elapsed minutes since the report. This is a scenario estimate, not a sensor reading or a measurement of water saved.

## Prototype limits

All places are fictional. The demo desk is open to everyone and sends no messages. Enter no personal data. The local file data/pulse.sqlite3 is excluded from Git and can disappear on cloud restart or redeployment. A permanent service would need hosted storage, verified members, protected maintenance access and approved reporting channels.
