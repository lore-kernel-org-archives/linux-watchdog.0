Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046446;
	b=sH5xBrcvOOcEavv5m8uVN+r//QGiKhdBVYHd2MiahbnOdo0HkzzSShPUMzU25wJ1gCcA
	 s0Ma79en9oBuNgVvKFOVGTJoQmk2NdMbz8cVjlYAMZ8L855L4EkHmdZP9k/2sl/snQwu7
	 7CeDJkeCDr2khugBGiwvX8ydQrMY3dsh026Ax75lIs3y4wSBHG9gDBJsqjFIbifvyuj/I
	 8wOYFBPxVTxZ/7qjWNENsOQtqDxdh+GVVOGJUgpnb8VvbwK3OcTHlUSNQxQoqgvoURrJL
	 QsvowZ0xl46CDNixCu4ruA/5DjPE2zT9kqWB3BZkkCmOVAEaII07rk69fgWee0rq0sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RjeINVhEjf7Vz1/as+yp9Uq8TE4K/G8iJ/Phr+FAyoA=;
	b=mZs1a2Ie9cf0XpLsQ/RtaM7AKX1cRlI0YKUVqRHSC+qbHQjPGyzqjfEPI2FfDMCSVuAF
	 utjmgg/TUqw06Afq1PnW4VVfUNYYt9D/xufRGa0UdGntQRtIw35BzNqWUEJTDFHLPD8UP
	 P1EdHLGl717fJqUASsWKv4tVmkxOa9C9Mn7fMQ6QtKne/hp2oF0PWTMUIGBGLF8H2wVjd
	 Izi4jcYOnZzvDcfWqL131+Yb8RbXAFEf3D97ehAs9g5RCtIBJJBXLHWbQGVxKVgJ+PNjL
	 GmQyTnfQA66+0BHzKvTluWmHGkUauhmTiej2UdVT3W5kJyriaxdDfIhCCo6Qv4pu0jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fYeK2HP5;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 892B0606A31D
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 03:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 892B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fYeK2HP5
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0621eec70so15159525ad.2
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 19:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046446; x=1797651246; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RjeINVhEjf7Vz1/as+yp9Uq8TE4K/G8iJ/Phr+FAyoA=;
        b=fYeK2HP5Y4eqEqHyYzMIMC7OwcUTLpJAXRCbs7qXG7qZkifmpNBtw09U93654XH4+6
         silfEZHqSZTlMN/18Zz/XC+1oAqnv4EBIda1SOeP9ed+VeieQL1opuRXuk76+H/tAHB1
         8iOQ1Ig47298LVD4e8/SkDJT9NJl4SvXQ0ZL2C7MSUaY3X3EX3SbVirVweZsnyrq4RxM
         pImTN/UKdsIYi1dhxvqbbEKfHSdA98tUNH//3IuHQpjdZBg/BQDq3Hy6D/u12K/sXekX
         L2S07pTkL/z6qwN/CaJDXrK/otKMMo3SzX7gg5ru6FZGLjilVSog5NcwQYgCYlJvgp5f
         ZcPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046446; x=1797651246;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RjeINVhEjf7Vz1/as+yp9Uq8TE4K/G8iJ/Phr+FAyoA=;
        b=nL8aZztvs3+JVqlrrvuIcJaUAPO7iYRe78pm7RoO3XQ3DBw2aK+I7apG/ud6LyO6WL
         HEFBYsF6a8fbSkM52t7t+SggiHHcHJ66IXhPLoVQ0XjDqA5cMPtT/FedMGgPnIbgMik4
         OuwjJk/Y+c7+tLMYukGXM3DG93/IDGL/7AfJQfP6y34Mcxb95kHEGemxuss7Pn/LuJ6+
         WLNNlXln0HYoub4VfHTTnWDAJ1fZ7mQfzgrpezt7xhsS9JqPWDvXBvYjkcfRHNsBgZcP
         eh0t5qwM2C76C2YTrRQBYzFWzqjkqnQT1ZwecIzCMUFZ6ixg07I+zEsR4zFt7OJyIK0m
         kNbw==
X-Forwarded-Encrypted: i=1; AL+hErFOKydErpQn/8yT9rMfcgODXqUcM2aITnHCbByce096zbs7pmAuydj7+KHMymCT/PsfUjdqjOWSpzf7e60rMw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFOsHsxG9HtsqPJNClE9XPeuS21wjT5K7aErq9WZV5mzqWPBTX6
	vyhk8I5qMrdqJF56O3sK4zV2Ol9Lje6PX2bHwfY/Y3x8Vauh8m3L/A5F
