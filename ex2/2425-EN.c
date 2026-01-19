int date_get_year(const char *date){

    const char *finish = date;
    int year_date = 0;

    while (*finish != '\0'){
        finish++;
    }

    while(*finish != ','){
        finish--;
    }

    finish -= 4;

    for(int i = 0; i < 4; i++){
        year_date = year_date * 10 + (*finish - '0');

        finish++;
    }
    return year_date;
}
