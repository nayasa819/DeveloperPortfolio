# API Interaction Summary

## What is a REST API?
A REST (Representational State Transfer) API is a web service interface that allows client applications to request and exchange data with a server over HTTP using standard methods like GET, POST, PUT, and DELETE. Responses are typically returned in lightweight structured formats such as JSON. Because REST APIs are stateless, each request contains all necessary information for the server to process it independently.

## HTTP Status Codes Observed
- **200 (OK):** Indicates that the HTTP request succeeded and the server returned the requested JSON payload (for example, fetching `https://api.github.com/users/nayasa819` or `https://jsonplaceholder.typicode.com/posts`).
- **404 (Not Found):** Indicates that the requested resource or endpoint does not exist on the server (for example, requesting a non-existent GitHub username or invalid URL path).

## `jq` Filter Used and Breakdown
Filter used:
`cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

- `cat API/github_profile.json` outputs the saved GitHub user JSON and pipes (`|`) it to `jq`.
- `{ ... }` builds a new custom JSON object with only the four chosen keys.
- `name:.name` extracts the `.name` field (`"Nayasa"`) into the `name` key.
- `repos:.public_repos` extracts `.public_repos` (`11`) into the `repos` key.
- `followers:.followers` extracts `.followers` (`0`) into the `followers` key.
- `joined:.created_at` extracts `.created_at` (`"2026-09-22T04:46:34Z"`) into the `joined` key.
