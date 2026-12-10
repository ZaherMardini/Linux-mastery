#!/bin/bash

OUTPUT="grep_practice.txt"

names=("Ahmed" "John" "Sarah" "Michael" "David" "Lina" "Omar" "Sophia" "James" "Maya")
levels=("INFO" "WARNING" "ERROR" "DEBUG" "CRITICAL")
services=("nginx" "mysql" "ssh" "apache" "systemd" "docker" "firewall" "kernel")
messages=(
    "User logged in successfully"
    "Connection timeout occurred"
    "Database connection established"
    "Authentication failed"
    "File uploaded successfully"
    "Permission denied"
    "Service restarted"
    "Network interface disconnected"
    "Backup completed successfully"
    "Invalid configuration detected"
    "Request processed successfully"
    "Memory usage exceeded threshold"
    "New user account created"
    "Password changed successfully"
    "Connection refused by remote host"
)

words=(
    "apple orange banana computer network server client"
    "linux terminal command shell process memory"
    "security firewall authentication encryption password"
    "database query table record transaction backup"
    "system administrator configuration deployment"
    "cloud storage application development testing"
    "monitoring performance troubleshooting analysis"
    "access control permissions directory filesystem"
)

> "$OUTPUT"

for i in $(seq 1 1000); do
    name=${names[$((RANDOM % ${#names[@]}))]}
    level=${levels[$((RANDOM % ${#levels[@]}))]}
    service=${services[$((RANDOM % ${#services[@]}))]}
    message=${messages[$((RANDOM % ${#messages[@]}))]}
    word=${words[$((RANDOM % ${#words[@]}))]}

    day=$((RANDOM % 28 + 1))
    hour=$((RANDOM % 24))
    minute=$((RANDOM % 60))
    second=$((RANDOM % 60))

    ip="192.168.$((RANDOM % 255)).$((RANDOM % 255))"
    id=$((1000 + RANDOM % 9000))

    echo "2026-12-$(printf '%02d' "$day") $(printf '%02d:%02d:%02d' "$hour" "$minute" "$second") [$level] service=$service user=$name id=$id ip=$ip message=\"$message\" keywords=\"$word\"" >> "$OUTPUT"
done

echo "Generated $OUTPUT with 1000 lines."
