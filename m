Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041232;
	b=E+fmUns5YngaNXZ/9FXnKji/Jw2CAY/SgwFTdAtg62VtiVgim4r3VPyRfGNEQ8ECHqJb
	 yqcI0U15vEITCxkvXTKxXMCcvdRH7t2BpvHedGPJMfKUGcUTwLWhL0SNa7l/6UosZh0dz
	 7vPCjeFTkHcOQqufCozm/O19HrKQRAq5t252LfU5LvVj6cT5KDfW6/r6+rc+NYCct9fCC
	 cy1McquBXY3fZ59enBtIBKWZF1p+ho3BQDmdf2dXEIPX1FMvjyQQK3AAiMWnSfFB2X3sZ
	 Nzgg/yH+2vxbg8OKQGQmOq28OKnkWHS1YwtjUmOb7E5wFu1CfCO7T3LG3q2DFWNqYSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WSpNXzQ6bDe0RW0sybpzmd+egeg3mPsaZrifObJI5xs=;
	b=YHUHQLWrN6BGRNc3t6DdFJNLVkvnXFfwe9/VmJS7XTxLGVCHwvt1TeXwQpbZ1MSTHvlR
	 f9SKTw8oKiSqr5U/1JtYofiOqE5UXYgFZgc3aALZ9fH0xsx+9xvanH27al5ccErjl4ITU
	 rghrwSkQfqpfN75SYedDfGeyTyZofpIatP6xNzih2RYnb13FBnIdZV4OmyXjcgKuYkqFO
	 Wymq/UG2RAEt/5rchpru7RV3twfCvXCsisnD2d8awachvu1SeMqRQMJxQAWgkhgFwubGf
	 3skv7Y2+277PbwGHcG/NsxiHzs9MzuN+qmwW/Ff1Jmf30fzvtc919mcAAQ0CcStLBAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZdjyU0bo;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D123606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 02:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D123606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZdjyU0bo
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f037bc348dso12655245ad.0
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 18:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797041232; x=1797646032; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WSpNXzQ6bDe0RW0sybpzmd+egeg3mPsaZrifObJI5xs=;
        b=ZdjyU0bo8DMEREVLuAhv+e1goysUBlf6umLX1Q6ShcHA3IfZsbdrPVWecPyvQdM0oP
         HMuokwmdfKVDDW11dg03mQuBafEXlZ9f7B4Jtny4GOjfqTiqtu/Mu/G0VaLXCV8L+gtz
         YwouwW0uReQ5IBeWaXUU/l5HSymrM43Ot3Z4evZtuwakZjdR6X9c7w0mkkiZwQs/E4IN
         CkcVd9uh+U0Rpt8TkbRxckdQ6NO/nnTP5dDfdmlI+/aElFOirdt9vNzKdEAvk/Oou4Rj
         ixTuZntVqsBhyt2VjPUj+2Cmd8UWY97YdHX69/jvkmkO1TZfot1yj348eoyDfRnqPr+I
         eCrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797041232; x=1797646032;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WSpNXzQ6bDe0RW0sybpzmd+egeg3mPsaZrifObJI5xs=;
        b=v1iSoWRb82EkexXFMVctfbrfhw55+tTeapoXVsvDHja7iCmf2Kewr0joeEuMZLqX4H
         tkJ3qzCQ9jzARLAOaS2mnQlZwDHAWL9DgFxXw/1h0rRiEZY1gGzniR39jgtrw+FLfxeH
         T1gVV8rDV3BeXI/Wg1XcyOWCEAng+MAsPx0ctBbncU1ae1N9TQMgGrHAA4y+NWhGC6uH
         C8Tl3vhCY/GzNBRKARt6t8vRRdtVuUC897/H+R6dZPm1zuYY5+wLRI2hVKzzQZK5szX0
         2ahSbqNH3L8lb6jVhYexMPIojVjTZGgZR5usz3mo/iBbF05nkZVXLDA44Am/ISr1kVBv
         lRcA==
X-Gm-Message-State: AB4q+uHifvmy3NM1CwT4A6EbIWmAKJaqdOpm8niMpIXm0YWKXfdaaljG
	Vtpjd4UcQcM99lKQ9zayrsb8s8Yy3KMKk4pg/vzsk20oC09Tuzq7PZx57mcP5Q==
