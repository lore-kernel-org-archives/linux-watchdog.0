Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883504;
	b=xCcCH+sbR9nb6HwWIaAMf8yr59OWJPERPonTJPFVr83tPUxbd7LsbGKXrPS+pZuaLn/q
	 2qS15G7TLlvJocaruJe/cq5+ewRAsHrxfI8E7e50SAVz2yoVZeSPdcF8ruhbmtYCPyrm3
	 ejn91B/HQMHznttpuz/QG1H96C1TTwkNZTP8Jiy72F7jdGgxMZk95fVLNhjf47TROfZY6
	 Msjk9SHb7tpekRB115jdgQvuC9dd20sQKxzpGpczT7ooF+ltOEZNNlMyEQgX/euBSILlf
	 4rkXw9eKS8grin68kNLIZEfN7+IWOnI6sTcN4XW/VJrYlAMURdyCO0MVnf6DJlxLfLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M7gti9qBhTEivEmMxYMCdpKeleCNg5ffZtlMmXsPjXE=;
	b=W/ttHGOLLfNKjwwqVpO2rL0/y5T0ATSRXtyJPydG6t1EOUq3tEXXXHoGkTJmWmzJWBty
	 akj4uBI873DMxORoqLY0EFASGGcbbkpNsBF9HJH1izqxF/cwHOHxZWvOZzOZR9fpwG+0v
	 SRE3TIyfyfVJHIDdE7vxiTE0oinDLZTUSEjNJfxj0BZN1XEVqt+yb7u0JDRqjD3UiX/jT
	 8CPD4CIPgug20sJMGPDMg09nWHgg0Pr15kqfIbY8CLpyjS8FwNzCFYI1BX2O8hFGvvHLg
	 vOBquzuY1ZKOy8y/++GBnxJHPuUrvuWYRs2JzhRlzgrns/iz6sQMUtHctP0k1ep7sww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bqjo7+hr;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C68606A31D
	for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 06:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72C68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bqjo7+hr
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so1055214a91.1
        for <linux-watchdog@vger.kernel.org>; Wed, 09 Dec 2026 22:18:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796883504; x=1797488304; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M7gti9qBhTEivEmMxYMCdpKeleCNg5ffZtlMmXsPjXE=;
        b=Bqjo7+hrL4vM1vcUYsKNBpWYs4S5Lb6yyhM+/enaPH9+ISRsEqtUINzB+iIGTJoI6u
         X0WHBEDWnJ4iPozghZoTThhNvHu5FaxceIDGYxlRHXetMAWdUlRLXqKAvZC3I1O46vgJ
         0zYzYkSa5H0/keJghd3GWI7fbryfJywpzcpFE4Av74CCOAMbScB+6Habj3XPdJaHtGBG
         E+k+k+JsyPCLmi3t5RYLO7RU3vXUdSMXTLCtD5MM6im4KVOTdOteBEAb9+uj7OOlAnco
         Ks95ArfUvyFr/kqjo73GE7u42RmspX/fVDgH2m7IyeVpPGhclUi5imazhGgF9qmdWk0B
         GTeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796883504; x=1797488304;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M7gti9qBhTEivEmMxYMCdpKeleCNg5ffZtlMmXsPjXE=;
        b=pZnL06FMkIx+GQ/aniuPfO6+crAOiZEcgOh9VSIDocAUfGjGhNLwDlJaSUQGS5/UHf
         wxJVXM/0j2k40ElvMeDZ1QeyzQV9SIHi3h5t3siej85q1wwmE3D9qR2o6YgL2Qfh+odf
         gPeNs3yvmGSfwhKZ2mRXSRFHPvfxY9HfnkDqag4UsXFDldMIbcDGcIUPJYvDbdtskIjF
         IJI7MXGJ2lJZqvPLIEcK80yST/U9vwxqedXXIvCVPGkJNiJLGGZ49apZfuOC3OfwDDsy
         7RepRess24clnPa3huBgvJbGUhc9SuU8JJ1ngZnc0VOGuy0kTOnaWIObleRWLbNLi4cR
         xZfg==
X-Gm-Message-State: AB4q+uGPh89XUwSXuER3bxjIi80AA/p8zMH/G6oGhbYyPcA8nF5PEW5S
	E+gbwnQwb0CzTcC89xgGgMellwu4LSbvh43ZpKbczeVJVr1Liy8Hl3hx
X-Gm-Gg: AZFdTZeDuj/qJSCmyBNXouzo9K31Vel0Y9Dav5SGqHssHDB6klaX2pkmugHp1BtrrM6
	hCPlO6h3DsYh103VtieN9laDyPBcy5I+SYpmpk343xYKiCCYmmPkHohYtDjjSWppYwLuvDr+qo7
	5mP8/gQ4o4bAfQ6ZafqM37IUgFK8QfNHbwUUt+faOt6owHkShIDLvFdFuoZ/nExSHN+iJuNnbLI
	nJ/gagLEIGLOYymtgFfsPA5/4VxfsKpgZ2aGKYxy9LZRDbB+Rxf8EqtqE0lTMA+SE7RdOeytRN3
	TFGUC8UV5lG/loIM9xN2J1gsY8qx/HLAFSRfyHwZCy3CvFhVTc3ia2y4GnoWAhVtWfqirQdnizy
	teK9aJK8h7gQlx/9GK7nRsMIgvqYoRQiMnCgXMVZ0OK+3kuH4yblWkt0NCVWURHYp01CHB9kdFh
	XZFzT7NvvrmJY0qQf8QGf+oc+xD2mnWRpFH/+87K7f97yKo8zgMaGgYWtl4BIGvTOiDYAtWrEEB
	BQg6QNFGVLrY+GCPdIUDBEmagMS9rLNzMs7wBUAWBKXUqINjvBxWS8Exq6ecw3yojPbV+cnJJiy
	k3/CRcPIeldJ4TEQymzYLxxbE3c89LL9uZ7jj+OnPfw8BJUX2ByDJ7ZWXN0stg+ECV+SPigc4wM
	QxKVK/dlnz3JARvSdLwQwxP0W8IfNltmPQ+EzxZ8JMhbt2sgBckc+UJcxI1mwA2P1fXqz1vpKHs
	ZhUg==
X-Received: by 2002:a17:90b:2884:b0:3b4:f260:72d8 with SMTP id 98e67ed59e1d1-3b86f4f3757mr4881667a91.58.1796883503689;
        Wed, 09 Dec 2026 22:18:23 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f7155sm1247124a91.0.2026.12.09.22.18.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:18:23 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org
Subject: [PATCH v4 1/2] watchdog: ath79_wdt: depend on OF and allow COMPILE_TEST
Date: Wed,  9 Dec 2026 22:18:17 -0800
Message-ID: <20261210061818.306060-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210061818.306060-1-rosenp@gmail.com>
References: <20261210061818.306060-1-rosenp@gmail.com>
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

Allow COMPILE_TEST on all architectures, not just ARM.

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

