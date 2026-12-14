.. _developer_cicd_workflow:

CI/CD Workflow
==============

This document describes the ``Test`` workflow, defined in
``.github/workflows/test.yml``. It builds the project on Windows, Ubuntu and
macOS, saves each build as an artifact, and runs the regression tests against
that artifact in a separate job.

.. contents:: Contents
   :local:
   :depth: 2

Overview
--------

Each platform has a build job and a test job::

    win_build     -->  build-windows-UCRT64  -->  win_test

    ubuntu_build  -->  build-ubuntu-24.04    -->  ubuntu_test
                       build-ubuntu-26.04

    macos_build   -->  build-macos-15        -->  macos_test
                       build-macos-26

The middle column lists the artifacts passed from build to test. The three
platforms run independently of each other.

Triggers
--------

.. list-table::
   :header-rows: 1
   :widths: 25 75

   * - Event
     - When the workflow runs
   * - ``push``
     - Commits pushed to ``main``
   * - ``pull_request``
     - Pull requests that target ``main``
   * - ``schedule``
     - Weekly, Sunday at 00:00 UTC (``0 0 * * 0``), on the default branch

Pushes and pull requests are skipped when every changed file matches one of
these patterns:

* ``docs/**``
* ``**/*README*``
* ``**.md``
* ``**.rst``

The scheduled run ignores these filters.

.. note::

   If branch protection requires checks from this workflow, a documentation-only
   pull request will wait on them indefinitely, because the skipped workflow
   never reports a status.

A new run cancels any run still in progress for the same workflow and Git ref.

Global settings
---------------

.. list-table::
   :header-rows: 1
   :widths: 25 15 60

   * - Variable
     - Value
     - Purpose
   * - ``BUILD_TYPE``
     - ``release``
     - Build type passed to ``make``
   * - ``BUILD_DIR``
     - ``build``
     - Directory packed after the build and restored before testing

Platforms
---------

.. list-table::
   :header-rows: 1
   :widths: 25 20 20 35

   * - Runner
     - Compiler
     - Build command
     - Dependency script (in ``.github/workflows/``)
   * - ``windows-latest`` (MSYS2 UCRT64)
     - ``gcc`` / ``g++``
     - ``make compile``
     - ``build_dependency_win-msys2-UCRT64.sh``
   * - ``ubuntu-24.04``
     - ``gcc-13`` / ``g++-13``
     - ``make all``
     - ``build_dependency_ubuntu.sh``
   * - ``ubuntu-26.04``
     - ``gcc-15`` / ``g++-15``
     - ``make all``
     - ``build_dependency_ubuntu.sh``
   * - ``macos-15``
     - ``clang`` / ``clang++``
     - ``make all``
     - ``build_dependency_macos.sh``
   * - ``macos-26``
     - ``clang`` / ``clang++``
     - ``make all``
     - ``build_dependency_macos.sh``

Windows and macOS also install the Python packages in ``requirements.txt``
into a virtual environment named ``myenv``.

Build jobs
----------

Each build job:

#. Checks out the repository (Windows includes submodules).
#. Installs dependencies.
#. Restores the compiler cache (``ccache``).
#. Builds with one parallel job per CPU core.
#. Packs ``BUILD_DIR`` into a ``.tar.gz`` archive.
#. Uploads the archive as an artifact.

Artifacts
---------

Artifacts are named ``build-windows-<msystem>`` on Windows and ``build-<os>``
on Ubuntu and macOS. They are kept for 7 days. The upload fails if the archive
is missing.

``tar`` is used because a plain artifact upload does not preserve executable
permissions. Since the archive is already compressed, the upload step sets
``compression-level: 0``.

Test jobs
---------

Each test job runs on a fresh runner:

#. Checks out the repository.
#. Sets the modification time of all source files to 1 January 2000.
#. Installs the same dependencies as the build job.
#. Downloads and extracts the matching artifact.
#. Runs the regression test:

   .. code-block:: bash

      make reg_test REG_TEST_TYPE=mosofa_sky130_basic

Step 2 is needed because a fresh checkout is newer than the restored build
outputs, which would make ``make`` rebuild them.

The test jobs use ``if: ${{ !cancelled() }}``, so one failed build does not
skip the tests for the other versions on that platform. The test job for the
failed build will fail at the download step; fix the build first.

Maintenance
-----------

Adding an OS version
~~~~~~~~~~~~~~~~~~~~

Add an entry to the ``matrix.config`` list of the build job. The test job
reuses the same matrix through a YAML anchor (``&ubuntu_strategy`` and
``*ubuntu_strategy``, for example), so it needs no change.

Artifact names depend only on the ``os`` value. If two entries share an ``os``
(for example, two compilers on ``ubuntu-24.04``), add the compiler to the
artifact name, or the second upload will fail.

Changing dependencies or setup
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Anchors cover only the matrix. Setup steps are written out in both the build
job and the test job, so change both.

Adding a regression test
~~~~~~~~~~~~~~~~~~~~~~~~

Add a ``make reg_test REG_TEST_TYPE=<name>`` line to the ``Reg test`` step of
all three test jobs.

Reproducing a failure
---------------------

Download an artifact with the GitHub CLI:

.. code-block:: bash

   gh run download <run-id> --name build-ubuntu-24.04
   tar -xzf build-ubuntu-24.04.tar.gz

Use a matching operating system and a checkout of the same commit. CMake build
directories contain absolute paths, so a downloaded build may not work from a
different location. In that case, rebuild locally:

.. code-block:: bash

   make all BUILD_TYPE=release        # Windows: make compile
   make reg_test REG_TEST_TYPE=mosofa_sky130_basic

Troubleshooting
---------------

.. list-table::
   :header-rows: 1
   :widths: 40 60

   * - Symptom
     - Check
   * - ``tar`` cannot find ``build``
     - ``BUILD_DIR`` matches the output directory used by the ``Makefile``
   * - Test job cannot download the artifact
     - The matching build job succeeded, and the artifact has not expired
   * - Test fails on a missing file
     - The build may write outside ``BUILD_DIR``; add that path to the ``tar``
       command
   * - Test job recompiles the project
     - A source or generated file is newer than the restored outputs
   * - Python import error during tests
     - ``myenv`` is activated in the failing step (Windows and macOS)

Known limitations
-----------------

* The Windows and macOS cache keys use ``matrix.config.prefix``, which is not
  defined. As a result, ``macos-15`` and ``macos-26`` share a cache key.
* The Windows and macOS build steps override ``CCACHE_DIR``, which may stop the
  cache from being saved between runs.
* The macOS matrix passes ``cmake_flags`` to ``make``; the Ubuntu matrix defines
  them but does not pass them.
