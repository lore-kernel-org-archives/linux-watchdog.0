Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797068940;
	b=rkOt10rMLT+oJrYPyfzGOxUwVJoVf0999zTjuXaHCk2mQ1JQKM/MzPw4dZt4JPam2FFM
	 1MVXOQoZfDgmZ4IE4FQOL+5bvKouXYMisk3Elv9j8RUcwnX8xmY3QCEmATJX7PvA6b0M7
	 K9acg/rNUjIRwSCqHpN7T578jw+sOsMSZx1/dj2XfFPCz85fe7CkgayHO39YON5ukNhFu
	 2w+zkx1oUNPGX9PwRh7wbGXe2PqYqHWdqGl+6OyOrFP5vIreR1gZreNzIDMFqk1gPsM70
	 B9HNIKY5dOGTNKyilcZvIRRFUysdNF7NqzY8eTaJJhLF+TYkYmVjCdnlAjDqS+492/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cRmsAK5YMZ4+xmCVhR6n5X3wfdpqvkH1ADAIkHpqX2g=;
	b=B9z3wDwZW/SOc3kyIVp0wx4eIe1DrwRsOLOS0eAqoKpc1ucXnseP+S8bSyoVuHTxeGcN
	 4uD5+LN5L+3gxXA0IN0ex6KDBlMmS44R6m5Y9SHDXgfil9SIHcC3XyR2sXLhRYfuZcowv
	 rB1AOJSSqN/C0CzVTOtfveoULd3u8w7/ZcB0xcrL4hUgo/fK51LxFwv+cnYaZ2/zxruHy
	 5ac9/2+BnO7+JPLDS/d9ZlfbtmdFs/D5CIbEDahpjev2QvWaN41KQVeV5LuBVfZQ56dNY
	 lzgXrJ6WZ1BhqvtGrtc1ZmXqZnEmT+AuL1HYqMn8jAFVdxuSEmaWNRQa3GIesjLx0GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OgepN+6d;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04FD6606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 09:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04FD6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OgepN+6d
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so762318a91.3
        for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 01:48:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797068939; x=1797673739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cRmsAK5YMZ4+xmCVhR6n5X3wfdpqvkH1ADAIkHpqX2g=;
        b=OgepN+6dPxHtLueeI0VQdy2SlmsdhugWmwP3/gOx1fJ9EHRPb4/K08wj/7VdlajYZg
         ELu5AB/KVt3KgFlN/5PHfTfgalOpYBDRJboAHHK2W4mTsaOkIvCLgAmj+1QP2O7g0694
         n1hV/Vt7ZwqUWAEKvtg/pz8HJp5ArQ2FgLCkxUp+Uxlx4+V+wkEpPazIKiAFMtOzsZvg
         UCxBTbW5bwtW4T0C3gBPJYMJGIiS2uWC/pO8ncflF+1Z49F/tnlogy6kSXIPzqcXNXaD
         8HIXyiDX/45P4VNGCVt0f1UsmE/0YBDHoJ+VJNM+XTSeRVJ9RdMPNT/1UEk0WZvcnNuh
         4xaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797068939; x=1797673739;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cRmsAK5YMZ4+xmCVhR6n5X3wfdpqvkH1ADAIkHpqX2g=;
        b=GiA+ZJ18LbWD4Lm3hPPs9Mg9WmaKlwSS4c1r/OtXAJypJryYKPxBfncUDTk85zqave
         vXJJdzBk0MkkNt+n6EIkdcK7l0WgEsHolwBw9ByVjZpmxqpKTDxaZABs7lDfIgLhXxy1
         /hsYIWZRxOVihEm2lgB2c75bgh6M/mN2OJZzgson0fuw22M+hwkgzcKHcA3nAce+uQRe
         dXDvYn3VYRAHBC/+C7MRFAjG9ijlM1zf6bQoCMUi86JpnOXJ7CiA91zQrq9wdWjjyWZT
         ZLQFDhJr9WUcqNJwbDpbpjH2Cpdzp4Y1l3bnwvrKHmB8F5blFs2QGp07hlvoUrRJluSr
         RmWA==
X-Forwarded-Encrypted: i=1; AL+hErHm/MwFHaEX0SPDxSFXRYwb3y4pt2Ps1X4qsJuf+/rx2/NwEBwdfinpTgHpUqeIuDdUih8q7Sekm4MW9kEVqg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFGn61eoo6cT3J3O/8+LsB875jlS5P1hs61Ll9pLS7vcvPgkflX
	N5cP1t7pasWdzrfHRXmV+7ci5/hF4411bAR1gp73gFLU8kcIX3oLRwH+LOvQaQ==