X-Gm-Gg: AZFdTZeSJacs70hPRElyaZS2bTpuzp19vRfgBLaBo+qgocMJ2LDR65WJJmkmV57u0+Y
	ZUgPt825UWb2WZUORNEu8Ivx39QksWMZG2U2HbKLdvAoLJ6WAkikHkJ6QwOCwwm7o2WrBDeztJ1
	QzDYdpm1ZrRqcHMccT+4dFQ9pgR1YqDPGN/ucqzhXU0wdBWDLFwje+N44DWhhWRDm5xegmboUDr
	EoN1FaZCu7+k9I6ru75pRDboQ8soeutoPghtvP0DMcpeJgt06AR9lfxM+akIig42qB4T7qxxD35
	+49e3csEJWGvZ3TfcgQGCBk34xp9r9qzCwEj0lJOUr/MAqR/4kEyZUT1sbqtG1aREWSimgeJLja
	W3C1ckQy2ajZIv+urZVGzFBN9WWdxbTeX0ChGaQESKtRCU33J/I5/qPnUHc2UYQXQo5sjlbBxiW
	3uN3302ICHyIdo97otRCDnmYygELsl+90MYjuT7ZFOWUEbMPOznWX2JFlmnwzjXgnFwJWosGFTn
	zwKVdRzzII13RyYOSJCKMF4zy/dCtgI5bUP9S8+LKs+87nTqigUOibSdesFrTZQfn3wOCHMCiZb
	e/mOIoIsyNRfGk8V9yNOtHSZByk+eZC14jT7WwPdXkBz52AYBpfnjNUA6MFZV8yF8+rl+/WrhKz
	yygpZvuIxqG4KT2exSNsYpkY5ZvF1PSQCbP7/j1PVwjPwVKPcw3q37LiQ+eZCPqG1DI6B3GeWSF
	Y4+/qrIzstZp/gLNTgHq3A97sFLR3Ap5rRwO67OE9Q999s4Otd05QY9tWxE+U=
X-Received: by 2002:a17:902:d546:b0:2f1:a390:dec with SMTP id d9443c01a7336-2f49f598493mr5076065ad.62.1797046445692;
        Fri, 11 Dec 2026 19:34:05 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d99247bsm29707945ad.40.2026.12.11.19.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:34:04 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v2 6/6] watchdog: booke_wdt: clean up stale comments and messages
Date: Fri, 11 Dec 2026 19:33:46 -0800
Message-ID: <20261212033346.1029423-7-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212033346.1029423-1-rosenp@gmail.com>
References: <20261212033346.1029423-1-rosenp@gmail.com>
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

The comment at the top refers to wdt and wdt_period kernel parameters,
which do not exist anymore, and so does the Kconfig help of the default
period. The period values on 4xx are not explained anywhere.

Describe the booke_wdt_enabled and booke_wdt_period parameters and the
4xx periods, drop the outdated maintainer line, the "driver loaded"
message and the MODULE_ALIAS() that matches the module name.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/Kconfig     |  6 ++++--
 drivers/watchdog/booke_wdt.c | 16 ++++++----------
 2 files changed, 10 insertions(+), 12 deletions(-)

diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
index f72a11b407d5..b4d1bf401292 100644
--- a/drivers/watchdog/Kconfig
+++ b/drivers/watchdog/Kconfig
@@ -2130,9 +2130,11 @@ config BOOKE_WDT_DEFAULT_TIMEOUT
 	  position represented by this number transitions from zero to one.
 
 	  For Freescale Book-E processors, this is a number between 1 and 63.
-	  For other Book-E processors, this is a number between 0 and 3.
+	  For 4xx processors, this is the TCR[WP] value between 0 and 3, a
+	  period of 2^(21 + 4 * value) time base clocks.
 
-	  The value can be overridden by the wdt_period command-line parameter.
+	  The value can be overridden by the booke_wdt.booke_wdt_period
+	  parameter.
 
 config MEN_A21_WDT
 	tristate "MEN A21 VME CPU Carrier Board Watchdog Timer"
diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index f51861e68d1b..e8b95025a661 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -3,7 +3,6 @@
  * Watchdog timer for PowerPC Book-E systems
  *
  * Author: Matthew McClintock
- * Maintainer: Kumar Gala <galak@kernel.crashing.org>
  *
  * Copyright 2005, 2008, 2010-2011 Freescale Semiconductor Inc.
  */
@@ -20,15 +19,14 @@
 #include <asm/time.h>
 #include <asm/div64.h>
 
-/* If the kernel parameter wdt=1, the watchdog will be enabled at boot.
- * Also, the wdt_period sets the watchdog timer period timeout.
- * For E500 cpus the wdt_period sets which bit changing from 0->1 will
- * trigger a watchdog timeout. This watchdog timeout will occur 3 times, the
- * first time nothing will happen, the second time a watchdog exception will
- * occur, and the final time the board will reset.
+/*
+ * booke_wdt.booke_wdt_enabled=1 starts the watchdog at boot, and
+ * booke_wdt.booke_wdt_period selects its period: the time base bit whose
+ * change from 0 to 1 is a watchdog event on e500, the TCR[WP] value on 4xx.
+ * The first event after a ping does nothing, the second one raises a
+ * watchdog exception, and the third one resets the board.
  */
 
-
 #ifdef	CONFIG_PPC_E500
 #define WDTP(x)		((((x)&0x3)<<30)|(((x)&0x3c)<<15))
 #define WDTP_MASK	(WDTP(0x3f))
@@ -315,7 +313,6 @@ static int __init booke_wdt_init(void)
 	unsigned long running = 0;
 	int ret = 0;
 
-	pr_info("powerpc book-e watchdog driver loaded\n");
 	booke_wdt_info.firmware_version = cur_cpu_spec->pvr_value;
 
 	/*
@@ -365,6 +362,5 @@ static int __init booke_wdt_init(void)
 module_init(booke_wdt_init);
 module_exit(booke_wdt_exit);
 
-MODULE_ALIAS("booke_wdt");
 MODULE_DESCRIPTION("PowerPC Book-E watchdog driver");
 MODULE_LICENSE("GPL");
-- 
2.56.1

