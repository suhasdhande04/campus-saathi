"""CampusSaathi • Step 2. All locations and maintenance actions are simulated."""
import csv
import uuid
from pathlib import Path

import streamlit as st

import reports as board

st.set_page_config(page_title="CampusSaathi", page_icon="🧭")
root = Path(__file__).parent
st.markdown("<style>" + (root / "style.css").read_text() + "</style>", unsafe_allow_html=True)
st.markdown((root / "header.html").read_text(), unsafe_allow_html=True)

# Load the same six samples as the first commit. The ID links a place to a ticket.
with (root / "data" / "facilities.csv").open(encoding="utf-8-sig", newline="") as file:
    places = {row["id"]: row for row in csv.DictReader(file)}

board.setup()
if "visitor" not in st.session_state:
    st.session_state.visitor = uuid.uuid4().hex
visitor = st.session_state.visitor


def label(code):
    p = places[code]
    return f"{p['building']} · {p['facility']} · {code}"


@st.dialog("Report a problem")
def report_form(default="W01"):
    st.caption("Demo only. No messages will be sent to campus staff.")
    code = st.selectbox("Facility", list(places), index=list(places).index(default),
                        format_func=label)
    p = places[code]
    st.caption(f"{p['floor']} · {p['landmark']}")
    kind = st.selectbox("Problem", board.OPTIONS[p["facility"]])
    existing = next((r for r in board.read_all(visitor)
                     if not r["fixed"] and r["place"] == code and r["kind"] == kind), None)
    if existing:
        st.info(f"Already reported as #{existing['id']}. Confirm it in Pulse if you saw it too.")
        return
    rate = 0.0
    if kind == board.LEAK:
        rate = st.number_input("Estimated flow (litres per minute)", 0.01, 30.0, 0.50, 0.05)
        st.caption(f"At this assumed rate, a continuous leak would lose {rate*60:,.1f} litres per hour.")
    if st.button("Submit report", type="primary", use_container_width=True):
        saved = board.report(code, kind, rate, visitor)
        st.session_state.notice = "Added to Pulse." if saved else "Already reported. Check Pulse."
        st.rerun()


def finder():
    st.subheader("Find a facility")
    need = st.radio("What do you need?", list(board.OPTIONS), horizontal=True)
    buildings = sorted({p["building"] for p in places.values()})
    building = st.selectbox("Choose a building", ["All buildings"] + buildings)
    matches = [p for p in places.values() if p["facility"] == need and
               building in ("All buildings", p["building"])]
    alerts = {r["place"] for r in board.read_all(visitor) if not r["fixed"]}
    if not matches:
        st.info("No match in this building. Choose All buildings for alternatives.")
    for p in matches:
        code = p["id"]
        with st.container(border=True):
            st.markdown(f"**{p['building']}** · {p['floor']} · {code}")
            st.write(p["landmark"])
            if code in alerts:
                st.warning("Issue reported. Check Pulse for details.")
                others = [q["building"] for q in places.values()
                          if q["facility"] == need and q["id"] not in alerts]
                if others:
                    st.write("Other locations without open reports: " + ", ".join(others))
            else:
                st.caption("No open reports · Availability unverified")
            if st.button("Report a problem", key="flag"+code):
                report_form(code)


# Only the board refreshes automatically, leaving forms and other controls alone.
@st.fragment(run_every="3s")
def feed(desk=False):
    rows = board.read_all(visitor)
    active = [r for r in rows if not r["fixed"]]
    active.sort(key=lambda r: (board.priority(r) != "High", -r["votes"], r["opened"]))
    high = sum(board.priority(r) == "High" for r in active)
    done = len(rows) - len(active)
    st.markdown(f"""<div class="stats">
        <div><span>Open issues</span><b>{len(active)}</b></div>
        <div><span>High priority</span><b>{high}</b></div>
        <div><span>Resolved</span><b>{done}</b></div></div>""", unsafe_allow_html=True)
    if not active:
        st.info("No open issues. Report a problem when you spot one.")
    for r in active:
        number = r["id"]
        with st.container(border=True):
            priority = board.priority(r)
            badge = ":orange-background[High priority]" if priority == "High" else ":blue-background[Normal priority]"
            st.markdown(f"{badge}   ·   #{number}   ·   Open for {int(board.minutes(r))} min")
            st.subheader(r["kind"])
            st.write(label(r["place"]) + " · " + places[r["place"]]["floor"])
            if r["kind"] == board.LEAK:
                loss = board.minutes(r) * r["rate"]
                st.markdown(f"""<div class="loss"><b>{loss:,.2f} L</b> estimated since report
                    <div class="quiet">Assumes continuous flow at {r['rate']:g} L/min ·
                    {r['rate']*60:g} L/hour</div></div>""", unsafe_allow_html=True)
            st.caption(f"1 initial report · {r['votes']} additional confirmation(s)")
            if desk:
                if st.button("Mark fixed in demo", key=f"fix{number}"):
                    board.resolve(number)
                    st.rerun()
            elif r["seen"]:
                st.caption("✓ You reported or confirmed this issue in this session.")
            elif st.button("I see this too", key=f"confirm{number}"):
                board.confirm(number, visitor)
                st.rerun()
    if done:
        with st.expander(f"Resolved issues ({done})"):
            for r in (item for item in rows if item["fixed"]):
                st.markdown(f"**#{r['id']} · {r['kind']}** — {label(r['place'])}")
                duration = board.minutes(r)
                st.caption(f"Closed after {duration:.1f} min · {r['votes']} additional confirmation(s)")
                if r["kind"] == board.LEAK:
                    st.write(f"Estimated loss before closure: {duration*r['rate']:,.2f} L")


page = st.radio("Navigate", ["Pulse", "Facilities", "Demo desk"], horizontal=True,
                label_visibility="collapsed")
st.caption("Fictional locations · Shared demonstration · No official alerts")
if "notice" in st.session_state:
    st.success(st.session_state.pop("notice"))
if page == "Facilities":
    finder()
elif page == "Pulse":
    st.subheader("Campus Pulse")
    if st.button("Report a problem", type="primary", use_container_width=True):
        report_form()
    feed()
    with st.expander("How is priority decided?"):
        st.write("Leaks and water outages get high priority immediately. Other issues become high priority after three additional confirmations or one hour. Confirmations count browser sessions, not verified students.")
else:
    st.subheader("Maintenance simulator")
    st.info("Anyone in this demo can close sample reports. This does not contact maintenance staff.")
    feed(desk=True)
