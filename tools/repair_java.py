#!/usr/bin/env python3
"""Repair the handful of invalid `??` type placeholders emitted by JADX 1.5.7.

JADX lost type information in two network/import helpers of the recovered Java
launcher. The placeholders are not Java syntax, so javac refuses the whole
module. Here we restore the types from how each local is actually used:

  C0041i: r2/r4/r5/r6/r7/r8 feed a `volatile HttpURLConnection i` field;
          r13/r14/r15/r16 are `File` values (isFile/renameTo/setLastModified).
          Registers that JADX filled with numeric constants are really null.
  C0032d0: r2 is a File (renameTo/delete/assignment to File locals); the initial
           "id" literal belongs to a different, unrelated constant register.

The script is idempotent and only touches the copy under android/app/src/main,
leaving the pristine JADX output in recovered/java intact.
"""

import os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
JAVA = os.path.join(ROOT, "android", "app", "src", "main", "java", "com", "lituty", "megacraftpe")

DECLARATIONS = {
    "r2": "HttpURLConnection",
    "r4": "HttpURLConnection",
    "r5": "HttpURLConnection",
    "r6": "HttpURLConnection",
    "r7": "HttpURLConnection",
    "r8": "HttpURLConnection",
    "r13": "File",
    "r14": "File",
    "r15": "File",
    "r16": "File",
}

NULL_ASSIGNMENTS = (
    "r2 = str3;",
    "r2 = 0;",
    "r5 = obj;",
    "r5 = 0;",
    "r6 = 0;",
    "r4 = 0;",
    "r7 = c;",
    "r8 = c2;",
    "r16 = 304;",
)


def repair_i(path: str) -> int:
    with open(path, encoding="utf-8") as fh:
        lines = fh.readlines()

    changed = 0
    for idx, line in enumerate(lines):
        stripped = line.strip()
        for name, java_type in DECLARATIONS.items():
            placeholder = f"?? {name};"
            if stripped == placeholder:
                indent = line[: len(line) - len(line.lstrip())]
                lines[idx] = f"{indent}{java_type} {name};\n"
                changed += 1
                break
        for assignment in NULL_ASSIGNMENTS:
            if assignment in line:
                indent = line[: len(line) - len(line.lstrip())]
                rhs = assignment.split("=", 1)[0].strip()
                lines[idx] = f"{indent}{rhs} = null;\n"
                changed += 1
                break

    with open(path, "w", encoding="utf-8", newline="\n") as fh:
        fh.writelines(lines)
    return changed


def repair_d0(path: str) -> int:
    with open(path, encoding="utf-8") as fh:
        text = fh.read()
    old = '        ?? r2 = "id";\n'
    if old not in text:
        return 0
    text = text.replace(old, "        File r2;\n", 1)
    with open(path, "w", encoding="utf-8", newline="\n") as fh:
        fh.write(text)
    return 1


def main() -> int:
    total = 0
    total += repair_i(os.path.join(JAVA, "C0041i.java"))
    total += repair_d0(os.path.join(JAVA, "C0032d0.java"))
    print(f"repaired {total} JADX placeholder(s)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
