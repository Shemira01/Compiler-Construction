%{
/*
 * ============================================================================
 *  ICS 2401 Compiler Construction - Assignment I
 *  Q2: Recognise the following verbs:
 *      is am are were was be being been do does did
 *      will would should can could has have had go
 * ============================================================================
 *
 *  IDEA
 *  ----
 *  Two rules work together:
 *    1. a VERB rule that lists the 20 verbs, and
 *    2. a general WORD rule that matches any run of letters.
 *  Every word in the input is printed with "is a verb" or "is not a verb".
 *
 *  WHY THE ORDER OF THE RULES MATTERS
 *  ----------------------------------
 *  flex resolves conflicts with two rules:
 *    (a) LONGEST match wins;
 *    (b) on an equal-length tie, the rule written FIRST wins.
 *
 *  - Input "is":     verb rule matches 2 chars, word rule matches 2 chars.
 *                    Tie -> (b) -> verb rule is first -> "is a verb".
 *  - Input "island": verb rule matches "is" (2 chars), word rule matches
 *                    "island" (6 chars) -> (a) -> word rule wins
 *                    -> "island: is not a verb".
 *
 *  So the VERB rule must come BEFORE the WORD rule. If they were swapped,
 *  every verb would tie and lose to the word rule.
 *
 *  This also means only the exact verbs count: "going" and "gone" are
 *  NOT verbs from the list (only "go" is), and matching is case-sensitive
 *  ("Is" at the start of a sentence would not match).
 */

#include <stdio.h>     /* printf(), fopen(), perror() */
#include <stdlib.h>    /* exit codes                  */
%}

%%

is|am|are|were|was|be|being|been|do|does|did|will|would|should|can|could|has|have|had|go   {
            /*
             * Rule 1 - VERB.  "|" means "or", so this pattern matches
             * any one of the 20 listed verbs. yytext holds the verb.
             */
            printf("%s: is a verb\n", yytext);
        }

[a-zA-Z]+   {
            /*
             * Rule 2 - any other WORD (a run of letters). It only wins
             * when it matches something longer than a verb, or when
             * the text isn't a verb at all.
             */
            printf("%s: is not a verb\n", yytext);
        }

.|\n    {
            /*
             * Rule 3 - spaces, punctuation, digits, newlines:
             * ignore them so the output lists words only.
             */
        }

%%

/*
 * main: entry point of the generated program.
 *
 * Usage:  ./verbs              -> reads from the keyboard (end with Ctrl+D)
 *         ./verbs input.txt    -> reads from the given file
 */
int main(int argc, char *argv[])
{
    /* Read from the named file instead of the keyboard, if one is given. */
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (yyin == NULL) {          /* file missing / unreadable */
            perror(argv[1]);
            return EXIT_FAILURE;
        }
    }

    /* Scan the whole input; each word is classified by the rules above. */
    yylex();

    return EXIT_SUCCESS;
}

/*
 * yywrap: called at end of input. Returning 1 tells the scanner to stop.
 * Defining it ourselves avoids having to link with -lfl.
 */
int yywrap(void)
{
    return 1;
}
