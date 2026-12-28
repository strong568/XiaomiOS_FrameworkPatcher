/*
 * fakelock.c — Zero-dependency freestanding static binary for Android (arm64 / x86_64)
 *
 * Directly updates existing read-only boot/lock state properties inside
 * /dev/__properties__/ mmap'd Bionic prop_area trie files (bypassing
 * property_service's ro.* write-once guard).
 *
 * Designed for non-root ROMs: runs once from init (on early-init / post-fs-data)
 * with minimal SELinux permissions, zero libc/APEX dependencies, and strict
 * bounds checking on every trie offset.
 */

#include <stddef.h>
#include <stdint.h>

/* -------------------------------------------------------------------------- */
/* Minimal syscall layer (aarch64 & x86_64 Linux)                             */
/* -------------------------------------------------------------------------- */

#if defined(__aarch64__)

#define SYS_openat      56
#define SYS_close       57
#define SYS_getdents64  61
#define SYS_lseek       62
#define SYS_read        63
#define SYS_write       64
#define SYS_exit_group  94
#define SYS_futex       98
#define SYS_munmap      215
#define SYS_mmap        222

#define O_RDONLY        00000000
#define O_RDWR          00000002
#define O_DIRECTORY     00040000
#define O_NOFOLLOW      00100000
#define O_CLOEXEC       02000000

static inline long syscall6(long n, long a0, long a1, long a2,
                            long a3, long a4, long a5) {
    register long x8 __asm__("x8") = n;
    register long x0 __asm__("x0") = a0;
    register long x1 __asm__("x1") = a1;
    register long x2 __asm__("x2") = a2;
    register long x3 __asm__("x3") = a3;
    register long x4 __asm__("x4") = a4;
    register long x5 __asm__("x5") = a5;
    __asm__ volatile(
        "svc #0"
        : "+r"(x0)
        : "r"(x8), "r"(x1), "r"(x2), "r"(x3), "r"(x4), "r"(x5)
        : "memory", "cc");
    return x0;
}

#elif defined(__x86_64__)

#define SYS_read        0
#define SYS_write       1
#define SYS_close       3
#define SYS_lseek       8
#define SYS_mmap        9
#define SYS_munmap      11
#define SYS_futex       202
#define SYS_getdents64  217
#define SYS_exit_group  231
#define SYS_openat      257

#define O_RDONLY        00000000
#define O_RDWR          00000002
#define O_DIRECTORY     00200000
#define O_NOFOLLOW      00400000
#define O_CLOEXEC       02000000

static inline long syscall6(long n, long a0, long a1, long a2,
                            long a3, long a4, long a5) {
    long ret;
    register long r10 __asm__("r10") = a3;
    register long r8 __asm__("r8") = a4;
    register long r9 __asm__("r9") = a5;
    __asm__ volatile(
        "syscall"
        : "=a"(ret)
        : "a"(n), "D"(a0), "S"(a1), "d"(a2), "r"(r10), "r"(r8), "r"(r9)
        : "rcx", "r11", "memory");
    return ret;
}

#else
#error "Unsupported architecture (only aarch64 and x86_64 are supported)"
#endif

#define AT_FDCWD     (-100)
#define SEEK_END     2
#define PROT_READ    1
#define PROT_WRITE   2
#define MAP_SHARED   1
#define FUTEX_WAKE   1
#define INT32_MAX_V  0x7fffffff

