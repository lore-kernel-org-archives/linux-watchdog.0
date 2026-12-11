Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974776;
	b=zD18SPy57HPBVZPDQvJ3hpLvVFmmM4mmO88UEn3Lsx9mxtpa2dcwRAEyy684GY870O6Q
	 Uzlg8N8Sr8JIqAmTCiqz0e8HPpy9lgx1PHHg7eAnYvTcl6IsdXNohp9Vqkg7qzhK7wAe9
	 A07q43qBIyqgOtZuwja3X53Tc9y/lETfIRgmtSIzE80b7pIpZZ3thlKYx5imHFZFFVoKE
	 hNpE//GsFWQ4YmUmkBKEYWEwb8JBbZhgmPVET4Odk6uoGYGeMdi740oQW530jQ1uRoYzQ
	 hESJTafe5sDcN3D666jY5ixf1I3Z0y1yGnLxiL8nCby0xQCPHUbXUTixlZWvTF8wEDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GvMcva2M1fJnHSnc4CP04g98f2NabHT6W9Q/pkqKQPY=;
	b=L9OB/LTlNlD2Stio9lzA9y80H1OQ7F03QHUfQBFGPidLBfUsP7Uw8jZGKyJ0EF9v0FUw
	 62eW8nX+gxIxO3c3IBndt5eJdO455y94t0PpwfLosJ47jqeZQZqa1xsjiIFhlrqz8uh9B
	 b2TGAfsHB8k9i4Ptk/MCQyvba3u5YQ6d6Ng354KbDXXU3OLzDbWqU55jK7461AD83b+HC
	 avMwhHgQe6uC+Gy9er7Qz25/xugPxwosjhDPkV/ABKR5aRMv8kEaYeMX2iT+jPuIF3O2E
	 vPgNkhiGCQky+3JgzpIcWND4izn2dhuayPCzBfXo+pADpGX1E6sARH1hCPyYWuNmrXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfNNYalh;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55DD9606A31A
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 07:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55DD9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfNNYalh
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so425575a91.0
        for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 23:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974776; x=1797579576; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GvMcva2M1fJnHSnc4CP04g98f2NabHT6W9Q/pkqKQPY=;
        b=MfNNYalhFYJINIuWmnZgHLvEcNOvXS4D9gJtZMTS2vkrcJ0cSJxnDARuvVP5wIPB+c
         Tk+oD0mC7MVrs8ksGxXjLnZ6OdC2Y76F4bqflh9cZfBf5zWh+ZCEuKXh5qedrDrK8zbj
         IScq4TTJXlQ7gVFLAiG+jopjYi2Z4BZG0rSAyccg6+NtNE4rVIROppg/ZCT3l1hmyIYN
         zpS1ULtVykhl/DQAGZeEgBK2pk+8IEkT3+W6900fHfJpBTPJmCLa65G494Zl84h3Ke2w
         yR5tB1/57bDWwJNq48dPLcwXlcfuy9/S3glPN9cLpazaPbvXbkP0UmzqTsK96GB1Xcc+
         I7yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974776; x=1797579576;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GvMcva2M1fJnHSnc4CP04g98f2NabHT6W9Q/pkqKQPY=;
        b=J5LEl0AJhN2oHbYVtDY4/m3FwgDNJHMvQ2QTmukUFymQDpJyOC3SBpJ0LUe4sHq3c1
         Jtp4joQhY3qU9pjMWi049Xwa/b+udKTbIOzkvnKMG+V0k1GsvRBORSNVK6mcjb934U/l
         Z1jzs3x/68ZUGxCLPG52DWtUoEz2pmSQ208RdJBnjFSgsNbR6eS1Y7hmDDfKmvM0NkYL
         RwOzFz+kmOre/F9plrb6t73hrIEdmlwKNTyoekM+/4Rxwale9cYBfzKqYGchipGCxcnQ
         7gb+kXap9ZDpWJqEqaheOVO5uMtIBgi8v7WynAUpdy2EIx8q6ji5DsjWh8Nkt3wjCG3F
         oj5Q==
X-Forwarded-Encrypted: i=1; AL+hErHSy9QcBk/aazg0kaAYalteB9ptvEznah8dvBGY35ib16FtZ8nIRmi22tl98satW9tX5Jqc3SDvCgbnhEwq3Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGkwOQVLo9R/4S/XmrQTfy4fHUPoG6Oj5xz0UE8efkd70QSdZIy
	4mu6JZO3iWLhyi1XLVa9l9FPYtsoRnJIy3oJ2d3WK1wM0xO7q3v0x7aG
