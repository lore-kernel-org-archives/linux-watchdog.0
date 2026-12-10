Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883503;
	b=DBTPmzZg6zIEag9bLHCCxIRCmJw2itIV/mPrsxhZ0k0R3IWlsfzpOK50hHS/bewHFfBD
	 4HVhd1jmlFSdX8iL2tOX8STQwZzWTtzZ7sWV32YHd4jysXD8+Fd4zMiJetBkWV801VTgQ
	 J6khTdAvOYB7D42sLR8OtrpgbnHfV+3fk5llXDwWU+eSSMcXbdtB2CsR7lG50vHKALxmn
	 NQem4a0Jg/HUeGSsJXyccNlqCQEitHWNpZ0DCuTUpsu1hgnq2x+QS+cXhWTG2Et5psHXU
	 OmesynCJjp/5/ewY50tRLLcgzr6En/edX2A7YAE9l+rq4Q4FkO2dZ3fUMWxM3FJ/J+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5I3prri0Mpu7SSAvK/cMR7xXb1nbC48tlYDZst5nx5Y=;
	b=phov+yoKhf0c6glJKKjrxDdrzmMcyLibTfmzhWx8TA6FGA9qNZJigUz1u5NzW8/2vBqd
	 K3iBja0m10eNrI4a9X+bK/ErSprJ87E9qtnXSgzs6m772J4Hmo5wR0AsveOt5bDR9yWQo
	 pbCHF0Xf7y/XrNho0STSenz5t93K7yu3DzUOOPhaJNpkZB9aEJugrmIFwPaNYApCFLaif
	 z2Nh8FMF+IxWqHPYyyfupmPp4X1p+WRTiGwoD9TnTj1vtdAnP8+LQM0PXG0EQ1CaKyOft
	 XThbgYeyUVVmJ8ZiCZR3YogxZL24gBQixfJBIqjAwgqdAGED84tb9+qM0fS4goqo4jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LeynZYYZ;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658E8606A31D
	for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 06:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 658E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LeynZYYZ
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce14f644f55so142460a12.3
        for <linux-watchdog@vger.kernel.org>; Wed, 09 Dec 2026 22:18:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796883503; x=1797488303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5I3prri0Mpu7SSAvK/cMR7xXb1nbC48tlYDZst5nx5Y=;
        b=LeynZYYZzU0FWsxiOkNcjRhUSsPlWUthuTDkWyKh2DhKydZVvm0ErkYaNv9+xfkl2E
         yMKotRfYEA5zM1k8Gkgf5POhS7n0zJ/IoBbA5UqXMQONk+yqjcM2wJEOdSa5pdgu+lKm
         Yl8XgnX1ZkTDseIUcmI3iHh+Yc4PZQgvlkGELRblc7ui6E3emCxRXMJgNxg2HhB6XlED
         Ow8GNsb8hK99z7c2z4lmejFE03OZ3/N8UdgOhbH1ZBkHjiWJtE79KVY5N8VQYZoJnKm2
         yjUXXwTP4oN8wKX/FpsFoTuZV9Ksqp6N5AT9MPQeQPI4CEcO4jxalppt+oTEQzeY1U+T
         BzKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796883503; x=1797488303;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5I3prri0Mpu7SSAvK/cMR7xXb1nbC48tlYDZst5nx5Y=;
        b=AraP3jw/jGQt0DLDW3DPNuY56uiOcW99lXZFT+QqMKhyBARdiNK6/i3wI8+DHw0eJt
         wcDjPnXAn2w6YiWgiNJIjfURSCd8qQvd/wZQhCfwEp8oKpdppUdNNXEkQ66zwRkMxb9j
         EjLI8RTjtTIFJE/Vs0s7IqJy+Y/cNyToL1KPzka77JR3ZiGtVV6E+WWaWxSKKqGx5HHU
         WWKWE+QguHWTxmX5curBMheqX7JJ5spcceou87XU3MNH7Raxv4mRScJzHy1I3/7FZx/M
         QLSr7IdmwlMzcE2D3+khU50wzykUqcnwv3uz3R4cpJ1GD7ZYcukz2BVZHF4zR3BW59S7
         xMxw==
X-Gm-Message-State: AB4q+uHFIrChYMzPmubU6LEt4OLvWQ4hiG7zf4nIt5Dy+yYwdlV/mVHl
	jWpsvDN1zk38DbCPWL3rmdUGzhUVyEvdgp6HmC2lGprallHHNYXCUfBG
