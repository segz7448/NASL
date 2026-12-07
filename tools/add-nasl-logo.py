#!/usr/bin/env python3
"""Insert or verify the required NASL Nova identity block in a README.

The NASL license text (LICENSE, "About this document" section) makes the
display of the animated Nova Inc. logo a condition of adopting the
license: the logo must appear in the project's README, immediately under
its license-section heading, and may not be removed, altered, hidden, or
replaced while the project is presented as licensed under the NASL.

Usage:
  python3 tools/add-nasl-logo.py README.md          insert the README block if missing
  python3 tools/add-nasl-logo.py --credits FILE     append the credits notice to FILE if missing
  python3 tools/add-nasl-logo.py --check FILE       verify presence; exit 1 if missing

The check accepts either the README image block or the credits notice:
any file that carries the logo URL passes. The script never edits a
LICENSE file. Showing the logo does not claim or imply a trademark
registration, a clearance, legal review, or endorsement.
"""
import sys

RAW = "https://raw.githubusercontent.com/segz7448/NASL/main/assets/nova-inc-logo.svg"
HOME = "https://license.novamail.store/"
IMG = '<a href="%s"><img src="%s" alt="NOVA INC." width="168" height="36"></a>' % (HOME, RAW)
STMT = "Licensed under the Nova All-purpose Software License (NASL), Version 1.0."
CREDITS = ("\nNova identity (required by the NASL license, Section 4)\n"
           "Logo: %s\n%s\n" % (RAW, STMT))


def has_block(text):
    return RAW in text


def insert(text):
    lines = text.splitlines()
    for i, line in enumerate(lines):
        s = line.strip().lower()
        if s.startswith("## ") and "license" in s:
            out = lines[:i + 1] + ["", IMG, ""] + lines[i + 1:]
            return "\n".join(out) + "\n"
    return (text.rstrip("\n") + "\n\n## License\n\n" + IMG + "\n\n"
            + STMT + " See the `LICENSE` file.\n")


def main():
    args = sys.argv[1:]
    check = "--check" in args
    credits = "--credits" in args
    args = [a for a in args if a not in ("--check", "--credits")]
    if len(args) != 1:
        sys.exit("usage: add-nasl-logo.py [--check | --credits] FILE")
    path = args[0]
    text = open(path, encoding="utf-8").read()
    if check:
        if has_block(text):
            print("logo block present")
            return 0
        print("logo block MISSING in %s" % path, file=sys.stderr)
        return 1
    if has_block(text):
        print("already present, no change")
        return 0
    if credits:
        open(path, "a", encoding="utf-8").write(CREDITS)
        print("credits notice appended")
        return 0
    open(path, "w", encoding="utf-8").write(insert(text))
    print("logo block inserted under the license heading")
    return 0


if __name__ == "__main__":
    sys.exit(main())
