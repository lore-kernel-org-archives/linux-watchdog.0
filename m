Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969963;
	b=GmyX82ZsGmyABqoHy2kN8lZmXrULwvq1oOOoc/bvSCJXr7pAKaUD051VXdKrue5Mo5so
	 eq9qAucPOD+lNBl6olOB7T6QRiPLMEAp2kClaK+DfdGIQb+R0mIKsS3hJSxYUelVWTP2i
	 CVwS1mucYFbxxjd5kDybvgjFJr1Bq9sRT3PeXh6scBcrlZy0SHMue5/gmdLMdPZpcUtXu
	 0XkZr2NdvAbEeh5BZ0P2wzYEa3IG4j0AVsM3WjLxT7arwtn9GnZCAUpVu2teI85R+SyeY
	 k1ocv2jEtL5uStqVe/KooNKr9KufUWZCBHGCyKL1nUEko4Oehv7C/DMWxl5TgpQZFIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mYjYB90eZ1+vRsPdne89JPhoBRcgbMQQxRopIRQKl50=;
	b=ZYGwHWFdYH9m80/bzsI+TesU1nKC6IRL2U3K+k1+DeBdnEOv4sFxJsInuEfrc3vcuptf
	 3eMtnczPB6N8QyUGmlEloMuX0L7dE2hiJN2Gu9THvLNI7oirc2TLe3HqqWx59xVBi00QS
	 IrMeR91Mlnz6/vrgF3mwXSieJgzY3IzW6qv04I7abMiEL7XRA6M2mnhyKPHmuhMJ1G04Q
	 O5+yQ2F9bN/U3SlaeEvuhXtxkacbTr1BfotWUcOOTPK/DkXN9MZo3IrCrH4HF8ywgdxnc
	 UVAHnDqjTa9rTuPnFCJ0TCnP4X8nJINn4SB0tKzuY2HD99Ayk/RKKJfigDuyi4bNGsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTjLJ7ra;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1094606A687
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 06:19:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1094606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTjLJ7ra
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-385c497bf94so404653eec.1
        for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 22:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969955; x=1797574755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mYjYB90eZ1+vRsPdne89JPhoBRcgbMQQxRopIRQKl50=;
        b=NTjLJ7raxBrz+C7lxN3/hRR8qpe1+CWjXkwhsWwEM9NaY6irZg3O2Z9oxwoSW8lX1R
         8N+E8QJRM9yPb8O7oq2zOzIM5Y4aZThb8b0z1u3/AA7euJEz0/Qlj2UfJgQ/HEvx2qs+
         PWE+fx1cojdo4/3g59jEi7SUBFE1MpZGbgrxn81oBQZ11A/iUNQUIGWkUl7FoUY0tFy5
         zBg/2DXiluHQvijF/F0kTn2kt5aE7pZVDfTD2eQLSyL70r56ctmg2/fajHVukcOv/gL8
         M6JJVw6mW/zs4EwKsKzk93d6C8jJ0wvcCsgFIRYjtCS7Q1GCySWu7zmfhPujpeXoalzX
         JhTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969955; x=1797574755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mYjYB90eZ1+vRsPdne89JPhoBRcgbMQQxRopIRQKl50=;
        b=oCkLOxT37wtTm4fY8NC5aYPvZHuhgdqZLb4+V44nXbGWljFhf9pW4dO5fRreH46HOI
         QT5qXIf0dNW02ZYF5aGygBdDsaQ6dhJTWVLb10q93YzSIF37X8M3qA4oAhIi3YkGBuQS
         OUYM1FzYisGJFTbPGdCanB4clCkYyOzk42FgUlOnI6wEW2r/aMsY0QUfJOVwAt/a3o6Z
         QpAyf0Zxxgw66gvqy5TSNIZL1Z0KTOJgVesJnuTllG2RsG5FD7ioEtLriBgdSjTUSv3o
         mDJjVZND/o8Ga/CMU5GoqtD9+5P3M1fuQPA23Zbei5y6gNnpSN9Lcvfkk/6oXfcas09V
         hSsg==
X-Forwarded-Encrypted: i=1; AL+hErFkH/xZeQTr9MFQTJmd+VDTg+c5Rc9XpcBwYZ62ebSM+CxQbMLt76SXEwpkmUip0gILuNXR2GxofH9x6+bU4g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGsS3j3hjPNoFQYtSkPxCIxOszi6A4UEfm3Onvc5i7f9xiV6d6F
	qqN74rk2xxVg8daTTZftysy7YExgI8gAQMkEYDgv9e22obBtDUF9qd68
