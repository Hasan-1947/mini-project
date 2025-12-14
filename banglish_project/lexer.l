%{
#include "parser.tab.h"
#include <stdlib.h>
%}

%%
rakho       return RAKHO;
holo        return ASSIGN;
dekhao      return PRINT;
jodi        return IF;
nahole      return ELSE;
shesh       return END;
jog         return PLUS;
gun         return MUL;
vag         return DIV;

[0-9]+      { yylval = atoi(yytext); return NUMBER; }
[a-z]       { yylval = yytext[0]; return ID; }

[=;]        return yytext[0];
[ \t\n]     ;
.           ;
%%

int yywrap(void) {
    return 1;
}

