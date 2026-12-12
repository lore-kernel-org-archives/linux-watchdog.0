Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041233;
	b=XlpG4prvO8c5m/o+LEGo8WNr7fGEkHXytKkvp2eXdyGZ/PrSSs/xY6ePnGBWo1dZAlqE
	 WGpY4ERuu5gCRMiCfjn4dAc+IXKKhthkI8lNUzskAtAFOZrXQG0OhbcM5l3TgdUp09qGE
	 BM+TRCM7zWJLTaO0BG4sm9RaZPogn4PgzCMeazxuf0yhetnA55ynotTZgOTtdNLVrpzwT
	 XFUcbMjrfuyBCsuwJQ6IOZ1OBfAhsF/AodHJqB4MUXmqFsLeUddtWEeV7XvdydAdK8FBK
	 A/Sa0AIwdoLZmnx+SKHZD2mpSfb//dk2NBmL4g5RyGTvnJsMXyp9tpUyb08uX/hh2ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QrxTGF4lgh9HIR9FdKbo1CsVvhWdU3+AjQKSADaQ9zw=;
	b=OdYtFeo+t8QCiL94KgGpLO1YKe4314PCvvcXdBSnV0GhRTnP20xYwNfk1NbA2wgFMsAq
	 kw3ATXylyqnkSw2iTJKx44vAcdXCZM/fX+fFpebNAYLFmZgBpKpcbqhHAGyzoM7nDM4Pl
	 T6TI6JpaIYpWYAxOC1HbpXbCeEw9K5txX84tPXmy71ELvlcOcTajABPa4tWNeM5eErf0U
	 DkIdHeTmL+DfI77Xwnr6HBuGFi+s8eaT0bs+k4LZkxx68orC0zsZ/sOgSVU3LCX4Znca7
	 HG2DiIStOAL4qy+d/aJcDKoVKNFXA/NHce2Cqq+0UZD6KTeolb7HyfmtKChWT5idBPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rH1bG6Gv;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B8A606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 02:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67B8A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rH1bG6Gv
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0213202fdso9385295ad.3
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 18:07:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797041233; x=1797646033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QrxTGF4lgh9HIR9FdKbo1CsVvhWdU3+AjQKSADaQ9zw=;
        b=rH1bG6GvmZgT68IGew4fTfGTCLE6QU2UpKw0wuInmu+fJhxhckcjQoc5x9C3bizsla
         u6nuYEiaHiilUw+5P7Q9WBn5Vbc8Wq0Bfi2N3jBTw4TzPtXlgn9pEgGevulWHce7nItr
         3vtxV/f2aa0Xg3jBmBfNBIWEURUgf4cDB58ll312cYL4sxTDoh06138yS1Pm237pa+yu
         4Sgj00GPIjCs3A7gOT+x3nvkvo9cw6R0NjNIDlWcFKeA3UTE0H1l6Yey8e7K/YpMglwN
         oQeqlnF25xWWVSSIIIggaZi9FW95qOTFNuWDJrYd8e1Tr+sfwJ6RS4/DbuREqZcrkyib
         4sLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797041233; x=1797646033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QrxTGF4lgh9HIR9FdKbo1CsVvhWdU3+AjQKSADaQ9zw=;
        b=A4+FLww1wPeLE6Tj3X4Wqk7wmGU9J0fxMcOhSHaMk4ht756pHZSH7omNtLqU659xy2
         X5/inRvEyeJH0himu/FLr3vkzfe+oFhUa2hSXryDnRi+eDOyrlKAPqCMBORKBZ9HhNdc
         hH5cc5C/s+rCAyqP3ZC57S0IdCAfbu1W11yLwBTvJIFwrQiAETnJjrQ6fvySnvCMRSQo
         nGp6Mu3r4iGzBNLVGTmkHZ5N8L9cWz5hOmcx/PHTnwTBEOuvm0bt+oj1eynhy+Wqksxo
         QT4aT7M4uClZAw4edAlgs3sm3Pd7m9odAYYgGsOtWZXxK+4TFwQOmgFL3GbVEq88wq7a
         YO6g==
