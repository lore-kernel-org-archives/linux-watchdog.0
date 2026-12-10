Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873220;
	b=HdkMZmllD6Pf+epj8UeBZkpKgdue0wWin6pZ/0DG+IqC01/7/vpBKk69CLmopyyIvQRH
	 cVGhirTBS7iCAz2ulT4vgzibaae5OotdX8bxiJrmcaMJuY3oP4Bf15PY+reWh/uGVv/oF
	 4nDfBEKASHraEweSE+18Jdyv2s4YpZJ5jvWNPkcWagupmms6TjRf83ROpPcViZnpFv6V0
	 zxrl1zrT1C0ptl9eY4hHbOzXKmWrPTst5QtVMCYXsOTLTkTJ4LNKz38iUv2auIsCOHQSl
	 uX8MptklCNfe5YOmilgJBibtnxvzJqVxKl//6jcUvug+MW1QHL+agSZKkussfqrIypg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/J6atX8e+VzE5+dC4YOEinN56eVZBCQJ8rkJ7LuIuJY=;
	b=UyCODjrRYjunSjvVtF2NYDEvitqwqekm1sb6UbhuILsIu62ZabZc63brE4JE0K3lmfaS
	 ju63OMAY4nTEBcJx1v0VomTl7XImNZEvZ7WP9/KHz40pGEypBsNTAyD7VeLRyO/IR1Z0e
	 R9cbUZ/XCD6bVFKOyC/pwp84YmsJqcnV8cvEmaLPW4+iUARV97LXqR05A4KOmk/wywyQB
	 cHnxYKuh8Ou184nVDB1p/fkEE2f9AZyNOBFRzzkY5jZ6rgr/R0f1rokTSBALpgIO6Nfq+
	 SpEFI3C9/vszgIlLM/4CwVGuyI0F8hIZEo7DEfQZzt/tWekJ6WWoX5QPzeB0o77M48Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddks5FZI;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8326B606A31A
	for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 03:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8326B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddks5FZI
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso847767a91.1
        for <linux-watchdog@vger.kernel.org>; Wed, 09 Dec 2026 19:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796873220; x=1797478020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/J6atX8e+VzE5+dC4YOEinN56eVZBCQJ8rkJ7LuIuJY=;
        b=ddks5FZIO2ec8alp4dG5759b8ve9kVh7R+kf9MYx98rzL4fvpXKQdknvZ1xHz+oy5l
         abpvlYpELzYJJH32eVXk/g5xcYN/v/6DYknZO+kQORtqwCu2pdUoLwCMZArSXss5YhPD
         eiC/m0m2NpRXmCBQYwiHhrMRtaYD24ofqWAT1EjnOfEjwOGEsz4Ak1sL5lRF3f67LKQG
         5lSvqHqsXsV69LBlXbPWH7vc2Uyt6JefKe1VHG9hEVmQJW3CxrPJf4gjph3cNrerBoAI
         dZbj+67lRicOQEtLs+8LjkLMeKXurw04FY8kUNWyUnELLO07Th7oR3pAIL60iutry2Dq
         HwkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873220; x=1797478020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/J6atX8e+VzE5+dC4YOEinN56eVZBCQJ8rkJ7LuIuJY=;
        b=QkbY5qxRQEz0Ce1B5bJcNJ6beXsLQQsxMiAmV/VFFH7b0hmpXTwNRy29CkmmBgTXjt
         t03kcLR+oBVXV9EbE2qrISpDrMtDydrLCuEAbfEN98LvMqzXgJL1d12eJ2yH683dySGq
         /k2JzIYWK73RHGQ7uhB94qxtQM69zHQVJfHa6O0VGLXuBJ6Ty3ogXBczlHYtUiXLk2BR
         RApcpjm//upx89MnyuFRZphsTth+bDblWzUdsEwf1bfSZW9gMgBtPxc9guuFJDWrYy/V
         DP0dH+T193hHS3qhQw6b09zXTCRfQS+tLhkFDHipZKXSzQ46FxLBPkeaySEx7JFGUS7t
         o28Q==
X-Gm-Message-State: AB4q+uE9Od+zbkXKsQqMHTp45NFFXAW0ALFD0roZfsR7wLEhd1Me9uFa
	3otZ9+BNuHYC3LAlnLxpu3JEgtiyf5o8eHAapO9CPqwPG8P8CbwKubss
