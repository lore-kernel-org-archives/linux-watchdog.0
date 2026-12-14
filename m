Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236944;
	b=eq49sOK7BsRpTzgWsgGXAjGquB4m7REKs3P2YU4NGbBG1qaMUQSvabSO+UTVko8gqqTA
	 hGQ7AiAwVRLKmp9jDLyg3zzCd9E/B49le5ZWjPhZZtQQEn/Uc+2quBR8/Qhz3QkQWLCVj
	 KSdVLYzEqiBBJTSsXaU7bT4ZQawQtQt2HRt3KU+hX09/cp/GI+zoVPP37iYh+Ew00Rs9w
	 iqYgjd9mR5ihocJ0EGbFxCN/a1d6a56a+9w4u8eQ1jlhAEyrsfOwCCeNuS5wTNlD11tBo
	 AF2J0RkZgM4Vbk68+r48qQQYra35prYc30CQ6Hc//6zJpaqFScey0SbCd8TsWYRwIQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236944;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=yvlqWb1hE1Iz1lweKrk6a353ANCrGZxrQonoyAfoqa0=;
	b=DxvjD6IRaxvjj7E/D5tq8CHTz2qtCWFixrZTsfPNPE/x9HNXT2rNfqJDxbx6WIhiZY+Z
	 JNR/ozwFqtt1lzPQhaqCfGb/Zk01onemXmn17CYhmTOEgosm2nGKU0prFI2l9v5Q8nUOI
	 Cb/4OuHfxfD6oglHiSyg3eo945O6tAgPFgwhrN7NsyYguHtQKejScTyBHaeiLcCZALZMA
	 1eh8TLxP9BVXYihucbSOotkrx+Ko+g8TIEShAV959n5W/qaWGx5aikfObDJ3jwywvrVat
	 jGgXxZm/LPOgS9FkGpNzyHplwp1cGhPSSqg/DQzbRq5r05z4V0Ta0OErTI8Rc1dWmtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=PlvkFVxy;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 426E9606A693;
	Mon, 14 Dec 2026 08:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 426E9606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=PlvkFVxy
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d3829f7;
	Mon, 14 Dec 2026 16:29:00 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-watchdog@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] watchdog: keembay: init wdd before requesting the IRQs
Date: Mon, 14 Dec 2026 16:28:59 +0800
Message-ID: <20261214082859.2496930-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa273ab5db003a1kunm7f3998d0190205
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQh4YVkhMH0gfQk1CHhpLH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=PlvkFVxynLv6iwRESvlcusny8pxrjXfh3ygYbDzQKhjdMn5ivpwECs2qysKtk+6miOpDBnlvwGyTz1qPF3nWpQEakW96AZHW4Y/w2qWZ+S2y0n2mBnUuwgwUsvrkPWPMCtZ1tjqXvF2W76gI5F8dvS1jJVaa9cSZAwO4DZDR5c4=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=yvlqWb1hE1Iz1lweKrk6a353ANCrGZxrQonoyAfoqa0=;
	h=date:mime-version:subject:message-id:from;

keembay_wdt_probe() installs keembay_wdt_th_isr() and
keembay_wdt_to_isr() with devm_request_irq() before
watchdog_set_drvdata() and the wdt->wdd field setup, so a threshold
interrupt left pending by the bootloader reaches the handler with an
all-zero watchdog_device.  The handler calls
keembay_wdt_set_pretimeout(), which gets NULL from
watchdog_get_drvdata() and dereferences wdt->base through
keembay_wdt_writel().

Move the wdd initialization and watchdog_set_drvdata() ahead of the
IRQ requests.

Fixes: fa0f8d51e90d ("watchdog: Add watchdog driver for Intel Keembay Soc")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Compile-tested with the AArch64 cross toolchain (gcc 13, defconfig +
COMPILE_TEST with KEEMBAY_WATCHDOG=m) in default and W=1
configurations; the patched object builds without warnings, and the
patch applies cleanly to v7.4-rc6 (292ac9b693fa).  Runtime testing on
Keem Bay hardware was not possible.  checkpatch --strict is clean.

 drivers/watchdog/keembay_wdt.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/watchdog/keembay_wdt.c b/drivers/watchdog/keembay_wdt.c
index 7c8e53921e40..5425a4d3fa40 100644
--- a/drivers/watchdog/keembay_wdt.c
+++ b/drivers/watchdog/keembay_wdt.c
@@ -207,6 +207,16 @@ static int keembay_wdt_probe(struct platform_device *pdev)
 	if (!wdt->rate)
 		return dev_err_probe(dev, -EINVAL, "Failed to get clock rate\n");
 
+	wdt->wdd.parent		= dev;
+	wdt->wdd.info		= &keembay_wdt_info;
+	wdt->wdd.ops		= &keembay_wdt_ops;
+	wdt->wdd.min_timeout	= WDT_LOAD_MIN;
+	wdt->wdd.max_timeout	= WDT_LOAD_MAX / wdt->rate;
+	wdt->wdd.timeout	= WDT_TIMEOUT;
+	wdt->wdd.pretimeout	= WDT_PRETIMEOUT;
+
+	watchdog_set_drvdata(&wdt->wdd, wdt);
+
 	wdt->th_irq = platform_get_irq_byname(pdev, "threshold");
 	if (wdt->th_irq < 0)
 		return dev_err_probe(dev, wdt->th_irq, "Failed to get IRQ for threshold\n");
@@ -225,15 +235,6 @@ static int keembay_wdt_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	wdt->wdd.parent		= dev;
-	wdt->wdd.info		= &keembay_wdt_info;
-	wdt->wdd.ops		= &keembay_wdt_ops;
-	wdt->wdd.min_timeout	= WDT_LOAD_MIN;
-	wdt->wdd.max_timeout	= WDT_LOAD_MAX / wdt->rate;
-	wdt->wdd.timeout	= WDT_TIMEOUT;
-	wdt->wdd.pretimeout	= WDT_PRETIMEOUT;
-
-	watchdog_set_drvdata(&wdt->wdd, wdt);
 	watchdog_set_nowayout(&wdt->wdd, nowayout);
 	watchdog_init_timeout(&wdt->wdd, timeout, dev);
 	keembay_wdt_set_timeout(&wdt->wdd, wdt->wdd.timeout);
-- 
2.43.0

