#include <SDL3/SDL.h>
#include <stdlib.h>

SDL_Event* PollEvent() {
    SDL_Event* e = malloc(sizeof(SDL_Event));
    if (SDL_PollEvent(e)) {
        return e;
    } else {
        free(e);
        return NULL;
    }
}

int EventType(SDL_Event* e) {
    return e->type;
}

void DestroyEvent(SDL_Event* e) {
    free(e);
}
