Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027371;
	b=29ycB1HlXTk7Ka+27BGJcAGsGANwljXR5o6faJpZqOzb8RgdxNIfHuJgRq9wAb7tMStx
	 WCAsLhwELLbufbP8pHXU8ZdXUbzhfLledo5uX/RaZWQYfRblXJPzE/GS2iq5RmePtoDtj
	 Qxb14FWmlDIvXCdep2en3et2AtPPyHUQRxA9DfWDdYhD3zM6tc5GH0sA7TRRrfMkcAygW
	 ZZQ1WcBARv7VupedWVhLLd20jFs2XXaw0ghxMFpj5KDhYB480r+C3Qm43NTeqLHBjO6TP
	 4aOXKe9r+wnjby81UAXT0DwoFOlxU2UTMGaBZ9lFZ8276lBeNSqjrarHxuzhj4fKRjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QlHUQo0nKtwqYE5hUlGi+W3J2+Nn26d7A6VvZ0mMEC4=;
	b=EC9hX7xIE5lbBo06w3dgyRe1jT/jr4A39440PDLJaoE30P2QZZfsHQ0LOLGFulCOhg48
	 BCo43VksJfnejJNskhkjrtC3oFBWlqNw6s5CRCTpCac4wtxwbHaKYHFTE+M+MYRSbpE+A
	 lsDQ8w8w2NR3NXsnoDKvF9jEO2+R2QDbSVDOUYbbEK3Wt0eiAg7qqSeF7xBQr4KqV+RVw
	 Ozo1ASJssJVJfNRbdh2ARB2MaYb6nygvFUeZIyt+dkiJDINNPFrnLRf6UKx/Rgbi9lvqv
	 +WuIlgumc3lvB/iCzUw8PG/izETdb8WnAPprUFWDYhlIdAc1v8J0dAhVbLsN4K+g0mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sss4r2EE;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B09B606A31A
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 22:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B09B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sss4r2EE
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2efe591a1f6so5601635ad.2
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 14:16:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797027370; x=1797632170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QlHUQo0nKtwqYE5hUlGi+W3J2+Nn26d7A6VvZ0mMEC4=;
        b=sss4r2EE4kPmQsi2yf0+uezVXI8p38IwNem5Yf/jPgh6xguMxWxSB/1jMrjY4QgK8e
         UYFp7Pi9U0zZjj6Y599u4R9Y4MiohuBr0nXsONVL3c6ZHDQpM6FPyW16iPEIWb3ei1NB
         Lu3ZtJAv8IdcNZ0U7KP5Ca9rXJ9nPIx0OUGyI6QCcNk02Hobg9MPH1SsNxUzuXU+rmn/
         LUCZZ2Ah5NhzQqhMSIMJ+qmxs3s+YSmhPwLZAcUryuu9nw6ehqeyFbC5QAGsvlL0Uu2W
         L6/Lf+paa4AqvTAEmxKeSD5jqz3XhKCBKx1YtpMAWZO8hNwkITLWjxORM/uw3F+SiRKQ
         xDKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027370; x=1797632170;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QlHUQo0nKtwqYE5hUlGi+W3J2+Nn26d7A6VvZ0mMEC4=;
        b=CzPotM+Ts4tFQro9VRFnRIz1nTN9pIwLylMVkSwBYrFGIDrQ306z07rRbnCWoBm7IR
         2IZg8O9rRVCHz2VL6Q9Kem0+rcPsgxi/71PJ3MlPb8nhWUd4SoAcJSbfqcGELwE1up1M
         Xo6ZdpUdqi6Kl1BvxPxyvxX/vkOcEqCS/q8ll4xAPTecESWiz1yEM36NKwU0qBGTebly
         qhTGAKyvcnkjcaJ4akvtqeysvDm38Vt8vv5rayTwN9M45wuzmDni8uGZaYUgJHehX2Ir
         BuMkxHkl3F+ci/ACdbJGULxxbq6xbIZjxv7FVeh/bIRL90BHnFVsbCkVfzYeLUy2r9Xh
         Drfg==