X-Gm-Gg: AZFdTZf0Q+MQ+z3zMeefFdataBZLqNSEmfRbNB4j3BKmwApdPTtp6oAqoSbKKZ7+lqp
	PE+/jfCU+XmTwK/nNd5DE4aqZc53PgUOgWTAePQL35khmDMHBF2sjkit7qIhspVrSmkwtMo7LAZ
	UxILfYIZ/ZcHSc8lT7xi7adDun0fl3pT80m4nMudl8THLocTKqGLtukus7dmN4e7S4KFEur+Hxv
	dXb5uCYp2ye9qYKMY/JXZxfH652y1mNEJE/FIrVvUumZcYBsfaMwCPpjmolwJDc4Np2JcUGedEB
	C1NoWjxjL9bYEIod9IAfVdaPtmpzTdSqwtKvDvlvAKhVO4KXsB/GGIzoZ1XTsQX6nCwU/l47jKz
	blVJTWtUxe+0TwKT+MZg6xlw/+D/J29bso1ONgIAifVZQqoOVyuUVzb5aEmBzNHJSNtqZOKTP5V
	JvbIhLH+ca9Gk8oJrrnCXtQ6Oz5HY6BTIgNloEZbm/sVHFHetH/AqNIxxPecRGthJHP+DZFPr6x
	w9w5DGtdku1ln9GT5xwkOvg5HQ2HikrxMurty4TpGH+feEE7xB7pzISj1s0WN1UYBtKrsGj7unG
	26b+042T+LrYyx2tt6qw8H3umwzZKz02HXkGutC6rJy3tzZuA9f+QvsnSXfC4qqkgWgPzsD5ve6
	cTwjpSMvHgQ+A6MOdst5s8irLP/VLj1mM2LXMruIljzPFQ98kMfMGDqBxS5EuiUp4fCWKNYDRih
	OZSA==
X-Received: by 2002:a17:90b:2b4b:b0:3b3:c998:6d6d with SMTP id 98e67ed59e1d1-3b86f73220amr5080661a91.47.1796873219773;
        Wed, 09 Dec 2026 19:26:59 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f1e39sm771360a91.0.2026.12.09.19.26.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:26:59 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org
Subject: [PATCH v3 1/2] watchdog: ath79_wdt: select OF and COMPILE_TEST
Date: Wed,  9 Dec 2026 19:26:52 -0800
Message-ID: <20261210032653.175241-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210032653.175241-1-rosenp@gmail.com>
References: <20261210032653.175241-1-rosenp@gmail.com>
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

This has always been an OF driver. Depend on OF in Kconfig.

Add COMPILE_TEST for all platforms, not just ARM.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/Kconfig     | 3 ++-
 drivers/watchdog/ath79_wdt.c | 4 +---
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
index e2b043bce2cd..637d08a5058f 100644
--- a/drivers/watchdog/Kconfig
+++ b/drivers/watchdog/Kconfig
@@ -1851,7 +1851,8 @@ config M54xx_WATCHDOG
 
 config ATH79_WDT
 	tristate "Atheros AR71XX/AR724X/AR913X hardware watchdog"
-	depends on ATH79 || (ARM && COMPILE_TEST)
+	depends on ATH79 || COMPILE_TEST
+	depends on OF
 	help
 	  Hardware driver for the built-in watchdog timer on the Atheros
 	  AR71XX/AR724X/AR913X SoCs.
diff --git a/drivers/watchdog/ath79_wdt.c b/drivers/watchdog/ath79_wdt.c
index 02783c1ec526..3c04fcd96beb 100644
--- a/drivers/watchdog/ath79_wdt.c
+++ b/drivers/watchdog/ath79_wdt.c
@@ -296,13 +296,11 @@ static void ath79_wdt_shutdown(struct platform_device *pdev)
 	ath79_wdt_disable();
 }
 
-#ifdef CONFIG_OF
 static const struct of_device_id ath79_wdt_match[] = {
 	{ .compatible = "qca,ar7130-wdt" },
 	{},
 };
 MODULE_DEVICE_TABLE(of, ath79_wdt_match);
-#endif
 
 static struct platform_driver ath79_wdt_driver = {
 	.probe		= ath79_wdt_probe,
@@ -310,7 +308,7 @@ static struct platform_driver ath79_wdt_driver = {
 	.shutdown	= ath79_wdt_shutdown,
 	.driver		= {
 		.name	= DRIVER_NAME,
-		.of_match_table = of_match_ptr(ath79_wdt_match),
+		.of_match_table = ath79_wdt_match,
 	},
 };
 
-- 
2.56.1

