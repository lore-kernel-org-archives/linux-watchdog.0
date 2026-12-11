Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027377;
	b=MraaObFYrkNugF6AYh5/jKRdyclHqvjbDm/ANLsdzMS/NgeSSd6Kdddef/AQgQdygb6H
	 zrnmscznxnxkDwTEmvjvF0C1PFGHpwYN6IPTBs+V71A6GXmoJtvkN8xXJ+O48v/hFa8gj
	 Fj21mPjShUiErHO7fTP1adAg3H/+2+usuvhS8hfzf1pPUPtWjRHYPAeysau4kMdNN4Z75
	 Nv8hpmN4D0LkHJgD2Ip7XotidoLNMCn5SQDdCn0UhtEg0HQC8vdj+so/My/IeSDcekde6
	 jCB2G2x5JF1LhGZuZuOzi7D24wLrLewoYp4CFRjQaLvRhdMxbKtFrFwaykH+jv4gqKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g9guGmr+1VWpDUnzZGkdAy475pfi4Suif4OfR4lmWx0=;
	b=awDbLKXd3XKiO3dZ1WWlJrVUm2kWKvqwVQmjjLexUmlC0wNNx8kyNEvWKX5p5PHLNNnz
	 VHJTITfoc9TT5yBuGCsZBVxU70f/RTA1TNwNrwOIOoVfi0O9LqWYrMC7xd4/zox1fcy/i
	 oguYaz0AT974Dq+DUaMedn6vzYPv3Bz5g65NpK6ty/Qo69pZU+3PjtaMh+HUjklQO7A1D
	 lPvaKK1NG6GsTkBoaPLPRt7wJpgn0BggCf2Qyob7CLwaqcZNFVw1Eyk9wXY4KZXzN16EK
	 uTM1KHykbMISFEzOgwG3n2LHi95b7jE2jpoMRJl93hUeJSsPnsA1tGo3y0q3mTMVqgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLCT4lzs;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1B9606A31A
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 22:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B1B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLCT4lzs
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f037bc348dso11607305ad.0
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 14:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797027377; x=1797632177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g9guGmr+1VWpDUnzZGkdAy475pfi4Suif4OfR4lmWx0=;
        b=oLCT4lzsXrqaHVubx01utPs/cWmLjnwcyUDm94jucRopU1Sa5GucPgXBUveYhcmTg4
         VjTwDGP1j4UMp2SrdKCxqmsYXrbKF7n3D99njvpqGwc/49FaVFspUZMMo3Um99fVpO8c
         8ZlkMJ38NDKy1q6iA68palLs3OQRK9UffT0GbtyHjrik1Hdw3NCDxbFwCLJ9KkLdvPv1
         jlPOGMLQ3+zFlJ+lS0bdiUuzHkcImG2IXv8RIH4jetWjXSrZsIcPRsRm6YaqUligN9EY
         hyYAd6aQej5KQFjhliUlOb6Iq3UARspSfR9QKgyx1jwU0sYX2IP7r5+y4N9HVuMMZOIU
         thUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027377; x=1797632177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g9guGmr+1VWpDUnzZGkdAy475pfi4Suif4OfR4lmWx0=;
        b=ESfANEfx4hWv2KnYGCpavPRP4CcBzPQxWw569nb+JDvG0g0X7MlF3YZeqrjn/zirjm
         I9OR0t7vzzNfVyFQo+9uQL/Qtq3s/OZNeLRmcDvYDOShbQ9NHrwnxtlaep1g9WGcSwYN
         dVEFem9CBj6KWlTQSbZr3n8gNHGYJx9X88YUaQVyARkSwHRnbvagts8UJ9MV3hnpafHS
         pRCg4GZZHKgBm6FqL6QUQTgBpcvKsVS1eWwfJ8cK4VqbDVGbzJTy81DKz852WmcUL8c5
         C2OMaKkglPR4sRuSf8+H/mYnI5UiXqGkOxhPLSiXZ4Dk1CdsE5jgCFul9t64K2kgQy0u
         bfbw==
