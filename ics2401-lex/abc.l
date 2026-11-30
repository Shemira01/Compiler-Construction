%{
/*
 * ============================================================================
 *  ICS 2401 Compiler Construction - Assignment I
 *  Q1(ii): Replace every occurrence of "abc" with "ABC".
 * ============================================================================
 *
 *  IDEA
 *  ----
 *  The scanner copies its input to the output unchanged, EXCEPT that
 *  whenever it sees the three letters "abc" it prints "ABC" instead.
 *
 *  HOW FLEX CHOOSES A RULE
 *  -----------------------
 *  At each position flex tries every pattern and takes the one that
 *  matches the LONGEST text. Here, at the start of "abc", the rule
 *  "abc" matches 3 characters while ".|\n" matches only 1, so the
 *  "abc" rule wins. Everywhere else only ".|\n" matches.
 *
 *  DESIGN DECISIONS
 *  ----------------
 *  - EVERY occurrence is replaced, even inside a longer word this is,
 *    because the question says "every occurrence":
 *        "fabcab"  ->  "fABCab"
 *        "abcd"    ->  "ABCd"
 *  - Matching is case-sensitive: "Abc" or "aBC" are left alone.
 *
 *  Example: "abc is easy as abcd."  ->  "ABC is easy as ABCd."
 */

#include <stdio.h>     /* printf(), fopen(), perror() */
#include <stdlib.h>    /* exit codes                  */
%}

%%

abc     {
            /* Found the exact text "abc": print the replacement. */
            printf("ABC");
        }

.|\n    {
            /*
             * Any other single character (including newline):
             * ECHO is a flex macro that prints yytext unchanged,
             * so the rest of the input passes straight through.
             */
            ECHO;
        }

%%

/*
 * main: entry point of the generated program.
 *
 * Usage:  ./abc              -> reads from the keyboard (end with Ctrl+D)
 *         ./abc input.txt    -> reads from the given file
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

    /* Scan the whole input; the rule actions above do the printing. */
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
