Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050683;
	b=t1hLlATiayc032UQIfNlMj6YKRuuRHB9r+K5Lr8YSPjW/ktC4gNa0OoWUoEOMm74BmXM
	 sXiRKPrHY1nHeeFoMGj76I3TjVzlBx1GYBWD4IxlHG9it2vLFmQMwNNEt/TjYizZpF95c
	 2iPo2M+Y90Ts7lGDUeQ4pOeUS2ctd8GHT9GdvV2XcFfOEczJ5nPoYlO8jYCl0FF9+4Fcw
	 556xRi5zI8XvPUaV4h2dHH0B3ir0wN0aZW0ZS79nSAcp6ZArBqE/3WjpT0URLvsBJCxDs
	 z/HdM4gYxik9IdL58D2UPkatWPE4IgbPjU+eGTv5wx8rNiYUjg8hcOhmyZlStCJRtmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fjEhuq2pNrrg+EpYHMjRxmMmSUMCZyr/m7y9AncNRoA=;
	b=ulV++ujIm0Xe5t2wnVEOruAMzUre5ZGkCykYee04otCiDmGCyq5exF2fj+GLQPJMh3v3
	 pV0rSJb5Yf6M5o5xIpx/tXRlwnoZuRnseDMrWLr2KVcbZ3B8QNJbKV74ngz6U22VCQdRZ
	 ym3TQYqERPjdO0SvTJ9DxppThW6EJ1zLK7MzRae1ZFBGVGTDg0m2VZcGuMa47oM7AxCw6
	 xyUrMOYksxgJjq9EPZO2AKZTehcTZgLh/qv3eBEqyXP3WRYhWaB/n91dxH8EpvdULuvwo
	 X/cGKJSl69iYWBkdHuObQ2E2NQo7jeHmpw/DzKy0IgL/QNmrHW4O7zXvmNkD1PltKmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="c/QRWzCF";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790B0606A31D
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 04:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 790B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c/QRWzCF
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386ab9ab619so2529980eec.1
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 20:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797050682; x=1797655482; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fjEhuq2pNrrg+EpYHMjRxmMmSUMCZyr/m7y9AncNRoA=;
        b=c/QRWzCFRt4QKkag5j95ysiSQsxzL6h5nWi4axL9Cl9WrZTNHj5qIAQSMTqGDjPO9f
         GEFozxIzcXa3ToEw0MNh1NMbN1Z+4wotAA+ABk5e/w90Dh99HQEckjxCZsKQ3PTawJe8
         PKplA26wcqN9Saf7CePtk+l96cEXlaATz/a1C1BKPZ/4tWofaQa4xqsSW5iYI4iSWqoV
         xyf5wZRqbLWnfjfy4/J5/QCdtf7R6I2RX5b5dYReAlFYfTlROLP7Uv5YrAx0hkACZBJk
         qY+Gzq/fo7Jhpv4NuI0Zpnj5pCOcQW6gHa8IOY0qrdPu046klHyBVdlo/vNbc9Q6zWMv
         8H0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797050682; x=1797655482;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fjEhuq2pNrrg+EpYHMjRxmMmSUMCZyr/m7y9AncNRoA=;
        b=SC8FLWKoVY+VNgXBcQB0shpUywIdT4RRHKz0I9sjiPPQ688rogLRfol9OFmkzkVbXv
         0G4aUTHpAIHWDgtwwF4gxEa/3ZBG8b6h63xyuwQiTkzxgqUrhFC2UBLyJNaSqw9TXuTV
         kljt/TDwaueJmTaiRw2e/eJ4JNtVsIWpGoR1zlFQAw13QUceJI8DAtqo0LTzHBYzhab5
         TkvggBksMHO/btizbKIeJcLwaTpt4p/8oONht79cFQtRi9pP49kGGECnNL3FDUG9KMPV
         PtVSgYLPQIdsplqtehF6DzRZzKAf7HGZF4ccWMncEwwx/fXZo8CX1e0/xdVGYML6YHUD
         FNtw==
