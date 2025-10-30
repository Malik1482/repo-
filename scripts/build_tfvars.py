#!/usr/bin/env python3
# scripts/build_tfvars.py
import sys, json, yaml, pathlib

def load(path):
    with open(path, 'r') as f:
        return yaml.safe_load(f)

def build_tfvars(req):
    tf = {}
    tf['mw_name'] = req.get('mw_name', 'mw-from-pipeline')
    tf['mw_description'] = req.get('mw_description', '')
    tf['mw_schedule'] = req.get('mw_schedule', 'rate(7 days)')
    tf['mw_duration'] = req.get('mw_duration', 120)
    tf['mw_cutoff'] = req.get('mw_cutoff', 30)
    # targets
    target = req.get('target', {})
    if target.get('by') == 'instance_ids':
        tf['instance_ids'] = target.get('instance_ids', [])
        tf['target_tag_key'] = ""
        tf['target_tag_value'] = ""
    else:
        tf['instance_ids'] = []
        tf['target_tag_key'] = target.get('tag_key', "")
        tf['target_tag_value'] = target.get('tag_value', "")
    # task specifics
    task = req.get('task', {})
    tf['task_type'] = task.get('type', 'reboot')
    tf['commands'] = task.get('commands', [])
    tf['reason'] = req.get('reason', '')
    tf['max_concurrency'] = str(req.get('max_concurrency', "1"))
    tf['max_errors'] = str(req.get('max_errors', "1"))
    tf['priority'] = int(req.get('priority', 1))
    return tf

def main():
    if len(sys.argv) < 2:
        print("Usage: build_tfvars.py <maintenance-request.yaml> [output.json]")
        sys.exit(2)
    req = load(sys.argv[1])
    tf = build_tfvars(req)
    out = sys.argv[2] if len(sys.argv) > 2 else "terraform/terraform.tfvars.json"
    pathlib.Path("terraform").mkdir(parents=True, exist_ok=True)
    with open(out, 'w') as f:
        json.dump(tf, f, indent=2)
    print("Wrote", out)

if __name__ == '__main__':
    main()
