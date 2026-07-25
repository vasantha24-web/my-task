import json
import os
from pathlib import Path

def get_output_path():
    # Use /app if writable/exists, otherwise check local workspace
    if Path("/app/output.json").exists():
        return Path("/app/output.json")
    return Path("output.json")

def test_output_exists():
    """The agent must write the output file."""
    output_file = get_output_path()
    assert output_file.exists(), f"Output file {output_file} does not exist"

def test_output_schema():
    """output.json must contain required keys."""
    output_file = get_output_path()
    data = json.loads(output_file.read_text())
    assert "status" in data, "Missing 'status' key in output.json"
    assert data["status"] == "success", "Status key value is not 'success'"
