%{
#include <stdio.h>
#include <stdlib.h>

int COMMENT = 0;
%}

identifier [a-zA-Z_][a-zA-Z0-9_]*

%%

"#".* {
    printf("\n%s is a PREPROCESSOR DIRECTIVE", yytext);
}

"int"|"float"|"char"|"double"|"while"|"for"|"struct"|"typedef"|"do"|"if"|"break"|"continue"|"void"|"switch"|"return"|"else"|"goto" {
    if (!COMMENT)
        printf("\n\t%s is a KEYWORD", yytext);
}

"/*" {
    COMMENT = 1;
    printf("\nCOMMENT BEGINS");
}

"*/" {
    COMMENT = 0;
    printf("\nCOMMENT ENDS");
}

{identifier}"(" {
    if (!COMMENT)
        printf("\nFUNCTION: %s", yytext);
}

"{" {
    if (!COMMENT)
        printf("\nBLOCK BEGINS");
}

"}" {
    if (!COMMENT)
        printf("\nBLOCK ENDS");
}

{identifier}(\[[0-9]*\])? {
    if (!COMMENT)
        printf("\n%s is an IDENTIFIER", yytext);
}

\"([^\"\\]|\\.)*\" {
    if (!COMMENT)
        printf("\n%s is a STRING", yytext);
}

[0-9]+ {
    if (!COMMENT)
        printf("\n%s is a NUMBER", yytext);
}

[0-9]+"."[0-9]+ {
    if (!COMMENT)
        printf("\n%s is a NUMBER", yytext);
}

"=" {
    if (!COMMENT)
        printf("\n%s is an ASSIGNMENT OPERATOR", yytext);
}

"<="|">="|"=="|"!="|"<"|">" {
    if (!COMMENT)
        printf("\n%s is a RELATIONAL OPERATOR", yytext);
}

"+"|"-"|"*"|"/"|"%" {
    if (!COMMENT)
        printf("\n%s is an ARITHMETIC OPERATOR", yytext);
}

[ \t\n]+ ;

. {
    if (!COMMENT)
        ECHO;
}

%%

int main()
{
    FILE *file;

    file = fopen("var.c", "r");

    if (!file)
    {
        printf("Could not open the file");
        exit(0);
    }

    yyin = file;
    yylex();

    fclose(file);

    printf("\n");
    return 0;
}

int yywrap()
{
    return 1;
}