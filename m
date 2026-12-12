Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050690;
	b=jeu6WZ+JrzGGsoXW8FoF2gNmNJmWYAHi+brmNEbuk96HxIUtEv93wa/iDx2bN2PmXMF4
	 Fw92sw52btUhJxbMQ95dEzIeWXv3X3LIbrd6JklvfihXWYh3J/Am+AC8oWwjnlcnmMBBD
	 mBJ45RO5b2lX3Kz8v7kCebCIWLo6g6CfcaZxyDdt0QHGqKjDa4diIzMpKCgF7tIWEc7nQ
	 A4GKf3GJz1pa/yNe8kC9dcXXprank7gGf5x+ehLV8yI5Qjg1E/kJ/xhBOxL2Iwv5MlZN6
	 p+h38USjhqGzE9jeiB8v41brMLvLLs9o+X84hjXXi4nMornSa3iMyxDBkj2ya/KAHlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wamIReuqnhLM/BdM6ph8qDE76y7T7bUlKGWHFGbHV2Y=;
	b=ktdIyN//TgcprKgN83gTtIAqZPbFgPrejdEdoW3pfn9ITw//u1YGH4YAOTlLGVWYP0Vl
	 yx83yq86lATTQTAsWhE85eZqqFkzlWJZt3g8mT+rmUwLSAy3uC21eMnGWodE0CPCoTt5s
	 gBEK/yU8bQVhQTYT9vXBNvg7axPKwDON0qCM497q+6fB0qJim+1KP7+syRvTJ8H0OTHJb
	 e9XRcanEPHxvFT9TvDXbG8zjHi1896uGVJdJBv+jQhY7aKXe0blSuwN7G1PoF9AZcAZjm
	 CaCui7i9nWAdus/cjh/gknC5AGHQHrqjFjs/D+tVqlaO6MGFQDbTwtimz8dsgu8K/TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wEj9cRHb;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FACD606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 04:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FACD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wEj9cRHb
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f9938cso1152908c88.1
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 20:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797050689; x=1797655489; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wamIReuqnhLM/BdM6ph8qDE76y7T7bUlKGWHFGbHV2Y=;
        b=wEj9cRHbaQ8XYMAuVfoJLyTziCb4oqi744kK4Ny6PREiTe6EkaOimZYIx2FcWxb24u
         LAIRLkvd6Dh9foLUTSj8SN5ztzeu3vQtEL+w3ib6VP/HCFe/ygCPeGH8FXF3JW2kvN0b
         A5QZ8ygF6prynzzV08mpAlNyUOZxfO/Bt9fcNAnZXRWkxpRncogx4ZzSDMa557fs6hAg
         oiGJkrH5M6VkaBbz9XoYQP3H0fboimX1l2WWWHGKhGfILbZN1+UsPrpFfpZCyPnKt65f
         a4aCbqJ0GSPuSSdxHhP4uswih/U3/NAi9uq98T+LQStDrNQV1LRd9bUuNOZytUg8Z6ma
         l7cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797050689; x=1797655489;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wamIReuqnhLM/BdM6ph8qDE76y7T7bUlKGWHFGbHV2Y=;
        b=QJ9eAfwrmnSE++vKD+nysrz7IsAfXTX2x7XnQgb16XiBkKV7zWjICBQtcfAT9Hg8mf
         b9ijbLb9ONAdF2Jk7Cli6M57sz+wyC55KNEyjhaNw4Moa6thOg7QWuORgXyFT7K3KzGX
         3ygX97GS9te7UMJzrtC6oiU3ANm1OSlD15kDb0A8JtKXE08smsMrkUkR75AgNmCOyaVo
         ioXIeBf9xci0aCUS187t+bt9thiq+S5o4rNks6TK+4Gq6MfFAkGzsA0PqVn5NVXNmUya
         QvUFI8setZaItKdU0C+j0RadwSxwEHLV6eE4Y/KlnPGLis1NrlSX0Cz4CvLNxPoeshcS
         JUpQ==
