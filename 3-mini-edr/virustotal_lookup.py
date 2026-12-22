
import os
import re
import sys
import requests

API_KEY = os.getenv("VT_API_KEY")
URL = "https://www.virustotal.com/api/v3/files/"

if len(sys.argv) != 2:
    print("Usage: python virustotal_lookup.py <SHA-256>")
    sys.exit(1)

file_hash = sys.argv[1]

if not re.fullmatch(r"[a-fA-F0-9]{64}", file_hash):
    print("Error: Invalid SHA-256 hash.")
    sys.exit(1)

if not API_KEY:
    print("Error: VT_API_KEY environment variable is missing.")
    sys.exit(1)

headers = {
    "x-apikey": API_KEY
}

try:
    response = requests.get(
        URL + file_hash,
        headers=headers,
        timeout=30
    )

    if response.status_code == 200:
        data = response.json()
        stats = data["data"]["attributes"]["last_analysis_stats"]

        print("VirusTotal Scan Results")
        print(f"SHA-256: {file_hash}")
        print(f"Malicious: {stats.get('malicious', 0)}")
        print(f"Suspicious: {stats.get('suspicious', 0)}")
        print(f"Harmless: {stats.get('harmless', 0)}")
        print(f"Undetected: {stats.get('undetected', 0)}")

    elif response.status_code == 404:
        print("Hash not found in VirusTotal.")

    elif response.status_code == 401:
        print("Error: Invalid API key.")

    elif response.status_code == 429:
        print("Error: API rate limit exceeded.")

    else:
        print(f"HTTP error: {response.status_code}")

except requests.exceptions.RequestException as error:
    print(f"Connection error: {error}")
