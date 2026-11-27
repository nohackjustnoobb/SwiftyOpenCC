import json
from pathlib import Path


START = "// BEGIN GENERATED OPENCC PATHS\n"
END = "// END GENERATED OPENCC PATHS\n"
ROOT = Path(__file__).resolve().parents[2]
OPENCC = ROOT / "OpenCC"


def dependency(name):
    matches = sorted(
        path
        for path in (OPENCC / "deps").iterdir()
        if path.is_dir() and (path.name == name or path.name.startswith(name + "-"))
    )
    if len(matches) != 1:
        raise SystemExit(f"Expected one bundled {name} directory, found {len(matches)}")
    return matches[0]


def swift_array(name, paths):
    values = ",\n".join(f"    {json.dumps(path)}" for path in paths)
    return f"let {name} = [\n{values}\n]"


def main():
    marisa = dependency("marisa").relative_to(OPENCC)
    darts = dependency("darts-clone")
    if (darts / "include").is_dir():
        darts /= "include"

    marisa_exclusions = sorted(
        path.relative_to(OPENCC).as_posix()
        for path in (OPENCC / marisa).iterdir()
        if path.name not in {"include", "lib"}
    )
    # The Swift wrapper builds conversion chains without the CMake config loader.
    unused_sources = {"Config.cpp", "SimpleConverter.cpp", "py_opencc.cpp"}
    core_sources = sorted(
        path.relative_to(OPENCC).as_posix()
        for path in (OPENCC / "src").glob("*.cpp")
        if not path.name.endswith("Test.cpp") and path.name not in unused_sources
    )
    if not core_sources:
        raise SystemExit("No OpenCC C++ sources found")

    declarations = [
        f"let marisa = {json.dumps(marisa.as_posix())}",
        f"let dartsHeaders = {json.dumps(darts.relative_to(OPENCC).as_posix())}",
        swift_array("marisaExclusions", marisa_exclusions),
        swift_array("coreSources", core_sources),
    ]

    manifest = ROOT / "Package.swift"
    before, generated = manifest.read_text(encoding="utf-8").split(START)
    _, after = generated.split(END)
    manifest.write_text(before + START + "\n".join(declarations) + "\n" + END + after, encoding="utf-8")


if __name__ == "__main__":
    main()
