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
// ULTRAMULTI standalone, client side configuration (CMD_STANDALONE_CFG)
//-----------------------------------------------------------------------------
#ifndef __ULTRAMULTI_H
#define __ULTRAMULTI_H

#include "common.h"

// Handles a CMD_STANDALONE_CFG request and sends the reply.
void ultramulti_cfg(const uint8_t *data, uint16_t len);

#endif /* __ULTRAMULTI_H */
