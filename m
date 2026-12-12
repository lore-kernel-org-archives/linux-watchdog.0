Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797068947;
	b=1Xk2RH6Q7+a9xNG3wtIXdocOVnovOdasQ1DSthTkEYzfZccGpK2S2QX8DDsKhWAO9FW+
	 W9b/EGfnHLz/96ofFaeRkFcGEHTzDji1Y8wGtkiG5muRVss7j+NwjBSROiQifHUflBZo6
	 HE4gH/aewC8RQkS88+ZyFcMzlRFnQa/STwfXGaDEOjjj0UeH5rY1AHKP6wYye00epqYJs
	 74qHi5IqBJRGBMaV6wwMAc83tAYRf9SvCtsOS3Lb16xguj3MziRwTfuom6TJ1bGoMryHE
	 dfzmbtnRfZH5bzU0F+WUw27yg0ogExY68H+VsFn9LZxA5yGlle8vFyH96im2jxCdtXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ujjKZKdG31Jh+HVWeKxGvSSO8YRFrTQuSw50jh5bVPc=;
	b=lJOXXjFRLF7n4uGVGqqsrsiaMgD5wRAyYgi4bwmjCuKOEDaZHbE9FUa5EiAVeYguMytn
	 x9dejp7mAYmPbqAIj9N0UGxHMp4C4a/8N4QjHbmSgLt0XGPE7sNCpII23sAASun13JkW2
	 hPFFJxigIv8AGvAt+PCRPtarl7+onl/Mvqk+7s4Q0R2cfZuCqqWyw1JLvtZQWZZJYLQUe
	 1yBzCe8xnkqmYl7rGRIVYrMqlI+ObuN8nglWps51iPG7aXcbg8SX4Zs2IEHAMWT6Y/URL
	 HI68qnts+5x3zQFCz2/6QFXYbdaH94bNWgXpEdKZ90IBezzdGZApnaBJOKX26tjTR4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sW4AbkoK;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A1FA606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 09:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A1FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sW4AbkoK
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso978883a91.3
        for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 01:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797068946; x=1797673746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ujjKZKdG31Jh+HVWeKxGvSSO8YRFrTQuSw50jh5bVPc=;
        b=sW4AbkoK25p46tBHYefpAh9ZubMZkohh+AKInTeZdpU4Ib8CDx95rOKlepfbaTAha6
         K65VwHhAG43dPuxpo84SFUR7+lXVRvu5qUbn9J1w1z4SdUnIRwnWowuyH8RGrdE4Vf7u
         dS+snax8nDqtrhZ2/XqKjPGW390ZwaPPFyVzW8A+jZ+4OWrSK75xxPbsiIS/WMZ9A2Eb
         +naIygmWF3dmAbXPvRy0d6KWkCo1G0AJ/jIz1KVmyLaROKkHJeq97fQKqjCijQBig5Yj
         65wVNgs05urExMHk2M0b7GCGMLG3qghLUY1abHUXLkAFYxVK1mdCwHfH2FImDXT6gIAc
         LAKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797068946; x=1797673746;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ujjKZKdG31Jh+HVWeKxGvSSO8YRFrTQuSw50jh5bVPc=;
        b=1bloHVEx6Ie5y9tC+TJftMGYK4/OGEogWSWedDBupGfGeUu+cw91onxOprP2fxy7jz
         3JQOlTQ2MSXcbpWxss2XJcBQ51FLyQp9kgYReKib9Acsz8hrvXCDhdXViikiDjipevzn
         33fIK2USdrTMBN+fcCrhVO6SslnO0XEefIo65C/3YUH3RIDITUjCdc3Y9PYoVbBrtlIL
         ruRpRLThSLLHB4Ue+DgHmdInS8+UjIAJWX4I1entqD0BttLDKQ+yR275OuPhXE3NQTqa
         HPFnRmxqgIxWww5/koNmgMHDbsSQsu14jY96FzoBS9NOdbul/b9cU4lwQTf0s8GmZ5Tx
         Ah1A==
