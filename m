Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118643;
	b=NjBxInM7f31+byz2RhrTldf6lOLHRpcohipVbeJCJ/lzcmNkdGuBkEvKpC88DMyw79Mg
	 DH4FseeOpsX/5fpMObnPNwOwS48XnQXe9AWI4bkWZzRlD/bk9F4E0D7EXQQRPtG7LxAj5
	 AJhiWVEBv4yA+lmV9E8LNmDFocScuAe+IR3NX53a/bLLt3nPEwxS8WliVx81cBEln4M4p
	 FieisQCqR0OXgENP20d7UzKdtfccAcUyoEcSwEl1zEn0A8cQIvh+73J58C+SZp/U+s+3l
	 dTBn0+99oXZj1CymIPIj2HcDLoIKCiThGHIpLT3zZcZSC2FRr3A3VjckRES8DXlkE1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bv6wQDV+WAXgbMOwMnlIy9u8dOLXN8QfEj/mDTlNzgs=;
	b=IVEKnXZJw8lFrq65p+nM4wxzNoKq1itQWZQ0BytnocEpvqfcmbBkYntpiwrlLZnJuzaS
	 MR2l7p0j6KmUXr9+IsTlwiieqr37jjOYiq2pUU1ztuIQmQYfQL9F7YhRZbEVjGUhCDgYR
	 SMI8IhUFMytJhtnRv/sKjFBPhKtQcPYEgRUL9pSWiASuFAAl2Jvcw8MwIk2yellEmnQvr
	 TEAwK3kEPksS8Z+6HhM0U8dU9mXHx3KN5murRkk6KMWfsO3BMXFWDCJWGTTFt8KwYnlM/
	 3+lJTWr/u7lmGy6way0yuEx0H3e28+qojTip+5aCOk76ffdHBGb1nnKPJvv9duldCRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aoEWcFHO;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9B1606A336
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 23:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D9B1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aoEWcFHO
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3866a784546so2768100eec.0
        for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 15:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797118642; x=1797723442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bv6wQDV+WAXgbMOwMnlIy9u8dOLXN8QfEj/mDTlNzgs=;
        b=aoEWcFHOzNhVm6kBnBK+5Co1WAPFJEoO0/vOzwPsYUZ3SLfI/KCFMQdqZtuIQkF5c4
         jzyg374dvcpzQeGmPRK57mQhuNqq2PcfaOKpepZ/tJe3sHC2Je21KmHLYTF1AfIUxB8j
         cwEG1ZwEi2UKfqgtY+TbZiY9J4VsIRR10Z1KBgllFa/oTTUv3c2oUsa8g7EZcALu2GCK
         wk1ZbN2MCaq446mDUR4hbJuFSD+ycNZbOaIRmFP9bMOriwL15xFqN/IiSpfpySqzE9fr
         VmdfYHbpRTlZ7pAcgY0pfIGsZxK9c9GhY0Rf7xghO82DQhrVvQj1DYl2j0vxG5Nq1559
         3RfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797118642; x=1797723442;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bv6wQDV+WAXgbMOwMnlIy9u8dOLXN8QfEj/mDTlNzgs=;
        b=bCRICMylWd+R85WBe2b75WxDcR+fCkVHbiT7VSGCJBWTFsQCivd6sedThXNwG8H6Yu
         kzXwoJJgIpR+FUfDcgBd+SFz5MwfQZmwo/y7dY1xLbOb5Ik7N8a8/ljElIqncs1LbE7/
         u2z3qQuWYRktnIo4CsCHDJP7BVM1rV4rZCq+MlAAb3CDrz25PT9nvtIwykfB3p4EV0+H
         hGyOutv5KNFH4Ow0Jlz19xzeW13NQS5GmGraN85E1tmMPmfSRjtN2U3tbMekOP8RBRn/
         Sw3WRtqEM3t+WBtWskXm2UMEVvAuaqzXX4PS0sGYIRXrrsXtg/+ypSH1n1ybtYp+0cSz
         BiKw==