static inline long sys_openat(int dirfd, const char *path, int flags, int mode) {
    return syscall6(SYS_openat, dirfd, (long)path, flags, mode, 0, 0);
}
static inline long sys_close(int fd) {
    return syscall6(SYS_close, fd, 0, 0, 0, 0, 0);
}
static inline long sys_getdents64(int fd, void *buf, size_t count) {
    return syscall6(SYS_getdents64, fd, (long)buf, (long)count, 0, 0, 0);
}
static inline long sys_lseek(int fd, long offset, int whence) {
    return syscall6(SYS_lseek, fd, offset, whence, 0, 0, 0);
}
static inline long sys_read(int fd, void *buf, size_t count) {
    return syscall6(SYS_read, fd, (long)buf, (long)count, 0, 0, 0);
}
static inline long sys_write(int fd, const void *buf, size_t count) {
    return syscall6(SYS_write, fd, (long)buf, (long)count, 0, 0, 0);
}
static inline void *sys_mmap(void *addr, size_t len, int prot, int flags, int fd, long off) {
    long r = syscall6(SYS_mmap, (long)addr, (long)len, prot, flags, fd, off);
    return (r < 0 && r > -4096) ? (void *)-1 : (void *)r;
}
static inline long sys_munmap(void *addr, size_t len) {
    return syscall6(SYS_munmap, (long)addr, (long)len, 0, 0, 0, 0);
}
static inline long sys_futex_wake(uint32_t *uaddr, int count) {
    return syscall6(SYS_futex, (long)uaddr, FUTEX_WAKE, count, 0, 0, 0);
}

struct linux_dirent64 {
    uint64_t d_ino;
    int64_t  d_off;
    uint16_t d_reclen;
    uint8_t  d_type;
    char     d_name[];
};

/* -------------------------------------------------------------------------- */
/* Minimal memory & string helpers (also satisfy compiler-emitted calls)      */
/* -------------------------------------------------------------------------- */

__attribute__((used))
void *memset(void *dst, int c, size_t n) {
    unsigned char *d = (unsigned char *)dst;
    for (size_t i = 0; i < n; i++) {
        d[i] = (unsigned char)c;
    }
    return dst;
}

__attribute__((used))
void *memcpy(void *dst, const void *src, size_t n) {
    unsigned char *d = (unsigned char *)dst;
    const unsigned char *s = (const unsigned char *)src;
    for (size_t i = 0; i < n; i++) {
        d[i] = s[i];
    }
    return dst;
}

__attribute__((used))
int memcmp(const void *a, const void *b, size_t n) {
    const unsigned char *p = (const unsigned char *)a;
    const unsigned char *q = (const unsigned char *)b;
    for (size_t i = 0; i < n; i++) {
        if (p[i] != q[i]) return (int)p[i] - (int)q[i];
    }
    return 0;
}

static size_t my_strlen(const char *s) {
    size_t n = 0;
    while (s[n]) n++;
    return n;
}

static int my_strcmp(const char *a, const char *b) {
    while (*a && (*a == *b)) {
        a++;
        b++;
    }
    return (int)(unsigned char)*a - (int)(unsigned char)*b;
}

static int my_strncmp(const char *a, const char *b, size_t n) {
    for (size_t i = 0; i < n; i++) {
        if (a[i] != b[i]) return (int)(unsigned char)a[i] - (int)(unsigned char)b[i];
        if (a[i] == '\0') return 0;
    }
    return 0;
}

static void write_str(int fd, const char *s) {
    size_t len = my_strlen(s);
    if (len > 0) (void)sys_write(fd, s, len);
}

static void write_kv(int fd, const char *prefix, const char *k, const char *v) {
    write_str(fd, prefix);
    write_str(fd, k);
    write_str(fd, "=");
    write_str(fd, v);
    write_str(fd, "\n");
}

static int join_path(char *out, size_t cap, const char *dir, const char *name) {
    size_t dl = my_strlen(dir);
    size_t nl = my_strlen(name);
    if (dl == 0 || dl + 1 + nl + 1 > cap) return -1;
    memcpy(out, dir, dl);
    size_t pos = dl;
    if (out[pos - 1] != '/') out[pos++] = '/';
    if (pos + nl + 1 > cap) return -1;
    memcpy(out + pos, name, nl);
    out[pos + nl] = '\0';
    return 0;
}

