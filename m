Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112343;
	b=R4+dYyJhBXXggBDir/j3wlixekV2yCAteYuXAT/wltQLSM6c1E0nevhqIGdXwx0Fl917
	 djPfEh1U02LwFvm7IxC3Lwva3kCRCpjUlK9NaDv9qROTn5gwjhh+ftGkcY5U6weHFi17N
	 mhludGjR0oaxS/ObRLCcm8hcGB8u+Hhgxdgd9YjlQYqApIfvv1EeJMw20q1TO3B0+2yMK
	 D3bzI1kFSgfNdMV1aPR6m7lgguQlaVuaYHeugfPEJosDqdDu+YtAAPcyFnjprMC8nmlns
	 SChI5Xu65Ax8Gme0RgVC3YjHcD1WBeSF6cajGvreSGtq0itv/bkW/w+7vcYI6+Sq1BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F27amqaSlMffWKuvxvxJ2VTcr2j3agSXO9T0ZhxXBH0=;
	b=bVoNvoM6uklwLg8XyVwoYutLhWA/kdrKwXDTNQS0InmzaiwROb+LEzPN1C0mH8q5WVnG
	 wOWdt55iR1OY0w80P6iO/rHVxyWxWTIZc6AzAYaOyTKToH0hGZGfL6kb+H//cGibU8dBb
	 Mn0GJQi1GUSfFQVjRv+5sGWCWs3NicHv9YWETWRLVK0Uz0YacEzr5vXA0jCur8f3nKqHI
	 ODZsZ11ctSQDoHVKZ/gLBzHWFct8bzgt467XNdJzx95RgzCipxphLO5K+txRxjYZCav8l
	 mJlUbmDOAEnoTStkLcWKcfTCD+gqnyXkqkSL1svt2KIVq+TEed6i2Ix/A0xs+SYVBhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D47TFwyR;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2963606A334
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 21:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2963606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D47TFwyR
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so2281454a91.1
        for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 13:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112342; x=1797717142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F27amqaSlMffWKuvxvxJ2VTcr2j3agSXO9T0ZhxXBH0=;
        b=D47TFwyR0Ki5YfAO8fdJBUBxr/gcVe80iKYeXuMFoUKvGwS/uuAiNTRMeCwoYM3e6e
         hGpKxvtXO+/LoNoV0ZSurpom7/pdNv5QRvWk9cahY/B2WdhkIAAme1cthNgpRkjFBdWG
         m35UL/l1bwq8Z/62yVj1l8aZz6w/uXT3I1BiEUkniv40PyRxBBcXGkwoNNr4oIypMwnE
         MWIxSwzBZZ3hwl411DdXs3FlMvLUON+0hZTl3BUOKX6xe8L2yY9tz/smZxQkpFY1g/2Y
         Gx/KvkKKYGvHiSYfFTTIXZrCCIUwnV4VP0jtHiQmTpSYIMiVF+bsZd30KxFK3K+YHrOS
         rAjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112342; x=1797717142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F27amqaSlMffWKuvxvxJ2VTcr2j3agSXO9T0ZhxXBH0=;
        b=YlpKNSKOIbYaNuWeyZ9A/fhrSxNuCCo/y992FbdrYqRly3JA2VfQL/ClJcAsH/N5SA
         WVIhb/ssjmXymLma5/9eyQ7SdvsBgNsU1W97vB1mbcjR8GONK/+pofLah2PJ++lmYUsU
         aIFx+DfbvF+IKl6S8STlHC7aHe3Q/XrOIBmHIco+8pexFFqN9uru7TIDgU70ok9/vq7o
         LFtmAOJnn/q+mvhxkB0qTlqN6UFuBY/LgUKOo5k8heFewHq1/9fet3R1cyvlC8tSKJH3
         FhdYsOrx5b82W0Jl/RUk5JlqJIXkAB4bKSTU1mEDIMAeaFnHThixWDN3Sgy7Zdi1stC8
         EPhw==
X-Gm-Message-State: AB4q+uG1Sk9iweDbAkr5keSNMtMCBP5jb+38LeDDrXV5SkQBAtCjcAp+
	mA261AY+OPCdICx9NA4hQjjsmLfaTJ0b2HgBt9Xb4SHjJ2j9SbDD8CtA