X-Gm-Gg: AZFdTZdZYwnCdLQWRQ7Shi2uKtysbtulnh0zJZCnZVB656Nee3zXn60gqqlcI+jDgbA
	eFixKYFNWrn5MnXBZtnPumH08eqXdcuLWq7eO1Qc1c2Yks3vpckrOorNfmiOTGW8uv9Sm7C1tA1
	gsexCtWn4W9uHOZUUaUCVJ3HfVtBwoHsVeiswfUuvtzVN21PS8QBt5GVziSaweATPcmQ9HZ7him
	L+uIuWFtAD2bjijp5auMcCSwi9jwvRtkMx7t5ZInRrEgf84p39lTsZTGHh67+uqcoMcd2oDGag+
	4bs7Eb51Q8sEwnULz9FEJ4rmr+7pPHWydp0KgoMY8heDgESOuD5U0eNaqCuytOCYWkt8sB9ownl
	991e2n6My5yATywPyxbBCXlrmPoSSOcpRsuFKB/Q+2ogaHZDxFJ/CSHutBXHWWy78K1f++oPhX8
	siwejWDGNPH2+3fO5nnbfPygdOkR4lMdpzzYBK+iWlDLelcrX+OUqUTacM2t6PO2VeXBiXhdtdZ
	nPI+ZbCjI6M2eluugJNPAJbidGPsz7l8A/gguWe0Z+s3hNeuQySUSRcZRcO/ubVwWwLW/5gIymy
	qJRmTjdIBaf/vGnftOQ1JACH5jTl3CYliGKNslSgYJXM7HUVN4YLzSc47GOwG+Z4UCe7G40edgS
	tIogHrzXcQw6iKnahGUyOK+Fwrnkb5pTUrKh0KMHMt+HrBC6qo9zVPG+S02kSTMCu0/VZ0QDDmh
	1MNTsKlZs5bSUE6J36EmUpT2nGbS2B9DFU4sGnVX2xzK37Qq6IWMu6bdqcCl0=
X-Received: by 2002:a17:902:f606:b0:2ef:e25e:e13c with SMTP id d9443c01a7336-2f49f388e06mr4532785ad.5.1797041231625;
        Fri, 11 Dec 2026 18:07:11 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9760e5sm28989415ad.12.2026.12.11.18.07.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:07:10 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Kumar Gala <galak@kernel.crashing.org>,
	Timur Tabi <timur@freescale.com>
Cc: linux-watchdog@vger.kernel.org
Subject: [PATCH v1 4/5] watchdog: booke_wdt: use seconds for the timeout on 4xx
Date: Fri, 11 Dec 2026 18:06:51 -0800
Message-ID: <20261212020652.777628-5-rosenp@gmail.com>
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

On 4xx the driver passes the timeout in seconds straight through as the
TCR[WP] period index, so the timeout is 1 to 3 "seconds". The 440 core
manuals (PPC440x5, 440x6, 440) define the periods as 2^21, 2^25, 2^29 and
2^33 time base clocks, and the board resets two to three periods after
the last ping. On a Meraki MX60 (APM82181, 800 MHz time base) the
measured periods match: 2.6 ms, 42 ms, 0.67 s and 10.7 s. A timeout of
"3" is really 21 to 32 seconds there, and userspace that asks for one or
two seconds gets a reset within 0.1 or 2 seconds. procd asks for 30
seconds, which fails with -EINVAL.

Convert between seconds and periods with the time base frequency, using
the shortest period that does not reset the board before the timeout.
Set max_hw_heartbeat_ms to the longest hardware timeout instead of a
maximum timeout, so the watchdog core handles longer timeouts. The
booke_wdt_period parameter still selects the initial period, except that
periods shorter than the one second minimum timeout are rounded up to
it. Check its range, as larger values now overflow the conversion
(period 0 already did on e500, so its Kconfig range now starts at 1).

The 47x cores use the same code, but I could not find their TCR[WP]
definition, so the 47x periods are unverified.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/Kconfig     |  4 ++--
 drivers/watchdog/booke_wdt.c | 45 ++++++++++++++++++++++++++++++++----
 2 files changed, 43 insertions(+), 6 deletions(-)

diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
index f65b1e487373..f72a11b407d5 100644
--- a/drivers/watchdog/Kconfig
+++ b/drivers/watchdog/Kconfig
@@ -2121,7 +2121,7 @@ config BOOKE_WDT_DEFAULT_TIMEOUT
 	int "PowerPC Book-E Watchdog Timer Default Timeout"
 	depends on BOOKE_WDT
 	default 38 if PPC_E500
-	range 0 63 if PPC_E500
+	range 1 63 if PPC_E500
 	default 3 if !PPC_E500
 	range 0 3 if !PPC_E500
 	help
@@ -2129,7 +2129,7 @@ config BOOKE_WDT_DEFAULT_TIMEOUT
 	  Book-E watchdog driver.  A watchdog "event" occurs when the bit
 	  position represented by this number transitions from zero to one.
 
-	  For Freescale Book-E processors, this is a number between 0 and 63.
+	  For Freescale Book-E processors, this is a number between 1 and 63.
 	  For other Book-E processors, this is a number between 0 and 3.
 
 	  The value can be overridden by the wdt_period command-line parameter.
diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index 1594aca4e13e..7e2aba4d0945 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -10,6 +10,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/smp.h>
 #include <linux/stringify.h>
@@ -87,21 +88,49 @@ static unsigned int sec_to_period(unsigned int secs)
 	return 0;
 }
 
+#define MIN_WDT_PERIOD		1
+#define MAX_WDT_PERIOD		63
 #define MAX_WDT_TIMEOUT		period_to_sec(1)
+#define MAX_HW_HEARTBEAT_MS	0
 
 #else /* CONFIG_PPC_E500 */
 
+/*
+ * TCR[WP] selects time base bit 2^(21 + 4 * WP), so the watchdog period is
+ * 2^21, 2^25, 2^29 or 2^33 time base clocks. The first watchdog event after
+ * a ping comes up to one period later and only sets TSR[ENW], the second one
+ * sets TSR[WIS], and the third one resets the board. The reset thus comes
+ * two to three periods after the last ping.
+ */
+#define MIN_WDT_PERIOD		0
+#define MAX_WDT_PERIOD		3
+
+/* Minimum time from a ping to the reset */
+static unsigned int period_to_ms(unsigned int period)
+{
+	return div_u64(2000ULL << (21 + 4 * period), ppc_tb_freq);
+}
+
 static unsigned long long period_to_sec(unsigned int period)
 {
-	return period;
+	return period_to_ms(period) / 1000;
 }
 
+/* Shortest period that does not reset the board before secs */
 static unsigned int sec_to_period(unsigned int secs)
 {
-	return secs;
+	unsigned int period;
+
+	for (period = 0; period < MAX_WDT_PERIOD; period++)
+		if (period_to_ms(period) >= secs * 1000)
+			break;
+
+	return period;
 }
 
-#define MAX_WDT_TIMEOUT		3	/* from Kconfig */
+/* Longer timeouts are handled by the watchdog core */
+#define MAX_WDT_TIMEOUT		0
+#define MAX_HW_HEARTBEAT_MS	period_to_ms(MAX_WDT_PERIOD)
 
 #endif /* !CONFIG_PPC_E500 */
 
@@ -248,10 +277,18 @@ static int __init booke_wdt_init(void)
 		mtspr(SPRN_TSR, TSR_WRS(3));
 	}
 
+	if (booke_wdt_period < MIN_WDT_PERIOD ||
+	    booke_wdt_period > MAX_WDT_PERIOD) {
+		pr_warn("invalid booke_wdt_period %d, using %d\n",
+			booke_wdt_period, CONFIG_BOOKE_WDT_DEFAULT_TIMEOUT);
+		booke_wdt_period = CONFIG_BOOKE_WDT_DEFAULT_TIMEOUT;
+	}
+
 	booke_wdt_set_timeout(&booke_wdt_dev,
-			      period_to_sec(booke_wdt_period));
+			      max(period_to_sec(booke_wdt_period), 1ULL));
 	watchdog_set_nowayout(&booke_wdt_dev, nowayout);
 	booke_wdt_dev.max_timeout = MAX_WDT_TIMEOUT;
+	booke_wdt_dev.max_hw_heartbeat_ms = MAX_HW_HEARTBEAT_MS;
 	if (booke_wdt_enabled)
 		booke_wdt_start(&booke_wdt_dev);
 
-- 
2.56.1