X-Gm-Gg: AZFdTZcDU8CDnFipoDhtPiw0Ugy7w8A3mT97qLC/3xdBjsRw8tWlZDa3StVJ3hK53Yi
	HDP4l+P5jBUG/YYdJozlA95IKrYYdFYzfKxwaWh/fh0AYGtq+44xYvkqtzib0sGnLtQGNZsi2Lc
	nkNxcQe+NW5//EgT3WiSK15kQdXtWbbq1A692rOxg275ULabcW9I9WR++YLs/QVJfjVPC0UPb60
	V9ejO7z2ZCL1lMFg2fxSW39XUHec0AQMfnsuO7Mcl1bVVpYsHNDpvRvaQp7c+LvbMRSQLV3gTca
	neNY20MxrB6tkZan/6WSV0TmM+jHTC4Qg6doKzKSTVhLiWnTnJQ6KBkEMV9rnSpyJfytlYlVIKw
	RlKC7KViqs7SwVAWKoDoqR10nj8qlrmzuBD/6WcRd4NTMpz1wuKs5S0Z0RGo3i8r+YnirFR1ROQ
	Z4b0gJKOaRYj+QYLbnPb8L/UJfMqe4mxMbpyOX2gPNwzZb7zymtX3H39wOua5AKy59kzqv1sLLN
	KgMSMiRrqemSNWANA8sFwyw8PpBIMtunSoVQkNaf0lS4T/H5ai0p3+2ZbDDGCDyQzyL0YC3205G
	wuZycw6WfvY1CLXIvVc3g7pzvlK05H8CKD7zG94Y1gLli51G9+3Mlohwb/2k+Xfdj9Zrwvnsz3e
	cqvvWRWN3+CzBZH9uKj0XEKlVDUt9W2w+tECNFqFmHlWT7I6FtyUqo8OmVwcJqxkKb9LFdIiAFj
	gH3Q==
X-Received: by 2002:a17:90b:28c8:b0:3a4:6f38:f2a2 with SMTP id 98e67ed59e1d1-3b86f6ebdc0mr5287663a91.25.1796883502720;
        Wed, 09 Dec 2026 22:18:22 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f7155sm1247124a91.0.2026.12.09.22.18.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:18:22 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org
Subject: [PATCH v4 0/2] watchdog: ath79: convert to the watchdog core
Date: Wed,  9 Dec 2026 22:18:16 -0800
Message-ID: <20261210061818.306060-1-rosenp@gmail.com>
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

Patch 1 makes the driver depend on OF, which it always needed, and lets
it build with COMPILE_TEST on all architectures, not just ARM.

Patch 2 converts the driver from its own miscdevice to the watchdog
core. Besides dropping the open-coded ioctl and open/release handling,
this removes the global state that left a stale register pointer behind
after a failed probe or an unbind, so deferred probing and rebinding
work.

Tested on a TP-Link Archer C7 v2 (QCA9558) RAM-booting linux-next with
the driver built as a module: magic close, close without magic (board
reset and WDIOF_CARDRESET on the next boot), a timeout beyond the 107 s
hardware limit, a watchdog left running by the bootloader (with and
without watchdog.handle_boot_enabled), WDIOC_SETTIMEOUT, rmmod/insmod,
and the nowayout and timeout module parameters. Details are in the patch
2 changelog.

Patch 2 was written with the help of an AI coding assistant (Claude);
I reviewed it and ran the hardware tests above.

Changes in v4:
- patch 1: say "depend on" in the subject rather than "select"
- patch 2: drop .set_timeout and let the core update the timeout, so
  it also clears an out-of-range pretimeout, and ping only once from
  WDIOC_SETTIMEOUT
- patch 2: don't reload the timer in probe when the bootloader left
  the watchdog running; just set WDOG_HW_RUNNING. The core pings it
  when handle_boot_enabled is set and otherwise leaves the
  bootloader's countdown alone, and a failed registration no longer
  touches the hardware
- patch 2: retested the bootloader-armed case, also with
  handle_boot_enabled=0, and WDIOC_SETTIMEOUT

Changes in v3:
- patch 2 rewritten:
  - set max_hw_heartbeat_ms instead of max_timeout, so the core pings
    the hardware for timeouts beyond the counter's range. This also
    removes the v2 overflow of freq * timeout when the 15 s default
    exceeded the hardware limit
  - drop get_timeleft(): with the core pinging on the driver's behalf,
    the TIMER register no longer reflects the time left
  - detect a watchdog left running by the bootloader and set
    WDOG_HW_RUNNING
  - timeout module parameter is now unsigned and defaults to 0, so the
    "timeout-sec" DT property is honoured; the default stays 15 s
  - drop unused includes and pr_fmt
  - changelog lists the hardware tests
- drop the Assisted-by tag, see above

Changes in v2:
- fix the patch 1 changelog: OF is a dependency, not selected
- keep WDIOF_MAGICCLOSE, set the watchdog_device parent

v3: TODO-LORE-LINK-V3
v2: https://lore.kernel.org/all/20260524015042.175271-1-rosenp@gmail.com/
v1: https://lore.kernel.org/all/20260522232553.44748-1-rosenp@gmail.com/

Rosen Penev (2):
  watchdog: ath79_wdt: depend on OF and allow COMPILE_TEST
  watchdog: ath79_wdt: convert to the watchdog core

 drivers/watchdog/Kconfig     |   4 +-
 drivers/watchdog/ath79_wdt.c | 274 +++++++++--------------------------
 2 files changed, 75 insertions(+), 203 deletions(-)

-- 
2.56.1

