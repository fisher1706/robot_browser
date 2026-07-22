# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

Browser automation test suite built with [Robot Framework](https://robotframework.org/) and the
[Browser library](https://marketsquare.github.io/robotframework-browser/) (`robotframework-browser`),
which is **Playwright-based, not Selenium**. Tests live in `.robot` files at the repo root.

`main.py` is an unused PyCharm-generated sample and is not part of the test suite.

## Setup

The Browser library needs a two-step install — `pip` alone is not enough. After installing
requirements, `rfbrowser init` downloads the bundled Node.js and Playwright browser binaries:

```bash
source .venv/bin/activate
pip install -r requirements.txt
rfbrowser init          # installs Node deps + browsers; required before any test runs
```

## Commands

```bash
robot basic_automate.robot                 # run a suite
robot --test "Test Name" basic_automate.robot   # run a single test case by name
robot --outputdir results basic_automate.robot   # write log.html/report.html elsewhere
```

Runs emit `log.html`, `report.html`, and `output.xml` in the working directory.

## Structure of a `.robot` file

Sections are `*** Settings ***`, `*** Variables ***`, `*** Keywords ***`, `*** Test Cases ***`.
- `Library    Browser` loads the Playwright-backed keywords (`New Browser`, `New Page`, `Click`, `Fill Text`, ...).
- User keywords defined under `*** Keywords ***` (e.g. `Open Webpage`) are only executed when a
  `*** Test Cases ***` section calls them. `basic_automate.robot` currently defines keywords but has
  no test cases, so `robot` runs a suite with zero tests until one is added.