X-Forwarded-Encrypted: i=1; AL+hErFaUn2uuzCj7x/t6bE8kMUvvU01RefR5HJ9SvELnpOHyRc4NtyGW2xBDT9a6wLiHB4roGSoiNduBvKhAimIkw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+NddxWah6txkH14w2iImFtL+wNFMR26iTkIVNHDqvEHa9a8ucZ
	F0H5PNAETA5S4OTqY8KBANWIGSmh56jIMHFbnWeU2muHaYGqgtoZFUuj
X-Gm-Gg: AZFdTZcII/Livjzi476LJlbqSV9VelABCnFd0s3ihq0FClzcTZiLgQKSYU4DLPU0pAe
	ItxuZD2SAXxcBKG5PWQ9wVf+tkIzntfRO75gSGdChRdm0j23IFcDdIzg5ywiwt8DGYyNV9dj3dR
	n+NwGg2W31OKyD6H/Yq9sVSPTEmBeyLr3Mjg0gQec8JnqRa3A645MAIl1DZohCz4lAhHRXzctoK
	n33z9pqcPcD6R8G2AZgJPyUNRIC3sCpR01tH48oxAioumSf9EsN3oHN+yYUjBQjEv7b4c5v8o3j
	tNV4UKBH+PZOi/lKirfvIBq3K41DLpCHzlQEuKT0sTXv3qxEOekW0BzrRytU+6SkuWEh760Mjze
	xQy7U63vFSjOvSOc2UHQTvsUxDpAF+u1kLSbSVXMxHjeVp/7hAePB5frL2xsnGoSDHjJcKTKFAU
	cE58qGKjWNLqpibB2cl63yK3NjsCUI6nG/t8xO6csACenFElDaSxa0xGdIqAGbjGp7SuS8y9N3t
	pFWSiA9/1vaB7iVwd5DpqKjYM38bDV21Y6LQSTPsKtrb5Z9Hiikxr56t+gCpjFdfc0gBsd7GJpv
	fWp2wA4Dh9PBmHjkrTRdmzt5ZX4VerVVmc5z9BPy8lPZ1q5vT7RCzdfYyB3MT8xPsjzzwpB9Eei
	h1XbWERVKLhrbhR5cBqAFxYowu5JkZ3v+UTkLWUDqg64YvfF+Q2LkMk9WCuLD1Sx/A5+plYJETu
	fnR5Ek1d9+3+v9aQJUOSpevDBa0YuHRUT7f2sB66JZoNUxM0ACpYaPW4KPK68=
X-Received: by 2002:a05:7022:b1e1:20b0:1b5:330f:6232 with SMTP id a92af1059eb24-1b621b2ddcfmr558196c88.12.1797050689278;
        Fri, 11 Dec 2026 20:44:49 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622160283sm2367987c88.14.2026.12.11.20.44.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:44:48 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v3 6/6] watchdog: booke_wdt: clean up stale comments and messages
Date: Fri, 11 Dec 2026 20:44:30 -0800
Message-ID: <20261212044430.1401390-7-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212044430.1401390-1-rosenp@gmail.com>
References: <20261212044430.1401390-1-rosenp@gmail.com>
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
index f12610b998ae..b1ee03d488f7 100644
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
@@ -19,15 +18,14 @@
 #include <asm/reg_booke.h>
 #include <asm/time.h>
 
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
@@ -297,7 +295,6 @@ static int __init booke_wdt_init(void)
 	unsigned long running = 0;
 	int ret = 0;
 
-	pr_info("powerpc book-e watchdog driver loaded\n");
 	booke_wdt_info.firmware_version = cur_cpu_spec->pvr_value;
 
 	/*
@@ -345,6 +342,5 @@ static int __init booke_wdt_init(void)
 module_init(booke_wdt_init);
 module_exit(booke_wdt_exit);
 
-MODULE_ALIAS("booke_wdt");
 MODULE_DESCRIPTION("PowerPC Book-E watchdog driver");
 MODULE_LICENSE("GPL");
-- 
2.56.1

