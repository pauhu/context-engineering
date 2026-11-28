# Context Engineering: An Open Method

Copyright © 2026 Pauhu Ltd. Written and maintained by Pauhu Ltd. Free to use, copy and adapt under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), with credit to Pauhu Ltd.

A practical method for deciding what text a language model sees when it answers a question, and for checking that its answer
uses only that text. Context is the instructions, the sources, the question and the room left for the answer. Each part
has a budget, a rule and a test.

## The method

Work through the steps in order. The rules are written before the test set is run, so the test cannot be bent to fit them.

## 1. Define what an answer needs

List the question types the system must handle. For each type, list the facts an answer must rest on, and what the answer
should say when the facts are missing.

Accept when:

- every question type has a list of required facts;
- every question type has a written "not found" answer that does not guess.

## 2. Inventory the sources

Give every source an id, an owner, a licence line, a version date and the time it was last retrieved. A source without a
version date is listed as unknown, and an answer that relies on it says so.

Accept when:

- every source used in any answer has all five fields;
- a script fails when a source has an empty version date.

## 3. Budget the context

Fix a size budget for each part: instructions, sources, the question and the output. Write the budget in a file. The
sources part is cut to fit the budget by the selection rule in step 4, never by truncating a source in the middle of a
sentence.

Accept when:

- the budget file gives a number for each part, in tokens or characters;
- a test with an oversized source shows the selection rule cutting it, not the model.

## 4. Select sources by a written rule

Choose the sources for a question with a rule written in plain words, for example: sources whose version date is within the
allowed age, ranked by how many required facts they match, up to the budget. Store the rule. Store the ids of the sources
selected with every answer, so the answer can be traced to exactly what was shown.

Accept when:

- the rule is written and the selection script follows it;
- each stored answer lists the selected source ids and the rule version.

## 5. Require citations

Each claim in an answer points to a source id and a span of that source. A claim with no citation is removed or marked as
unsupported. A citation to an id that was not in the context is a failure.

Accept when:

- a script checks every citation against the selected ids for that answer;
- an answer with an unsupported claim is marked, not published as written.

## 6. Test with a fixed question set

Keep a set of questions for each question type, with the expected facts and the expected "not found" cases. Run the set
after every change to the instructions, the budget or the rule. Record the results.

Accept when:

- the set includes questions whose answer is absent from the sources, and the system says not found for them;
- the results are saved with the rule version and the budget version.

## 7. Check freshness at answer time

Compare each source's version date with the allowed age from step 4 when the answer is made. If a source is too old, the
answer says so or is refused. The check runs on the date of the answer, not the date of the last test.

Accept when:

- a test with an old source produces a freshness warning in the answer;
- the warning names the source id and its version date.

## What each check proves and does not prove

- The citation check proves every cited id was in the context for that answer. It does not prove the source says what the
  claim says.
- The spot check proves a person read a sample of claims against their sources. The sample size is written down. A sample
  proves nothing about the unsampled claims.
- The fixed question set proves the system handled those questions as expected at that version. It does not prove it
  handles other questions well.
- The budget check proves the sources fit the stated size. It does not prove the cut sources were the most useful ones.
- The freshness check proves a source's version date was inside the allowed age on the answer date. It does not prove the
  source itself is current in the world.

## Done means

Done means: every question type has required facts and a "not found" answer, every source has all five fields, the budget
and selection rule are written and tested, each answer stores its source ids and rule version, citations pass the check,
the fixed question set runs on the current version with results saved, and the freshness check runs at answer time. An
answer that cannot be traced to its context is not done.

## Files to keep in the repo

    question-types.md   question types, required facts, and the "not found" wording
    sources.tsv         every source: id, owner, licence, version date, retrieval time
    budget.md           the size budget for each part of the context
    selection-rule.md   the selection rule, written in plain words, with its version
    evals/              the fixed question set and its saved results
    spot-checks/        the sample of claims checked by a person, with the sample size

## Using Pauhu with this method

Pauhu is a modular AI system whose parts fit this method. It does not replace the rules above, and it does not decide
what a source means. Where a part supports it, an answer carries a source citation, its version date, the time it was
retrieved and a receipt. Those records help you trace where the context came from. They do not prove an answer right.
