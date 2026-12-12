Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046433;
	b=MPVz2Q8pyt7105UHEhk9hOivxexPNXF6B0XYYPlErLPStwaFnvn8i8sDoF9+LyfI7Dtu
	 5Au6LgyJscDOFsh3SgTfKaZCXW2JLJ8G63zIi7O1mZn6iBfmWhLuHHr2OklL0P/YSf42X
	 bnbtvI0ymlWJrPUvQUIq1gPBkG/n8slBnAEnQPpgyIZdqMTwHa8zYdqvSVxrsGyvqF0eq
	 gNhJ2YJNNSW+12T7TqL9ryJnPrOtBfaQUitjYb08iwfH5IglG70v5fcydRu9gZByTXgVb
	 dxB1W0H/Mn0jRiizZshjRg7B415p+XAMPa2vBekVisfPby9CkkTy9hpjJzAVDW1d8MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3F8DthoAGt5+jFYfLec8WhW22l0nyYEgK1KCSR+Ue3U=;
	b=UCtoXLOCz1mfE066NZ/zUEVhXwnQtPWtdPYxj/BgsXwY5rQ7Cnhq+aXKSzdPIBfILETE
	 3q/2lzXdG96l5JilYmdF7eS1tAQZAlPj0ARh+Q9SkyFNHWgblCSV5iWNLbTpOvnM9L5a+
	 uYXKJLtWby8H1YIBr2ZM6AE1Iyy3V76wBeKmTU5MTqLUpskBgtBLvQKAzNDap3IKi/6tk
	 I6tUwxokeJ90QGjkRAETqFYm1WDpce6MxZdJcGPDmHD7WjFh11/hOTG420R1sj160lc96
	 QNDAVa7G+7w/99VHwgoH7Y8DTkHO4x+Ucyy0ItlPCz60tfFl4XOREgYIihOdHQZoT2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qzWA/MQu";
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8334606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 03:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8334606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzWA/MQu
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so677170a91.1
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 19:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046432; x=1797651232; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3F8DthoAGt5+jFYfLec8WhW22l0nyYEgK1KCSR+Ue3U=;
        b=qzWA/MQumh8gN8iYLX/J80ZUYwpnDdx724rvUUUHvQ4801gXOEghJqbEActCVeYlRU
         fddSYpuILJp1AIgQ7zd3VfsEenDQLvG2Inya/cA6WarZ0n9WtXSoxU02dGijjcjZDGEh
         oyqJkjDPPWmIm1UFvsgeOQuzp9dIeNE2CGXZnocs51KRvVig/lsnwqEt4heujBKm0RzV
         V5+BLeneKPyImWt5sa4YnJyv5XvQJN4Bk0dlVUoViq/1eKoaYrzvTj9LK0xqkoJuhIZG
         MpLSM5Y7BCo3AysBHajVW4VnYbKP3Kr2KZYCs5jgCipM+iGAkdOBDAHFeCUP/npFNi89
         Eqcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046432; x=1797651232;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3F8DthoAGt5+jFYfLec8WhW22l0nyYEgK1KCSR+Ue3U=;
        b=WbeYp8zUwdfMXD6kR6gc1r0FGtkdgwGLgoV9UU1X0Z/6leCi9TWeZfl5O0/lcBov+k
         EnRGqI0XYktbIDTgj9qvQHPmX6a1cdQiRUN/YLJRXTgyjAfWfBpeSlBga8RSaI0Y1cog
         DQbhd7aQLKqo9tHnZGi9IyawbQs52Xr6OEc0g8HkxlFUazJOqsDETD+6mf1+CZ59yPYi
         o7fe32s4devQVnddkbxtGr6sCU13QWjPTew71iv4ZwrVRRgw5AezNQkb6PBRAcquwtOV
         eeKf0pQV4i22dKHiIwVL7bzBfaKtoqdlsI230HymOJGFtL+K5HwdFLiPK9p7mtUNZj69
         3rKg==
X-Forwarded-Encrypted: i=1; AL+hErHwtNIVYhilVP/mF6dQ14Q+LeuuNjbuWFW7rdl/dJneTHecRkTPNZd34KjGyhJ1zls6Kqb1+KAog0Qi1/r/kA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEetX9AlY9wyAWMi0KXKyG+G2T88/hURNDiI/vvz1Lx6nj1SVtF
	A2AFjRrdzDStY50Kwl5gNNNYfcG1YIIYoxjF94DZcjppV1R6+5ySFLNY
