Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974781;
	b=pIX+mEzQeLrk4c2BzA26OxtyLdS8El9Nmb2QFtacJUqiMksrqrSa60LrZ5YTfXM02kXX
	 ICzYwawmktecngrv5m4Kezs7dLQajaKX4qRt26yt2wP3GlS7lb5Rq12Y1uU0Hjw0+DQ1M
	 qSbmTH0xhrlRKzHqCYzztzFu8BQKv60GMH8ztnZq3W2v6zYg9eM7HHdtnvQT/7WjO7o9t
	 XoS9yi3dhUYm3qleQ8FnnCzwrySZr6uwgRbY6FKEeSKL42cX7U3PNEDywH7YvnG8K19Dk
	 x1RFJNt/vdy/DDfgJhLGVOtgB8ZwSr2RMEbDEv+W1wsb0vBMCHoZogeVNEQz/cgPjjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0pE1Gk4FuB1RU7W2YGto4jouG31HDicc9dfm4XxvCZQ=;
	b=5VfU8H+hGVJimT5VeHx9kCOJcJf4oHNqJF0kiu3SErwzpZef6seGeOViWpAWIsxFCNFM
	 o3ZEtpIK8eIC4ovCFHSvr1askZOUmNdTfrxl1n4R7VNeKdXHrAxmqDk+xCiLs8KbmEzfH
	 Ru7Edl5IW/LM1kJy29D2XEBYd5d+Pe4fw7h64j2RKk1j0NRf1Uh945CEqLQLPOVeZhxs+
	 X74DvbbW2/MDwIfXQtOirkwErbNFJqg2M8alJfY6gNEJ+Uv/RBF30wTLlxPoDs+VIUCQq
	 eJqbxc0Vzl3yO3QnFm8ju/YqdbaqNzDkqJdRD/2/RUdoeWoKBKCY6bpf7WyKF0tx3jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCw8WR3n;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9A1606A31A
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 07:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE9A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCw8WR3n
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so425616a91.0
        for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 23:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974780; x=1797579580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0pE1Gk4FuB1RU7W2YGto4jouG31HDicc9dfm4XxvCZQ=;
        b=BCw8WR3njx6/w5K9Yp4xFbHp9dFWWOnTpC0anSMmxvps8YZ0Fae1nBydNc/8tclgeP
         5mIVzO89ZLqK08R0eB5erUBw31xsHn7P5Ld2HpONbR92lIp6oua5w/lqLEKG1PI0No45
         JXj1QIz/nx8h2IM7KxDTmlcJIVWwk8vW3Fw5D9dXWu0G6ndRwMEqoq7xJdpWwVHh6ziL
         wuaL3HTe5wGGTVYvkFaJNKA8UuIhsr6mPc3j12L3MyOE0lUuVTOmpoQawqaiXjx58JiN
         i30YTWQk3Xk+NkQrt89kU9FCKLAL2u1/fnM1E0/ILR+LXondTQeVXAPXvSIXRofWn5fi
         35fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974780; x=1797579580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0pE1Gk4FuB1RU7W2YGto4jouG31HDicc9dfm4XxvCZQ=;
        b=1oobva13l45rnm100P3A+WON/r8dXF3onLAMzkyEHmOzRFjQ31WAtcYErnnrVv0M6D
         FWgS2LlYFiZpXIBzWeJKjb7mUKsEf9zCkh3gQTyK96aQVf77m1N1ONULfErsHMtrPTz2
         A+IPHzY10r4rd5zFLPteTc7o7ka+5N0atVqz/VOqYEKm3wS9i3IXN0w56m+8RzICELTn
         0cKz5WN9OHOBnCV4P3/Nj+blz5LemDY3AW68k8p2vzDARKu6wLFUSpKmWcVE5qe97QTa
         udouFzCco0EpHvMOVX5n8RJ0YHDTjzii7M8r+wBA+3/OCZ1hJ1FmXB2oo7nSLVfbCuWG
         L62g==
X-Forwarded-Encrypted: i=1; AL+hErEBQSO+UPTB42b6cDIn/x7enuN0j2hJxyhuGqV1dSzUscrqwv9cGJpQ7vaUcY2mbGiqVPfDqLhchU8pqpyeUA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHbH+fvN0c4Ht0ZjKjXSxLKicL/0iTWZgKe7PEAy6aDwNyaCjZt
	Qj06TSi3MoGFATyfjeGt3GfzDx6JHhUZ+UTXGJN4035K4SmtIB3wDbtP