X-Gm-Gg: AZFdTZdrj0mC1zOKz6AfYkj1IFRP0RGBPDbHpOEJAXZmAfdCFNnAbYwaMO75SIb0KH0
	sbFaRgavQIb48H4eWxYVsamQJV5rYRdjyN6AA3OWrVZXNWPNBNaMPeSYAXIiLK187JCUUaz1mq8
	PiYnXYIZTPeNGwb/BbSExIlFcQlUNemuWrafnMGevNxhbWEX6bDHHwQq1JFEi2xLo/7NZlFXm+p
	mWf+jGJNk/phmWlTqKNTSX+yAoIaJtKX/SIeElRG7e8E5N3pUuOX6j1AqcIXbD9Xt7rT+oQstf7
	Vm8To+h+N2KykWxAWzJB53hSr1kbQDpRO7rYm1e0mpnS2ZybHDFlbmXghRlKvI0caur+X1Z/PtT
	hQIX52XHolnlK0x2jCFEW4tKsOxC1kH48LWuVRJLFc+DEDJn7ls7iU7EvG4SU8dqBAgq4DyW1N+
	yN7ghomvwHO102ATPm0iRFk7soOKLcBmH2PIJtYW1rvR56m26K6c2dHb8IjjfprgdHawRpeHvhu
	iCB20lwRaEi46zLOEyDnyKC4V1+kh9EM3XfKzO0qJ1TlDwCeKpYybnKxdYDxKhZVVfgJHnMj3Ya
	qiuJkv2NVi8fdqo4uneaEohR9je2BdIvmIkFZbdmc1SZA78OrGUf6pj1mjyLkxg2G7bKMj8PSPe
	JiMgLkt6nnHBepwBJ04LaH47PztufC9yW1NJUbEl8RN9vUIb/gGohAkp8bM5jPpYu9o6v+j8Naa
	4dK4v+3IeFpTCwc/amkWe+4uQmTqxlIl4UXI81Q2eW1/JUDVQLRGm1k0MnoVX9
X-Received: by 2002:a17:90b:1c8f:b0:3b0:91ce:6726 with SMTP id 98e67ed59e1d1-3b8ba6d6855mr1481089a91.21.1796974775527;
        Thu, 10 Dec 2026 23:39:35 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm1313094a91.2.2026.12.10.23.39.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:39:35 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jason Cooper <jason@lakedaemon.net>,
	Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v2 1/5] watchdog: orion: clear pending timer events when stopping on Armada
Date: Thu, 10 Dec 2026 23:39:25 -0800
Message-ID: <20261211073929.976110-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211073929.976110-1-rosenp@gmail.com>
References: <20261211073929.976110-1-rosenp@gmail.com>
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

On Armada SoCs the expiry and pretimeout interrupts are driven by the
WDT expired and TIMER1 bits of the timer events status register, and
nothing clears them while the watchdog is stopped. Probe stops a
watchdog that is not running and then requests both interrupts, so a
pending event left behind by an earlier user is delivered right away:
the expiry handler panics the machine, and the pretimeout handler
reports a pretimeout for a watchdog that is not even registered yet.

Seen on a Linksys WRT3200ACM (Armada 385) by letting the watchdog
count down with reset output disabled, then loading the driver: the
expiry interrupt fired during probe and the board rebooted from the
panic. With a pending TIMER1 event, probe logged "watchdog0: pretimeout
event".

Clear both bits in the Armada stop paths, so a stopped watchdog never
has an event pending and the interrupts are requested without one.
Only clear the TIMER1 bit when the pretimeout interrupt is in use, as is
already done for the TIMER1 enable bit.

The stop paths disable TIMER1 only when WDIOF_PRETIMEOUT is set, but
probe set it after stopping the watchdog, so a TIMER1 left running was
not stopped and could raise a new event after its status was cleared.
Look up the pretimeout interrupt before stopping the watchdog, and still
request it afterwards.

Fixes: 463f96e0cdac ("watchdog: orion: Add support for Armada 370 and Armada XP SoC")
Fixes: e07a4c79ca75 ("watchdog: orion_wdt: use timer1 as a pretimeout")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/orion_wdt.c | 45 +++++++++++++++++++++++++-----------
 1 file changed, 31 insertions(+), 14 deletions(-)

diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
index 3417e22d71e2..5125218b2d15 100644
--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -295,7 +295,7 @@ static int orion_stop(struct watchdog_device *wdt_dev)
 static int armada375_stop(struct watchdog_device *wdt_dev)
 {
 	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
-	u32 reg, mask;
+	u32 reg, mask, status;
 
 	/* Disable reset on watchdog */
 	atomic_io_modify(dev->rstout_mask, dev->data->rstout_mask_bit,
@@ -306,17 +306,23 @@ static int armada375_stop(struct watchdog_device *wdt_dev)
 
 	/* Disable watchdog timer */
 	mask = dev->data->wdt_enable_bit;
-	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
+	status = WDT_A370_EXPIRED;
+	if (wdt_dev->info->options & WDIOF_PRETIMEOUT) {
 		mask |= TIMER1_ENABLE_BIT;
+		status |= TIMER1_STATUS_BIT;
+	}
 	atomic_io_modify(dev->reg + TIMER_CTRL, mask, 0);
 
+	/* Don't leave an expiry or pretimeout event pending */
+	atomic_io_modify(dev->reg + TIMER_A370_STATUS, status, 0);
+
 	return 0;
 }
 
 static int armada370_stop(struct watchdog_device *wdt_dev)
 {
 	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
-	u32 reg, mask;
+	u32 reg, mask, status;
 
 	/* Disable reset on watchdog */
 	reg = readl(dev->rstout);
@@ -325,10 +331,16 @@ static int armada370_stop(struct watchdog_device *wdt_dev)
 
 	/* Disable watchdog timer */
 	mask = dev->data->wdt_enable_bit;
-	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
+	status = WDT_A370_EXPIRED;
+	if (wdt_dev->info->options & WDIOF_PRETIMEOUT) {
 		mask |= TIMER1_ENABLE_BIT;
+		status |= TIMER1_STATUS_BIT;
+	}
 	atomic_io_modify(dev->reg + TIMER_CTRL, mask, 0);
 
+	/* Don't leave an expiry or pretimeout event pending */
+	atomic_io_modify(dev->reg + TIMER_A370_STATUS, status, 0);
+
 	return 0;
 }
 
@@ -560,7 +572,7 @@ static int orion_wdt_probe(struct platform_device *pdev)
 	struct orion_watchdog *dev;
 	const struct of_device_id *match;
 	unsigned int wdt_max_duration;	/* (seconds) */
-	int ret, irq;
+	int ret, irq, pre_irq;
 
 	dev = devm_kzalloc_obj(&pdev->dev, struct orion_watchdog);
 	if (!dev)
@@ -596,6 +608,18 @@ static int orion_wdt_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, &dev->wdt);
 	watchdog_set_drvdata(&dev->wdt, dev);
 
+	/*
+	 * Optional 2nd interrupt for pretimeout. Look it up before stopping
+	 * the watchdog, so that the stop also stops TIMER1.
+	 */
+	pre_irq = platform_get_irq_optional(pdev, 1);
+	if (pre_irq < 0 && pre_irq != -ENXIO) {
+		ret = pre_irq;
+		goto disable_clk;
+	}
+	if (pre_irq > 0)
+		orion_wdt_info.options |= WDIOF_PRETIMEOUT;
+
 	/*
 	 * Let's make sure the watchdog is fully stopped, unless it's
 	 * explicitly enabled. This may be the case if the module was
@@ -624,15 +648,8 @@ static int orion_wdt_probe(struct platform_device *pdev)
 			goto disable_clk;
 	}
 
-	/* Optional 2nd interrupt for pretimeout */
-	irq = platform_get_irq_optional(pdev, 1);
-	if (irq < 0 && irq != -ENXIO) {
-		ret = irq;
-		goto disable_clk;
-	}
-	if (irq > 0) {
-		orion_wdt_info.options |= WDIOF_PRETIMEOUT;
-		ret = devm_request_irq(&pdev->dev, irq, orion_wdt_pre_irq,
+	if (pre_irq > 0) {
+		ret = devm_request_irq(&pdev->dev, pre_irq, orion_wdt_pre_irq,
 				       0, pdev->name, dev);
 		if (ret < 0)
 			goto disable_clk;
-- 
2.56.1

