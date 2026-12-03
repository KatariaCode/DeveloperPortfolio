# API Summary

## What is a REST API?
A REST API lets one program talk to another over the internet using URLs and HTTP methods like GET. The server sends back data, usually in JSON format.

## HTTP Status Codes Observed
- **200**: the request worked and the data was returned.
- **404**: the thing I asked for was not found.

## jq Filter Used
`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

- `{ }` builds a new JSON object with only the fields I want.
- `.name`, `.public_repos`, `.followers`, `.created_at` pick those fields from the GitHub response.
- `name:`, `repos:`, `followers:`, `joined:` are the short key names shown in the output.
