Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974775;
	b=Ku3PqpSO/vUrF3XZ+Cx1rLXXJnnWKTDdJ4ZdA+QbHf1sUA2KCYCdExD6FeFiVcPHetSW
	 LsWQMCJHMSVmICxgaYIw52O3TORkUUNqWwQWDYbVK+dzfGIXSudSGJV8SHX6CtaXP030c
	 kQ/6R7k7dsQ/bbiVbf41tmY0Abd7eOVuj07IAGJ8AwLUiN/xntd8P/GDih94hUJOfZgsW
	 c20PraNBoLA/G7R+uDQBl9heMk0t9uBFfUubs/aTQJWSTF5q9BgOeFTNU2yinxl/cY0zn
	 6ziCYxDVpmXV1nxz/MrKwGw97VQ6y5L6NjIWysVuaB3f5TJofSg4mvvnd/bex6flL+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8PsqXNFZJH5XMO7c7yyTNM7JETBSM9WK3S9HM05Cep4=;
	b=wc2dj2HZFIrmrrBdAWZDMiAx4Fms6a0QkufqKK0KKbAefWGTwAdRbg2Hk0ePe2y8zLsw
	 XLM0VpIda9zzFwEZq085ZgZXhBVol0uNkATXv4E4CQboWiC8aDjpIwXAtgJFWkOrDpvBG
	 82KY9bsAwze/gdo54hnHaHwK15mDMNiZvvHWrKZV2859/NDnZDzLRVqDltyGBUYzAbp/T
	 raen9aV6Ut15o/8v72BljrG74ZYvVAbHdWwiRMLA+aSftq1bCph/CdyIPulvUICLYUqGP
	 d1Ktd06LtI0OZdqRWm0zbDrE8YWMhBkXnWqfPgbN9w1rtFY5eYfhsjFOvWfipCCBcjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cJTOjuIx;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5870F606A31A
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 07:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5870F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cJTOjuIx
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8d1aec63541so321836b3a.3
        for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 23:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974774; x=1797579574; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8PsqXNFZJH5XMO7c7yyTNM7JETBSM9WK3S9HM05Cep4=;
        b=cJTOjuIx3ldACIzhCZ3A2kQOFIkodMotpi2d4OuFMuw57LbxOlOBhAJl59fSQe4FiF
         shia7UCNtljmui3dymqWB5JHsCr7MZmrMDbvOFoyEXDd2sdRokNsVO6eegVToWtWjhdI
         vAVFskj+Hv74Lb1sPrjjXGuCX4ilo4Os96GXeOcUFxSD7YBowjdbMqIYSuwphwNcVzzL
         qf3dMBMys+z3YumS1Yk8jGganXkt1SUAz5gVxoLi/CEHr3gm1VPbZR2NK2z5JRE2UxEa
         6RDQK+9WIavJOl0+XswNTRuXYL/wrOLO+45LiQc8x57JG4cO1TnruA4ui7nl36/40Uw7
         TQxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974774; x=1797579574;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8PsqXNFZJH5XMO7c7yyTNM7JETBSM9WK3S9HM05Cep4=;
        b=YzxtqnDNt0HuaWfNzf42f7eSngnLkDVqpWivDOYyff6s4BG3wivdDTx4dAOuGzrp3t
         IJ5yQyo9LpzzEMWHunCWOnxR2GbwIGqwbi3u31nIYPQMCrACzXT68a76OUpgc4YywD6f
         47aj2NP52GRHKTYBPn2dn4BntfiOUzmZ3bqzb9GbsCRe3+ivwV9TCUQLhtEyU+Pu32Sc
         bgss3i3IVV/NfL0DY/tAgBLY9bUwS2YFR7zIEiVhLvpNGkuMl6n3ja9mLc9JQ8Du9qYS
         zMx3uDrViqmFjP15NU0mWcjAHgrjqId+XZQBnKYDdAPloX3zIWV+t5RhTo86VVv0BiIJ
         2DcQ==
X-Forwarded-Encrypted: i=1; AL+hErFfnABVkPvemOKJ5yHm+aJA5BT0MAZfzpxZ8+GrzCAN5bUSTrnTo7ljF8bR7zkXxI9xAXnZ24+qc7fdW1KAcQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEDMITW6xgOdcS65+g/OJK4k+oHAlgFvES0u8JP6/zt75PkiKrR
	MjstfJylQuDPEzAuKCUUecFpcabuNFexAoNwAaBcwKGRQ7CeUYCc9O4t
