#!/bin/env python3
import argparse
import requests
import subprocess
import os
import yaml

def load_clash_config():
    config_path = os.path.expanduser("~/.local/share/io.github.clash-verge-rev.clash-verge-rev/config.yaml")
    if os.path.exists(config_path):
        with open(config_path) as f:
            return yaml.safe_load(f)


def main():
    parser = argparse.ArgumentParser(description='Switch mihomo mode')
    parser.add_argument('-m', '--mode', choices=['direct', 'global', 'rule'], help='Proxy mode')
    parser.add_argument('-c', '--cycle', default='rule+direct', help='Cycle modes (e.g. "rule+direct")')
    parser.add_argument('-u', '--url', help='Mihomo Url')
    parser.add_argument('-s', '--secret', help='Mihomo Secret')
    args = parser.parse_args()

    url = args.url
    if not url:
        config = load_clash_config()
        if config:
            url = config.get("external-controller")
            url = f"http://{url}"
    url = f"{url}/configs"
    headers = {}
    secret = args.secret
    if not secret:
        config = load_clash_config()
        if config:
            secret = config.get("secret")
    if secret:
        headers["Authorization"] = f"Bearer {secret}"
    mode = args.mode
    if not mode:
        response = requests.get(url, headers=headers)
        assert response.status_code == 200, "Invalid url or secret"
        data = response.json()
        current_mode = data["mode"]
        available_mods = [x for x in args.cycle.split("+") if x in ["direct", "rule", "global"]]
        assert len(available_mods) > 0, "Available cycle mods are not specified or incorrect"
        if not current_mode in available_mods:
            mode = available_mods[0]
        else:
            index = available_mods.index(current_mode)
            index = index + 1 if index < (len(available_mods) - 1) else 0
            mode = available_mods[index]
    payload = {'mode': mode}
    response = requests.patch(url, headers=headers, json=payload)
    assert response.status_code in [204, 200], "Invalid url or secret"
    subprocess.run(["notify-send", "Mihomo", f"Proxy switched to '{mode}' mode"])
    print(mode)

if __name__ == "__main__":
    main()
