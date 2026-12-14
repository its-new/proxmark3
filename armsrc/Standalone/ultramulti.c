//-----------------------------------------------------------------------------
// Copyright (C) Proxmark3 contributors. See AUTHORS.md for details.
//
// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU General Public License as published by
// the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU General Public License for more details.
//
// See LICENSE.txt for the text of the license.
//-----------------------------------------------------------------------------
// ULTRAMULTI - PM5 only - Allow use of all standalone modes, preselect one via the client
//
// Every standalone mode in STANDALONE_MODES (Makefile.hal), except those in
// STANDALONE_ULTRAMULTI_IGNORE and those the platform cannot support, is built in.
// Each mode's RunMod/ModInfo are renamed at compile time to RunMod_<file>/ModInfo_<file>
// (see armsrc/Makefile) and listed in the generated ultramulti_modes.h.
//
// Holding the button, or 'hw standalone', runs the selected mode.
// 'hw standalone list' lists the modes, 'hw standalone select -m <name>' chooses one.
// The choice is stored by name in SPIFFS (ULTRAMULTI_CFG_FILE), so it survives power
// cycles and firmware updates. Without a stored choice, or if the stored mode is not
// in this firmware, the default is DEFAULT_STANDALONE (LF_SAMYRUN).
//-----------------------------------------------------------------------------
#include "standalone.h"
#include "ultramulti.h"
#include "proxmark3_arm.h"
#include "appmain.h"
#include "cmd.h"
#include "commonutil.h"
#include "dbprint.h"
#include "pm3_cmd.h"
#include "spiffs.h"
#include "string.h"
#include "util.h"
#include "ultramulti_modes.h"

#define ULTRAMULTI_CFG_FILE   "ultramulti.cfg"
#define ULTRAMULTI_CFG_MAGIC  0x554D4C54   // "UMLT"

typedef struct {
    const char *name;   // STANDALONE name, e.g. "LF_SAMYRUN"
    const char *desc;   // first line printed by the mode's ModInfo()
    void (*run)(void);
    void (*info)(void);
} ultramulti_mode_t;

// what is stored in ULTRAMULTI_CFG_FILE
typedef struct {
    uint32_t magic;
    char name[STANDALONE_CFG_NAME_LEN];
} ultramulti_cfg_file_t;

// prototypes of the renamed entry points
#define UM_DECLARE(file, name, desc) void RunMod_##file(void); void ModInfo_##file(void);
ULTRAMULTI_MODE_LIST(UM_DECLARE)
#undef UM_DECLARE

#define UM_ENTRY(file, name, desc) { name, desc, RunMod_##file, ModInfo_##file },
static const ultramulti_mode_t um_modes[] = {
    ULTRAMULTI_MODE_LIST(UM_ENTRY)
};
#undef UM_ENTRY

#define UM_NUM_MODES ((int)ARRAYLEN(um_modes))

static int um_selected = -1;                        // index into um_modes, -1 until loaded
static uint8_t um_flags = 0;                        // STANDALONE_CFG_F_STORED / _STORED_MISSING
static char um_stored[STANDALONE_CFG_NAME_LEN];     // name stored in flash, "" if none

// copies at most n-1 chars and always terminates
static void um_strcpy(char *dst, const char *src, size_t n) {
    size_t i = 0;
    for (; (i + 1) < n && src[i] != '\0'; i++) {
        dst[i] = src[i];
    }
    dst[i] = '\0';
}

// case-insensitive match of a mode name, -1 if not built in
static int um_find(const char *name) {
    for (int i = 0; i < UM_NUM_MODES; i++) {
        const char *a = um_modes[i].name;
        const char *b = name;
        while (*a && *b && c_tolower(*a) == c_tolower(*b)) {
            a++;
            b++;
        }
        if (*a == '\0' && *b == '\0') {
            return i;
        }
    }
    return -1;
}

static int um_default_index(void) {
    int i = um_find(ULTRAMULTI_DEFAULT_NAME);
    return (i < 0) ? 0 : i;
}

static bool um_read_cfg(ultramulti_cfg_file_t *cfg) {
    bool ok = false;
    memset(cfg, 0, sizeof(*cfg));
    int changed = rdv40_spiffs_lazy_mount();
    if (exists_in_spiffs(ULTRAMULTI_CFG_FILE) && (size_in_spiffs(ULTRAMULTI_CFG_FILE) == sizeof(*cfg))) {
        rdv40_spiffs_read(ULTRAMULTI_CFG_FILE, (uint8_t *)cfg, sizeof(*cfg), RDV40_SPIFFS_SAFETY_NORMAL);
        cfg->name[sizeof(cfg->name) - 1] = '\0';
        ok = (cfg->magic == ULTRAMULTI_CFG_MAGIC);
    }
    rdv40_spiffs_lazy_mount_rollback(changed);
    return ok;
}

