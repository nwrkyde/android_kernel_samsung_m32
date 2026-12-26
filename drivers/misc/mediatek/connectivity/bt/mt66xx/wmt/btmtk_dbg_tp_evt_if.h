/* SPDX-License-Identifier: GPL-2.0 */
/*
 * Not from Samsung: their source release omits this header and
 * btmtk_dbg_tp_evt.h. The throughput tracing it declares is debug only,
 * so it is compiled out here.
 */
#ifndef __BTMTK_DBG_TP_EVT_IF_H__
#define __BTMTK_DBG_TP_EVT_IF_H__

enum { TP_ACT_PWR_ON, TP_ACT_PWR_OFF, TP_ACT_POLL, TP_ACT_WR_IN,
       TP_ACT_WR_OUT, TP_ACT_RD_IN, TP_ACT_RD_OUT };

#define bt_dbg_tp_evt(action, param, len, data) do { } while (0)

#endif
