Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112337;
	b=hvPmyPaNowUGdJdz9GkwIOIf37HlD+VDOGCnhCq5NydbVUpTsrulIg/irhroiuEOgJPk
	 L8OPD2EO9kBZA6wAQhrn+0Mw0JCEiD60jkQlq6NZga4XdW9HmDHMK930/cAOtMh+T+nw2
	 yg4scikHkZcjBTA1iwOSqZvz6Gnexk7X5C4JakyDs+6pXB23rFd/uQZPR7IqhC+R2ivDg
	 usDOR24nzoBN+5P94cJAOgkQ/9o0SKj+9vL3tmhIVV3m2XmJon+en4afsDwUFDy4tZ4EB
	 tXSTDpjIFdeJLA6Q/g/Jd3nvdlWOy7pSLoaVzhdX1gIf0bTwDFyoJcgY33kRmiesarA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zllnzJm7xQyzTB/piqLzv3bnJWacWKMwc0BeJehUXBQ=;
	b=qMssy5R+JXoVSEl6bfxq1XJ0bJ4VNj0tO9ymAqcbCPrUjpGU8QU+A+18mtrbSiNDtTni
	 wuRc2+FWDOjMEnNLReqE5zVoymiaCdfnOtC3YkXdWOSMZzdjzNYGlCl1un2KQHs7zXZYT
	 GedKU2UybfjF0Q/80lBrBq133UZGAT4pcF0cz7NCfu1cg8btXicRKspqVj/FoT4ApbUFb
	 XhGStmiLP6zm+E2snd/BNGSDQjrx9x0zkBzayaRTehs8EssCyAiTocskjrQ1cdnuwK3NO
	 6LFeUHGkuow64udCfs3Rr91+gLHFkShx2hh/VgcEWkjUaG/rgHKlIBzehgbFT0vmgMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K1lbyJa/";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90173606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 21:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90173606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K1lbyJa/
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so1476603a91.3
        for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 13:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112336; x=1797717136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zllnzJm7xQyzTB/piqLzv3bnJWacWKMwc0BeJehUXBQ=;
        b=K1lbyJa/cVA/hrqdxqKzjJY2JXDxiLNg3uU1dkFUVX5kFXi2Z8034DPL7vbq5ld7Fx
         aJUnJvm8vI31LY/JSvUipMhqo4w9T8dnmcY2apCBX2pSRfJoHXpXH2An2zV237336O7d
         RgVXmTV/8WGVslMvHQhIlOvkMcPuPdBOYRVtso6wBrk40f3rydj29mWqNPTLeh+dua9Q
         ZSoyWk2FXZUQMsIRY8Nb5SUVh2DJJDH9Ze6prbYnpIVWkmd1J35CPoQc/8lox3pceegG
         T7tRhgfyNYLP2VYKGiZWx63ELTf2ZS4FGSoIPCzsyPo/Hx/6xXP33F5e5KDSwlKOU1NZ
         l88Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112336; x=1797717136;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zllnzJm7xQyzTB/piqLzv3bnJWacWKMwc0BeJehUXBQ=;
        b=UMSYP9VZT6VIdiZbxr6eHL75CXIzisB5tn6kN6sHGgKBDrgveBxdUSwJZOOTVGDIvg
         n/I9I4duqUXEh4oHb0l38RL5rLLTu0yooPdKATRESVX3QrsM7aSwE+xyH500o60Vv2XG
         jogprEQc0xVXttuNba7M0/tzxT7tiz4UT8gU4Wm5b9VkvqOJC3VsmrhkFdOAGGaBN6ji
         Y2+JsjimHhxHq3y90m2KXFNXR17/natH6aS1SThW95hi6dk3b5ZXIUVbFyR0Jg/UZGTY
         bcM9N/84IN4cxPGjghFkiCD9Oc5ZOEM3Of4k/jq66lqedyytrXbImYoKckJhVTxb4bwu
         gMAA==
X-Gm-Message-State: AB4q+uGsiat/lefAmYyI+upfWdUwQ1GSo0T3kfOPk7CRuZq61aVTP+gM
	PtR3jEwtKeAiT8wIlloiwCBANf0o6Q7dHJ3sHCSHNGv/vsJ6RbbQmgUA
