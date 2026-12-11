Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027373;
	b=mTsYiaMu8EsauHb3alXOxXhj6mJsW+QCLrA633xFie+bZ1aiuwlV9syEs6JI+8A+9+/O
	 0cHInb6Al3DRWV/kMz4dIFNFI+4MXG+EIWnJjiALzCAVmEFqvuPmHmcYzIKp/HMgA5vmF
	 ih41G3WgZn0RI2nlgIjXA2aSI3I+dnW0W80/AKu8aLLK8JQFY5VXgTHAQvau9jrjQ+VEs
	 TRajhooUrDpgnq074erBuwVKrOpyAzzkDBOAyK28jFcCTXIEJqivensLHpw0/S0xauYWB
	 uYQ6IIryCoZYXdUnwBBSrbNErx1H49eOUd0VLxs0tS5btK5kprdn6QEe/YZNg+epLqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0tmM6Q+JGo9OgxZEwi6hUVf/m6+ql/4Cd0EKeaGKYeY=;
	b=lnvPEiGS+Y0HLnJBHnKlzD2bupq26s2TmOoA/NDj/1hDhqAaxEkP2n6l6lIDQ8HiVoV9
	 kcULNB+pX8ibvJK7IgtPLB3OYFxZnxcOaeaKRWvaX/5d0Xam0EOsoORdPI/GcM5jMQT+K
	 5Y0u7OMtkmVjM/mTqQJZHAjeVBfz3p75EHZ4Sh1Tsx2BY1qt1xeTAloRfaC/O1+z3TFAy
	 DJyg9Q/CT0pfB9NMiw6PsBBnCf/j0YslD29lLv/SQc+Hk0JvYmCjDGdLrML5Fz1jS0H9q
	 fQUIX5nR0gtq9pSBn3JPFbhvI6tpcnJhZDWV4Ioe3aOU3K9YvENdk/o7DCC8GEFZRKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yeMpLfwZ;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C59606A31A
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 22:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03C59606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yeMpLfwZ
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f046b0adc0so8585745ad.1
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 14:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797027372; x=1797632172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0tmM6Q+JGo9OgxZEwi6hUVf/m6+ql/4Cd0EKeaGKYeY=;
        b=yeMpLfwZCVQ0BMyv9zBUfnx0QVLpz98TF0XLLtyqChmTnDncCpcwbqBfMwTDTYE3T4
         7ymP2TYXqYh5OFo9/viJME9HnZ+ZMLfreRTMzGoiCfnr36ss5m1PhX3bTYx7aCK2tpXb
         32p/8xZqj/ILbYfxOKDXIgNO3M8LkLDsqwUpYckqfmCDRypsmObgKEg9TMu4RkMtgO6v
         HFPqo5iItUJrz58nnYKc7ipLU1xciVolKQA4X5UzafQtD+mHLJAzjORwpOGCTRNM8PUD
         59HhY9nISYAxrKv3Qqog5Oa7hlo0n3xspDMoGIirXj7o5hwhnD/uPfucoNF83KsWdZll
         EAcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027372; x=1797632172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0tmM6Q+JGo9OgxZEwi6hUVf/m6+ql/4Cd0EKeaGKYeY=;
        b=YFC3X1yLg7CWXwAveAuACSEmRfVeJCgRXvRaKECd1nGKKGy4HwPF2D7Sxql2LbBxxF
         wkt2x5g1mcrsV4mvGwVkKc8dXeS/TeAKWKaE2IIytL86ba33Ka05pJkTM8xZw/7GfQ+Y
         IsEefrOXsi/V/aqh0WSGFVeZAlJUE1Zy64lCiAHMcIsj/v6w2f+9KkQWZjw4N05gMgZ+
         I3BAROwxLBUcyBTfVGf88lpWPGtsWRxYUNpcLK2IzlO9Whltphc1oracuFwFRNr9PxDv
         +27d3iEQPiXJ15B7geGAdhiTqnv3/g7c3RFa17b/aCHUyrggFWvYE00sy0GD93VOdjHu
         AAxg==
X-Forwarded-Encrypted: i=1; AL+hErG6tL7x5avR7NcpUOwI5aRwYJ4p+kDqEZQAsKi+LUWPIGKGjlfBob0NmbcGl66kHZUCnBADQ4qY9W71R/Zk9Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFGYw+i0v4GINl3uWxrqZafGhEn6NEFVBVMcvIlJA++9+8ma87k
	Sq6nGWst0h7lI93xY2BNVrQ5wYUvpIweGo9ehV7Vjo8bXE87cXZrzU8I