/* -------------------------------------------------------------------------- */
/* Android Bionic prop_area / prop_bt / prop_info binary layout               */
/* -------------------------------------------------------------------------- */

#define PROP_AREA_MAGIC   0x504f5250U
#define PROP_AREA_VERSION 0xfc6ed0abU
#define PROP_VALUE_MAX    92U
#define PROP_SERIAL_DIRTY 0x00000001U
#define PROP_SERIAL_LONG  (1U << 16)
#define MAX_AREA_SIZE     (4U * 1024U * 1024U)
#define MAX_TRIE_DEPTH    32
#define MAX_TRIE_NODES    8192

struct prop_area {
    uint32_t bytes_used;
    uint32_t serial;
    uint32_t magic;
    uint32_t version;
    uint32_t reserved[28];
    char data[0];
};
_Static_assert(sizeof(struct prop_area) == 128, "prop_area must be 128 bytes");

struct prop_bt {
    uint32_t namelen;
    uint32_t prop;
    uint32_t left;
    uint32_t right;
    uint32_t children;
    char name[0];
};
_Static_assert(sizeof(struct prop_bt) == 20, "prop_bt must be 20 bytes");

struct prop_info {
    uint32_t serial;
    char value[PROP_VALUE_MAX];
    char name[0];
};
_Static_assert(sizeof(struct prop_info) == 96, "prop_info must be 96 bytes");

/* Matches AOSP bionic cmp_prop_name: length-first, then unsigned byte order. */
static int cmp_prop_name(const char *one, uint32_t one_len,
                         const char *two, uint32_t two_len) {
    if (one_len < two_len) return -1;
    if (one_len > two_len) return 1;
    return memcmp(one, two, one_len);
}

static const struct prop_bt *get_bt(const struct prop_area *pa, uint32_t used, uint32_t off) {
    if (off >= used || (off & 3U) != 0U) return NULL;
    if (used - off < sizeof(struct prop_bt)) return NULL;
    const struct prop_bt *bt = (const struct prop_bt *)(pa->data + off);
    if (bt->namelen > used - off - sizeof(struct prop_bt) - 1U) return NULL;
    if (bt->name[bt->namelen] != '\0') return NULL;
    return bt;
}

static struct prop_info *get_pi(struct prop_area *pa, uint32_t used, uint32_t off,
                                const char *expected_name) {
    if (off >= used || (off & 3U) != 0U) return NULL;
    if (used - off < sizeof(struct prop_info) + 1U) return NULL;
    struct prop_info *pi = (struct prop_info *)(pa->data + off);
    size_t max_name = used - off - sizeof(struct prop_info);
    size_t elen = my_strlen(expected_name);
    if (elen >= max_name) return NULL;
    if (memcmp(pi->name, expected_name, elen + 1) != 0) return NULL;
    return pi;
}

static struct prop_info *find_prop_in_area(struct prop_area *pa, uint32_t file_size,
                                           const char *name) {
    if (file_size < sizeof(struct prop_area)) return NULL;
    if (pa->magic != PROP_AREA_MAGIC || pa->version != PROP_AREA_VERSION) return NULL;

    uint32_t data_cap = file_size - (uint32_t)sizeof(struct prop_area);
    uint32_t used = pa->bytes_used;
    if (used == 0 || used > data_cap) return NULL;

    const struct prop_bt *current = get_bt(pa, used, 0);
    if (!current) return NULL;

    const char *rem = name;
    int depth = 0;
    int steps = 0;

    while (depth++ < MAX_TRIE_DEPTH && steps < MAX_TRIE_NODES) {
        const char *sep = rem;
        while (*sep && *sep != '.') sep++;
        int want_subtree = (*sep == '.');
        uint32_t seg_len = (uint32_t)(sep - rem);
        if (seg_len == 0) return NULL;

        uint32_t child_off = __atomic_load_n(&current->children, __ATOMIC_ACQUIRE);
        if (child_off == 0) return NULL;

        const struct prop_bt *node = get_bt(pa, used, child_off);
        if (!node) return NULL;

        /* Walk sibling BST at this trie level. */
        while (node && steps++ < MAX_TRIE_NODES) {
            int ret = cmp_prop_name(rem, seg_len, node->name, node->namelen);
            if (ret == 0) {
                current = node;
                break;
            }
            uint32_t next_off = (ret < 0)
                ? __atomic_load_n(&node->left, __ATOMIC_ACQUIRE)
                : __atomic_load_n(&node->right, __ATOMIC_ACQUIRE);
            if (next_off == 0) return NULL;
            node = get_bt(pa, used, next_off);
        }
        if (!node || steps >= MAX_TRIE_NODES) return NULL;

        if (!want_subtree) {
            uint32_t prop_off = __atomic_load_n(&current->prop, __ATOMIC_ACQUIRE);
            if (prop_off == 0) return NULL;
            return get_pi(pa, used, prop_off, name);
        }
        rem = sep + 1;
    }
    return NULL;
}

