#!/usr/bin/env python3
"""Select the build environment required by the changed Formula."""

import argparse
import json
from pathlib import Path
import sys

from approved_bottles import CandidateError, GitHub, formula_path

BUILDERS = {
    "xcode-runnerkit-public": "/Applications/Xcode.app/Contents/Developer",
    "macos-26": "/Applications/Xcode_26.6.app/Contents/Developer",
    "xcode-27": "/Applications/Xcode_27.0.app/Contents/Developer",
}


def builder(files, *, public_vm=False):
    paths = {item["filename"] for item in files if formula_path(item["filename"]) and item["status"] != "removed"}
    if len(paths) > 1:
        raise CandidateError("Submit each Formula in a separate PR so its bottle and installation checks run independently.")
    if public_vm:
        runner = "xcode-runnerkit-public"
    else:
        runner = "xcode-27" if paths & {"Formula/xcode-mcpkit.rb", "Formula/privateheaderkit.rb"} else "macos-26"
    return dict(runner=runner, developer_dir=BUILDERS[runner],
                custom_service="true" if "Formula/custom-xcode-build-service.rb" in paths else "false",
                xcode_mcpkit="true" if "Formula/xcode-mcpkit.rb" in paths else "false")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo", required=True)
    parser.add_argument("--public-vm", action="store_true")
    parser.add_argument("--pr", type=int)
    parser.add_argument("--head")
    parser.add_argument("--github-output", type=Path, required=True)
    args = parser.parse_args()
    try:
        files = []
        if args.pr:
            github = GitHub(args.repo)
            if github.api(f"pulls/{args.pr}")["head"]["sha"] != args.head:
                raise CandidateError("The PR head changed before selecting its build environment.")
            files = github.pages(f"pulls/{args.pr}/files")
        selected = builder(files, public_vm=args.public_vm)
        with args.github_output.open("a") as output:
            for key, value in selected.items():
                output.write(f"{key}={value}\n")
        print(json.dumps(selected))
        return 0
    except (CandidateError, KeyError, ValueError, OSError) as error:
        print(f"error: {error}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main())