X-Forwarded-Encrypted: i=1; AL+hErFl7+ZVw0p+Cugr4AngxvqR8KLrlvlfysCEA0tOvIAtVKsr53GkwnSjlmvyxTDTAL3PIo0wcDLMTnc2oM7CDQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF8lJQ4Qm+sVQG2lHFayv35BoGfdp0Tbd/82eCFhBFhLX1VXcDo
	6pkVdWbMo6j4Fba1M/e//Mn0odjQHoJRkBTWlTyQqMJn5/QuGv5rMTss
X-Gm-Gg: AZFdTZfCzy1YzRgLI0wPVLXEKUEBPs1Bu6Vum41bUgh5ZYX/crvPf1ESrRz6Abkmc61
	mnendM1nU3HGe9ZobFwjVvqn7jFtZ/9kFOKf2mUWtAdxaaQ+6mH2oVBHGusGpLYYR1TQQzE57a3
	K+tBiEdUZT+d8Pl9p/qX4dI35abq4f6PKN63X1Dwrozf6jfAiLmBhVMzEk/w5nn2P6E7M92RiMa
	y2MR1wlY7moaRdno2SEtTyRGqWjKdubIZvchzPHH/4RPd+e5kBw/WgMvRyB1JkgcJH1Y+vTJITb
	PzRMDuWsakxFCvE4l4khuWVD37pWFkNzhKpMkdC30zdLZKKQ05XLsNw6f8Ro+gBCl2PwUkWKmyT
	HAmZki1lsUBEpOsJlHG564Dl59SpmQ/qabjbZ3Itt10TTZtHaefMhu7MqB2mP3pwm4gjf4LCXoT
	/b3VIXF39iUIjL8MbwGOwg7yuxWsyoR4Gv7SLJ7qNL/Etr8npmYeSNFNgIetrSSkA4IZGJO84PI
	oEMNTQW6lqDFrX0t+uk8A/6+a8WrQrc78TKlLbmW+3i2hnnInF0E6Y+YJdxgCqTQClHMYioZsqL
	+a22tFj4sJvZeC9H6jqD21mF2n/FZZVIuOORYkQuFMjV2xefzivD4UbYEnOe8OirgX1dcHRPcYa
	dlAvgZTuZkPlnaaycwVGStN1B/P/3DHrb2ryphK4Ghd9WhGQUcfu6ZEdnA4TYXqYNw8VFYadwpO
	F8yqkrk8OOFoOhvpoFgpli+kx5yQ7TjL4HkShCgWCrD+Btq/yVk1NY65E9rmU=
X-Received: by 2002:a05:7301:7bc4:b0:387:4034:c9b6 with SMTP id 5a478bee46e88-389f63b157dmr772659eec.28.1797050682409;
        Fri, 11 Dec 2026 20:44:42 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622160283sm2367987c88.14.2026.12.11.20.44.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:44:41 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v3 0/6] watchdog: booke_wdt: fix stopping and the timeout on 4xx
Date: Fri, 11 Dec 2026 20:44:24 -0800
Message-ID: <20261212044430.1401390-1-rosenp@gmail.com>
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
     base frequency, and let the watchdog core handle timeouts longer
     than the hardware maximum (16 s at an 800 MHz time base).
4:   handle e500 timeouts the same way, so the reset never comes before
     the timeout and the core's pings come before the watchdog
     exception.
5:   when TCR[WRC] is set on any CPU at probe, start the watchdog on all
     CPUs and set WDOG_HW_RUNNING.
6:   update stale comments and Kconfig help, drop the "driver loaded"
     message and a redundant MODULE_ALIAS().

Patch 1 is a fix for stable and comes first so that it backports on its
own.

Tested on the MX60 with an OpenWrt 6.18 kernel (v1, v2 and v3), under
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
(patch 5), SMP, e500 and 47x, whose TCR[WP] periods are unverified.
Every patch builds with W=1 for 44x, 47x, 32-bit e500 and 64-bit Book3E.

On 4xx, unloading the module while the watchdog runs still leaves it
running without pings, as it did before this series.

An AI coding assistant (Claude Code) helped analyze the problems and
draft the code and commit messages. I reviewed and tested every patch
as described above.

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
 drivers/watchdog/booke_wdt.c | 215 +++++++++++++++++++++++++----------
 2 files changed, 164 insertions(+), 61 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1

