# API Interaction Summary

## What is a REST API?
A REST API allows a client application to send HTTP requests (such as GET) over standard URLs and receive structured data, usually in JSON format. It works statelessly so different tools or scripts can read and work with data cleanly.

## HTTP Status Codes
- **200 OK:** The request succeeded and the server returned the requested data.
- **404 Not Found:** The requested resource, user, or endpoint does not exist on the server.

## jq Filter Explanation
Filter used: `cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`
- `{ ... }` builds a new JSON object containing only the selected fields.
- `.name` extracts the profile display name (`null` because no display name is set on the GitHub account).
- `.public_repos` extracts the count of public repositories (`9`).
- `.followers` extracts the number of followers (`1`).
- `.created_at` extracts the account creation timestamp (`2026-10-17T15:25:49Z`).
