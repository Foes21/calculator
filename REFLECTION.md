## Design Choice:
When writing test_batch_calculator.py, I decided to parameterise the test cases, 
as opposed to doing individual tests or an external file. This simplified the 
testing process, as it reduced the amount of required transfers between files, 
and condensed every test case into one larger test. Whilst this did make the 
calculator directory easier to manage, it did lead to a single test covering 
every case, which could make discerning the purpose of each test more difficult, 
due to less identifiers.

## Tests:
Expanding on the original test cases in test_calculator.py, 
test_batch_calculator.py included 9 new tests, including every operation, 
performing successful negative and decimal operations. This also covered each 
error case, to ensure the correct error returned each time. Once all tests passed 
successfully, the files data/normal.csv and data/mixed.csv were also tested, by 
comparing their outputs to data/normal.expected.csv and data/mixed.expected.csv 
respectively. Once both these comparisons returned 0, I could confirm that all 
data was being processed by the calculator correctly.

## Failure Diagnosis:
I encountered errors when I first began attempting to process the content of 
data/mixed.csv, as I was receiving 7 errors, instead of the anticipated, as shown 
in evidence/mixed-before.txt. By comparing the formatting of the input data to my 
test_batch_calculator.py, I identified that the names of operations differed, as 
I had abbreviated them all to 3 letters, whilst the input data used full words. 
To fix this, I allowed operations to be either abbreviated or in full, so both 
types of data would return the desired output. Upon re-executing the calculations, 
I received the expected 4 errors, and an exit status of 0, meaning it now worked 
as intended, with the final output being present in evidence/mixed-after.txt.

## Computer/CI Consistency:
To ensure that the environment that CI takes place in matches the local device, 
it first installs all modules listed in requirements-dev.txt, which is only pytest 
for this project. To test that the calculator was working as intended locally, I 
executed 'bash check.sh', which used pytest to perform all tests in test_calculator.py 
and test_batch_calculator.py, with all 18 passing. check.sh could then be executed 
again during the CI workflow, via the same command, and providing it returns the 
same value, the workflow will continue, ensuring that the output is consistent 
between local and CI executions.

## Containers:
To create a container, Podman is used, which builds the image from Dockerfile, 
to allow batches of inputs to be processed in a virtual environment. By using 
this during CI, it allows inputs to be tested in a container created every time 
the workflow runs, to prevent outdated files being used. Provided the input files 
to build the image are correct, the container should always output correct values, 
limiting the workflow from completing if the output file of data/smoke.csv is 
either missing or does not match data/smoke-results.csv .

## Future Improvement:
One feature I would add to calculator.py would be a new operation, such as the 
ability to compute powers. This would necessitate many more test cases, to ensure 
that negative powers would function correctly, and new, appropriate errors are 
returned for cases where 0 is put to a negative power. This would therefore allow 
more diverse input files, simplifying the experience for any users who wish to 
process more complicated data.
