%{
/*
 * ============================================================================
 *  ICS 2401 Compiler Construction - Assignment I
 *  Q2: Recognise the following and appropriate verbs:
 *      is am are were was be being been do does did
 *      will would should can could has have had go
 * ============================================================================
 *
 *  PURPOSE
 *  -------
 *  This is a lexical analyser (scanner) written for flex. It reads text,
 *  splits it into words, and reports whether each word is one of the 20
 *  verbs listed above.
 *
 *  STRUCTURE OF A FLEX FILE
 *  ------------------------
 *  A flex source file has three sections, separated by two lines that
 *  each contain only a double percent sign:
 *
 *    1. DEFINITIONS  (this block, before the first separator line)
 *         C declarations and #includes, enclosed in a percent-brace pair.
 *         flex copies this block unchanged to the top of lex.yy.c.
 *
 *    2. RULES        (between the two separator lines)
 *         Each rule is a  pattern  followed by a C action in braces.
 *         When the pattern matches the input, the action is executed.
 *
 *    3. USER CODE    (after the second separator line)
 *         Ordinary C functions such as main(). flex copies this to the
 *         bottom of lex.yy.c.
 *
 *  IDEA
 *  ----
 *  Three rules work together:
 *    1. a VERB rule that lists the 20 verbs,
 *    2. a general WORD rule that matches any run of letters, and
 *    3. a catch-all rule that silently discards everything else.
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
 *  LIMITATIONS
 *  -----------
 *  Only the exact verbs count: "going" and "gone" are NOT verbs from the
 *  list (only "go" is), and matching is case-sensitive ("Is" at the start
 *  of a sentence would not match the verb rule).
 *
 *  HOW TO BUILD AND RUN
 *  --------------------
 *      flex verbs.l                 (generates lex.yy.c)
 *      gcc lex.yy.c -o verbs        (compiles it into the program "verbs")
 *      ./verbs input.txt            (runs it)
 */

#include <stdio.h>     /* printf() to print results, fopen() to open the
                          input file, perror() to report file errors     */
#include <stdlib.h>    /* EXIT_SUCCESS and EXIT_FAILURE return codes     */
%}

%option caseless

%%

is|am|are|were|was|be|being|been|do|does|did|will|would|should|can|could|has|have|had|go   {
            /*
             * Rule 1 - VERB.  "|" means "or", so this pattern matches
             * any one of the 20 listed verbs. yytext holds the verb.
             *
             * yytext is a flex variable: it always contains the exact
             * text that the current rule just matched.
             */
            printf("%s: is a verb\n", yytext);
        }

[a-zA-Z]+   {
            /*
             * Rule 2 - any other WORD (a run of letters). It only wins
             * when it matches something longer than a verb, or when
             * the text isn't a verb at all.
             *
             * [a-zA-Z] is a character class (any one letter) and "+"
             * means "one or more", so this matches a whole word.
             * Examples: "island" (longer than the verb "is"), "cat"
             * (not a verb at all).
             */
            printf("%s: is not a verb\n", yytext);
        }

.|\n    {
            /*
             * Rule 3 - spaces, punctuation, digits, newlines:
             * ignore them so the output lists words only.
             *
             * "." matches any single character except a newline, and
             * "\n" matches the newline, so together they match every
             * character that rules 1 and 2 did not take.
             *
             * This rule is needed because flex has a built-in default
             * action that copies unmatched characters to the output.
             * An empty action here overrides that, so nothing extra is
             * printed.
             */
        }

%%

/*
 * main: entry point of the generated program.
 *
 * Usage:  ./verbs              -> reads from the keyboard (end with Ctrl+D)
 *         ./verbs input.txt    -> reads from the given file
 *
 * argc is the number of command-line arguments (the program name counts
 * as one), and argv holds them as strings, so argv[1] is the file name.
 */
int main(int argc, char *argv[])
{
    /*
     * yyin is the flex variable holding the input stream. It defaults
     * to the keyboard (stdin). Read from the named file instead, if one
     * is given.
     */
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (yyin == NULL) {          /* file missing / unreadable */
            perror(argv[1]);         /* print the reason, e.g. "No such file" */
            return EXIT_FAILURE;     /* stop with a non-zero error code */
        }
    }

    /*
     * yylex() is the scanner function that flex generates from the rules
     * above. Calling it scans the whole input; each word is classified
     * and printed by the rule actions. It returns when the input ends.
     */
    yylex();

    return EXIT_SUCCESS;             /* 0 = finished normally */
}

/*
 * yywrap: called by the scanner when it reaches the end of the input.
 * Returning 1 means "there is no more input, stop". Returning 0 would
 * tell the scanner to continue with another input file.
 * Defining it ourselves avoids having to link with -lfl (the flex library).
 */
int yywrap(void)
{
    return 1;
}