X-Forwarded-Encrypted: i=1; AL+hErGI4ATJDquvtBTEALs2ubyd9l1IxlIdKICsP6/m69oRnHRaszIvDWTk4UX7brSYUBL6PlRTlEv9U8/1w1KNZA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHyXok0hcP24MJwTLR9w4DaxKkNGVVknAUT6Me32ZQdNQ7dadoO
	BhWxKA2ipZPWgJ2VdQDM1Kk1r0BQ0p4YxTxYZcxHv1uzVaKENC5cFivc
X-Gm-Gg: AZFdTZcHxGJGLSVXtIW9LLEUyzs19pIOY7Vv7jDnm4hBZX2sFwws8qaR7G9yksULb4c
	Ao6MbBKarrqp/YuwMAOfvsDjaXFMNlqMhol1jmEGlZoPzM2mJ5+xS/2Bu2NX/134vEBB2KsGCaI
	+bQmNfIagK3AppHeT5cVctzp3IjeesduvjcV4gZByZvOXcARlRiKn8EuZF0tXvJfK1JDD98alEy
	JKWfUdLvUjYzJZkQ6f2qX5LJ3s2TnnZOt1Y+gaadqlfc5WWERymGJQljxaPLkV2amCHV86AZqDE
	DYVjyU+cNxYf2tcK9KrwvezYvH3g5opXZFg8aca9JAzrPkgDOrtjiOsTyYX4mSi0x1v1NtFKGPX
	aFH0/I4KbpYJEi46QIVoudrxZHs8A8b04yR2gBqSp2/uFwXybaUfEF4Qvy95fDpBHasrhO/MWdM
	4zZWq0HemIoLLr8OEnYQJ0UJNQ0gAKSLsKC7GkJlqmn5M3Ekpx8VKGG8iYZfckfKBnh0+LRZC5g
	1wUy4T1vKrm62TJh67KIQ1tk9DojoFuctebozDmXK3hfjneRz/R07JWn/npCFs9fYF/wSYQ3Rv2
	7DzyLIuZt3wMibaFT6sAI6mXYib8tiFXJKFPcUaebw+G13I3UIOkFsS5aIffY+pwmr+VxaQjBQl
	Jp/ikEuIprmptVPXjmDJxjYnto7RS0k7c0cVy4PX9WIHqTFrDIlZ22aMzi9YDGByp3pUfjMipJz
	I1XLGhsTmK45QwGsc2qXtG2OsK7hS9Bl7aclzJDxAg7E0sZvJBQ0benPlc7gaX
X-Received: by 2002:a17:90b:2d4b:b0:3b0:96b4:ceb7 with SMTP id 98e67ed59e1d1-3b8e0429327mr965842a91.8.1797068946265;
        Sat, 12 Dec 2026 01:49:06 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf53dba0sm7636075a91.16.2026.12.12.01.49.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:49:05 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Kumar Gala <galak@kernel.crashing.org>,
	Timur Tabi <timur@freescale.com>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v4 6/6] watchdog: booke_wdt: clean up stale comments and messages
Date: Sat, 12 Dec 2026 01:48:45 -0800
Message-ID: <20261212094845.605218-7-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212094845.605218-1-rosenp@gmail.com>
References: <20261212094845.605218-1-rosenp@gmail.com>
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
index a02527f811dc..883b23a8f4a1 100644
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
 /*
  * The driver builds for e500 and for 44x/47x only. TCR[WRC] cannot be
  * cleared once it is set, so the watchdog can only be stopped by setting a
@@ -305,7 +303,6 @@ static int __init booke_wdt_init(void)
 	unsigned long running = 0;
 	int ret = 0;
 
-	pr_info("powerpc book-e watchdog driver loaded\n");
 	booke_wdt_info.firmware_version = cur_cpu_spec->pvr_value;
 
 	/*
@@ -353,6 +350,5 @@ static int __init booke_wdt_init(void)
 module_init(booke_wdt_init);
 module_exit(booke_wdt_exit);
 
-MODULE_ALIAS("booke_wdt");
 MODULE_DESCRIPTION("PowerPC Book-E watchdog driver");
 MODULE_LICENSE("GPL");
-- 
2.56.1

