# Coursework evidence

Use these headings to organise your own results and explanations. Replace
bracketed prompts and remove unused prompts. Supplied headings are permitted
reuse; the evidence and explanation must be your own. Refer to short saved
logs rather than pasting entire CI logs.

Staff will not open your private GitHub repository. Save PR pages and CI
runs as PDFs or screenshots, with short log excerpts, in `evidence/` and
give their paths below alongside the URLs.

Complete and commit this file with your other documentation before the final
release checks. Record the final release hash, CI run and fresh-checkout outcome
in the separately submitted `SUBMISSION.txt`, outside the repository, and
submit the final CI run as a separate PDF or screenshot.

## 1. Starting point and Git review

- Starting commit: 86939b890b39e7b787a445ecfb0abed550070199

- Reused lab files, tests and examples: The four arithmetic functions, 
interactive mode, existing tests and workflow examples will all be continued 
from the progress made in the labs through weeks 1-5, and will be expanded upon
through both my own additions and additional lab work.

- Feature branch and PR: Most recent Pr - Broken multiplication; 
https://github.com/Foes20/calculator/pulls?q=is%3Apr - shown in InitialPulls.png
  - Mid coursework: Most recent PR - Coursework: Steps 1-4;
https://github.com/Foes21/calculator/pull/4 - shown in coursework-pull.png

- Self-review: Before beginning with the new test cases, I checked the diff of the most recent 
commits, which displayed all changes made to the current state of the
calculator. From this, I determined that the additions I make through this 
coursework will allow a small file of calculations to be input, processed
and returned with the correct values.

## 2. Test failure, diagnosis and fix

Plan this before fixing the chosen missing requirement or defect. An initially
missing feature is acceptable; retain the test in the final suite.

- Requirement and retained test: R5/R7; Executing test_batch_calculator.py to 
ensure that batch_calculator.py is able to process data correctly, returning the
appropriate failure message or calculation outcome.

- Expected result and actual failure: When a valid operator and operand are 
entered, the values should be combined and returned to the function that called
batch_calculator. If invalid data is entered, an error should be returned 
instead. However, all entered data returns NotImplementedError, as the contents
of batch_calculator has not yet been written, thus always returns the same error.

- Before/fix commits: 
    Before commit: e70416f8c72c545012e2ecec9ad2a0cd9f0e7e17
    Fixed commit: 3af2479ddcd2d091b87fc17897afaf0404e01c80
    
- Failing/passing local runs:
    Failing local run: python3 -m pytest -v, returns NotImplementedError for each
    of the tests described in test_batch_calculator, with original calcualtor 
    tests still passing successfully; log details stored in
    evidence/local-before.txt
    Passing local run: python3 -m pytest -v, returns passed for each of the new 
    tests and the original tests; log details stored in
    evidence/local-after.txt
    
- Failing/passing CI runs:
    Failing CI run: https://github.com/Foes21/calculator/actions/runs/44952232475
    Commit e70416f, log details found in evidence/ci-before.txt and 
    evidence/ci-before.png
    Passing CI run: https://github.com/Foes21/calculator/actions/runs/45034118790
    Commit 3af2479, log details found in evidence/ci-after.txt and
    evidence/ci-before.png
    
- CI diagnosis: The event was initiated by attempting to push the contents of 
test_batch_runner and batch_runner to the coursework branch, along with the 
additional provided files, causing the new CI workflow to start. This executed on
a Linux platform using Python 3.11, and contained the tasks dictated through
ci.yml. Upon reaching the 'tests' phase, a failure occurred with each of the new 
tests in test_batch_calculator, returning the error message 
'NotImplementedError: Complete process_calculation for the coursework'

- Cause and implementation fix: By completing the contents of batch_calculator,
all of the operations were able to be performed correctly, including returning 
the appropriate error message, if the inputs were not valid. This allowed the 
assertions in test_batch_calculator to be marked as successful, thus allowing 
all tests to pass.


## 3. Repeatable checks and local hook

- Common check script: check.sh, stored in the main calculator repository, 
executed by either ./check.sh from the repository or bash check.sh

- Prerequisites and hook installation: Described in README.md