/* -------------------------------------------------------------------------- */
/* Configuration / target property entries                                    */
/* -------------------------------------------------------------------------- */

#define MAX_ENTRIES   64
#define MAX_KEY_LEN   128
#define MAX_VAL_LEN   PROP_VALUE_MAX
#define DEFAULT_DIR   "/dev/__properties__"
#define DEFAULT_CONF  "/system/etc/fakelock.conf"

struct prop_entry {
    char key[MAX_KEY_LEN];
    char val[MAX_VAL_LEN];
};

static struct prop_entry g_entries[MAX_ENTRIES];
static int g_num_entries = 0;

static int g_opt_init = 0;
static int g_opt_dry_run = 0;
static int g_opt_verbose = 0;
static const char *g_dir = DEFAULT_DIR;

static int set_entry(const char *key, size_t klen, const char *val, size_t vlen) {
    if (klen == 0 || klen >= MAX_KEY_LEN || vlen >= MAX_VAL_LEN) return -1;

    for (int i = 0; i < g_num_entries; i++) {
        if (my_strlen(g_entries[i].key) == klen &&
            memcmp(g_entries[i].key, key, klen) == 0) {
            memcpy(g_entries[i].val, val, vlen);
            g_entries[i].val[vlen] = '\0';
            return 0;
        }
    }
    if (g_num_entries >= MAX_ENTRIES) return -1;

    memcpy(g_entries[g_num_entries].key, key, klen);
    g_entries[g_num_entries].key[klen] = '\0';
    memcpy(g_entries[g_num_entries].val, val, vlen);
    g_entries[g_num_entries].val[vlen] = '\0';
    g_num_entries++;
    return 0;
}

static int parse_kv(const char *line) {
    const char *p = line;
    while (*p == ' ' || *p == '\t') p++;
    if (*p == '\0' || *p == '#') return 0;

    const char *eq = p;
    while (*eq && *eq != '=') eq++;
    if (*eq != '=') return -1;

    const char *kend = eq;
    while (kend > p && (kend[-1] == ' ' || kend[-1] == '\t')) kend--;

    const char *vstart = eq + 1;
    const char *vend = vstart + my_strlen(vstart);
    while (vend > vstart && (vend[-1] == '\r' || vend[-1] == '\n' ||
                             vend[-1] == ' ' || vend[-1] == '\t')) {
        vend--;
    }

    return set_entry(p, (size_t)(kend - p), vstart, (size_t)(vend - vstart));
}

static void load_default_entries(void) {
    static const char *const defaults[] = {
        "ro.boot.flash.locked=1",
        "ro.boot.verifiedbootstate=green",
        "ro.boot.vbmeta.device_state=locked",
        "vendor.boot.verifiedbootstate=green",
        "vendor.boot.vbmeta.device_state=locked",
        "ro.secureboot.lockstate=locked",
    };
    for (size_t i = 0; i < sizeof(defaults) / sizeof(defaults[0]); i++) {
        (void)parse_kv(defaults[i]);
    }
}