X-Forwarded-Encrypted: i=1; AL+hErHaQN/T7hYQoXUZX20zZZlDfgwl+6Gui/V/xi8m1m2FAVZq/2XOoSVXBlvX3ptZUvRBAlS6KETNATqcdeH5Aw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGPygfFMmxBoKp0d9tz71IvOc8Z0MAjgEQs64UQLpNwTuBCEe97
	t47IWSqJSDD2rp43NcUf31m9ljyWyeXuLwhOkYpCECDhn+jIeGTLOVQ/NAeyzg==
X-Gm-Gg: AZFdTZd8t2d5DpemTvw2lpjmAkCxlcRJyiheyCZ1qUH6HEnvYJ4x2rn6VXDTS7JyRhG
	y6ZNfarjl2ypFjhLHpcIZv5NknPNcXW5MKzTjzzQcSeigRMfpDUqqr4dAHayZj0t2iidoYBQKS0
	EpraVNPSRDrbRh/ONsGmFBECmjvEqjPuy7ZBWGj39v5G7g9v0X/XKgSRmKp0Q/MOg+gR6kaYZvb
	fWBiTQE/I5XVt3DgbvNUlS6MbR2k6y1ON3AoL4IgnrZjlUPD8qRVThpuXo5goKeAKtKSNFq5LyX
	dwd2iCX8129/qKo4+Qn6fAs9N5jsuY6oFNGqPSFHRR262qaOxOCLhay+PER+zLoWSUrc/hNxUYd
	qXq05DIRfenpem/uuJcXsHduIdmSTY5OjWze0NqC3nyiZe+QO8dLU5frhpBw8d1laQQZHkcTZ9q
	blLfP/fUMP8chqYZ4UZl4MPlguhksHt4Dh0JD6JcY3WH3FNkXm+mUZWCO8qEia5T+jXzBKVM/nd
	HT7vFqGsylk7MGDZXJWSwfNPXCKS1cXQOBAqM4bPIZkfELQ7zvSouWYYkfVo4bL2XgOa/bsfzAR
	4dUfthUt5v35V/sJ30puzhOnVoITWwrFizR4/Gey7UnRLU5oROm9EWFSizfsnUQEGxXa7+EIyNL
	RMDukRZuaqFrLPI+ljnSSmzXQDgnwUqQ2WqCxjUIga4NnKyeVA7e4iLYNTy5OB6goFfCecd9hKp
	udGAxEIw2GsGT7cfAfkqAiEDV1lL41s9r7PnrbDdNMQUD0dqvoLYJYXkoI+BA=
X-Received: by 2002:a17:902:cec7:b0:2ef:e680:4a02 with SMTP id d9443c01a7336-2f47bb30054mr39348435ad.61.1797027370159;
        Fri, 11 Dec 2026 14:16:10 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a365dsm26453865ad.48.2026.12.11.14.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:16:09 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v3 0/5] watchdog: orion: Armada pretimeout fixes and cleanups
Date: Fri, 11 Dec 2026 14:15:59 -0800
Message-ID: <20261211221604.263555-1-rosenp@gmail.com>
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

Changes in v3 (from review of v2):
- 2/5: the shutdown callback stops the watchdog without the watchdog
  core's lock, so a ping racing with it could re-enable TIMER1 after the
  stop. Serialize the TIMER1 update in ping against the stop with a
  driver spinlock, and only enable TIMER1 there while the watchdog is
  still enabled. Compile-tested only; the race was not reproduced.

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

v2: https://lore.kernel.org/linux-watchdog/20261211073929.976110-1-rosenp@gmail.com
v1: https://lore.kernel.org/linux-watchdog/20261211061836.888341-1-rosenp@gmail.com

Rosen Penev (5):
  watchdog: orion: clear pending timer events when stopping on Armada
  watchdog: orion: arm the pretimeout timer only when a pretimeout is
    set
  watchdog: orion: apply a new pretimeout immediately
  watchdog: orion: Use device_get_match_data()
  watchdog: orion: Use devm APIs for clock and watchdog management

 drivers/watchdog/orion_wdt.c | 211 ++++++++++++++++++-----------------
 1 file changed, 109 insertions(+), 102 deletions(-)


base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.56.1