X-Gm-Gg: AZFdTZfzxteMygGLARaD1+N4TD55VOOoiZE8+VBH8PJoq5RtghDo3SGgpRVdkHiT15U
	Bv6jeSXBzuOnBS9XUKz1NVcqkqXcw6OOwkIgwEc+o9CYCrnwQXm/Y7c7G95i06WyeZ/7tGcEWoH
	DBEpRwTuP+nJlGxx/iqX2FZqtAJuJQ5JV7QOH103WsCaD3ZfwA893wEQcbDzHcPL2So41NAS5Yh
	QARpf1RPmGbdTAR5CYvEONhNYOsPB1Iuiro3dPF8uOFhOUPreX9jsWs1Tnb7O5+SzjsPs/AVYXu
	d9dKfIo9hA2fB/I3F5NfXHnmyANl2VYRDyP7mSvcUmhY7hwG/62bCscPhDH4bsVWft+Ep18TcoR
	vgqugM2ieGjtnvgo2BdZiqDLAk37EhONhJ8SASCK1yBzywouexPQ4cdWvyKlajhRplORwyRR6iP
	mQpzBrMJBIvKt5cM1OOEVe++GXGHVnQJuUomP0SxCDkYRDYjxW1yQhRJmUBHHhxaeZqusZcNOHy
	YNQl4HL2+cD0Gk1xzYsHh/GSYsPWRrW4WIQSc9X29bQPv+3s1Dezj7VJTWrBZSeEnSLldzL+tww
	AxA3xO4LIfg0hIbYDZyLmy95WfXsKrTrLU3X0ZY3tP4+jezn9cBeynBBjQJHs1MCqHKYqjphybA
	2kcIZliWuCm8MFjagy+HbIaSrqBdsCtX+1G1tCqOtXxyz7rYE7KfDzevXM03lUOWnVNP5WPCULn
	Ad/tJp+voqtqvwU9IULG1itGWl/qrcbUdYiiEazonW8POSK8c06lCaA+0naxYhm3Q2OEg0pBUp1
	V47Rj4v
X-Received: by 2002:a17:90b:3fcb:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b8e0641aefmr971354a91.27.1797068939243;
        Sat, 12 Dec 2026 01:48:59 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf53dba0sm7636075a91.16.2026.12.12.01.48.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:48:58 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Kumar Gala <galak@kernel.crashing.org>,
	Timur Tabi <timur@freescale.com>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v4 0/6] watchdog: booke_wdt: fix stopping and the timeout on 4xx
Date: Sat, 12 Dec 2026 01:48:39 -0800
Message-ID: <20261212094845.605218-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 4xx (tested on a Meraki MX60, APM82181), the Book-E watchdog resets
the board when it is stopped, never reports a watchdog reset, is not
pinged by the watchdog core when the bootloader left it running, and
takes the timeout in seconds as the raw TCR[WP] period index.

1:   do not run the e500 disable sequence on 4xx. Period 0 is the
     shortest period there, so stopping the watchdog reset the board
     within milliseconds. Ping it and let the core keep pinging it.
2:   report TSR[WRS] as WDIOF_CARDRESET and clear it on all CPUs, as a
     normal reset leaves it set.
3:   convert between seconds and TCR[WP] periods on 4xx using the time
     base frequency, using one period as the hardware timeout, and
     let the watchdog core handle timeouts longer than the hardware
     maximum (10 s at an 800 MHz time base).
4:   handle e500 timeouts the same way, so the reset never comes before
     the timeout and a ping within the timeout always comes before the
     watchdog exception.
5:   when TCR[WRC] is set on any CPU at probe, start the watchdog on all
     CPUs and set WDOG_HW_RUNNING.
6:   update stale comments and Kconfig help, drop the "driver loaded"
     message and a redundant MODULE_ALIAS().

Patch 1 is a fix for stable and comes first so that it backports on its
own.

Tested on the MX60 with an OpenWrt 6.18 kernel (v1 to v4), under
procd's watchdog daemon:
- procd's 30 second timeout is accepted; asking for 2 or 10 seconds
  gives 10, the hardware timeout of period 3 at the 800 MHz time base,
  and 11 seconds is handled by the core.
- stopping the watchdog, with and without a magic close, no longer
  resets the board: it stays up for over a minute without an open
  /dev/watchdog, the core keeps pinging it, and TSR[WIS] stays clear.
- with a 10 second timeout, so that the core does not ping, a shell
  pinging /dev/watchdog every 9 seconds for nearly 3 minutes raises no
  watchdog exception, and TCR[WIE] stays set.
- a hang with interrupts disabled resets the board about 26 seconds
  after the hang started (v4; 31 seconds with v3).
- the watchdog reset is reported as WDIOF_CARDRESET once, and not again
  after the next normal reboot.