X-Gm-Gg: AZFdTZdtuMaGH2HVW2J7NTL7/4XrmS2MRK+pv2bK5c+oFpNkv+CJSOe/LXNeDCu9abg
	AI5uTKJkGeQSWqKsXaxG/Mcm6+pLK0bp+siqdOLxZEXZmx3nww5H1Gyuq3yQSxWRSsjODXGl5BU
	y7oC02yX8AJ3lmMiWO5QR1tCIHScsWXlT358UcajEAXS8vepdv7kIrcTncCTNC6KFvKvOKNleJY
	rruqrsryucrehvXLJb9eXIsN63DGn73ysKW6I1/asy/VMsw7eVHU5uMGxuJGYarnEuOskpJ4E4w
	x6xJQ8qIpiwQLxU6BiwvDnMrhLflqveV9NfaM3KvJKgEPrrmTUleDyjfcx1ANMtyQYA3QuM9hN5
	yeQIfta0PxWkhr1X9oqDuXL7qMy/KhLCfEqc9hE4EUbFgI0hsHL0YhMMHrVEWQC87wWV2NX4vRB
	qbLWFR+l3q3cE7r0lXOmc656N1XDKJbH75pXCOAdjVmnOPPDJ59gjaFQiQvFldFT6xhjgwlupPz
	6NTjs16pe0CVmwtYOaTm/i/nYeDF3W9QUwlxVhZq9vKPOsroWVwDlNjtSVTLJqnh13gLmdEL+j+
	5CvdqxN3KU926Eaxmel5uqnhoHZLD+wDiXIw8PO/SdhdAb19ZCMGlXIGSnhULJQ8oWRnM4y+J+R
	vhYDcDzYW1aVumZXt39NbBcQQhw4Kp2qPc5+KsvVRQEnGhHv37mHjUEqP+bakgAaZGtquF+DPXZ
	WzdtHMtOvD8y0cdagob86UOlzegSpvvWgA22v9IHvKpHVVr7zMcIroHeu5dc7L2Gdk1v0xtDLsW
	eqX3Xih
X-Received: by 2002:a17:90b:2e83:b0:3b5:c67f:1ab3 with SMTP id 98e67ed59e1d1-3b8e05bfbe3mr2164666a91.12.1797112335711;
        Sat, 12 Dec 2026 13:52:15 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4c2b03sm9952327a91.8.2026.12.12.13.52.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:52:15 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Kumar Gala <galak@kernel.crashing.org>,
	Timur Tabi <timur@freescale.com>
Cc: linux-watchdog@vger.kernel.org
Subject: [PATCH v5 0/5] watchdog: booke_wdt: fix stopping and the timeout on 4xx
Date: Sat, 12 Dec 2026 13:51:59 -0800
Message-ID: <20261212215204.66788-1-rosenp@gmail.com>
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
3:   convert between seconds and periods using the time base frequency
     on 4xx and e500, using one period as the hardware timeout, and let
     the watchdog core handle timeouts longer than the hardware maximum
     (10 s at an 800 MHz time base on 4xx). On e500 this also means the
     reset never comes before the timeout and a ping within the timeout
     always comes before the watchdog exception.
4:   when TCR[WRC] is set on any CPU at probe, start the watchdog on all
     CPUs and set WDOG_HW_RUNNING.
5:   drop an outdated maintainer line, the "driver loaded" message and a
     redundant MODULE_ALIAS().

Patch 1 is a fix for stable and comes first so that it backports on its
own.

Tested on the MX60 with an OpenWrt 6.18 kernel (v1 to v4; v5 only
changes types and comments), under procd's watchdog daemon:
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
(patch 4), SMP, e500 and 47x, whose TCR[WP] periods are unverified.
Every patch builds with W=1 for 44x, 47x, 32-bit e500 and 64-bit Book3E.

On 4xx, unloading the module while the watchdog runs still leaves it
running without pings, as it did before this series.

An AI coding assistant (Claude Code) helped analyze the problems and
draft the code and commit messages. I reviewed and tested every patch
as described above.

Changes in v5 (from Guenter's review of v4):
- 2/5 and 4/5: collect the per-CPU result in a bool instead of
  set_bit() on an unsigned long.
- 3/5: merge v4 3/6 and 4/6, so that only max_hw_heartbeat_ms is set
  and no intermediate patch sets both it and max_timeout. Move the
  Kconfig help and parameter comment updates here from v4 6/6, and
  describe booke_wdt_period as selecting the default timeout, the
  length of that period, instead of the hardware period. Drop the
  Fixes: tag of v4 4/6.
- 4/5: explain in the comment why a watchdog the bootloader started on
  e500 may not be seen as running (early boot clears TCR[WPEXT] or all
  of TCR, leaving a period of at least 2^61 time base clocks).
- 5/5: only the header line, message and alias removal is left.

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

v4: https://lore.kernel.org/linux-watchdog/20261212094845.605218-1-rosenp@gmail.com
v3: https://lore.kernel.org/linux-watchdog/20261212044430.1401390-1-rosenp@gmail.com
v2: https://lore.kernel.org/linux-watchdog/20261212033346.1029423-1-rosenp@gmail.com
v1: https://lore.kernel.org/linux-watchdog/20261212020652.777628-1-rosenp@gmail.com

Rosen Penev (5):
  watchdog: booke_wdt: do not reset 4xx boards when stopping the
    watchdog
  watchdog: booke_wdt: report resets forced by the watchdog
  watchdog: booke_wdt: convert the timeout with the time base frequency
  watchdog: booke_wdt: tell the watchdog core about a running watchdog
  watchdog: booke_wdt: drop stale header line, load message and alias

 drivers/watchdog/Kconfig     |  19 +--
 drivers/watchdog/booke_wdt.c | 226 ++++++++++++++++++++++++++---------
 2 files changed, 181 insertions(+), 64 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1

