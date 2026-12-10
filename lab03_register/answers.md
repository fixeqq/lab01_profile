# Lab L3 answers

Name: [your name]  
Student ID: [your student ID]  
Repo link: https://github.com/fixeqq/lab01_profile/tree/Lab03/lab03_register

## Q1 - Requirement to code

I chose AC5 (Year must be from 1 to 8). In `lib/validators.dart`, `validateYear` parses the trimmed input with `int.tryParse`, then returns `Must be 1–8` when `year < 1 || year > 8`. The unit test `AC5: 0 and 9 are rejected, 1 and 8 are OK` checks the boundary values. If the requirement changed to exactly 8 digits for Student ID, I would change the length condition in `validateStudentId` to reject whenever `text.length != 8`.

## Q2 - Event flow

Tapping Register calls `_register`. It calls `_formKey.currentState!.validate()`, which invokes all four validators. If any field is invalid, it returns and the form displays the error messages. If all fields are valid, it trims Name and Student ID, increments `_count` inside `setState`, shows the SnackBar, then clears all four controllers. `_count` is part of the widget state, so `setState` tells Flutter to rebuild the counter text. Showing a SnackBar is a one-off UI effect through `ScaffoldMessenger`; it does not change the widget state.

## Q3 - Check order and boundaries

`validateStudentId` checks empty input first so an empty value gets the specific `Required` message. It checks digits next so a value containing letters gets `Digits only`, even if its length is also wrong. It checks length last because only a digit-only value can be meaningfully checked against the 7–10 digit requirement.

For Year I tested 0 and 1 because they are just outside and at the lower boundary; I also tested 8 and 9 for the upper boundary and just outside it. For Student ID I tested 6 and 7 digits at the lower boundary, and 10 and 11 digits at the upper boundary. A value containing a letter (`66a2345`) checks that the digits-only rule is applied before length.

## AC1-AC6 test results

Run `flutter test` and replace each `[fill after running]` with the observed result. Do not report a test as passed unless you ran it.

| AC | Input/action | Expected | Actual |
|---|---|---|---|
| AC1 | All fields empty; tap Register | Four `Required` errors, no SnackBar, count 0 | [fill after running] |
| AC2 | Name `  Nok  `; other fields valid | SnackBar `Registered: Nok (6612345)` | [fill after running] |
| AC3 | ID `66a2345`, then `661234` | `Digits only`, then `Must be 7–10 digits` | [fill after running] |
| AC4 | Email `nok@mail` | `Invalid email` | [fill after running] |
| AC5 | Year 0, 9, 1, and 8 | 0/9 rejected; 1/8 accepted | [fill after running] |
| AC6 | All fields valid; tap Register | SnackBar, fields cleared, count 1 | [fill after running] |

## AI use

AI was used to explain the assignment and help draft/implement the validator and form code. I reviewed and tested the result myself. [Edit this statement to accurately describe your AI use.]