X-Gm-Gg: AZFdTZfEaZjcD7blBEeRVWzs2J/apPdhMpk3mVAsCVTF/9dqXiQyrCfPgWJr7w8gMey
	Mu1l+87p7CG5Ox1ttpFV1oLvs3cQrp50ZZIuN1lUSuW9GzsVGFOmJQgvkB31hUBE2WFb1T8SOch
	MGU/u+L7KDQvXOcVI+xflqxqvqfQBiR0C/KdMday3isMdX7LZDedpjxIiKTOliNOP+fnXgMPNdi
	t2Yn2YS1WwiQJ5mxYVGMRMAR/EcfFZAAlBfQzTS1lpcKs0OLg9eDKBpaxKwfbEbbq2CGMR3EfWl
	Up0DlsszEnbOrPLQFKDnzYUKTQK/BjGJn76PgTD7oBBFnTf814FLKpzQEliHEEplAeZpjZRPMs3
	9TT2KHOVl2/mLT/y+3qPlhPrsgRFJcqD+ZDbreOPdcgEeiMzIezdagCoqhkeabC8yPGKiQsaqzj
	tT/nIB5yf6ymjQkeLsuXSqh9hAFf+u4X7XDMjmsFQSFlioLQXD0YqqQxweoz+AGimhV80x70luf
	VM+KDYCozQZ/PLLQVjd4zl0QnYeA4U7DJtDTN5JAGFAzdAgyBBdw5TbI3tCW0dX7RlICZ3rRZ6k
	LosRAvr8MT5Sko6sugx2amIhOA3VhcJNNxoNidIcYG2le618hnBd/Uv+MRD8dpDfw6klDSpKfvR
	8kmoqd0PrjkLold8CFGrAH8C30G8u6uUx0fZpZdcFLPXhQXzNU0/Lt6gTkAlFSIYKjOwS03qNwE
	fxs7sr+ZKly2pyG2uuhFSPtIEspE//SKpaBs1rN4FDtaCbYD5Jv4JeM1PFvAk=
X-Received: by 2002:a17:90b:1b12:b0:3b3:afdc:2e5 with SMTP id 98e67ed59e1d1-3b8e069693emr492386a91.30.1797046432151;
        Fri, 11 Dec 2026 19:33:52 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d99247bsm29707945ad.40.2026.12.11.19.33.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:33:51 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v2 0/6] watchdog: booke_wdt: fix stopping and the timeout on 4xx
Date: Fri, 11 Dec 2026 19:33:40 -0800
Message-ID: <20261212033346.1029423-1-rosenp@gmail.com>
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
3:   limit e500 timeouts to what the watchdog core handles.
4:   when TCR[WRC] is set on any CPU at probe, start the watchdog on all
     CPUs and set WDOG_HW_RUNNING.
5:   convert between seconds and TCR[WP] periods on 4xx using the time
     base frequency, and let the watchdog core handle timeouts longer
     than the hardware maximum (16 s at an 800 MHz time base).
6:   update stale comments and Kconfig help, drop the "driver loaded"
     message and a redundant MODULE_ALIAS().

Patch 1 is a fix for stable and comes first so that it backports on its
own.

Tested on the MX60 with an OpenWrt 6.18 kernel (v1 and v2), under
procd's watchdog daemon:
- procd's 30 second timeout is accepted; asking for 2 seconds gives 16,
  the hardware timeout of period 3 at the 800 MHz time base.
- stopping the watchdog, with and without a magic close, no longer
  resets the board: it stays up for over a minute without an open
  /dev/watchdog, the core keeps pinging it, and TSR[WIS] stays clear.
- a hang with interrupts disabled resets the board 31 seconds after the
  hang started, with procd pinging every 5 seconds.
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

Changes in v2 (all from the automated review of v1):
- 1/6: ping the watchdog when "stopping" it on 4xx, as the core's first
  ping only comes half a heartbeat after the stop.
- 2/6: check and clear TSR[WRS] on every CPU, as TSR is per CPU. Do not
  claim WDIOF_CARDRESET on 64-bit Book3E, where init_thread_book3e()
  clears TSR before the driver runs.
- 3/6: new. period_to_sec(1) on e500 does not fit max_timeout, and long
  periods overflowed the core's millisecond timeout once patch 4 lets
  the core ping the watchdog.
- 4/6: check TCR[WRC] on every CPU, and on e500 also require a nonzero
  period, as a stopped e500 watchdog keeps TCR[WRC] set. Start the
  watchdog at probe when it runs, so that all CPUs get the period,
  TCR[WIE] and a reset type, instead of only setting WDOG_HW_RUNNING.
  Keep a reset type that is already set. Only write the period in
  set_timeout() while the watchdog runs, as on e500 that started a
  stopped watchdog again when the driver was reloaded.
- 5/6: use 1.5 periods as the hardware timeout instead of 2, so the
  core's pings at half the timeout come before the second event raises
  the watchdog exception. Report the hardware timeout as the timeout
  when the core does not handle it.

v1: https://lore.kernel.org/linux-watchdog/20261212020652.777628-1-rosenp@gmail.com

Rosen Penev (6):
  watchdog: booke_wdt: do not reset 4xx boards when stopping the
    watchdog
  watchdog: booke_wdt: report resets forced by the watchdog
  watchdog: booke_wdt: limit e500 timeouts to what the watchdog core
    handles
  watchdog: booke_wdt: tell the watchdog core about a running watchdog
  watchdog: booke_wdt: use seconds for the timeout on 4xx
  watchdog: booke_wdt: clean up stale comments and messages

 drivers/watchdog/Kconfig     |  10 ++-
 drivers/watchdog/booke_wdt.c | 163 ++++++++++++++++++++++++++++++-----
 2 files changed, 148 insertions(+), 25 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1