X-Forwarded-Encrypted: i=1; AL+hErEp76a0dSl6aAbppey0WBId0oya1H4JlH6UCFzkXWitCwU4YjMdCxjR72+7e996XOtsCryAaRjwhzvgaxXJAg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEzOEgTf52t8TtnLeugSbsM91cVK1VbonIVog9cMC229u4shqnv
	r3hyDxn/43ZPB22cX+CfyyFJjE6vkp49GTNZMLTU8lGO1KJhPGJ6GPBt
X-Gm-Gg: AZFdTZciMlHRPGKGa3HM4weHBHTNWqj7ldmgZrjvpD/ZS6x5SAJSffFm35ykAXnn7VW
	q4C2ha9yJjbTc/KSTP8byvgRBHsg3+jPnEqfanGAKie1Hwoy8V98EuyEFDaze5klcE74Bzt/BLE
	7g+nl6rlSx4xPl+w6je8fn2Y+e6MIJnh+ThxtAXCsj4s9YpfWHX42IyDhLPsHXCVFTzVZEFXan6
	DzM2eDh3BeNh0MN5o09FhoZeNKs0D8arx6bbVZvPDpAZKJ5PWmFfyKzGXxSyVIjuqvbUoLdjTFK
	1gOtK/0qyrffK5Elkn+Up0AU1P9qca1nmB96RW1dJDof3FA0YAiYXZYmRCw9taET7uOR33w+29l
	dbZ7Y1wlGrMrdM9dhkpB4YZPyt/X0FrvVPvqFK+SpvoqA7MDFf7ZDYapkjgu16jYjGy5dJlTKz1
	TVdKc1OsyGY3F0gTN097wzkZx28Z9YbTkB7WkLhWSI242icGEM4Bhbj207PBV4Vf2hoo7xHD742
	KlSzprG8uzIPwPtg8L9Ks7igFEk881EPFwqeTjitCw5wEk0bm4e90johr5k5QoC0IuFciFAg2bf
	LF5YBqUXZdcZIi7ZMwEmySBuxCk85fSzvtQ+St5hfOieuNp0WmJWu9k5d/o6P54ubphjpgu3uvc
	QJCP5oToQjy5JnD0v3XxpPM7Y8J+f2p8Wtzli5RFNNdaZLySnfqdXiAacuSAUTmBQjmhyIFRl+r
	q5nPgLvkUVEDmO6bejiNdOaGbRRed9V3QW/KrBV/Sc54WCbFonL7UYMSKC0OE=
X-Received: by 2002:a17:903:3b8b:b0:2f1:3a0e:e66a with SMTP id d9443c01a7336-2f47bc343a7mr41591665ad.61.1797027376796;
        Fri, 11 Dec 2026 14:16:16 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a365dsm26453865ad.48.2026.12.11.14.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:16:16 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v3 5/5] watchdog: orion: Use devm APIs for clock and watchdog management
Date: Fri, 11 Dec 2026 14:16:04 -0800
Message-ID: <20261211221604.263555-6-rosenp@gmail.com>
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
index b28435de1d47..5e1e1351d6cc 100644
--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -83,16 +83,9 @@ struct orion_watchdog {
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
@@ -101,16 +94,9 @@ static int orion_wdt_clock_init(struct platform_device *pdev,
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
@@ -124,16 +110,11 @@ static int armada370_wdt_clock_init(struct platform_device *pdev,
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
@@ -143,16 +124,10 @@ static int armada375_wdt_clock_init(struct platform_device *pdev,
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
@@ -164,17 +139,11 @@ static int armada375_wdt_clock_init(struct platform_device *pdev,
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
@@ -654,10 +623,8 @@ static int orion_wdt_probe(struct platform_device *pdev)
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
 
@@ -674,10 +641,8 @@ static int orion_wdt_probe(struct platform_device *pdev)
 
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
@@ -686,40 +651,25 @@ static int orion_wdt_probe(struct platform_device *pdev)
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
@@ -753,7 +703,6 @@ static DEFINE_SIMPLE_DEV_PM_OPS(orion_wdt_pm_ops, orion_wdt_suspend,
 
 static struct platform_driver orion_wdt_driver = {
 	.probe		= orion_wdt_probe,
-	.remove		= orion_wdt_remove,
 	.shutdown	= orion_wdt_shutdown,
 	.driver		= {
 		.name	= "orion_wdt",
-- 
2.56.1

