%{
/*
 * ============================================================================
 *  ICS 2401 Compiler Construction - Assignment I
 *  Q1(i): Count the number of words in a file and their total size.
 * ============================================================================
 *
 *  HOW A LEX FILE IS LAID OUT
 *  --------------------------
 *  A Lex (flex) file has three sections separated by "%%":
 *
 *      definitions        <- C code between %{ %} is copied as-is into
 *      %%                    the generated scanner (lex.yy.c)
 *      rules              <- pattern  { C action to run on a match }
 *      %%
 *      user code          <- ordinary C: main(), helper functions, ...
 *
 *  flex turns this file into a C program (a "scanner"). The scanner reads
 *  its input and, at every position, finds the rule whose pattern matches
 *  the LONGEST piece of text. On a tie, the rule written FIRST wins.
 *
 *  DESIGN DECISIONS
 *  ----------------
 *  - A "word" is a run of one or more letters: [a-zA-Z]+
 *    Digits ("3") and punctuation (",", "!") are NOT words.
 *  - "Total size" is the total number of letters in all the words.
 *
 *  Example: "The robot moved 3 metres.\nHello, Juja!"
 *           -> 6 words, 3+5+5+6+5+4 = 28 characters.
 */

#include <stdio.h>     /* printf(), fopen(), perror() */
#include <stdlib.h>    /* exit codes                  */

int words = 0;         /* running count of words seen so far              */
int chars = 0;         /* running total of letters across all those words */
%}

%%

[a-zA-Z]+   {
                /*
                 * Matched a whole word (flex grabs the longest run of
                 * letters it can, so "robot" is ONE match, not five).
                 *   yytext = the matched text itself
                 *   yyleng = its length (number of characters)
                 */
                words++;            /* one more word                */
                chars += yyleng;    /* add this word's letter count */
            }

.|\n        {
                /*
                 * Any other single character: a digit, a space,
                 * punctuation or a newline. "." matches any character
                 * EXCEPT newline, so "\n" is listed separately.
                 * We do nothing with it - it is simply skipped.
                 * (Without this rule flex would ECHO it to the screen.)
                 */
            }

%%

/*
 * main: entry point of the generated program.
 *
 * Usage:  ./words              -> reads from the keyboard (end with Ctrl+D)
 *         ./words input.txt    -> reads from the given file
 */
int main(int argc, char *argv[])
{
    /* If a file name was given, make the scanner read from that file.
     * yyin is flex's input stream; it defaults to stdin (the keyboard). */
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (yyin == NULL) {          /* file missing / unreadable */
            perror(argv[1]);
            return EXIT_FAILURE;
        }
    }

    /* yylex() runs the scanner over the WHOLE input, firing the rule
     * actions above as it goes. It returns when the input ends.     */
    yylex();

    /* All counting is done - print the results. */
    printf("Words: %d\n", words);
    printf("Total size: %d characters\n", chars);

    return EXIT_SUCCESS;
}

/*
 * yywrap: called by the scanner when it reaches the end of the input.
 * Returning 1 means "there is no more input, stop". (Defining it here
 * means we don't need to link with the flex library using -lfl.)
 */
int yywrap(void)
{
    return 1;
}