X-Gm-Message-State: AB4q+uH/Z12W2RGFGZefk86HYjLw4wkKUS3hdOm/uhB9AA6DwHB6IS8y
	rGQOI5mXBN/5A8Bl3p1RGwzyhOZ4cpsTRN1Tc4exJjC/zBk/cCy/TCNa
X-Gm-Gg: AZFdTZcjg+MwSHFUcWxjIl77lMJngPGhCXoSSCJ77Jf8tGBTd7a/s7IS1DMvkXDsOif
	NCgLg5AIw85934k2eyYL6WLuuwKVa0Zdr1qKStb7HCv3uFmBY6Fk3XwXo9kyfIGr0kB0y9ZdhOI
	6cKujlptZszCYRTM2x6ZVMMGIcpaIjX9kRXFyDfneAi8hnjuUtQJbtZHNf4jfmV8D8FkeylsOxN
	DSB50mzWJ0p3Gy6Kcs+VsDhvcpG+Y1/CC8V3/QNesb1/4KDLex0TJvr9XFOYjQXvz3si+0HtQUQ
	DPviBI/ijaB7LbPLNW1eeAhTV6VrQafmou8iRZAZO553gwHjWm1A1oA8dnHmzgOfHau4ROUkr7R
	HZT+C602JvBWyeyttQcFwd1hnDqv4oHsW+XC43+qdCK9MiAMbdPon8q51L68EWVvwYIR93dCELD
	IhlU5837eFBVoR4rjhXG36NFGNjReVmw0sRa8opjv/jineWhUUyc/6ISD7v0PDdlOyPFBuuc++O
	ycGIDlB2WsEe5kzCDgCD0nHNpFIbGpvbHQE9KekEJWwTyY0+efSfKjEwkP67iwar7rFUtJ2MqEL
	EoJtFaPihmVQtYcs5/q+SVEBYhQZTAboglN8DKuiVQRdRqXmOPhDr0KYi5YgD6b6K/e22DPdCuv
	unaQmVhEzu7kvzII1e4jvTae1TLS9Mk40f4aH7T/V7g0S7R10QlDdEWItP5r7Hmx8LgFA7BptxU
	gs3B8cYF3t4iGKpDMThLNrJ352nmlDQW3LytFQS/LuS1l6nbLZlPWl7d/QBLY=
X-Received: by 2002:a17:903:1447:b0:2f1:9311:2da6 with SMTP id d9443c01a7336-2f49f5f74e1mr3210925ad.59.1797041232637;
        Fri, 11 Dec 2026 18:07:12 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9760e5sm28989415ad.12.2026.12.11.18.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:07:12 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Kumar Gala <galak@kernel.crashing.org>,
	Timur Tabi <timur@freescale.com>
Cc: linux-watchdog@vger.kernel.org
Subject: [PATCH v1 5/5] watchdog: booke_wdt: clean up stale comments and messages
Date: Fri, 11 Dec 2026 18:06:52 -0800
Message-ID: <20261212020652.777628-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212020652.777628-1-rosenp@gmail.com>
References: <20261212020652.777628-1-rosenp@gmail.com>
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
index 7e2aba4d0945..11f7b0ad5cfe 100644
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
@@ -264,7 +262,6 @@ static int __init booke_wdt_init(void)
 {
 	int ret = 0;
 
-	pr_info("powerpc book-e watchdog driver loaded\n");
 	booke_wdt_info.firmware_version = cur_cpu_spec->pvr_value;
 
 	/*
@@ -308,6 +305,5 @@ static int __init booke_wdt_init(void)
 module_init(booke_wdt_init);
 module_exit(booke_wdt_exit);
 
-MODULE_ALIAS("booke_wdt");
 MODULE_DESCRIPTION("PowerPC Book-E watchdog driver");
 MODULE_LICENSE("GPL");
-- 
2.56.1