X-Gm-Message-State: AB4q+uFD8kGTQARDr75EkbH1rfLRUmejQEOnHRcbxXcTjkQfSFqGtudn
	TtSZvBMDuX6LJjN78mPKQ5Kv+Vj8VxQu417hJ59SqZ7U2OhHr8JPsU+dodvS2Q==
X-Gm-Gg: AZFdTZecmJkJYPIZm463SqEX74JNlmKutLEiozBO1JtGmRW9QHEhMAGzWLfkOSpPagd
	YPr2LA6HiRfqa4o4wS77jRqBIpdw4r5U4s/OfvxYm3o2ixQonmPGNfPgl6AcgnaXZ8/gtKG9PPN
	tWSTFWzhCp2+OM34zYLLcoZvCgZ79K6XlcQout49NAdPhqyTHlW1joU/sw2zx4MUVLk8+ydOVpi
	AIhxT4FiPalUxLGjxehV2krT2Ha30BldouuJZoa5gOpv2v/goSWpip+RCW0BKGotfMG76M3WlA3
	was1hliqgKx4PNxieJHxPo1mx5DHBzXMy5IsfieoEf5W+AULKhoLfZ/o3KUfJeDQ8QyQdzxC9ij
	mJ5EaLmzkvReUmyJmh0zNdcGfzTMjt/iPpBOB0MKfAa8IuhUPpAcY/LFFTvWtc/8sqMsYOyPeB9
	rd7aSzbJEvlvO3nOOZCorVnLS1UO4Ekk7M98Mup1hqBNXt2/A+a4l20utHG1UGwbVninsZRZBeT
	X/Oe9i7VRt2EM1rY5AUeo/53CqLGMLBA0rxVYoOMRd+q5kian5jYFukJMvrOeuxLXGaC0EGfOfl
	iRMbyMdwWtVbKqN6gl69lKqFHuxL9KYrEQX4OpEFgeJdWfPV/y9bG4lMoIADW9oAXVBUlxsWXoP
	tQbt8B4Jv8QEYcqadDgP6fgGrBjKzq4SbsSQ1C37dvHF5Qo0GfD5tai8nFxLS8tWbiGCXt7yZau
	th5QE0wI5K1UwyaLEa9WkpK3QfqSps2+SJoUNnKBGB7MGHNgrXOjtRoWEJQ4w=
X-Received: by 2002:a05:7300:e80b:b0:387:217d:98d with SMTP id 5a478bee46e88-389f63d60c3mr3097856eec.32.1797118641448;
        Sat, 12 Dec 2026 15:37:21 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm11305996eec.8.2026.12.12.15.37.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:37:20 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: linux-watchdog@vger.kernel.org
Subject: [PATCH v6 0/6] watchdog: booke_wdt: fix stopping and the timeout on 4xx
Date: Sat, 12 Dec 2026 15:37:04 -0800
Message-ID: <20261212233710.415874-1-rosenp@gmail.com>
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
     always comes before the watchdog exception. The default timeout
     is now 30 seconds instead of a period number.
4:   wait for all CPUs in on_each_cpu(), so the module is not freed
     before every CPU stopped the watchdog.
5:   when TCR[WRC] is set on any CPU at probe, start the watchdog on all
     CPUs with the same reset type and set WDOG_HW_RUNNING.
6:   drop an outdated maintainer line, the "driver loaded" message and a
     redundant MODULE_ALIAS().

Patch 1 is a fix for stable and comes first so that it backports on its
own.

Tested on the MX60 with an OpenWrt 6.18 kernel, under procd's watchdog
daemon (v1 to v4):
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
  after the hang started.
- the watchdog reset is reported as WDIOF_CARDRESET once, and not again
  after the next normal reboot.
v6 was tested again: built in, procd starts it at boot with its 30
second timeout. Built as a module, without procd's watchdog:
- the default timeout from a config value of 3 is 10 seconds; timeout=20
  gives 20; booke_wdt_period=3 gives 10 and is overridden by timeout=20;
  booke_wdt_period=7 is ignored with a warning; timeout=5000000 is
  rejected by the core.
