// Heap guard for executed gcc-dg cases.
//
// Replaces the C allocator with a redzone-checking one so a translated
// program that overflows a block, frees an unknown pointer, or frees twice
// reports which allocation is at fault instead of dying later inside the CRT.
// Only linked when the runner runs with --heap-guard.

#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include <stdio.h>
#include <windows.h>

#define GUARD_FILL 0x51
#define TRAIL_FILL 0xC5
#define MAGIC_LIVE 0xA110C8EDu
#define MAGIC_FREED 0xDEADBEEFu
#define REDZONE 32

typedef struct {
    uint32_t magic;
    size_t size;
} Header;

static void report(const char *kind, const void *p) {
    fprintf(stderr, "HEAPGUARD: %s at %p\n", kind, p);
    fflush(stderr);
}

void *malloc(size_t n) {
    Header *h = (Header *)HeapAlloc(GetProcessHeap(), 0, sizeof(Header) + n + REDZONE);
    if (!h) return NULL;
    h->magic = MAGIC_LIVE;
    h->size = n;
    unsigned char *body = (unsigned char *)(h + 1);
    memset(body, GUARD_FILL, n);
    memset(body + n, TRAIL_FILL, REDZONE);
    return body;
}

void free(void *p) {
    if (!p) return;
    Header *h = ((Header *)p) - 1;
    if (h->magic == MAGIC_FREED) {
        report("double free", p);
        return;
    }
    if (h->magic != MAGIC_LIVE) {
        report("invalid free", p);
        return;
    }
    unsigned char *trail = (unsigned char *)p + h->size;
    for (size_t i = 0; i < REDZONE; i++) {
        if (trail[i] != TRAIL_FILL) {
            report("buffer overflow", p);
            break;
        }
    }
    h->magic = MAGIC_FREED;
    HeapFree(GetProcessHeap(), 0, h);
}

void *calloc(size_t count, size_t size) {
    size_t total = count * size;
    void *p = malloc(total);
    if (p) memset(p, 0, total);
    return p;
}

void *realloc(void *p, size_t size) {
    if (!p) return malloc(size);
    Header *h = ((Header *)p) - 1;
    if (h->magic != MAGIC_LIVE) {
        report("realloc of invalid pointer", p);
        return NULL;
    }
    void *q = malloc(size);
    if (!q) return NULL;
    size_t copy = h->size < size ? h->size : size;
    memcpy(q, p, copy);
    free(p);
    return q;
}