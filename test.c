//guess game where player have to guess a number between 1 and 100
//if the player guess the number the game is over
//if the player guess wrong the game will tell the player if the number is higher or lower than the number the player guess
//if the player guess wrong 10 times the game is over
//the player can play again if he want to

int main()
{
    int number, guess, counter;
    char play_again;
    srand(time(NULL));
    do
    {
        number = rand() % 100 + 1;
        counter = 0;
        do
        {
            printf("Guess a number between 1 and 100: ");
            scanf("%d", &guess);
            if (guess > number)
            {
                printf("The number is lower than %d", guess);
            }
        }
    }
}