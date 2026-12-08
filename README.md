# Nginx Log Analyser

This project was built as part of the [roadmap.sh Nginx Log Analyser project](https://roadmap.sh/projects/nginx-log-analyser).

A simple Bash script that analyzes Nginx access logs and displays the most frequent IP addresses, requested paths, response status codes, and user agents.

## Features

- Display the top 5 IP addresses with the most requests.
- Display the top 5 most requested paths.
- Display the top 5 HTTP response status codes.
- Display the top 5 user agents.
- Validate input arguments.
- Check whether the log file exists and is readable.

## Installation

Clone the repository:

```bash
git clone https://github.com/Nguyen-Thanh-Danh-0711/nginx-log-analyser.git
```

Navigate to the project directory:

```bash
cd nginx-log-analyser
```

Make the script executable:

```bash
chmod +x nginx-log-analyser.sh
```

## Usage

Run the script with a log file as an argument:

```bash
./nginx-log-analyser.sh access.log
```

You can also analyze another Nginx access log file by providing its path:

```bash
./nginx-log-analyser.sh /var/log/nginx/access.log
```

## Example Output

```text
Top 5 IP addresses with the most requests
   1087 178.128.94.113
   1087 142.93.136.176
   1087 138.68.248.85
   1086 159.89.185.30
    277 86.134.118.70
----------
Top 5 most requested paths
   4560 /v1-health
    270 /
    232 /v1-me
    127 /v1-list-workspaces
     75 /v1-list-timezone-teams
----------
Top 5 response status codes
   5740 200
    937 404
    621 304
    192 400
     30 166
----------
Top 5 user agents
   4347 DigitalOcean Uptime Probe 0.22.0
    513 Mozilla/5.0 ...
```

## Project Structure

```text
nginx-log-analyser/
├── README.md
├── nginx-log-analyser.sh
└── access.log
```

## Reference

- [roadmap.sh - Nginx Log Analyser](https://roadmap.sh/projects/nginx-log-analyser)
