# bash-streamlit-dashboard-demo

Automate setting up, creating, and launching an interactive **Student Performance Dashboard** with a single Bash script (`.sh`).

## Dashboard Preview

![Student Performance Dashboard](dashboard-preview.jpg)

*Example preview of Dashboard.*

---

## Project Structure

```text
bash-streamlit-dashboard-demo/
├── dashboard-preview.jpg
├── README.md
└── student_dashboard.sh
```

When executed, `student_dashboard.sh` switches into `~/StudentDashboard`, creates a `.venv` environment with `uv`, installs `streamlit` and `pandas`, writes `app.py` (which also exports `students.csv`), and launches the dashboard.

---

## Prerequisites

- **Python 3.x** (`python3` or `python`)
- **pip**
- **Bash shell** (built-in on Linux/macOS; **Git Bash** or **WSL** on Windows)

---

## Run Commands by OS

### Linux / macOS

```bash
chmod +x student_dashboard.sh
./setup.sh
```

### Windows — Git Bash (Recommended)

Open **Git Bash** in the project folder:

```bash
bash student_dashboard.sh
```

### Windows — WSL

Open your WSL terminal in the project folder:

```bash
chmod +x student_dashboard.sh
./setup.sh
```

### Windows — PowerShell / CMD (Fallback via Git Bash or WSL)

PowerShell and CMD do not execute `.sh` files natively. Call Git Bash or WSL directly:

```powershell
& "C:\Program Files\Git\bin\bash.exe" ./student_dashboard.sh
```
---
## Complete `student_dashboard.sh`
<details>
<summary>View <code>student_dashboard.sh</code> (click to expand)</summary>
```bash
#!/bin/bash

# Create project folder
mkdir -p ~/StudentDashboard
cd ~/StudentDashboard

# environment and install libraries
uv venv
uv pip install --python .venv/bin/python streamlit pandas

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

# Show dashboard
st.write("## Student Performance Dashboard")
st.caption("**Nyein Min Soe** · Parami University · Operating Systems and Network · `nminnsoe@gmail.com`")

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
			st.bar_chart(df, x="Name", y=["Maths", "History"], stack=False, height=300)
	else:
			st.bar_chart(df, x="Name", y=choice, height=300)
PY

# Run the dashboard
.venv/bin/streamlit run app.py
```

---

## Stop & Troubleshooting

- **Stop the server:** Press `Ctrl + C` in the terminal.
- **Port 8501 in use:** Run `streamlit run app.py --server.port 8502`.