- booke_wdt_enabled=1 starts the watchdog, and the core keeps the board
  up for over a minute without an open /dev/watchdog.
- with TCR[WRC] and period 3 set by a test module before loading, as a
  bootloader would, the driver sees the watchdog as running, sets
  TCR[WIE] and the core keeps the board up for over a minute with
  timeout=30.
- magic close leaves the watchdog running and pinged by the core; a
  hang with interrupts disabled resets the board about 31 seconds
  after the hang started, and the reset is reported as
  WDIOF_CARDRESET once.
The TCR[WP] periods were measured with a test module: 2.6 ms, 42 ms,
0.67 s and 10.7 s for WP 0-3. Not tested: kexec, SMP (so the reset type
propagation and the waiting on other CPUs), e500 (so the TCR[WPEXT]
check and the stop on a registration failure) and 47x, whose TCR[WP]
periods are unverified.
Every patch builds with W=1 for 44x, 47x, 32-bit e500 and 64-bit Book3E.

On 4xx, unloading the module while the watchdog runs still leaves it
running without pings, as it did before this series.

An AI coding assistant (Claude Code) helped analyze the problems and
draft the code and commit messages. I reviewed and tested every patch
as described above.

Changes in v6 (from the automated review of v5, and Guenter's review of
v4 on the default timeout):
- 3/6: CONFIG_BOOKE_WDT_DEFAULT_TIMEOUT is now a timeout in seconds, 30
  by default, instead of a period number, and the usual timeout module
  parameter sets the timeout. booke_wdt_period still works for existing
  command lines when timeout is not given.
- 2/6 and 5/6: store the per-CPU result with WRITE_ONCE(), as several
  CPUs may store it at the same time.
- 4/6: new. Wait for all CPUs in on_each_cpu(). The module could be
  freed while another CPU had yet to run __booke_wdt_disable() or
  __booke_wdt_enable(), on unload or when registration failed.
- 5/6: on e500 only count the watchdog as running with a nonzero
  TCR[WPEXT]. Early boot clears TCR[WPEXT], so whether a watchdog the
  bootloader started was seen depended on its period modulo 4, and it
  was then started again with a short timeout although early boot had
  already disarmed it. Periods 1 to 3 practically never expire and the
  driver never sets them.
- 5/6: give CPUs without a reset type the one found on another CPU,
  instead of WRC_CHIP, so that all CPUs reset the same way.
- 5/6: stop the watchdog again (e500) when registration fails, as
  nothing would ping it.
- Not changed: CPU hotplug. The driver only programs the online CPUs,
  as before this series; handling CPUs that come online later would be
  a separate change.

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

v5: https://lore.kernel.org/linux-watchdog/20261212215204.66788-1-rosenp@gmail.com
v4: https://lore.kernel.org/linux-watchdog/20261212094845.605218-1-rosenp@gmail.com
v3: https://lore.kernel.org/linux-watchdog/20261212044430.1401390-1-rosenp@gmail.com
v2: https://lore.kernel.org/linux-watchdog/20261212033346.1029423-1-rosenp@gmail.com
v1: https://lore.kernel.org/linux-watchdog/20261212020652.777628-1-rosenp@gmail.com

Rosen Penev (6):
  watchdog: booke_wdt: do not reset 4xx boards when stopping the
    watchdog
  watchdog: booke_wdt: report resets forced by the watchdog
  watchdog: booke_wdt: convert the timeout with the time base frequency
  watchdog: booke_wdt: wait for the other CPUs to update the watchdog
  watchdog: booke_wdt: tell the watchdog core about a running watchdog
  watchdog: booke_wdt: drop stale header line, load message and alias

 drivers/watchdog/Kconfig     |  17 +--
 drivers/watchdog/booke_wdt.c | 259 ++++++++++++++++++++++++++---------
 2 files changed, 203 insertions(+), 73 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1

