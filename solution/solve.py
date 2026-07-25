import json
import os

# Create sample output data
output_data = {
    "status": "success",
    "message": "Task processed correctly"
}

# Use local directory if /app is not writable
out_dir = "/app" if os.path.exists("/app") and os.access("/app", os.W_OK) else "."
os.makedirs(out_dir, exist_ok=True)

out_file = os.path.join(out_dir, "output.json")
with open(out_file, "w") as f:
    json.dump(output_data, f, indent=2)

print(f"Helper script executed successfully! Output saved to {out_file}")
