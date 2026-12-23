#!/bin/bash

set -e

# Create project folder
mkdir -p ~/StudentDashboard
cd ~/StudentDashboard

# check and install uv
if ! command -v uv >/dev/null 2>&1; then
	echo "uv not found. Installing uv."
	curl -LsSf https://astral.sh/uv/install.sh | sh
	export PATH="$HOME/.local/bin:$PATH"
fi

# environment
if [ ! -d ".venv" ]; then
	echo "Creating virtual environment."
	uv venv
else
	echo "'.venv' exists. Skipping creation"
fi

# libraries
if ! .venv/bin/python -c "import streamlit, pandas" >/dev/null 2>&1; then
	echo "Installing libraries."
	uv pip install --python .venv/bin/python streamlit pandas
else
	echo "libraries already installed."
fi

# dashboard
cat > app.py <<'PY'
import streamlit as st
import pandas as pd

# Create sample data and CSV file
data = {
    	"Name": ["Thida", "Aye Aye", "Mg Mg", "Malar", "Kyaw Kyaw"],
   	"Maths": [85, 90, 78, 92, 88],
	"History": [83, 94, 50, 87, 80]
}

df = pd.DataFrame(data)
df.to_csv("students.csv", index=False)

#  dashboard
st.write("## Student Performance Dashboard")
st.caption("**Nyein Min Soe** · Parami University · Operating Systems and Network · `nminnsoe@gmail.com`")

m1, m2, m3 = st.columns(3)
m1.metric("Overall Average", f"{df[["Maths", "History"]].mean(axis=1).round(1)}")

col1, col2 = st.columns([1, 2])

with col1:	
	st.write("##### Student scores")
	st.dataframe(df.set_index("Name"))

	with st.expander("More about the data", expanded=False):
		st.write(
			"This is just a mock sample data. "
			"There are 5 people with different grades on Mathamatics and History class. "
			"The table is given below and the visualization is on the barchart beside."
			)

with col2:
	st.write("##### Barchart")
	choice = st.radio("Select an option", ["Both", "Maths", "History"], horizontal=True)

	if choice == "Both":
			st.bar_chart(df, x="Name", y=["Maths", "History"], stack=False, height=320)
	else:
			st.bar_chart(df, x="Name", y=choice, height=320)
PY

# Run the dashboard
.venv/bin/streamlit run app.py
