"""CampusSaathi • Step 1: find a facility by type and building."""
import csv
from pathlib import Path

import streamlit as st

st.set_page_config(page_title="CampusSaathi", page_icon="🧭")
st.caption("CAMPUS & COMMUNITY   /   FACILITY FINDER")
st.title("CampusSaathi")
st.write("Find drinking water or a washroom without asking for directions.")
st.warning("Demo campus · All locations and directions are fictional.")

# The CSV keeps the campus directory separate from the screen layout.
directory = Path(__file__).parent / "data" / "facilities.csv"
with directory.open(encoding="utf-8-sig", newline="") as file:
    places = list(csv.DictReader(file))

# Streamlit runs this file again whenever a visitor changes a selection.
need = st.radio("What do you need?", ["Water filter", "Washroom"], horizontal=True)
buildings = sorted({place["building"] for place in places})
building = st.selectbox("Choose a building", ["All buildings"] + buildings)

matches = []
for place in places:
    if place["facility"] != need:
        continue
    if building == "All buildings" or place["building"] == building:
        matches.append(place)

st.subheader(f"Matching locations · {len(matches)}")
if not matches:
    st.info("No matching location listed here. Select All buildings to see alternatives.")

for place in matches:
    with st.container(border=True):
        st.markdown(f"**{place['building']}** · {place['floor']}")
        st.write(place["landmark"])
        st.caption(f"{place['facility']}  ·  {place['id']}  ·  Sample location")
