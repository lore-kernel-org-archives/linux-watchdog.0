Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027372;
	b=Zu6yeui+FgPZ4bm4ciqGh55WJOelXgYRR8uGAckyK9dgGiZSkcDhXTxa4SybktEbAmZ5
	 uJg1hXaIIIq8cWsU+OBPMSBbcmHXR/iI2Tbuf0BPEVpGdk29H6pBWOlX4x4w2YErTuEe/
	 rzixjNi1jfzebRi0VN2RXoLwxfgZLODgNfyEx0LkYZ+ifUPXZ2M3RxmG3bj16c7GdgDDN
	 RtsnAZZNKauNI0xDSk6f+9lymABRITxaXxcfg7ihmH77D0vP20hKykNhNutAaaYqnJQ7X
	 FiWHnojEo6MZSlSeajtQOks2KoAwEiLRgySCHIHpk6dSuC6FYmMEdLCWVJQUUzvO9uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GvMcva2M1fJnHSnc4CP04g98f2NabHT6W9Q/pkqKQPY=;
	b=iIfyJGkVTlZ0PUn+xGr1IBhDTGSA9YcCjF9W+tpAijWQpZ5zDadCdKkn9P0FjGg12MM/
	 GsKqv5CnSpluGvr/0uMj3AFEvBICa4bg95GYYDhiHNv8BwStPkGIEcVLbOQqyMuo4UkHX
	 Thw5QACk6NZfXfFKz7scKtfJWltClPYG0z3LhBafljOVrp1TptOeLUQpDs2yoDkwYSptM
	 NlRRG1xLIxYRRpf4XSXSdfsErzrX5+F6sr3lkSRaQnx4835h7AAPG+kkyuftO8R9XnPNJ
	 hNajqmKB1JDuZgHl2gsm23OmYv+ZP5ykk6g0NXv2Rss1OF2pOjTPmvAzWjLhRHMnLxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3mVhmUO;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A075606A31A
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 22:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A075606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3mVhmUO
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f03920c477so12742795ad.2
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 14:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797027371; x=1797632171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GvMcva2M1fJnHSnc4CP04g98f2NabHT6W9Q/pkqKQPY=;
        b=Y3mVhmUOXMqjx238uG5sQalNMHMt9my+yTBEQvl+kMBlAmo2Vh+8/W9oc/2hRjgcbn
         PU56p1gbn2MCySiZrZwT3ePZ37NwbprOzkOPjTC/Y0qEYdwXQdHzKKj9QpQIrsEblAKE
         mA4kZPJ+ETaPaAtyR8SecWsTjA7A3oJ5BYEQsKvZGMtp29wrSyEY19oMtzayb9HYe3eD
         CPWDrQkyd0I0FgPdcK4Jtq04FNhCROl/QBNgGPgngPqJS+SDXnEqNMBO3dzomFe/wuX7
         eXMLsYmtFX6dekWAiKNH0OXzA7P2lkG4fxwd/B9JAC1vAVV+K6UdTqBwXjjdcwlW8TQN
         9FiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027371; x=1797632171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GvMcva2M1fJnHSnc4CP04g98f2NabHT6W9Q/pkqKQPY=;
        b=cwKsDLR0jdgBmBqrE3aWtT1sOE0Qsk/COx3erbqkwhjfdZ4BFF97/UlTcR/W8m0L3d
         3SqDYD+fEIi2LhvjwjInp1tRtiDI3Kairo6U/BIXBIsNVhwWohBRHYN200LWKKUABxzv
         enEs091dS8aLO7PFWMQFj8JnpTkMmugtDG/ky2NFncodU9Hn4HjQHwY8iaru4ipNioyQ
         A6FpWpBMlT7x0k9O2fJgRpZRs4JzqxOr21NUbmvtTCKcuy2eElqdphdZkHYmQn/VSS6M
         3f3nXoFlmnYLpQDLmbxNwiJ7lulgb8y2FuSIO7gro2QPzpLuwgXCuIJTk/Jb9q34DeBc
         HCYA==
X-Forwarded-Encrypted: i=1; AL+hErHs36gKdbm7mRJ9qMX5lnklzrS8U+fRBfjIT2QXyi813O+2Q7dOUO3JmAXsUaxw72ta09S3EC2GoklO2r5FIg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGrcNJcoYN7ZClXmQmSddmbjmcWKiouCV4VHe5ATz3oeIW8M41S
	K9goP98Yuek4EVAAUM+cMJN8t/YeGZ0hvSJV099WMrhmJ2iKPf35HySX
X-Gm-Gg: AZFdTZenpSB77mVTUyFYDuIodYNrduh2AkalefwQDR47MP8cK6wjxDmg0dQk3g0Uu6+
	eTmFK37yVda540J8rhebITQcJw5mND5DsC5sYKF6VYMy2EMxJAvoivvxuzBAlIz9lZ5/FAnBShM
	pO4ioeWV+WiZpPoW0uuwEaltPgQFGMgbqUmtBCMXwSgceCWUGLZ/dYYEI9QHO4SovhOw3qbKorA
	5yFdLxAt5Wj1GklV6DIdMq9nZSNbHA4/6HUQsmHZm0Ax32H8mPSw/b2/IxZsJUKMOuKtdQrcU+I
	+lP3P3lqYzjq3QCG+cvVHrnCjp78XaqbagSz+7jXBi2YcxVNuyJQoik6d5XRaiVbakMjs9QwPFn
	cz4WD2oGSfskvZn2l2Rqc9syTMam6VR2iB41zVcdiBokGPcZvXdCnZmZbDEANpEoiSl/gmveCRs
	Qh7ayAnAVOZRC8q4fnNsvO11+U7GadYeNiJY0YOqnl474p+nFSoCqurxD58p0L/k8rWR0wXVADu
	IJXgvFgDZARFbB9wEQDYUGiEvNHiJ5Ns0PBI0Ax0B05sGHFPa37l0siLNgx7jp/cd8tjnJEWr1+
	xfTKxNQOeVldTMXU9o+AeH4BcTLDLZ5bZdzL7pbXCtwGYLHZJ/ORsJfiQmYZdKVD6/9Xc8mKqT2
	6CLUuQTu7V6FN+eZfVoyT0qzZYPXu2kUhP8rSdVxQ+XqTwzA7Zj53z2hrulkMb4GCEDdF4jiWQ1
	LSIBVA1iBhBFf4cPS2vx9uJguMGk+lh2bN8xpJHArP/XGLXwzVi45Jdh6daIn+5WbDkkNwixVHn
	Z7aQSXA
X-Received: by 2002:a17:902:e5c5:b0:2f4:9a7e:58f3 with SMTP id d9443c01a7336-2f49a7e5b69mr7030055ad.58.1797027371266;
        Fri, 11 Dec 2026 14:16:11 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a365dsm26453865ad.48.2026.12.11.14.16.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:16:10 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v3 1/5] watchdog: orion: clear pending timer events when stopping on Armada
Date: Fri, 11 Dec 2026 14:16:00 -0800
Message-ID: <20261211221604.263555-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211221604.263555-1-rosenp@gmail.com>
References: <20261211221604.263555-1-rosenp@gmail.com>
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