static int load_config_file(const char *path) {
    int fd = (int)sys_openat(AT_FDCWD, path, O_RDONLY | O_CLOEXEC, 0);
    if (fd < 0) return -1;

    char buf[4096];
    char line[512];
    size_t lpos = 0;
    int overflow = 0;
    long n;

    while ((n = sys_read(fd, buf, sizeof(buf))) > 0) {
        for (long i = 0; i < n; i++) {
            char ch = buf[i];
            if (ch == '\n') {
                if (!overflow) {
                    line[lpos] = '\0';
                    (void)parse_kv(line);
                }
                lpos = 0;
                overflow = 0;
            } else if (!overflow) {
                if (lpos + 1 < sizeof(line)) {
                    line[lpos++] = ch;
                } else {
                    overflow = 1;
                }
            }
        }
    }
    if (lpos > 0 && !overflow) {
        line[lpos] = '\0';
        (void)parse_kv(line);
    }

    (void)sys_close(fd);
    return 0;
}

/* -------------------------------------------------------------------------- */
/* Property update logic                                                      */
/* -------------------------------------------------------------------------- */

static int update_prop_info(struct prop_info *pi, const struct prop_entry *e) {
    uint32_t old_serial = __atomic_load_n(&pi->serial, __ATOMIC_ACQUIRE);

    /* Never touch long properties (>91 bytes) — lock props are always short. */
    if (old_serial & PROP_SERIAL_LONG) {
        if (g_opt_verbose) write_kv(2, "fakelock: skip long prop ", e->key, e->val);
        return 0;
    }

    uint32_t old_len = old_serial >> 24;
    if (old_len >= PROP_VALUE_MAX) return 0;

    uint32_t new_len = (uint32_t)my_strlen(e->val);
    if (old_len == new_len && memcmp(pi->value, e->val, new_len) == 0) {
        return 0; /* Already matches target value. */
    }

    if (g_opt_dry_run) {
        write_kv(1, "fakelock: [dry-run] ", e->key, e->val);
        return 1;
    }

    uint32_t clean_old = old_serial & ~PROP_SERIAL_DIRTY;
    __atomic_store_n(&pi->serial, clean_old | PROP_SERIAL_DIRTY, __ATOMIC_RELEASE);

    /* Copy new value and zero-fill trailing bytes up to old_len for cleanliness. */
    memcpy(pi->value, e->val, new_len);
    pi->value[new_len] = '\0';
    if (old_len > new_len) {
        memset(pi->value + new_len + 1, 0, old_len - new_len);
    }

    uint32_t new_serial;
    if (g_opt_init) {
        /* Indistinguishable from boot-time init write (counter=0, dirty=0). */
        new_serial = new_len << 24;
    } else {
        /* Preserve AOSP even counter protocol (bit 0 = 0, bit 16 = 0). */
        uint32_t next_cnt = ((clean_old & 0x0000fffeU) + 2U) & 0x0000fffeU;
        new_serial = (new_len << 24) | next_cnt;
    }

    __atomic_store_n(&pi->serial, new_serial, __ATOMIC_RELEASE);
    if (!g_opt_init) {
        (void)sys_futex_wake(&pi->serial, INT32_MAX_V);
    }

    if (g_opt_verbose) write_kv(1, "fakelock: updated ", e->key, e->val);
    return 1;
}