X-Gm-Gg: AZFdTZdkkMyh3Egv5EQ4Zdwk6SBDEfGDtAhAkG9QxwDrUoTAhFcSsl68CGqkSskv3bs
	emn5DcQx5kEqppyF0CgslDY1vCesOv6oxQBrPUjKWxMzkHnWZU+7sgZM3hOeBD9KE4kdBF2gPqY
	HyuD/eII4jz4Idt6QFEJWCb61FX9F/XNbw3QY+UBgPVT4K/tcVD0tFAdU8Elvligyv2e0Q41dKb
	3A49w8jTj0r08EmEgtAHbCaK7aYTNnpLELD0JAa68M+IjBz8uiB5FO01Fz0U7Rhs6cRqE+J6xYH
	d4AuO6dBHvh60QeXbnyFNXJEoFO23vg47pOWoFP61luYBzFWCICy+MnCtyCdyOqFARu8h97uu4g
	PLNy4Qb6MQEqHIdmUkQH67ZKFnfWGrTne43rc9dwnrpWYte+i2oI/YisaKD9yeQ23Er56yUp1JL
	v/C02Bk2OOJ7op0ao+oaRBdpuoxCW9Ojsz3O7GZbmmUcMUqp+MJXZ0S/fGTiTVtQexncaItePsV
	Q5e1vuZ9k+ETJovsyDvmE+XvNEL950z2oc05DxBucYl1F9PD4K4aTwDcUym7cE9xV3g6j85jEUw
	PPlLlU6JYP/tIQzJ/TMmAjq3RAqYPZOoI+qyhthqNQ9LXM0JwnKWOLrvzI72EFFh/bu9HRDiefr
	wOEumfHzTkwko+hL26CE+J4lkySetduYT/QzSvX49t5nLRSRvWvWXFVFxoAtg9+hx/Cd1wQAsxo
	bu1hmKOrXj90420wq3I79YDsN2fzJLaV8no2Whs7cDeR0OV5IuO/rLKV6cGhw=
X-Received: by 2002:a17:903:3887:b0:2f4:1ba7:e31b with SMTP id d9443c01a7336-2f49f27d7bamr389105ad.0.1797027372370;
        Fri, 11 Dec 2026 14:16:12 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a365dsm26453865ad.48.2026.12.11.14.16.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:16:11 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v3 2/5] watchdog: orion: arm the pretimeout timer only when a pretimeout is set
Date: Fri, 11 Dec 2026 14:16:01 -0800
Message-ID: <20261211221604.263555-3-rosenp@gmail.com>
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

On Armada XP and 38x, TIMER1 provides the pretimeout. The start and
ping paths load and enable it whenever the pretimeout interrupt exists,
including when no pretimeout is set. TIMER1 then gets the full timeout
and expires together with the watchdog, so every watchdog reset comes
with a pretimeout notification nobody asked for (with the panic
governor, a panic racing the reset).

On a Linksys WRT3200ACM (Armada 385) with a 5 s timeout, no pretimeout
and reset output disabled, letting the watchdog expire logged
"watchdog0: pretimeout event" about 5 ms before the expiry interrupt.
In one run the expiry interrupt was lost entirely: the pretimeout
handler acknowledges TIMER1 with a read-modify-write of the
write-0-to-clear status register, which also clears an expiry event
raised in between.

Load and enable TIMER1 only while a pretimeout is set, and disable it
otherwise, using one helper for the ping and both start paths. The start
paths keep enabling TIMER1 in the same TIMER_CTRL write as the watchdog,
so that TIMER1 never counts down while the watchdog is stopped. The
shutdown callback stops the watchdog without the watchdog core's lock,
so serialize the TIMER1 update in ping against stop with a driver lock,
and only enable TIMER1 there while the watchdog is still enabled. A ping
racing with shutdown then cannot restart TIMER1 after the stop.

Fixes: e07a4c79ca75 ("watchdog: orion_wdt: use timer1 as a pretimeout")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/orion_wdt.c | 66 ++++++++++++++++++++++++++----------
 1 file changed, 49 insertions(+), 17 deletions(-)

diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
index 5125218b2d15..54fb22a94ffd 100644
--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -22,6 +22,7 @@
 #include <linux/err.h>
 #include <linux/of.h>
 #include <linux/of_device.h>
+#include <linux/spinlock.h>
 #include <linux/stringify.h>
 
 /* RSTOUT mask register physical address for Orion5x, Kirkwood and Dove */
