# robot_browser

Browser‑automation test suite built with [Robot Framework](https://robotframework.org/) and the
[Browser library](https://marketsquare.github.io/robotframework-browser/) (`robotframework-browser`),
which is **Playwright‑based, not Selenium**.

The suite drives two public demo portals:

- **SauceDemo** — <https://www.saucedemo.com/>
- **The Internet** (herokuapp) — <https://the-internet.herokuapp.com/>

Tests follow a **Page Object** design: test cases describe only the business flow, while all
locators and interaction logic live in per‑page resource files. Each test is atomic and independent —
it opens its own browser session in `[Setup]` and closes it in `[Teardown]`.

## Project structure

```
robot_browser/
├── run.py                       # Python runner: runs the suite into a timestamped results/ dir
├── requirements.txt             # Python dependencies
├── test/                        # Test suites (business flows only)
│   ├── saucedemo.robot
│   └── theinternet.robot
├── src/                         # Reusable Robot resources
│   ├── common.resource          # Browser Library import + session lifecycle + generic helpers
│   ├── saucedemo_shared.resource     # Portal library: imports all SauceDemo page objects + data
│   ├── theinternet_shared.resource   # Portal library: imports all "The Internet" page objects + data
│   └── page_object/
│       ├── saucedemo/           # login, products, cart
│       └── theinternet/         # addremove, dropdown, login, slider, checkboxes, basicauth,
│                                # menu, keypresses, contextmenu, entryad, download, tinymce,
│                                # statuscodes, upload
├── resources/                   # Business test data (YAML, flat structure)
│   ├── saucedemo.yaml
│   └── theinternet.yaml
└── results/                     # Test reports (log.html, report.html, output.xml) — git‑ignored
```

**How the layers fit together:** a suite in `test/` imports a single *portal library*
(`*_shared.resource`), which in turn imports `common.resource` (Browser Library + shared keywords),
every page object for that portal, and the portal's YAML data file. Test cases therefore call only
high‑level business keywords.

## Requirements

- **Python 3.9+**
- **Node.js** — bundled and installed automatically by `rfbrowser init` (no system install needed)
- Python packages pinned in `requirements.txt`. Key ones:
  - `robotframework` — the test framework
  - `robotframework-browser` — the Playwright‑based Browser library
  - `robotframework-assertion-engine` — assertion helpers used by Browser
  - plus supporting libs (`grpcio`, `protobuf`, `PyYAML`, `click`, `psutil`, …)

## Setup

The Browser library needs a **two‑step install** — `pip` alone is not enough. After installing
requirements, `rfbrowser init` downloads the bundled Node.js and Playwright browser binaries:

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
rfbrowser init          # installs Node deps + browsers; required before any test runs
```

## Running the tests

### Using the Python runner (recommended)

`run.py` writes reports into a fresh timestamped folder under `results/`:

```bash
python run.py                      # run everything in test/
python run.py -f test/saucedemo.robot     # run one suite
python run.py -d results/my_run           # choose the output directory
```

| Flag | Meaning | Default |
| --- | --- | --- |
| `-f`, `--testfolder` | Suite file or folder to run | `test` |
| `-d`, `--outdir` | Report output directory | `results/<timestamp>` |

### Using `robot` directly

```bash
robot --outputdir results test/                          # run all suites
robot --outputdir results test/theinternet.robot         # run one suite
robot --test "Valid Login With Standard User" test/saucedemo.robot   # single test by name
robot --include saucedemo test/                          # run by tag (saucedemo / the_internet)
```

Each run emits `log.html`, `report.html`, and `output.xml` in the output directory.

## Configuration

Browser behaviour is controlled by variables in `src/common.resource`; override them on the command
line with `--variable`:

```bash
robot --variable HEADLESS:False --variable BROWSER:firefox --outputdir results test/
```

| Variable | Default | Purpose |
| --- | --- | --- |
| `${BROWSER}` | `chromium` | Browser engine (`chromium`, `firefox`, `webkit`) |
| `${HEADLESS}` | `${TRUE}` | Run headless; set `False` to watch the browser |

Business data (usernames, products, expected values, …) lives in the `resources/*.yaml` files rather
than in the tests.