X-Gm-Gg: AZFdTZdesqTgdHRZ06EYy60iV4HbBnfKCjmo00nqbU6DdZwU7G/i5bVeHPlde+FC3Gn
	gkwwQSCYRgDRGQv+ZhHbIDxd/mftLo1ogb53F9odJEgaLXFaw9NYFAcMsDY4qo0YQ7m80n9ul95
	x7fN4Y4z0pw8Jv8qFFJIOmzSCmRaV1m0Qm2qMF8rfEID15hCX+k5e97ks+3qgyxw9HfyxIo6H6v
	EvXTnD5basJWjm0BDBXu03xH1Yj9v7aKsGByg9d+AdtcsgpL1Pv5X1Kavjltk8xbfvcZVhJk7dA
	imFyGgPQSQBMXsgLN9wAt8lcC0tNLl1t1TJ6e2GrD7+w+tL30VySZ7KYOA5IJvVEXwH2/P/BdGK
	CW6jQX+GbgymqwX6Ufa8Os10nPJ/xADHHXzTx5c2DxqP3lvwleDa/PoPlonDc51DstIZY0tKCgY
	DNrn+nN8gvyWsDdLn1GMsfZjkNTqsxTuCF9BqP9CN0GeMpgnDTtPOhHbYmke6U2od39hdMzy8DX
	9weR4NAync4pWqo3/hxmB+5XVULgtcgxMx1lzPoKH/dik398tnLh4oqCt7oSV1iWzD4cZsFLeXt
	vurkSuclCtf2WMck8leXGJBxwnasMHdrl11WzSez57iEcNZoFMXbF+DHtaGiek63bbsHRcvHIwF
	KGw5O+uPgs/CQI7a4O5ebYJ7R6nX7znrBOAT7BpiFiOeBwxkVC1g9rHcYzRT9ZKjW/sI3A48fP1
	U3IgyZ8C34sm+HhQC0HCdjaER84L3PiqgNmW1t/xPcM9xls0ha1UppCfAgWdc=
X-Received: by 2002:a17:90b:48c6:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b8ba87ecd0mr1327996a91.63.1796974774372;
        Thu, 10 Dec 2026 23:39:34 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm1313094a91.2.2026.12.10.23.39.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:39:33 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jason Cooper <jason@lakedaemon.net>,
	Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v2 0/5] watchdog: orion: Armada pretimeout fixes and cleanups
Date: Thu, 10 Dec 2026 23:39:24 -0800
Message-ID: <20261211073929.976110-1-rosenp@gmail.com>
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

Three fixes for the Armada timer events, found and tested on a Linksys
WRT3200ACM (Armada 385), followed by two cleanups.

1:   clear the expiry and TIMER1 events when stopping, so probe no longer
     takes a stale event as soon as it requests the interrupts. A stale
     expiry event panicked the board during probe.
2:   arm TIMER1 only while a pretimeout is set. With no pretimeout it
     fired with every watchdog expiry.
3:   add set_pretimeout, so a new pretimeout, including 0, takes effect
     immediately rather than at the next ping.
4:   use device_get_match_data() and drop the fallback for name-matched
     devices, which have not probed since v3.16.
5:   use devm for the clocks and the watchdog registration.

The fixes come first so that they backport without the cleanups.

On the WRT3200ACM, the driver was built out of tree against an OpenWrt
6.18 kernel. Patch 1 was tested by leaving a stale event behind and
loading the driver, patches 2-3 by watching when the pretimeout event
and the expiry interrupt arrive, and the whole series by running under
procd's watchdog daemon and by letting the watchdog reset the board.
Armada 370/375/XP, Orion and Dove are untested.

An AI coding assistant (Claude Code) helped analyze the problems and
draft the code and commit messages. I reviewed and tested every patch
as described above.

Changes in v2 (both from review of v1):
- 1/5: look up the pretimeout interrupt before probe stops the watchdog,
  so that the stop also disables TIMER1 before clearing its status, and
  clear TIMER1_STATUS_BIT only when the pretimeout interrupt is in use.
- 2/5: enable TIMER1 in the same TIMER_CTRL write as the watchdog again,
  after the expiry status is cleared, instead of before it.
Retested on the WRT3200ACM. With TIMER1 left running and the watchdog
stopped, v1 probe reported a pretimeout event once TIMER1 expired, while
v2 probe stops it. Starting with a pretimeout set now enables TIMER1 in
the same TIMER_CTRL write as the watchdog (the start race itself was not
reproduced), and the v1 tests above give the same results.

v1: https://lore.kernel.org/linux-watchdog/20261211061836.888341-1-rosenp@gmail.com

Rosen Penev (5):
  watchdog: orion: clear pending timer events when stopping on Armada
  watchdog: orion: arm the pretimeout timer only when a pretimeout is
    set
  watchdog: orion: apply a new pretimeout immediately
  watchdog: orion: Use device_get_match_data()
  watchdog: orion: Use devm APIs for clock and watchdog management

 drivers/watchdog/orion_wdt.c | 192 ++++++++++++++++-------------------
 1 file changed, 90 insertions(+), 102 deletions(-)


base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.56.1