static int process_area_file(const char *path) {
    int flags = (g_opt_dry_run ? O_RDONLY : O_RDWR) | O_NOFOLLOW | O_CLOEXEC;
    int fd = (int)sys_openat(AT_FDCWD, path, flags, 0);
    if (fd < 0) return 0;

    long fsize = sys_lseek(fd, 0, SEEK_END);
    if (fsize < (long)sizeof(struct prop_area) || fsize > (long)MAX_AREA_SIZE) {
        (void)sys_close(fd);
        return 0;
    }

    int prot = g_opt_dry_run ? PROT_READ : (PROT_READ | PROT_WRITE);
    void *map = sys_mmap(NULL, (size_t)fsize, prot, MAP_SHARED, fd, 0);
    (void)sys_close(fd);
    if (map == (void *)-1) return 0;

    struct prop_area *pa = (struct prop_area *)map;
    int updated = 0;

    if (pa->magic == PROP_AREA_MAGIC && pa->version == PROP_AREA_VERSION) {
        for (int i = 0; i < g_num_entries; i++) {
            struct prop_info *pi = find_prop_in_area(pa, (uint32_t)fsize, g_entries[i].key);
            if (pi) {
                updated += update_prop_info(pi, &g_entries[i]);
            }
        }
    }

    (void)sys_munmap(map, (size_t)fsize);
    return updated;
}

