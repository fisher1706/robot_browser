"""Run the Robot Framework suite, writing results to a timestamped directory."""

import argparse
import datetime as dt
import subprocess
import sys
from pathlib import Path


def parse_args(argv=None):
    default_outdir = Path("results") / dt.datetime.now().strftime("%Y_%m_%d__%H_%M_%S")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "-d",
        "--outdir",
        type=Path,
        default=default_outdir,
        help="Report output directory (default: %(default)s)",
    )
    parser.add_argument(
        "-f",
        "--testfolder",
        default="test",
        help="Test suite file or folder to run (default: %(default)s)",
    )
    return parser.parse_args(argv)


def main(argv=None):
    args = parse_args(argv)
    args.outdir.mkdir(parents=True, exist_ok=True)

    cmd = ["robot", "--outputdir", str(args.outdir), str(args.testfolder)]
    return subprocess.call(cmd)


if __name__ == "__main__":
    sys.exit(main())