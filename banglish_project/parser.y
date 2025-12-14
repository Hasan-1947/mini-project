%{
#include <stdio.h>
#include <stdlib.h>

int yylex(void);
void yyerror(const char *s);

int var[26];
int defined[26];
%}

%token RAKHO ASSIGN PRINT IF ELSE END
%token PLUS MUL DIV
%token NUMBER ID

%%
program:
    program statement
    |
    ;

statement:
    RAKHO ID ASSIGN expr ';'
    {
        var[$2 - 'a'] = $4;
        defined[$2 - 'a'] = 1;
    }

    | PRINT expr ';'
    {
        printf("Dekhao Output: %d\n", $2);
    }

    | IF expr program ELSE program END
    ;

expr:
    NUMBER
        { $$ = $1; }

    | ID
        {
            if(!defined[$1 - 'a']) {
                printf("Bhul: variable pawa jay nai\n");
                $$ = 0;
            } else {
                $$ = var[$1 - 'a'];
            }
        }

    | expr PLUS expr
        { $$ = $1 + $3; }

    | expr MUL expr
        { $$ = $1 * $3; }

    | expr DIV expr
        {
            if($3 == 0) {
                printf("Bhul: 0 diye vag kora jay na\n");
                $$ = 0;
            } else {
                $$ = $1 / $3;
            }
        }
    ;
%%

int main(void) {
    printf("Banglish Program Start\n");
    yyparse();
    return 0;
}

void yyerror(const char *s) {
    // silent error handler
}