static void bump_global_serial(void) {
    char path[512];
    if (join_path(path, sizeof(path), g_dir, "properties_serial") != 0) return;

    int fd = (int)sys_openat(AT_FDCWD, path, O_RDWR | O_NOFOLLOW | O_CLOEXEC, 0);
    if (fd < 0) return;

    long fsize = sys_lseek(fd, 0, SEEK_END);
    if (fsize < (long)sizeof(struct prop_area) || fsize > (long)MAX_AREA_SIZE) {
        (void)sys_close(fd);
        return;
    }

    void *map = sys_mmap(NULL, (size_t)fsize, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
    (void)sys_close(fd);
    if (map == (void *)-1) return;

    struct prop_area *pa = (struct prop_area *)map;
    if (pa->magic == PROP_AREA_MAGIC && pa->version == PROP_AREA_VERSION) {
        __atomic_fetch_add(&pa->serial, 1U, __ATOMIC_RELEASE);
        (void)sys_futex_wake(&pa->serial, INT32_MAX_V);
    }

    (void)sys_munmap(map, (size_t)fsize);
}

static void print_usage(void) {
    write_str(1,
        "Usage: fakelock [options] [key=value ...]\n"
        "  --init            Write boot-time serial (counter=0, no futex wake)\n"
        "  --dir <path>      Override properties dir (default: /dev/__properties__)\n"
        "  --config <path>   Load key=value overrides from file\n"
        "  --minimal         Only patch the 3 core ro.boot.* lock props\n"
        "  --dry-run         Report matches without modifying files\n"
        "  -v, --verbose     Print updated properties\n"
        "  -h, --help        Show this help\n");
}

int c_main(int argc, char **argv) {
    int use_minimal = 0;
    int explicit_config = 0;
    const char *config_path = DEFAULT_CONF;
    int has_custom_kv = 0;

    /* Pass 1: parse flags so config & defaults order is deterministic. */
    for (int i = 1; i < argc; i++) {
        const char *a = argv[i];
        if (my_strcmp(a, "-h") == 0 || my_strcmp(a, "--help") == 0) {
            print_usage();
            return 0;
        } else if (my_strcmp(a, "--init") == 0) {
            g_opt_init = 1;
        } else if (my_strcmp(a, "--dry-run") == 0) {
            g_opt_dry_run = 1;
        } else if (my_strcmp(a, "-v") == 0 || my_strcmp(a, "--verbose") == 0) {
            g_opt_verbose = 1;
        } else if (my_strcmp(a, "--minimal") == 0) {
            use_minimal = 1;
        } else if (my_strcmp(a, "--dir") == 0 && i + 1 < argc) {
            g_dir = argv[++i];
        } else if (my_strcmp(a, "--config") == 0 && i + 1 < argc) {
            config_path = argv[++i];
            explicit_config = 1;
        } else {
            int is_kv = 0;
            for (const char *p = a; *p; p++) {
                if (*p == '=') {
                    is_kv = 1;
                    break;
                }
            }
            if (is_kv) {
                has_custom_kv = 1;
            } else {
                write_str(2, "fakelock: unknown argument: ");
                write_str(2, a);
                write_str(2, "\n");
                return 2;
            }
        }
    }

    if (use_minimal) {
        (void)parse_kv("ro.boot.flash.locked=1");
        (void)parse_kv("ro.boot.verifiedbootstate=green");
        (void)parse_kv("ro.boot.vbmeta.device_state=locked");
    } else if (!has_custom_kv) {
        load_default_entries();
    }

    if (explicit_config) {
        if (load_config_file(config_path) != 0) {
            write_str(2, "fakelock: failed to open config: ");
            write_str(2, config_path);
            write_str(2, "\n");
            return 1;
        }
    } else if (!use_minimal && !has_custom_kv) {
        (void)load_config_file(DEFAULT_CONF);
    }

    /* Pass 2: apply CLI key=value args (highest precedence). */
    for (int i = 1; i < argc; i++) {
        const char *a = argv[i];
        if (my_strcmp(a, "--dir") == 0 || my_strcmp(a, "--config") == 0) {
            i++;
            continue;
        }
        if (a[0] == '-') continue;
        if (parse_kv(a) != 0) {
            write_str(2, "fakelock: invalid key=value: ");
            write_str(2, a);
            write_str(2, "\n");
            return 2;
        }
    }

    if (g_num_entries == 0) return 0;

    int dfd = (int)sys_openat(AT_FDCWD, g_dir, O_RDONLY | O_DIRECTORY | O_CLOEXEC, 0);
    if (dfd < 0) {
        if (g_opt_verbose) {
            write_str(2, "fakelock: cannot open properties dir: ");
            write_str(2, g_dir);
            write_str(2, "\n");
        }
        return 1;
    }

    int total_updated = 0;
    char dbuf[4096];
    long nread;

    while ((nread = sys_getdents64(dfd, dbuf, sizeof(dbuf))) > 0) {
        long pos = 0;
        while (pos < nread) {
            struct linux_dirent64 *d = (struct linux_dirent64 *)(dbuf + pos);
            if (d->d_reclen == 0) break;
            pos += d->d_reclen;

            /* Only inspect context property area files (u:object_r:*). */
            if (my_strncmp(d->d_name, "u:object_r:", 11) != 0) continue;

            char fpath[512];
            if (join_path(fpath, sizeof(fpath), g_dir, d->d_name) == 0) {
                total_updated += process_area_file(fpath);
            }
        }
    }
    (void)sys_close(dfd);

    if (total_updated > 0 && !g_opt_dry_run && !g_opt_init) {
        bump_global_serial();
    }
    return 0;
}

/* -------------------------------------------------------------------------- */
/* Freestanding _start entry point                                            */
/* -------------------------------------------------------------------------- */

#if defined(__aarch64__)
__asm__(
    ".text\n"
    ".global _start\n"
    ".type _start, %function\n"
    "_start:\n"
    "    mov x29, #0\n"
    "    mov x30, #0\n"
    "    ldr x0, [sp]\n"
    "    add x1, sp, #8\n"
    "    mov x2, sp\n"
    "    and x2, x2, #-16\n"
    "    mov sp, x2\n"
    "    bl c_main\n"
    "    mov x8, #94\n"
    "    svc #0\n"
);
#elif defined(__x86_64__)
__asm__(
    ".text\n"
    ".global _start\n"
    ".type _start, @function\n"
    "_start:\n"
    "    xor %rbp, %rbp\n"
    "    mov (%rsp), %rdi\n"
    "    lea 8(%rsp), %rsi\n"
    "    and $-16, %rsp\n"
    "    call c_main\n"
    "    mov %eax, %edi\n"
    "    mov $231, %eax\n"
    "    syscall\n"
);
#endif