The TCR[WP] periods were measured with a test module: 2.6 ms, 42 ms,
0.67 s and 10.7 s for WP 0-3. Not tested: booke_wdt_enabled=1 and kexec
(patch 5), SMP, e500 and 47x, whose TCR[WP] periods are unverified.
Every patch builds with W=1 for 44x, 47x, 32-bit e500 and 64-bit Book3E.

On 4xx, unloading the module while the watchdog runs still leaves it
running without pings, as it did before this series.

An AI coding assistant (Claude Code) helped analyze the problems and
draft the code and commit messages. I reviewed and tested every patch
as described above.

Changes in v4 (from the reviews of v3):
- 1/6 and 5/6: decide whether the watchdog can be stopped from a
  WDT_CAN_STOP definition next to the existing CONFIG_PPC_E500 TCR[WP]
  layout, with a comment on why, instead of open-coded
  !IS_ENABLED(CONFIG_PPC_E500) checks. The driver only builds for e500
  and 44x/47x, and only e500 has a period that practically never
  expires. No change in the generated code.
- 3/6 and 4/6: use one period as the hardware timeout instead of 1.5.
  The watchdog exception comes one to two periods after a ping, and
  when the timeout fits the hardware the core leaves pinging to
  userspace, so a userspace ping between 1.0 and 1.5 periods, within
  the reported timeout, could raise the exception, which clears
  TCR[WIE] for good. The reset now comes two to three timeouts after
  the last ping instead of 1.3 to 2.
- Not changed: a review of 5/6 noted that early boot on e500 clears
  TCR[WPEXT] (32-bit) or all of TCR (64-bit), so a watchdog the
  bootloader started is not seen as running. Those writes leave a
  period of at most 3 (2^61 time base clocks) or 0, so that watchdog
  no longer resets the board either; keeping its period in early boot
  would be an arch change.

Changes in v3 (from the automated review of v2):
- 3/6 and 4/6: on e500 the timeout was 2.5 periods, so the watchdog
  core, which pings every half timeout, pinged 1.25 periods apart once
  patch 5 let it ping the watchdog, and the watchdog exception, which
  comes one to two periods after a ping, could fire and clear TCR[WIE].
  The reset could also come before the timeout. e500 now uses 1.5
  periods as the hardware timeout like 4xx, with max_hw_heartbeat_ms
  set, which also replaces the v2 3/6 e500 timeout limit. The 4xx patch
  moves before the running-watchdog patch, so the core only pings the
  watchdog once both use it.

Changes in v2 (all from the automated review of v1):
- 1/6: ping the watchdog when "stopping" it on 4xx, as the core's first
  ping only comes half a heartbeat after the stop.
- 2/6: check and clear TSR[WRS] on every CPU, as TSR is per CPU. Do not
  claim WDIOF_CARDRESET on 64-bit Book3E, where init_thread_book3e()
  clears TSR before the driver runs.
- 3/6 (dropped in v3): new. period_to_sec(1) on e500 does not fit
  max_timeout, and long periods overflowed the core's millisecond
  timeout once patch 4 lets the core ping the watchdog.
- 4/6 (5/6 in v3): check TCR[WRC] on every CPU, and on e500 also
  require a nonzero period, as a stopped e500 watchdog keeps TCR[WRC]
  set. Start the watchdog at probe when it runs, so that all CPUs get
  the period, TCR[WIE] and a reset type, instead of only setting
  WDOG_HW_RUNNING. Keep a reset type that is already set. Only write
  the period in set_timeout() while the watchdog runs, as on e500 that
  started a stopped watchdog again when the driver was reloaded.
- 5/6 (3/6 in v3): use 1.5 periods as the hardware timeout instead of
  2, so the core's pings at half the timeout come before the second
  event raises the watchdog exception. Report the hardware timeout as
  the timeout when the core does not handle it.

v3: https://lore.kernel.org/linux-watchdog/20261212044430.1401390-1-rosenp@gmail.com
v2: https://lore.kernel.org/linux-watchdog/20261212033346.1029423-1-rosenp@gmail.com
v1: https://lore.kernel.org/linux-watchdog/20261212020652.777628-1-rosenp@gmail.com

Rosen Penev (6):
  watchdog: booke_wdt: do not reset 4xx boards when stopping the
    watchdog
  watchdog: booke_wdt: report resets forced by the watchdog
  watchdog: booke_wdt: use seconds for the timeout on 4xx
  watchdog: booke_wdt: use the 4xx timeout handling on e500 too
  watchdog: booke_wdt: tell the watchdog core about a running watchdog
  watchdog: booke_wdt: clean up stale comments and messages

 drivers/watchdog/Kconfig     |  10 +-
 drivers/watchdog/booke_wdt.c | 223 ++++++++++++++++++++++++++---------
 2 files changed, 172 insertions(+), 61 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1