X-Gm-Gg: AZFdTZeKOd/Tg+bgmx+eLFKDQ7nHsJlFWLya0Uf1OrHqnZDZqUwzSq6MnZIKleBNaVn
	TqeHVoRWkUNx4cNBKGY7qmeFxxWBQWGCCcCYnGyCAF10CPWRQ41kbXzfoA5KkhKc7+fcKUQoRPF
	S6Ul5wxmehuKBUFKUEK560QnX25LRV6y3QDI1d27K1my9KPJlDYsWiZERn8IS5zaEWi5ep13pJS
	7wsNAxDNRAz8UB/HkJ58ui2dnhr9LEa5MGa564qYNg0j5x2watuyI1npW6Csxv0HJkbL/07I3Mk
	I4Hq8F2kx6qihR32O0R1i0ZMDJmQXlUcP4mu58XQWGaZXlb9IwSrw7MJvFulaR06/uhidw4tAvz
	snOzvTLBvKym6eEGDhQGbMI42jvZMAQGMfWKKmE7JsYMamsp0kpgufMARTImS34OSzc5pSmAwLB
	GcbT8a/PB6qyDLfHYXCsvBbprHrjobEOdOtpgzYQDH7e3zr4yA1YYZt/W3TUE0NiqyFWiXkxUIU
	t5DaakaD2dNU0+UdmgIA9BG15+2RFEhXFqP9kqxcxaDQYTW3TiNfvNE6rMltj2Mb6t7tCP5uI0s
	7XLK9oFAp8Lt2WfBcqOdnU6WGzQCfzSRXTadM67hcfX2oROxoBvPNEd725yZEwpfe2xzzo60+rZ
	aLPfk5AFrnmJuDqkcSDRmdeF/oA5euxWvGJxgfhPiTIeG+eTIyIwIX2Ia09Dez0/FRjcFLFUaCk
	niKjZ6cOJGwJZzEbhMFpD6P8QAR+adUyWVM8iK6Yoz0ZQXXgmThOs6lPH1ztk=
X-Received: by 2002:a05:7301:408c:b0:375:50d9:474e with SMTP id 5a478bee46e88-389e34b0a73mr1693591eec.4.1796969954846;
        Thu, 10 Dec 2026 22:19:14 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460535sm2430328eec.1.2026.12.10.22.19.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:19:14 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jason Cooper <jason@lakedaemon.net>,
	Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v1 5/5] watchdog: orion: Use devm APIs for clock and watchdog management
Date: Thu, 10 Dec 2026 22:18:36 -0800
Message-ID: <20261211061836.888341-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211061836.888341-1-rosenp@gmail.com>
References: <20261211061836.888341-1-rosenp@gmail.com>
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
index 2c5b0e15a242..eec51d910614 100644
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
@@ -640,10 +609,8 @@ static int orion_wdt_probe(struct platform_device *pdev)
 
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
@@ -652,47 +619,30 @@ static int orion_wdt_probe(struct platform_device *pdev)
 		ret = devm_request_irq(&pdev->dev, irq, orion_wdt_irq, 0,
 				       pdev->name, dev);
 		if (ret < 0)
-			goto disable_clk;
+			return ret;
 	}
 
 	/* Optional 2nd interrupt for pretimeout */
 	irq = platform_get_irq_optional(pdev, 1);
-	if (irq < 0 && irq != -ENXIO) {
-		ret = irq;
-		goto disable_clk;
-	}
+	if (irq < 0 && irq != -ENXIO)
+		return irq;
 	if (irq > 0) {
 		orion_wdt_info.options |= WDIOF_PRETIMEOUT;
 		ret = devm_request_irq(&pdev->dev, irq, orion_wdt_pre_irq,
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
@@ -726,7 +676,6 @@ static DEFINE_SIMPLE_DEV_PM_OPS(orion_wdt_pm_ops, orion_wdt_suspend,
 
 static struct platform_driver orion_wdt_driver = {
 	.probe		= orion_wdt_probe,
-	.remove		= orion_wdt_remove,
 	.shutdown	= orion_wdt_shutdown,
 	.driver		= {
 		.name	= "orion_wdt",
-- 
2.56.1