// stores the choice and reads it back, false if it did not stick
static bool um_write_cfg(const char *name) {
    ultramulti_cfg_file_t cfg;
    memset(&cfg, 0, sizeof(cfg));
    cfg.magic = ULTRAMULTI_CFG_MAGIC;
    um_strcpy(cfg.name, name, sizeof(cfg.name));
    rdv40_spiffs_write(ULTRAMULTI_CFG_FILE, (uint8_t *)&cfg, sizeof(cfg), RDV40_SPIFFS_SAFETY_SAFE);

    ultramulti_cfg_file_t check;
    return um_read_cfg(&check) && (strcmp(check.name, cfg.name) == 0);
}

// resolves the selection once: stored choice if built in, else the default
static void um_load(void) {
    if (um_selected >= 0) {
        return;
    }
    um_selected = um_default_index();
    um_flags = 0;
    um_stored[0] = '\0';

    ultramulti_cfg_file_t cfg;
    if (um_read_cfg(&cfg)) {
        um_strcpy(um_stored, cfg.name, sizeof(um_stored));
        um_flags |= STANDALONE_CFG_F_STORED;
        int i = um_find(cfg.name);
        if (i >= 0) {
            um_selected = i;
        } else {
            um_flags |= STANDALONE_CFG_F_STORED_MISSING;
        }
    }
}

void ultramulti_cfg(const uint8_t *data, uint16_t len) {
    if (len != sizeof(standalone_cfg_req_t)) {
        reply_ng(CMD_STANDALONE_CFG, PM3_EINVARG, NULL, 0);
        return;
    }
    const standalone_cfg_req_t *req = (const standalone_cfg_req_t *)data;

    um_load();

    standalone_cfg_resp_t resp;
    memset(&resp, 0, sizeof(resp));
    resp.count = UM_NUM_MODES;

    switch (req->op) {
        case STANDALONE_CFG_INFO: {
            resp.flags = um_flags;
            um_strcpy(resp.extra, um_stored, sizeof(resp.extra));
            break;
        }
        case STANDALONE_CFG_ENTRY: {
            if (req->index >= UM_NUM_MODES) {
                reply_ng(CMD_STANDALONE_CFG, PM3_EINVARG, NULL, 0);
                return;
            }
            resp.selected = um_selected;
            resp.index = req->index;
            resp.flags = (req->index == um_default_index()) ? STANDALONE_CFG_F_DEFAULT : 0;
            um_strcpy(resp.name, um_modes[req->index].name, sizeof(resp.name));
            um_strcpy(resp.extra, um_modes[req->index].desc, sizeof(resp.extra));
            reply_ng(CMD_STANDALONE_CFG, PM3_SUCCESS, (uint8_t *)&resp, sizeof(resp));
            return;
        }
        case STANDALONE_CFG_SELECT: {
            char name[STANDALONE_CFG_NAME_LEN];
            um_strcpy(name, req->name, sizeof(name));
            int i = um_find(name);
            if (i < 0) {
                reply_ng(CMD_STANDALONE_CFG, PM3_EINVARG, NULL, 0);
                return;
            }
            um_selected = i;
            if (um_write_cfg(um_modes[i].name)) {
                um_flags = STANDALONE_CFG_F_STORED;
                um_strcpy(um_stored, um_modes[i].name, sizeof(um_stored));
                resp.flags = um_flags;
            } else {
                resp.flags = um_flags | STANDALONE_CFG_F_SAVE_FAILED;
            }
            break;
        }
        default: {
            reply_ng(CMD_STANDALONE_CFG, PM3_EINVARG, NULL, 0);
            return;
        }
    }

    resp.selected = um_selected;
    resp.index = um_selected;
    um_strcpy(resp.name, um_modes[um_selected].name, sizeof(resp.name));
    reply_ng(CMD_STANDALONE_CFG, PM3_SUCCESS, (uint8_t *)&resp, sizeof(resp));
}

void ModInfo(void) {
    DbpString("  ULTRAMULTI - PM5 only - Allow use of all standalone modes - preselect one via the client");
    um_load();
    Dbprintf("  %d modes built in, selected: " _YELLOW_("%s"), UM_NUM_MODES, um_modes[um_selected].name);
}

void RunMod(void) {
    um_load();
    if (um_flags & STANDALONE_CFG_F_STORED_MISSING) {
        Dbprintf("ULTRAMULTI: stored mode %s is not in this firmware, using the default", um_stored);
    }
    Dbprintf("ULTRAMULTI: starting " _YELLOW_("%s") " - %s", um_modes[um_selected].name, um_modes[um_selected].desc);
    um_modes[um_selected].run();
}