@@ -75,6 +76,8 @@ struct orion_watchdog {
 	unsigned long clk_rate;
 	struct clk *clk;
 	const struct orion_watchdog_data *data;
+	/* Serializes TIMER1 enable updates in ping against stop */
+	spinlock_t lock;
 };
 
 static int orion_wdt_clock_init(struct platform_device *pdev,
@@ -181,15 +184,44 @@ static int armadaxp_wdt_clock_init(struct platform_device *pdev,
 	return 0;
 }
 
+/*
+ * TIMER1 provides the pretimeout. Only run it while a pretimeout is set,
+ * otherwise it expires together with the watchdog and reports a
+ * pretimeout that was never asked for. Load its counter if needed and
+ * return the TIMER1_ENABLE_BIT value for TIMER_CTRL.
+ */
+static u32 orion_wdt_load_pretimeout(struct watchdog_device *wdt_dev)
+{
+	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
+
+	if (!wdt_dev->pretimeout)
+		return 0;
+
+	writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
+	       dev->reg + TIMER1_VAL_OFF);
+	return TIMER1_ENABLE_BIT;
+}
+
 static int orion_wdt_ping(struct watchdog_device *wdt_dev)
 {
 	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
 	/* Reload watchdog duration */
 	writel(dev->clk_rate * wdt_dev->timeout,
 	       dev->reg + dev->data->wdt_counter_offset);
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
-		       dev->reg + TIMER1_VAL_OFF);
+	if (wdt_dev->info->options & WDIOF_PRETIMEOUT) {
+		/*
+		 * The shutdown callback stops the watchdog without the
+		 * watchdog core's lock, so a ping can race with it. Only
+		 * update TIMER1 while the watchdog is still enabled, so that
+		 * a late ping cannot restart TIMER1 after the stop.
+		 */
+		spin_lock(&dev->lock);
+		if (readl(dev->reg + TIMER_CTRL) & dev->data->wdt_enable_bit)
+			atomic_io_modify(dev->reg + TIMER_CTRL,
+					 TIMER1_ENABLE_BIT,
+					 orion_wdt_load_pretimeout(wdt_dev));
+		spin_unlock(&dev->lock);
+	}
 
 	return 0;
 }
@@ -202,17 +234,14 @@ static int armada375_start(struct watchdog_device *wdt_dev)
 	/* Set watchdog duration */
 	writel(dev->clk_rate * wdt_dev->timeout,
 	       dev->reg + dev->data->wdt_counter_offset);
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
-		       dev->reg + TIMER1_VAL_OFF);
+	reg = dev->data->wdt_enable_bit;
+	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
+		reg |= orion_wdt_load_pretimeout(wdt_dev);
 
 	/* Clear the watchdog expiration bit */
 	atomic_io_modify(dev->reg + TIMER_A370_STATUS, WDT_A370_EXPIRED, 0);
 
-	/* Enable watchdog timer */
-	reg = dev->data->wdt_enable_bit;
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		reg |= TIMER1_ENABLE_BIT;
+	/* Enable watchdog timer, and TIMER1 with it for a pretimeout */
 	atomic_io_modify(dev->reg + TIMER_CTRL, reg, reg);
 
 	/* Enable reset on watchdog */
@@ -232,17 +261,14 @@ static int armada370_start(struct watchdog_device *wdt_dev)
 	/* Set watchdog duration */
 	writel(dev->clk_rate * wdt_dev->timeout,
 	       dev->reg + dev->data->wdt_counter_offset);
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
-		       dev->reg + TIMER1_VAL_OFF);
+	reg = dev->data->wdt_enable_bit;
+	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
+		reg |= orion_wdt_load_pretimeout(wdt_dev);
 
 	/* Clear the watchdog expiration bit */
 	atomic_io_modify(dev->reg + TIMER_A370_STATUS, WDT_A370_EXPIRED, 0);
 
-	/* Enable watchdog timer */
-	reg = dev->data->wdt_enable_bit;
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		reg |= TIMER1_ENABLE_BIT;
+	/* Enable watchdog timer, and TIMER1 with it for a pretimeout */
 	atomic_io_modify(dev->reg + TIMER_CTRL, reg, reg);
 
 	/* Enable reset on watchdog */
@@ -311,7 +337,9 @@ static int armada375_stop(struct watchdog_device *wdt_dev)
 		mask |= TIMER1_ENABLE_BIT;
 		status |= TIMER1_STATUS_BIT;
 	}
+	spin_lock(&dev->lock);
 	atomic_io_modify(dev->reg + TIMER_CTRL, mask, 0);
+	spin_unlock(&dev->lock);
 
 	/* Don't leave an expiry or pretimeout event pending */
 	atomic_io_modify(dev->reg + TIMER_A370_STATUS, status, 0);
@@ -336,7 +364,9 @@ static int armada370_stop(struct watchdog_device *wdt_dev)
 		mask |= TIMER1_ENABLE_BIT;
 		status |= TIMER1_STATUS_BIT;
 	}
+	spin_lock(&dev->lock);
 	atomic_io_modify(dev->reg + TIMER_CTRL, mask, 0);
+	spin_unlock(&dev->lock);
 
 	/* Don't leave an expiry or pretimeout event pending */
 	atomic_io_modify(dev->reg + TIMER_A370_STATUS, status, 0);
@@ -578,6 +608,8 @@ static int orion_wdt_probe(struct platform_device *pdev)
 	if (!dev)
 		return -ENOMEM;
 
+	spin_lock_init(&dev->lock);
+
 	match = of_match_device(orion_wdt_of_match_table, &pdev->dev);
 	if (!match)
 		/* Default legacy match */
-- 
2.56.1