X-Gm-Gg: AZFdTZc+X3U4X62MRrg6uBk9aFyNBxbCTDViqSfkSi9v/sQ73sd2e5c0MFOjTgsgOmp
	cWK3ezv+JrWt9KdDmdnxVjgn57z78poLOv6aCgcA54c2lbx5f+5AioMqbvBUkpyYSCT+J37XL3j
	P+twyGj2Ima9H3eKDjJ4tHiwuppOA1kgwSwsN1jGlbhB0uPib7IzsF/ilHKP26CHqmf8IFGiF0x
	dB9bBj62cQAm1gxlaQUu5Kj4PRCfZBXsS7Pz589If7XKKhtt6o4jZkYSd1oYa0FXjsFJ+7tWKXU
	KWLgfBBf2/OD0KNBVqP/Bxjw4YOIAWf3V5SDCN2oluQOybMS3mh8dPq1NNuMWoV53Qo67qeLdio
	NG1Pigcbx4bBdGKM84a0w0Ru7Vob0f4PukphaOvLilm8rgiav8TqK7/BTsk75dzcVh94rol+hz+
	Wqfe83afxBQ2iiBjAgtKv+y0IzAIay219Co88r6QfPsxzI/UYXOSiHoLyL3XsDVrq+HxxjX/feD
	7ESaKU2oCsms+Z56EGbolqCv2bargMJJ9JvIYVwnLmgY7HeyPb3mPjPJq8ZF+eRzdMC3r6/8hyz
	YTlRmJShq5GzhTxbM+rk6v71DwsSnBNddFPxc5tLefL8K6QvJiZLRgpvJxUfLNjXMBhA6xJEILJ
	DiDUZVgKG+Vkph6rXMw19MsdQaGNyzWy9Y9mUvdZZaGyUhebhCjJ9VAWtUoP9o9FyRFZeX6odrV
	yyXK1Tqyvm8puT4KxLw+ELGxluN0t63lHzXTNepOluERLuebq9hJ4SfFSAZ5wr
X-Received: by 2002:a17:90b:4c0b:b0:3b5:32db:11c with SMTP id 98e67ed59e1d1-3b8ba6d6803mr1498639a91.12.1796974780078;
        Thu, 10 Dec 2026 23:39:40 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm1313094a91.2.2026.12.10.23.39.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:39:39 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jason Cooper <jason@lakedaemon.net>,
	Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v2 5/5] watchdog: orion: Use devm APIs for clock and watchdog management
Date: Thu, 10 Dec 2026 23:39:29 -0800
Message-ID: <20261211073929.976110-6-rosenp@gmail.com>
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

Replace clk_get/clk_prepare_enable/clk_put with devm_clk_get_enabled
and devm_clk_get_optional_enabled so the clock lifecycle is managed
automatically. Switch to devm_watchdog_register_device to eliminate
the manual remove callback and the disable_clk error path.

Switching to devm in these functions is fine as the proper
platform_device is passed in.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/orion_wdt.c | 83 +++++++-----------------------------
 1 file changed, 16 insertions(+), 67 deletions(-)

diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
index 51a142f33dd0..a80d1a854c92 100644
--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -80,16 +80,9 @@ struct orion_watchdog {
 static int orion_wdt_clock_init(struct platform_device *pdev,
 				struct orion_watchdog *dev)
 {
-	int ret;
-
-	dev->clk = clk_get(&pdev->dev, NULL);
+	dev->clk = devm_clk_get_enabled(&pdev->dev, NULL);
 	if (IS_ERR(dev->clk))
 		return PTR_ERR(dev->clk);
-	ret = clk_prepare_enable(dev->clk);
-	if (ret) {
-		clk_put(dev->clk);
-		return ret;
-	}
 
 	dev->clk_rate = clk_get_rate(dev->clk);
 	return 0;
@@ -98,16 +91,9 @@ static int orion_wdt_clock_init(struct platform_device *pdev,
 static int armada370_wdt_clock_init(struct platform_device *pdev,
 				    struct orion_watchdog *dev)
 {
-	int ret;
-
-	dev->clk = clk_get(&pdev->dev, NULL);
+	dev->clk = devm_clk_get_enabled(&pdev->dev, NULL);
 	if (IS_ERR(dev->clk))
 		return PTR_ERR(dev->clk);
-	ret = clk_prepare_enable(dev->clk);
-	if (ret) {
-		clk_put(dev->clk);
-		return ret;
-	}
 
 	/* Setup watchdog input clock */
 	atomic_io_modify(dev->reg + TIMER_CTRL,
@@ -121,16 +107,11 @@ static int armada370_wdt_clock_init(struct platform_device *pdev,
 static int armada375_wdt_clock_init(struct platform_device *pdev,
 				    struct orion_watchdog *dev)
 {
-	int ret;
-
-	dev->clk = of_clk_get_by_name(pdev->dev.of_node, "fixed");
-	if (!IS_ERR(dev->clk)) {
-		ret = clk_prepare_enable(dev->clk);
-		if (ret) {
-			clk_put(dev->clk);
-			return ret;
-		}
+	dev->clk = devm_clk_get_optional_enabled(&pdev->dev, "fixed");
+	if (IS_ERR(dev->clk))
+		return PTR_ERR(dev->clk);
 
+	if (dev->clk) {
 		atomic_io_modify(dev->reg + TIMER_CTRL,
 				WDT_AXP_FIXED_ENABLE_BIT,
 				WDT_AXP_FIXED_ENABLE_BIT);
@@ -140,16 +121,10 @@ static int armada375_wdt_clock_init(struct platform_device *pdev,
 	}
 
 	/* Mandatory fallback for proper devicetree backward compatibility */
-	dev->clk = clk_get(&pdev->dev, NULL);
+	dev->clk = devm_clk_get_enabled(&pdev->dev, NULL);
 	if (IS_ERR(dev->clk))
 		return PTR_ERR(dev->clk);
 
-	ret = clk_prepare_enable(dev->clk);
-	if (ret) {
-		clk_put(dev->clk);
-		return ret;
-	}
-
 	atomic_io_modify(dev->reg + TIMER_CTRL,
 			WDT_A370_RATIO_MASK(WDT_A370_RATIO_SHIFT),
 			WDT_A370_RATIO_MASK(WDT_A370_RATIO_SHIFT));
@@ -161,17 +136,11 @@ static int armada375_wdt_clock_init(struct platform_device *pdev,
 static int armadaxp_wdt_clock_init(struct platform_device *pdev,
 				   struct orion_watchdog *dev)
 {
-	int ret;
 	u32 val;
 
-	dev->clk = of_clk_get_by_name(pdev->dev.of_node, "fixed");
+	dev->clk = devm_clk_get_enabled(&pdev->dev, "fixed");
 	if (IS_ERR(dev->clk))
 		return PTR_ERR(dev->clk);
-	ret = clk_prepare_enable(dev->clk);
-	if (ret) {
-		clk_put(dev->clk);
-		return ret;
-	}
 
 	/* Fix the wdt and timer1 clock frequency to 25MHz */
 	val = WDT_AXP_FIXED_ENABLE_BIT | TIMER1_FIXED_ENABLE_BIT;
@@ -635,10 +604,8 @@ static int orion_wdt_probe(struct platform_device *pdev)
 	 * the watchdog, so that the stop also stops TIMER1.
 	 */
 	pre_irq = platform_get_irq_optional(pdev, 1);
-	if (pre_irq < 0 && pre_irq != -ENXIO) {
-		ret = pre_irq;
-		goto disable_clk;
-	}
+	if (pre_irq < 0 && pre_irq != -ENXIO)
+		return pre_irq;
 	if (pre_irq > 0)
 		orion_wdt_info.options |= WDIOF_PRETIMEOUT;
 
@@ -655,10 +622,8 @@ static int orion_wdt_probe(struct platform_device *pdev)
 
 	/* Request the IRQ only after the watchdog is disabled */
 	irq = platform_get_irq_optional(pdev, 0);
-	if (irq < 0 && irq != -ENXIO) {
-		ret = irq;
-		goto disable_clk;
-	}
+	if (irq < 0 && irq != -ENXIO)
+		return irq;
 	if (irq > 0) {
 		/*
 		 * Not all supported platforms specify an interrupt for the
@@ -667,40 +632,25 @@ static int orion_wdt_probe(struct platform_device *pdev)
 		ret = devm_request_irq(&pdev->dev, irq, orion_wdt_irq, 0,
 				       pdev->name, dev);
 		if (ret < 0)
-			goto disable_clk;
+			return ret;
 	}
 
 	if (pre_irq > 0) {
 		ret = devm_request_irq(&pdev->dev, pre_irq, orion_wdt_pre_irq,
 				       0, pdev->name, dev);
 		if (ret < 0)
-			goto disable_clk;
+			return ret;
 	}
 
 
 	watchdog_set_nowayout(&dev->wdt, nowayout);
-	ret = watchdog_register_device(&dev->wdt);
+	ret = devm_watchdog_register_device(&pdev->dev, &dev->wdt);
 	if (ret)
-		goto disable_clk;
+		return ret;
 
 	pr_info("Initial timeout %d sec%s\n",
 		dev->wdt.timeout, nowayout ? ", nowayout" : "");
 	return 0;
-
-disable_clk:
-	clk_disable_unprepare(dev->clk);
-	clk_put(dev->clk);
-	return ret;
-}
-
-static void orion_wdt_remove(struct platform_device *pdev)
-{
-	struct watchdog_device *wdt_dev = platform_get_drvdata(pdev);
-	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
-
-	watchdog_unregister_device(wdt_dev);
-	clk_disable_unprepare(dev->clk);
-	clk_put(dev->clk);
 }
 
 static void orion_wdt_shutdown(struct platform_device *pdev)
@@ -734,7 +684,6 @@ static DEFINE_SIMPLE_DEV_PM_OPS(orion_wdt_pm_ops, orion_wdt_suspend,
 
 static struct platform_driver orion_wdt_driver = {
 	.probe		= orion_wdt_probe,
-	.remove		= orion_wdt_remove,
 	.shutdown	= orion_wdt_shutdown,
 	.driver		= {
 		.name	= "orion_wdt",
-- 
2.56.1