- Blocked commit attempt: Upon attempting to commit a change to batch_calculator, 
which replaced the 'add' string with 'addition', as two tests failed during the 
pre-commit checks, the commit was not saved. A full log of the errors is detailed 
in evidence/pre-commit-hook-before.txt, alongside the current state of the working
tree. Base commit: cd8f431812d7514ac1ab9aa21d1cac046ae9fe97

- Permitted commit after the fix: After resolving the error by changing the 
'addition' string back to 'add', all tests were able to pass, thus allowing the 
commit to be made (details shown in evidence/pre-commit-hook-after.txt).
Hash afterward: 38025dc0a56e533822a6d8d0e6c97dc37c20d31e

- Hook limitations and independent CI checks: As the hook must be manually 
enabled when creating a new checkout, there is the possibility for a faulty commit
to be made, with no pre-commit hook active, leading to errors being pushed to the
branch. By using CI checks separately, which cannot be bypassed when pushing, it 
ensures that the tests will be ran, and only stable code will be accepted.

The hook may use the same failure case as section 2 or another case. A blocked
commit attempt has no new commit hash; identify its base commit and changes.

## 4. Native and container batch runs

- Native normal/mixed runs: 
  - Native normal run: python3 batch_runner.py data/normal.csv 
    evidence/native-results.csv; output saved in evidence/native-results.csv
  - Native mixed run: python3 batch_runner.py data/mixed.csv 
    evidence/native-mixed-results.csv; output saved in 
    evidence/native-mixed-results.csv

- Container build/run commands and image tag: Described in README.md, outputs for
normal and mixed runs contained in evidence/container-results.csv and 
evidence/container-mixed-results.csv respectively.

- Input/output transfer: As specified in the README, file can be input into the 
container by including them in the run command after batch_calculator.py, then 
extracted from the container by describing the desired folder in the first part 
of the run command, then specifying the exact file after '/output/' at the end 
of the run command.

- Mixed-run interpretation: When initially testing mixed.csv, 7 errors occcurred, 
more than the expected 4 errors, due to the way that operations had been named, 
since my test_batch_calculator.py used abbreviated terms, whilst the mixed file 
did not. By allowing both short and full operation names to be used, the tests 
were able to pass as intended, with 4 failures and successes.

- Python version and Docker environment: Python 3.12.3 and Podman Engine 4.9.3,
on Ubuntu 24.04.3 LTS

## 5. Container checks in CI during development

- Checked-out source commit and CI run: 
  Hash for CI commit: 0e1215e727ca8bd44853ab772ed46f0b26ff8a7b
  CI URL: https://github.com/Foes21/calculator/actions/runs/46976370659
  The results of the CI run are saved in evidence/post-smoke-workflow.png

- Test gate, image build and smoke-test outcomes: Initially, the tests are executed,
via check.sh in the CI production pipeline, continuing on to build an image if 
the automated tests pass. The created image is tagged with coursework:smoke, and
if the image builds successfully, the smoke check will then be executed, 
allowing the process to complete if the results match the desired outcome.

- Smoke fixture and expected-output check: The input for the smoke check is stored
at data/smoke.csv, and covers each operation, as well as negative and decimal 
numbers. The output from the container is stored at data/smoke-results.csv, and 
will be compared to the contents of data/smoke-expected.csv once the calculations
are complete.

- Failure handling: When the test results do not match what is expected during the
smoke check, or the output file cannot be found, 1 is returned to the main CI 
workflow from where smoke.sh is called. This is considered a failure, meaning 
that the check has failed, and the CI process will not complete successfully, 
preventing the push/pull request.

## 6. Reproduction notes

- Checkout tested during development: 22acdc117b4371c68103be1f526eb7af108b851d

- Documented setup and commands tried: This is covered in README.md.

- Outcome and any limitations: The final program matches my original intentions,
as the final iteration of the calculator is able to handle both individual and 
batch inputs, depending upon the input location. It returns values to the correct
files, either the successful numeric outcome, or an error message based upon what
caused the failure. The only potential limitation during testing could be that 
there may have been more possible test cases that I could have implemented, such
as negatives and decimal values for each of the operations, instead of only testing
them in one case each.

The final fresh checkout must test the declared release commit. Record its
outcome in `SUBMISSION.txt` after the documentation is committed, CI passes
and the final commit is tagged. Do not create another commit just to insert
that commit's own hash or CI-run URL into this file.
