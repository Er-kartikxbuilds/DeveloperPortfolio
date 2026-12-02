import json
import urllib.request

url = "https://api.github.com/users/Er-kartikxbuilds"
req = urllib.request.Request(url, headers={"User-Agent": "DeveloperPortfolio-Script"})

with urllib.request.urlopen(req, timeout=10) as resp:
    data = json.loads(resp.read().decode("utf-8"))

print("Login:", data.get("login"))
print("Public Repos:", data.get("public_repos"))
print("Followers:", data.get("followers"))
