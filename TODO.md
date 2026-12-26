
So I want to have tests for parsing spanish into pieces

How can I a string in a test be treated the same as a files contents?


---

sanitizers
ASAN?
TSAN?


---

Hover over words provides their definition/translation and other relevant info
about the word

also gender

---

Dignostics for common errors and misspellings

Look up most common mistakes when learning spanish to capture these

---

Make the language server have a hard cap on the amount of memory it can consume
to prevent runaway memory leaks:

    OS-Level Hard Cap: setrlimit(RLIMIT_AS, ...)

---

So some things that need to be done for this project:
- Parsing
- Gathering of Spanish language rules and semantics
- Rule checking

---

-h|--help shows help
-v|--version shows build commit and verison