X-Gm-Gg: AZFdTZfEcD1p9F6Q/Udk6KykQ3wZgnGXNhxRStOPqdpFeteCyIQGj4sgh7CURf6sQAw
	yn1UQZjLKYQjqGTYRDEw0rZw8dI0R1ts+h2SeLD/flukqPsw0N7y/6vomGb23YVZ8MCqx6uf7y2
	J32BFbjV+xWtPVNzPLQL/SEtOc+8Ijs0PfPTSasInCJSqxEd1QxO4vpiVnAMqWJQ99takAq7QAt
	kC7/+Ws7NIFAeubIszLCUNJUaGQWcbUESpE9Ews1Y/AuzdZ/JPisjxzWgxrH5+Xj9lzQD/H2VyS
	7ejo5z0azgkwORHa4d6n7CJ1jaqCJQ1XuIYLU/49cQTHiaA1YhcohMybXzJXCuCeLBMM+coX2sJ
	MqRwV7yt6aLq7FfT0hsrheiIzRc5Zn+/SBFCLZ/p2eNYaDzDMMz4j5JFgdukwqfHKfD++C719bk
	iHrtvHHb+gfmFytEwelXeFLuzg83O5n2eQP9N5Xn0CR7cjT/E/CGnG6sMtbYEzq0brzDVCyIk3J
	S/pwPHr/hFAh/j42rrS4gOuRNWp61SzAbFQhUGX06aln6rZJ/8XZL5/MkjF/nu9DRVaP18c+09R
	vMYn7lwGO+MuI17r45FGFhX0/ggjxCP1ETq2hwvAq+Vfyb9GKd93dpm4m7V73Zg4h09y4K232dK
	04v4zqN6xCRvmswQsK9dfuxWAP4YxF18+rkOwq0hjbmxLWipnVZXCOWmqFAYIWgo+/qZwyHGieg
	47e0FoAcAZb8wrst7bRIGlfuObB6nFhe1Kj8VOxKlcCbqYxTB27Qm49gas0e4=
X-Received: by 2002:a17:90b:5590:b0:3ac:9ed8:f301 with SMTP id 98e67ed59e1d1-3b8dd782ebdmr1645439a91.30.1797112341992;
        Sat, 12 Dec 2026 13:52:21 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4c2b03sm9952327a91.8.2026.12.12.13.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:52:20 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Kumar Gala <galak@kernel.crashing.org>,
	Timur Tabi <timur@freescale.com>
Cc: linux-watchdog@vger.kernel.org
Subject: [PATCH v5 4/5] watchdog: booke_wdt: tell the watchdog core about a running watchdog
Date: Sat, 12 Dec 2026 13:52:03 -0800
Message-ID: <20261212215204.66788-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212215204.66788-1-rosenp@gmail.com>
References: <20261212215204.66788-1-rosenp@gmail.com>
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

With booke_wdt_enabled=1 the driver starts the watchdog at boot, and a
bootloader or a previous kernel (kexec) can leave it running, but the
driver does not set WDOG_HW_RUNNING. The watchdog core then does not
ping it until userspace opens the device, and the board resets if that
takes longer than the timeout.

TCR[WRC] cannot be cleared once set, so a set TCR[WRC] means the
watchdog was started. On e500 the stop sequence leaves it set with
period 0, which practically never expires, so that does not count as
running there. TCR is per CPU, and a bootloader may only start the
watchdog on one of them, so check all CPUs.

If the watchdog runs, start it again, so that every CPU gets the period,
TCR[WIE] and a reset type, and set WDOG_HW_RUNNING, so the core pings it
until it is opened. Opening the device then only pings it. Do not
change a reset type that is already set, and only write the period in
set_timeout() while the watchdog runs, as on e500 that would start a
stopped watchdog again, for example when the driver is reloaded.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/booke_wdt.c | 46 +++++++++++++++++++++++++++++++++---
 1 file changed, 43 insertions(+), 3 deletions(-)

diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index 769e5a99f6d6..86ad474bb4f4 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -166,7 +166,10 @@ static void __booke_wdt_enable(void *data)
 	__booke_wdt_ping(NULL);
 	val = mfspr(SPRN_TCR);
 	val &= ~WDTP_MASK;
-	val |= (TCR_WIE|TCR_WRC(WRC_CHIP)|WDTP(sec_to_period(wdog->timeout)));
+	val |= TCR_WIE | WDTP(sec_to_period(wdog->timeout));
+	/* Keep the reset type set by the bootloader or a previous kernel */
+	if (!(val & TCR_WRC_MASK))
+		val |= TCR_WRC(WRC_CHIP);
 
 	mtspr(SPRN_TCR, val);
 }
@@ -229,7 +232,12 @@ static int booke_wdt_set_timeout(struct watchdog_device *wdt_dev,
 		timeout = period_to_sec(sec_to_period(timeout));
 
 	wdt_dev->timeout = timeout;
-	booke_wdt_set(wdt_dev);
+	/*
+	 * On e500 a stopped watchdog keeps TCR[WRC] set, so writing the
+	 * period would start it again. booke_wdt_start() sets the period.
+	 */
+	if (watchdog_active(wdt_dev) || watchdog_hw_running(wdt_dev))
+		booke_wdt_set(wdt_dev);
 
 	return 0;
 }
@@ -268,6 +276,27 @@ static void __booke_wdt_clear_reset(void *data)
 	}
 }
 
+/*
+ * TCR[WRC] cannot be cleared once set, so a set TCR[WRC] means the watchdog
+ * was started, by the bootloader, a previous kernel or this driver before it
+ * was reloaded. Where WDT_CAN_STOP, a stopped watchdog has period 0, which
+ * practically never expires.
+ *
+ * Early boot on e500 clears TCR[WPEXT] (32-bit) or all of TCR (64-bit), so
+ * a watchdog started before the kernel is left with a period of 3 or less,
+ * at least 2^61 time base clocks, and no longer resets the board. It only
+ * counts as running here if that period is not 0.
+ */
+static void __booke_wdt_check_running(void *data)
+{
+	bool *running = data;
+	u32 val = mfspr(SPRN_TCR);
+
+	if ((val & TCR_WRC_MASK) &&
+	    (!WDT_CAN_STOP || (val & WDTP_MASK)))
+		*running = true;
+}
+
 static void __exit booke_wdt_exit(void)
 {
 	watchdog_unregister_device(&booke_wdt_dev);
@@ -275,6 +304,7 @@ static void __exit booke_wdt_exit(void)
 
 static int __init booke_wdt_init(void)
 {
+	bool running = false;
 	int ret = 0;
 
 	pr_info("powerpc book-e watchdog driver loaded\n");
@@ -293,6 +323,9 @@ static int __init booke_wdt_init(void)
 			booke_wdt_dev.bootstatus = WDIOF_CARDRESET;
 	}
 
+	/* TCR is per CPU, and a bootloader may only start it on one of them */
+	on_each_cpu(__booke_wdt_check_running, &running, 1);
+
 	if (booke_wdt_period < MIN_WDT_PERIOD ||
 	    booke_wdt_period > MAX_WDT_PERIOD) {
 		pr_warn("invalid booke_wdt_period %d, using %d\n",
@@ -304,8 +337,15 @@ static int __init booke_wdt_init(void)
 	booke_wdt_set_timeout(&booke_wdt_dev,
 			      max(period_to_sec(booke_wdt_period), 1U));
 	watchdog_set_nowayout(&booke_wdt_dev, nowayout);
-	if (booke_wdt_enabled)
+
+	/*
+	 * Start a running watchdog again, to set it up the same way on all
+	 * CPUs, and let the watchdog core ping it until it is opened.
+	 */
+	if (booke_wdt_enabled || running) {
 		booke_wdt_start(&booke_wdt_dev);
+		set_bit(WDOG_HW_RUNNING, &booke_wdt_dev.status);
+	}
 
 	ret = watchdog_register_device(&booke_wdt_dev);
 
-- 
2.56.1

